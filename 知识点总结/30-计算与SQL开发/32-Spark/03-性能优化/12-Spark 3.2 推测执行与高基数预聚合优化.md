# Spark 3.2 推测执行与高基数预聚合优化

> [!summary] 日常调优速记
> **1、Spark 3.2 日常作业必配的防御性参数**
>
> ```properties
> spark.speculation=true
> spark.speculation.quantile=0.70
> spark.speculation.multiplier=2
> spark.speculation.minTaskRuntime=40s
> spark.speculation.interval=5s
> ```
>
> 小 Stage 里，一台机器上的多个 Executor 同时卡住，成功的 Task 数可能一直达不到门槛。把 `quantile` 设为 `0.70`，让 Spark 更早检查慢任务。成功数达标后，每 5 秒检查一次。Task 运行时间同时超过 40 秒和成功任务耗时中位数的 2 倍，才有机会在其他机器上重跑。
>
> **2、高基数预聚合出现 Spill，先看合并掉了多少行**
>
> 读表和预聚合在同一个 Stage 时，`spark.sql.files.maxPartitionBytes` 会影响扫描 Task 数量，但很难让每个 Task 读到相同的行数。调小它还可能让同一条 SQL 里的大维表产生大量额外 Task。
>
> 如果预聚合后行数几乎没减少，又持续占用大量内存或发生 Spill，优先试验只改这条分支，在明细层按完整分组键 `REPARTITION`。用实际 Shuffle 字节数和整条 SQL 耗时判断是否划算。
>
> ```text
> 原计划  读取 → 局部聚合 → Shuffle → 最终聚合
> 试验    读取 → 按分组键 Shuffle 原始明细 → 局部聚合 → 最终聚合
> ```

## 1. 一台慢机器为什么能拖住整个 Stage

下图中，Task 17、18、25、28 都是 `RUNNING`，分别落在 worker35 上的 Executor 9、6、7、9。一个节点同时承载了三个 Executor。假如这个节点的磁盘或网络变慢，四个 Task 都可能迟迟不返回。

![[99-images/Spark-32-worker35-多Executor长尾.png]]

这张图能说明未完成任务集中在同一台主机。要判断机器是否真的慢，还要看这些任务已运行多久，其他主机处理相近输入用了多久，以及同一个 Index 在另一台主机上重跑后能否很快完成。只凭 `RUNNING` 无法确定故障原因。

### 日常作业启动参数

将开头的五项参数填在作业启动环境中。提交后在 Spark UI 的 **Environment → Spark Properties** 核对实际值。涉及外部写入时，先确认重复执行同一分区不会重复产生业务副作用。

### 为什么把 quantile 调到 0.70

假设某个 Stage 有 20 个 Task，一台机器上的 5 个 Task 正在等待 I/O，其余 15 个都成功了。Spark 要先积累足够的成功任务耗时样本，才会据此判断哪些任务太慢。

| quantile | 常规判断需要的成功样本数 | 现在有 15 个成功样本 |
| --- | ---: | --- |
| 0.90 | 18 | 还差 3 个，只能继续等 |
| 0.70 | 14 | 数量足够，开始判断运行时长 |

小 Stage 对同机卡住的任务数特别敏感。把检查间隔从 5 秒缩到 1 秒，无法补齐缺少的成功样本。调低 `quantile` 才能让这个例子更早进入耗时判断。若还有 7 个 Task 没完成，成功数只有 13 个，`0.70` 仍然不够。

在 Apache Spark 3.2.2 的常规判断中，`N` 取同一 TaskSet 的逻辑任务数。同一个 Index 的额外尝试不计入 `N`。普通多任务 Stage 可以按下面的顺序排查。

```text
成功耗时样本数 ≥ max(1, floor(N × 0.70))
                ↓
任务已运行时间 > max(成功任务耗时中位数 × 2, 40 秒)
                ↓
调度器约每 5 秒检查一次，满足条件后标记推测候选
                ↓
其他合适主机有空闲执行槽 → 从头执行同一分区 → 先成功的结果生效
```

假设中位耗时是 30 秒，慢任务需要超过 60 秒。中位耗时只有 10 秒时，慢任务仍要超过 40 秒。两个时间条件要同时满足。调度器通常只给尚未成功、只有一个运行中尝试且尚未标记的任务安排推测副本。检查周期和执行槽都会影响副本实际启动时间。

> [!note] 推测执行如何处理原任务
> 副本从头计算同一份数据，原任务继续运行。先成功的一方交付结果，另一方可能显示 `KILLED` 和 `another attempt succeeded`。看到这一组合时，先按 Index 查获胜尝试。若 Executor 的退出原因是 YARN 物理内存超限，则另外排查内存、Shuffle 丢失和重算。单任务 Stage、Barrier Stage、特殊时长配置和定制版调度规则要另行核对。

## 2. 读表的 Task 为什么也会 Spill

另一个实际案例是年度设计访问量汇总。事实表按 `(design_id, root_account_id)` 计算三个 `SUM`。从执行计划看，Spark 在首次 Shuffle 前先计算 `partial_sum`。同一个扫描 Task 一边读自己的 ORC 片段，一边给遇到的不同分组维护累计值，再把局部结果按分组键写出。

```text
扫描分区 0  → Task 0  读取 → 局部聚合 → 写出各个 Shuffle 桶
扫描分区 10 → Task 10 读取 → 局部聚合 → 写出各个 Shuffle 桶
                                      ↓
               下游 Task 读取自己负责的桶，合并各处的局部结果
```

### 同一套计算，输入行数可以相差七倍

`application_1783495977342_3435444` 的 Stage 1.0 有 19 个不同的 Index、21 次执行尝试。Index 2、13 各有一次额外的推测尝试。下表每个 Index 只取成功尝试。

| Index | 实际输入 | 输入行数 | Shuffle 写出行数 | 写出 / 输入 | 磁盘 Spill |
| --- | ---: | ---: | ---: | ---: | ---: |
| 0 | 118.2 MiB | 16,177,056 | 5,590,518 | 34.6% | 354.0 MiB |
| 3 | 117.0 MiB | 16,026,817 | 7,118,744 | 44.4% | 381.0 MiB |
| 10 | 30.1 MiB | 2,180,641 | 1,419,452 | 65.1% | 0 |
| 17 | 28.7 MiB | 1,949,589 | 1,276,344 | 65.5% | 0 |

![[99-images/Spark-3435444-Stage1-任务明细.png]]

这里还可以看到推测执行的结果。Index 13 的原尝试在 worker28 上运行约 124 秒后被取消，worker59 上的推测副本约 29 秒成功。两者启动时刻不同，不能直接相减当成整条 SQL 节省的时间。

19 个成功 Task 中，Index 0～9 全部发生磁盘 Spill，其余 9 个没有。Stage 1.0 的 Shuffle Read 为 0，问题出现在首次 Shuffle 的写出侧。扫描、局部聚合和 Shuffle 写出都在这一段，单看 Stage 总量还不能把全部 Spill 都算给聚合哈希表。

![[99-images/Spark-3435444-Stage1-汇总与Executor.png]]

`design_id` 高基数意味着不同设计多。即使每个键出现的次数都很接近，一个 Task 读到几百万个不同分组时也要维护很多份累计值。若聚合可用内存放不下，就可能退回排序并写临时文件。要确认这一点，继续核对聚合算子的 Spill、回退排序任务数或日志。

### 为什么调小 maxPartitionBytes 会影响维表

`spark.sql.files.maxPartitionBytes` 参与规划每个扫描分区装入多少文件片段。Spark 按估算字节切分和组合文件，还会考虑文件是否可切分、`spark.sql.files.openCostInBytes`、`spark.sql.files.minPartitionNum` 和文件布局。一个扫描分区通常对应一个扫描 Task。压缩率、列裁剪、ORC Stripe 和每行大小都会影响实际读取量，所以相近的分片字节数也可能对应不同的行数与分组数。

这个案例的扫描上限是 512 MiB。假如改成 64 MiB，事实表上原本读约 1,600 万行的 Task 有机会拆小，每个 Task 要维护的分组可能减少。同一条 SQL 中的大维表扫描也使用这项配置，即使它本来没有 Spill，也可能产生更多 Task。可用执行槽有限时，任务要分更多波执行，还会增加启动和调度开销。

所以调参前要把事实表和维表分开记录，调参后两侧都要看 Task 数、单 Task 输入行数、启动跨度、累计 CPU 和墙钟时间。不能按 `512 ÷ 64` 直接推算 Task 数或加速倍数。

## 3. 什么时候值得先 Shuffle、后聚合

先看局部聚合省了多少行。优先读取可靠绑定的聚合算子输入、输出行数。如果是扫描后直接局部聚合再写 Shuffle 的单一分支，且中间没有其他改变行数的操作，可以用同一批成功 Task 的汇总行数近似判断。

```text
行数保留比例 = Σ Shuffle Write Records ÷ Σ Input Records
```

先分别求和再相除，避免给小 Task 和大 Task 相同的权重。输入为 0 时不计算。若还有 Filter、Join、Union 等操作，或算子与 Stage 无法可靠对应，这个比例只说明整段数据量的变化。

| 场景 | 输入 → 写出 | 把明细放到首次 Shuffle 会怎样 |
| --- | --- | --- |
| 假设高基数分支几乎合并不了记录 | 1,000 万 → 980 万 | 多发约 20 万行。若局部聚合持续占用大量内存并 Spill，优先试验该分支先 Shuffle |
| 上述 Stage 1.0 的 19 个成功 Task 合计 | 174,860,313 → 75,485,944 | 这段保留约 43.2% 的行。若原始输入全量写出，行数约为原来的 2.32 倍，先保留预聚合更值得考虑 |

> [!important] “额外开销可能小”成立的前提
> 当行数几乎没减少、明细行和局部聚合结果的序列化宽度也接近时，前移 Shuffle 新增的传输量可能有限。还要实测字节数、排序成本与下游压力。前面的 2.32 倍只估算记录数，无法直接换算成字节数或耗时。

### 只改事实表分支，把 Shuffle 放到聚合之前

```text
当前      读取 → 局部聚合 → Shuffle → 最终聚合
候选      读取 → 按分组键 Shuffle 原始明细 → 局部聚合 → 最终聚合
```

把 `REPARTITION` 放到读取明细的内层 `SELECT`，只保留需要的列，对完整分组键重分区，外层再聚合。这样可以单独试验事实表分支，维表沿用原扫描配置。下面的 `200` 只示范 Hint 位置，需要按实际数据量和并行度选择。

```sql
SELECT
    t01.design_id
    , t01.root_account_id
    , SUM(t01.panovisit_cnt) AS panovisit_cnt
    , SUM(t01.panovisit_ucnt) AS panovisit_ucnt
    , SUM(t01.panovisitrecord_dur_min) AS panovisitrecord_dur_min
FROM (
    -- 明细按完整分组键重新分区，再交给外层聚合
    SELECT /*+ REPARTITION(200, design_id, root_account_id) */
        design_id
        , root_account_id
        , panovisit_cnt
        , panovisit_ucnt
        , panovisitrecord_dur_min
    FROM kdw_prj.dm_vc_80276379200_design_index_i_d
    WHERE ds >= CONCAT(SUBSTR('${bdp.system.bizdate}', 1, 4), '0101')
    AND ds <= CONCAT(SUBSTR('${bdp.system.bizdate}', 1, 4), '1231')
) AS t01
GROUP BY
t01.design_id
, t01.root_account_id;
```

这个改法仍然可能保留两层聚合。它让原来的扫描 Task 先写明细，聚合在下游按键分配后的分区中执行。原始扫描分区的行数不会因为这个 Hint 自动变均匀，写出端仍可能 Spill，同一热键也仍会落到同一个接收分区。

### 如何决定是否保留改动

- [ ] 从最终计划的 `Scan` 向上读，确认按两个键的 `Exchange` 在 `partial_sum` 之前，检查两层聚合之间是否新增了第二次 Shuffle，以及 AQE 实际读取分区数。
- [ ] 在业务日期、输入和资源上限一致时，按相同逻辑分支核对两侧 Task 分布、Spill、Shuffle 记录数与字节、失败重算、大维表扫描成本和整条 SQL 耗时。
- [ ] 推测执行的成本计入所有尝试。看同一个 Index 是否更早成功、Stage 尾部是否缩短，也看额外消耗的核秒与网络。
- [ ] 对照原结果核验完整分组键、记录数、NULL 和各项合计。`DOUBLE` 求和顺序变化可能影响末位，按业务确认的精度校验。只看到一个 Stage 的 Spill 降低还不足以决定上线。

## 相关笔记

- [[06-Spark maxPartitionBytes：扫描分区规划与 UI Input Size]]
- [[07-Spark openCostInBytes：小文件合并成本与 Task 数量]]
- [[02-Spark coalesce、repartition 与 AQE]]
- [[10-Spark 文件扫描、动态资源与 Shuffle 参数配置]]
