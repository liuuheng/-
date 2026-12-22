---
title: "Luxreal开票-实时宽表"
platform: confluence
page_id: "81508754911"
page_version: 4
tags:
  - LuxReal
  - 实时数仓
  - Flink
---

# Luxreal开票-实时宽表

## 1. 需求背景

LuxReal 业务的订单信息、订单维度开票信息和开票工单信息分别存储在订单中心与发票中心。现有查询需要跨库关联，无法方便地获取订单当前支付状态、开票进度和最终发票状态。

本需求建设一张按订单聚合的实时宽表，通过 Flink CDC 订阅源表变更，实时关联并 Upsert 到 LuxReal 业务 MySQL，供业务查询、运营核对和后续数据服务使用。

## 2. 建设目标

- 首次启动时读取符合方案要求的历史基线数据，随后持续消费 MySQL Binlog。
- 以订单为粒度关联支付订单、订单维度开票记录和开票工单。
- 订单先到、开票信息后到时，目标表能够持续更新并最终收敛到最新状态。
- 目标表以订单号为主键，采用幂等 Upsert，避免重复订单记录。
- 任务具备 checkpoint、故障恢复、失败告警和可观测能力。

## 3. 任务信息

| 项目 | 配置 |
| --- | --- |
| StreamPark Team | bigdata-cdc |
| StreamPark 版本 | 2.1.5 |
| Job Name | `realtime_dw_luxrealbizzdev_luxreal_receipt_order_info` |
| Job ID | 100281 |
| 任务类型 | Flink SQL |
| Flink 版本 | 1.20.3 |
| 部署模式 | Yarn Application |
| Yarn Queue | `root.flink_cdc` |
| 当前状态 | ADDED / WAITING，仅保存，尚未发布和启动 |

## 4. 数据范围与数据粒度

- 结果粒度：一行代表一个 LuxReal 订单及其当前开票状态。
- 目标主键：`order_no`。
- `order_no` 来源：`cast(trade_order.id as string)`。
- 订单范围：未删除、支付成功、业务线为 LuxReal 的订单。
- 开票范围：在线增长来源且场景分类为 LuxReal 的有效开票记录。

## 5. 数据源

| 来源系统 | 来源表 | 用途 | 主键 |
| --- | --- | --- | --- |
| 订单中心 | `order_center.trade_order` | 订单、用户、金额、币种、支付及成功时间 | `id` |
| 发票中心 | `receipt_center.receipt_order_info` | 订单维度开票状态和关联 ticket ID 列表 | `id` |
| 发票中心 | `receipt_center.receipt_ticket` | 开票工单审批状态和开票状态 | `id` |

## 6. 业务过滤规则

### 6.1 订单

```sql
deleted = FALSE
AND status = 'Success'
AND biz_line = 'LUX_REAL'
```

`LUX_REAL` 为当前预期码值，上线前必须与源库实际值核对大小写和含义。

### 6.2 订单维度开票信息

```sql
deleted = FALSE
AND order_source = 2
AND app_type_id = 11
```

- `order_source = 2`：在线增长。
- `app_type_id = 11`：LuxReal 场景。

### 6.3 开票工单

```sql
deleted = FALSE
```

## 7. 关联与加工逻辑

1. 以符合条件的成功订单作为主表。
2. 按 `receipt_order_info.order_no = cast(trade_order.id as string)` 左关联订单维度开票信息。
3. 解析 `receipt_order_info.ticket_ids` JSON 数组，将合法的数字或数字字符串转为整数并取最大值作为当前 `ticket_id`。
4. 按 `receipt_ticket.id = ticket_id` 左关联开票工单。
5. 结果按 `order_no` Upsert 到目标 MySQL。

使用左关联是为了保证尚未产生开票记录的成功订单也能进入宽表。此时开票相关字段为空；后续开票记录或工单到达后，CDC 事件会更新同一个订单。

### 7.1 ticket_ids 解析

| 原始值 | 解析结果 |
| --- | --- |
| `[231,25377]` | 25377 |
| `[7805,"7805"]` | 7805 |
| `["6273","6701"]` | 6701 |
| 空值、空数组、非法 JSON、无合法数字 | null，任务不得失败 |

该逻辑由 `MaxTicketIdFunction` UDF 实现。

## 8. 目标表

目标表：`luxreal_receipt_order_info`，存储于 LuxReal 业务 MySQL。

| 字段 | 来源 | 说明 |
| --- | --- | --- |
| `order_no` | trade_order.id | 订单编号，目标表主键 |
| `out_order_no` | trade_order.out_order_no | 外部订单号 |
| `trade_type` | trade_order.trade_type | 交易类型 |
| `buyer_id` | trade_order.buyer_id | 用户 ID |
| `order_status` | trade_order.status | 订单支付状态 |
| `product_amount` | trade_order.product_amount | 商品总价，单位分 |
| `pay_amount` | trade_order.pay_amount | 应付金额，单位分 |
| `currency` | trade_order.currency | 币种 |
| `description` | trade_order.description | 订单描述 |
| `paid_time` | trade_order.paid_time | 支付时间 |
| `success_time` | trade_order.success_time | 交易成功时间 |
| `receipt_order_status` | receipt_order_info.status | 1 可开票、2 开票完结、3 开票中 |
| `ticket_ids` | receipt_order_info.ticket_ids | 原始 ticket ID JSON 数组 |
| `ticket_id` | ticket_ids 解析 | 合法 ticket ID 的最大值 |
| `ticket_status` | receipt_ticket.status | 1 待提交、2 审批中、3 审批通过、4 审批不通过 |
| `ticket_invoice_status` | receipt_ticket.invoice_status | 0 未开票、1 待开票、2 已开票、3 已冲红、4 开票失败 |

## 9. CDC、快照与增量语义

- 三个 Source 均使用 MySQL CDC 3.1.1。
- 启动模式为 `initial`：首次无状态启动先读取历史快照，再从快照对应的 Binlog 位点持续消费增量。
- 从有效 checkpoint/savepoint 恢复时沿用已有状态和 Binlog 位点，不重新执行全量快照。
- 三个 Source 使用独立的 server-id 范围：订单 6101-6110、开票信息 6111-6120、开票工单 6121-6130。
- server-id 必须与连接同一 MySQL 实例的其他 CDC Reader 保持唯一。

### 9.1 大表快照风险

`trade_order` 约有 8000 万行，而实际符合业务条件的数据可能只有约 10 万行。Flink SQL 中的业务过滤通常在 CDC 数据进入 Flink 后执行，不能假定初始快照只扫描目标 10 万行。

建议优先建设只包含目标订单的物理过滤表并对该表做 CDC。若无法改造上游，可在测试环境评估关闭 Flink 增量快照并使用 Debezium 自定义快照 SQL，但必须验证一致性、锁影响、索引和后续 Binlog 过滤行为。不能简单使用 `LIMIT 100000`，否则历史基线不完整。

## 10. 一致性与故障恢复

- checkpoint 间隔：120 秒。
- checkpoint 超时：10 分钟。
- checkpoint 模式：EXACTLY_ONCE。
- checkpoint 最小间隔：30 秒。
- 最大并发 checkpoint：1。
- 允许连续失败的 checkpoint 数：2；第 3 次连续失败时 Flink 才将 Job 判定失败并进入重启策略。
- StreamPark 告警规则：30 分钟内失败达到 2 次触发 alert，该规则负责告警，不直接停止任务。

MySQL CDC Source 的快照和 Binlog 位点由成功 checkpoint 保存。目标 JDBC Sink 使用主键 Upsert，故障恢复后可能重放部分记录，但同一订单会覆盖相同主键，不产生重复主键行。JDBC Sink 不提供跨源库与目标库的端到端两阶段提交，整体语义为至少一次写入加主键幂等收敛。

## 11. StreamPark 运行配置

| 配置项 | 值 |
| --- | --- |
| Resolve Order | parent-first |
| Parallelism | 1 |
| Task Slots | 1 |
| 告警模板 | bigdata-team-email-phone |
| Checkpoint Failure Options | 30 minute / 2 count / alert |

Dynamic Properties：

```text
-Dexecution.checkpointing.interval=120s
-Dexecution.checkpointing.timeout=10min
-Dexecution.checkpointing.tolerable-failed-checkpoints=2
```

本任务是 Flink SQL 作业，不需要 Program Args。数据库连接通过 StreamPark Variables 在提交前替换。

## 12. 依赖

- `flink-sql-connector-mysql-cdc-3.1.1.jar`
- `flink-connector-jdbc-3.3.0-1.20.jar`
- `mysql-connector-java-8.0.30.jar`
- `luxreal-receipt-order-info-1.0.0-udf.jar`

不得上传包含完整 Java 作业及重复 CDC 依赖的 Fat JAR，以避免类冲突。

## 13. 变量与安全要求

订单源、发票源和目标库的 Host、Port、用户名与密码均复用 bigdata-cdc Team 中的 StreamPark Variables。密码变量必须脱敏，需求文档和代码仓库不得保存数据库密码明文。

## 14. 上线前检查

1. 确认目标 MySQL 表已创建，且 `order_no` 为物理主键。
2. 确认 `biz_line = 'LUX_REAL'` 是源库的真实业务线码值。
3. 确认 CDC 账号具备 SELECT、SHOW DATABASES、REPLICATION SLAVE、REPLICATION CLIENT 权限。
4. 确认来源 MySQL 开启 Binlog，格式为 ROW，Binlog 保留时间覆盖首次快照周期。
5. 确认三个 server-id 范围没有被其他 CDC 作业占用。
6. 明确 checkpoint storage 和 state backend。当前 Job 未显式设置 `state.checkpoints.dir`，启动前应确认 Flink 集群全局配置或补充可靠的 HDFS 路径。
7. 评估 8000 万行订单表的首次快照压力，确定物理过滤表或其他历史基线方案。
8. 预览变量替换结果，确保 SQL 中没有未替换的占位符。
9. 首次启动使用无状态启动；后续升级优先从 checkpoint/savepoint 恢复。

## 15. 验收方案

- 主键重复检查结果为 0 行。
- 随机抽取成功订单，与订单中心字段逐项核对。
- 验证未开票订单能够入表，开票字段为空。
- 验证创建开票记录后，同一订单能够更新开票状态和 ticket 信息。
- 验证开票工单状态变化后，目标表能够实时更新。
- 验证 `ticket_ids` 包含数字、数字字符串、空数组和非法 JSON 时的解析结果。
- 验证 Source 重连、checkpoint 失败、从 checkpoint 恢复时无主键重复且结果最终一致。
- 监控 checkpoint 成功时间、失败次数、反压、Binlog 延迟、状态大小和目标 MySQL 写入异常。

## 16. 已知风险与待确认事项

- 订单源约 8000 万行，首次快照可能对源库、网络、Flink 状态和 Binlog 保留造成较大压力。
- 普通流式 Join 会长期保存输入状态；不建议设置普通 state TTL，否则长期无变更订单可能无法与后到的开票信息正确关联。
- `receipt_order_info.order_no` 是字符串，订单 ID 是无符号 bigint，必须显式转换后关联。
- 需要确认过滤后同一 `order_no` 是否唯一，避免目标主键被多条来源记录竞争覆盖。
- 需要确认生产 checkpoint storage、state backend、JM/TM 内存和重启策略。
- 需要确认物理过滤表方案，或对受限快照方案完成测试验证后再启动任务。

## 17. 当前进度

- Flink SQL、目标表 DDL、UDF 和 StreamPark 部署说明已完成。
- StreamPark Job 已创建并保存，SQL 验证通过。
- Connector Maven 依赖和 UDF JAR 已配置。
- 任务尚未发布、尚未启动，等待上线前检查项确认。

## 18. 相关人员

| 角色 | 负责人 |
| --- | --- |
| 产品 | 笛子 |
| 研发 | 蓁蓁 |
| 发票中心 | 王翔 |

## 本地附件

- [订单、订单维度开票信息、开票工单的过滤条件原文](附件/Luxreal开票-实时宽表/过滤条件原文.txt)
