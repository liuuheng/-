---
title: "16-建dqc规范"
platform: confluence
page_id: "80749301564"
page_version: 23
tags:
  - 数仓
  - DQC
  - 数据质量
---

# 16-建dqc规范

关联笔记：[[dqc模板（2025更新版）]] · [[2.3 关于dqc配置的必要性说明和配置准则]]

[[#一、数栈dqc模块的问题]] · [[#二、dqc规范]] · [[#三、实际应用]]

数栈的dqc模块存在诸多问题，最终需要弃用此模块，第一步是确立规范手工建dqc并迁移核心节点的dqc，第二步是根据手工规范实现功能化、界面化、流程化，把剩下的dqc也迁移了，并且以后都走此流程

## 一、数栈dqc模块的问题

不是重点，故折叠

| 标题 | 内容 | 现在是否还有这个情况 | 对我们的影响 |
| --- | --- | --- | --- |
| 信号来往时间太久 | [[#通信耗时与核心链路]] | 有，修过但没完全做到及时 | P0 |
| 质量任务校验成功，节点失败/运行中 | 质量任务已经校验成功了，但是节点就非要置为失败，或者节点像没收到质量任务信号的，依然在运行中。修了好几次，还是没修好。历史上多次事故就是这引起的。<span style="color:rgb(255,0,0)"><strong>现在还有，这就是废数栈dqc想法的最后一根稻草</strong></span> | 有，反复修反复出现 | P0 |
| 质量任务出现相同的两条 | [[#重复任务的两次状态]] | 有，新出现的 |  |
| 质量任务的时间信息乱七八糟 | 根本搞不懂结束时间是什么时间，点进去之后，每个规则右下角有个最后修改时间，也不知道是什么时间，现在发现的现象有：<br>1.里面的最后修改时间大于结束时间<br>2.质量任务已经校验通过了，过了一段时间，里面的最后修改时间变了。甚至变得大于节点完成时间 | 有，一直就没改过 |  |
| 调度系统的时间不包括质量任务 | [[#调度系统记录的结束时间]] | 有，一直就没改过 | P0 |
| 质量任务模板极其不合理 | [[#renderpic 的模板开销]] | 有，一直就没改过 | P0 |
| 改了表结构必须重新提交dqc | 表加了一个字段，那么必须把dqc原封不动的提交一遍。要不然模板sql不更新，就会报错。这一点很容易忘的（但是这种匪夷所思的功能缺陷凭什么就是不改，非要我们记着呢？）。 | 有 |  |
|  | **↓提给数栈过，据说修了，但也不知道真修没修，反正现在也没多配dqc，或者严格按[数仓dqc迁移明细](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=80588380310)来配就不会触发的，至今没出现过了，所以就不追究了的 ——** |  |  |
| 规则拼接包运行逻辑成迷 | 历史上曾经出现过多个规则包一个出错就一直停留在运行中的情况，反正后来就规定死，一定要配置成：规则包数=规则数 |  |  |
| 保存的配置没有生效 | 比如规则拼接包，或者资源配置，出现过明明保存了，但是报错了，结果一查，是和某处我们看不到的配置文件里的数值不一致 |  |  |
| 修改了dqc需要重新提交节点才能生效 | 注意是节点，即使节点啥也没改，就纯dqc变了配置，但就是要提交节点才能生效，这不是傻逼吗？ |  | P0 |
| dqc回滚机制有问题 | dqc保存失败了会触发回滚机制，结果这个机制有问题，让dqc和调度系统两边配置不一样，造成节点运行出问题 |  |  |
|  | **听起来比较匪夷所思的“小”问题** |  |  |
|  | 重跑实例完了，dqc任务查询里依然只有一条，只不过是覆盖了之前的一条 |  |  |
|  | 头任务成功了，质量任务运行中，此时过了未完成的线，触发了未完成报警，但是未完成报警文本上写的是“成功” |  |  |
|  | **其它还有很多，罄竹难书，屡教不改。不谈了，算了，赶紧没掉** |  |  |

### 通信耗时与核心链路

头任务运行完后，质量任务久久不启动；质量任务运行完之后，节点久久不置成功/失败

历史上这个问题，修了很多次了，数栈自己还花了一个月重构过

现在情况稍好一些，但是在强度要求高的场景（比如00:30就想把org表跑完），其最突出的瓶颈就是这个来往时间

具体见：[用户域核心概念（用户 → 虚体 → 商家账号 → 组织）依赖链路的优化](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=80747012235) 的 “20230825凌晨看结果” 一节

（概述：核心路线头节点累计21分钟跑完，质量检验任务本身累计5分半，来往通信累计17分钟（4个任务，意思是来往8次，每次平均耗时2分钟）（这到底在通信什么？？？））

### 重复任务的两次状态

重跑失败节点的时候复现概率大，实际可能并没有运行两次

![重跑后界面出现两条数值相同的质量任务](附件/16-建dqc规范/image2023-8-25_18-14-55.png)

这个图里，第二行的所有数值（外面的，点进去的）都和第一行一模一样

但过了一段时间（中间发生了一个置成功的操作），第二行状态变成了“关联任务失败”，第一行没变。但第二行的其它数值并没有任何变化，结束时间和里面的最后修改时间也没有任何变化

![第二条任务变成关联任务失败，第一条未变](附件/16-建dqc规范/image2023-8-25_18-26-25.png)

### 调度系统记录的结束时间

调度系统 → 周期实例 里的 “结束时间”，是头任务的完成时间，整个节点什么时候完成的，不知道，无从知晓，界面上没有给

（[用户域核心概念（用户 → 虚体 → 商家账号 → 组织）依赖链路的优化](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=80747012235) 搜 “近似”，给出了一种从mysql库里取的大概率合理的近似方法）

这干扰了对节点生命周期的完整描述。如果没有dqc过程，那么生命周期更准确些

### renderpic 的模板开销

比如：主键重复监控，一般只要知道重复数就行了，但数栈不，数栈模板里非要告诉你是哪几行，而且所有字段都给取出来做成一个“结果表”

一个renderpic表，按数栈的模板要半个小时到一个小时

![renderpic 只统计违例行数和波动值的早期写法](附件/16-建dqc规范/image2023-8-25_19-7-26.png)

这个图见于kdw_ods.ods_renderpic_renderpic_s_d节点，也是本规范的雏形

开头说的“一模一样的配置”，指的是dqc任务的环境参数，和这里的是一样的。但这里的写法就只是写一下违例的行数等简要数值。

但到了数栈模板里，什么明细都要算一个表出来，还用上全字段。要知道这个表有300G，全字段存取很费时的

然后，数栈把结果表存一个临时表，但是这个临时表设置的90天生命周期并不生效，搞得无端浪费存储，还多一堆表名（即hdfs上的目录），影响检索效率

之前针对数栈dqc的问题，下云的时候制定了非常强约束的规范：[数仓dqc迁移明细](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=80588380310)，任何一步不按照里面来就可能出问题。现在是彻底不要数栈的dqc模块了，所以另外起一套规范

## 二、dqc规范

把配置dqc的过程改为在节点里写追加的sql

### step1：建dqc表

在需要配置dqc的节点里，建分区表，不设生命周期，表名：dqc_0_x（x为所需dqc的完整表名），字段：

| 字段名 | 字段类型 | 中文名称 |
| --- | --- | --- |
| rule_name | string | 规则名 |
| result | double | 结果值 |
| is_blocked | boolean | 是否强规则/是否阻塞 |

建表语句前，写注释“--配置dqc”，用以和原节点正文隔开

**不管要监控的表是不是分区表，dqc表一定要是分区表**

(贴出ddl方便复制)

```sql
--配置dqc
CREATE TABLE IF NOT EXISTS dqc_0_x (
    rule_name STRING COMMENT '规则名'
    , result DOUBLE COMMENT '结果值'
    , is_blocked BOOLEAN COMMENT '是否强规则/是否阻塞'
)
PARTITIONED BY (ds STRING)
LIFECYCLE 3650;
```

> [!note] 批注｜先确认结果表保留多久
> 正文写的是“不设生命周期”，这段 DDL 却指定了 `LIFECYCLE 3650`。两处并不一致；建表时应按目标环境实际支持的语法和保留要求确认，不能把 3650 当成永久保留。

### step2：写灌表sql

原则是：

① 一个规则只允许至多一行，表里只留下违例的规则行 （特殊情况是可以留多行的，目前还没发现特殊情况），规则行用union all拼接

**Q：那为什么不能留下未违例的行呢？**

A：可以的，但是要先把规范理解透，就能知道如何在不干扰整个dqc正确运行的情况下留未违例的行了。我是觉得没必要。

② 规则名写合规的情况。比如需要表不为空，那么规则名就原样照写“需表不为空”，或者写“不允许表为空”，违例情况就是表行数=0的时候；行数波动监控，比如不允许降低幅度大于20%，那么规则名就原样照写“不允许降低幅度大于20%”，或者“需降低幅度小于等于20%”。虽说两方面都可以，但选较少字数的一种表达方式

③ 根据之后的写法模板，目前没遇到一定要result为string的情况

具体写法

#### 规则写法与模板

| 对象 | 规则分类 | rule_name命名规范<br>（需要表达正确的情况） | result规范 | sql模板 |
| --- | --- | --- | --- | --- |
| 表 | 不为空 | 需表不为空 | 值=表行数 | [[#表不为空]] |
|  | 为空 | 需表为空 | 值=表行数 | [[#表为空]] |
|  | 行数波动 | 需x天波动值位于[y,z]区间内<br>注：<br>1.这种表意更明确，就用这种<br>2.区间按实际情况可开可闭，含-∞/+∞<br>3.波动指（bizdate分区表行数-x天前分区表行数）/x天前分区表行数<br>4.写法里对x天前分区表行数为0的情况单独做case when | 值=波动值 | [[#行数波动]] |
| 字段 | 唯一 | xxx需唯一<br>xxx,yyy,zzz需组合唯一<br>注：<br>1.“xxx,yyy,zzz需组合唯一”不是指的列举字段分别唯一。如果需要分别唯一，写三个规则<br>2.组合唯一时要把所有字段列全 | 值=重复数 | [[#字段唯一与组合唯一]] |
| 自定义sql |  | 注：需表意明确，简洁，且表达式正确的情况，比如“需...”，"不允许..." | 值为double类型 | 一般为上述规则的衍生<br>比如需要某字段仅在deleted=0时唯一，那么规则名可写成“deleted=0时xxx需唯一”<br>注：<br>保证只有一行 |

##### 表不为空

```sql
SELECT
    '表需不为空' AS rule_name
    , COUNT(1) AS result
    , TRUE AS is_blocked
FROM X
WHERE ds = '${bdp.system.bizdate}'
HAVING COUNT(1) = 0
```

注：

1.is_blocked根据情况赋true/false （<span style="color:rgb(255,0,0)"><strong>这一点其他情况同，不重述</strong></span>）

2.整个结果要写成违例的情况，所以要写having count(*)=0

##### 表为空

```sql
SELECT
    '表需为空' AS rule_name
    , COUNT(1) AS result
    , TRUE AS is_blocked
FROM X
WHERE ds = '${bdp.system.bizdate}'
HAVING COUNT(1) > 0
```

##### 行数波动

> [!warning] 批注｜补全 CASE 语法
> 原文在 `AS result` 前缺少 `END`。下方仅补齐这个关键字并调整排版，区间、分母和历史行数为零时的判断均未改动。原始写法见文末附件。

```sql
SELECT
    '需x天波动值位于[y,z]区间内' AS rule_name
    , CASE WHEN last_line_num = 0 THEN 0 ELSE (cur_line_num - last_line_num) / last_line_num END AS result
    , TRUE AS is_blocked
FROM (
    SELECT
        COUNT(CASE WHEN ds = '${bdp.system.bizdate}' THEN 1 END) AS cur_line_num
        , COUNT(CASE WHEN ds = '${lastXdate}' THEN 1 END) AS last_line_num
    FROM X
    WHERE ds IN ('${bdp.system.bizdate}', '${lastXdate}')
) AS t
WHERE (
    last_line_num = 0
    OR (cur_line_num - last_line_num) / last_line_num < y
    OR (cur_line_num - last_line_num) / last_line_num > z
)
```

1.这里列举的是最全的情况，具体根据实际情况来（<span style="color:rgb(255,0,0)"><strong>一定注意整个结果是写违例的情况</strong></span>），比如：

① 对last_line=0的处理，酌情判断是需要视为违例还是不违例，结果值是给0还是给null

（这一点阿里云和数栈都没有做到，但实际过程中要考虑的）

② lastXdate的X是有具体值的，这一点和规则里的“x天”是呼应的，比如说：

规则“近7天波动”，那么脚本里写`${last7date}`，并且在参数配置里写`${yyyyMMdd-7}`

如此一来，就会拿bizdate分区和bizdate-7天的分区相比，是符合规则定义的。处处都是7，一致也好记

③ 根据区间的反面写where，所以上述模板里并不是`>=y and <=z`，而是`<y or >z`

④ 开闭不限，甚至一边是-∞/+∞可以少些一个判断条件

⑤ 由于是写违例，所以要先想清楚，写完了还要注意检查 and 和 or 的优先级问题

##### 字段唯一与组合唯一

```sql
SELECT
    'xxx,yyy,zzz需组合唯一' AS rule_name
    , COUNT(1) - COUNT(DISTINCT xxx, yyy, zzz) AS result
    , TRUE AS is_blocked
FROM X
WHERE ds = '${bdp.system.bizdate}'
HAVING COUNT(1) - COUNT(DISTINCT xxx, yyy, zzz) > 0
```

> [!note] 批注｜重复量还可能包含空值
> `COUNT(1)` 统计所有行，而这里的多列 `COUNT(DISTINCT …)` 不统计任一参与列为 NULL 的组合。即使非空组合都唯一，只要有空键，差值也可能大于零。新版模板按键分组后只统计重复组，两种写法对空键的处理不同。

<span style="color:rgb(255,0,0)"><strong>这里面最容易错的就是</strong></span>：规则需要写正确情况，但实际sql要写违例情况。而当写出违例情况的时候，检查where里面的and和or的优先级逻辑

#### 写法优化

当规则数变多时，可以利用with等语法提前准备复用的“物料”，复用在最终的规则表达力。以此节约资源和运行时长，这一点对超大表效果非常好，比如：

| case | 优化后样例 |
| --- | --- |
| 需要多个字段分别唯一 | [[#优化示例 1 需要多个字段分别唯一\|示例 1]] |
| 波动和字段唯一都要配 | [[#优化示例 2 波动和字段唯一都要配\|示例 2]] |

##### 优化示例 1 需要多个字段分别唯一

```sql
WITH tmp1 AS (
    SELECT
        COUNT(1) AS line_num
        , COUNT(DISTINCT xxx) AS xxx_line_num
        , COUNT(DISTINCT yyy) AS yyy_line_num
        , COUNT(DISTINCT zzz) AS zzz_line_num
    FROM X
    WHERE ds = '${bdp.system.bizdate}'
)
SELECT
    'xxx需唯一' AS rule_name
    , line_num - xxx_line_num AS result
    , TRUE AS is_blocked
FROM tmp1
WHERE line_num - xxx_line_num > 0

UNION ALL

SELECT
    'yyy需唯一' AS rule_name
    , line_num - yyy_line_num AS result
    , TRUE AS is_blocked
FROM tmp1
WHERE line_num - yyy_line_num > 0

UNION ALL

SELECT
    'zzz需唯一' AS rule_name
    , line_num - zzz_line_num AS result
    , TRUE AS is_blocked
FROM tmp1
WHERE line_num - zzz_line_num > 0
```

##### 优化示例 2 波动和字段唯一都要配

以kdw_ods.ods_renderpic_renderpic_s_d为例

```sql
SET spark.sql.crossJoin.enabled = TRUE;

WITH tmp_cur AS (
    SELECT
        COUNT(1) AS line_num
        , COUNT(DISTINCT pic_id) AS pic_id_num
    FROM kdw_ods.ods_renderpic_renderpic_s_d
    WHERE ds = '${bdp.system.bizdate}'
)
, tmp_last AS (
    SELECT
        COUNT(1) AS line_num
    FROM kdw_ods.ods_renderpic_renderpic_s_d
    --参数要配
    WHERE ds = '${last1date}'
)
SELECT
    'pic_id需唯一' AS rule_name
    , line_num - pic_id_num AS result
    , TRUE AS is_blocked
FROM tmp_cur
--切记写正确情况的反面
WHERE line_num - pic_id_num > 0

UNION ALL

SELECT
    '需表不为空' AS rule_name
    , line_num AS result
    , TRUE AS is_blocked
FROM tmp_cur
--切记写正确情况的反面
WHERE line_num = 0

UNION ALL

SELECT
    '需表1天波动值位于(0,0.02]区间内' AS rule_name
    , result
    , TRUE AS is_blocked
FROM (
    SELECT
        CASE WHEN tmp_last.line_num = 0 THEN 0 ELSE (tmp_cur.line_num - tmp_last.line_num) / tmp_last.line_num END AS result
    FROM tmp_cur
    JOIN tmp_last
) AS t
--切记写正确情况的反面 (这里相当于说如果tmp_last.line_num为0也要报错)
WHERE result <= 0
OR result > 0.02
```

> [!note] 批注｜看清左边界
> 这里要求波动位于 `(0, 0.02]`。昨天和今天都是 100 行时，波动为 0，仍会产生违例行；今天是 102 行时，波动为 0.02，不违例。

这里是另外一种波动的写法，都可以，以其中时间短的为最优方案

注意开头允许crossJoin

实际应用时，with语法是要写在insert overwrite前面的

### step3：追加强规则判错语句

在灌表语句后，追加一段话

```sql
DROP TABLE IF EXISTS tmp_dqc_0_ods_saasaccount_organization_administrator_s_d_${bdp.system.bizdate};

CREATE TABLE IF NOT EXISTS tmp_dqc_0_ods_saasaccount_organization_administrator_s_d_${bdp.system.bizdate} AS
SELECT
    THROW_EXCEPTION_UDF(rule_name) AS str1
FROM 库.dqc_0_X
WHERE ds = '${bdp.system.bizdate}'
AND is_blocked = TRUE;

DROP TABLE IF EXISTS tmp_dqc_0_ods_saasaccount_organization_administrator_s_d_${bdp.system.bizdate};
```

库名表名改改，其余的照抄

这句话的原理是，throw_exception_udf是一个必然会抛异常的udf，所以如果dqc_0_x存在强规则违例的行，那么必然会运行此udf，因而报错，而这个udf的参数，就是报错里面会显示的信息

> [!note] 批注｜先判断是否真的有强规则行
> 假设今天的结果表有一条 `result = 3, is_blocked = FALSE`，判错查询会把它过滤掉。如果另一条记录是 `result = 0, is_blocked = TRUE`，它反而会触发异常。原因是这里仅筛选分区与 `is_blocked`，并没有检查 `result`。

ide界面里测试时，报错会显示为：

```text
<error> org.apache.spark.sql.AnalysisException: No handler for UDF/UDAF/UDTF 'com.qunhe.hive.udf.generic.ThrowExceptionUdf': org.apache.hadoop.hive.ql.exec.UDFArgumentException: org.apache.hadoop.hive.ql.metadata.HiveException: XXXXXXX; line 1 pos 7
org.apache.spark.sql.AnalysisException: No handler for UDF/UDAF/UDTF 'com.qunhe.hive.udf.generic.ThrowExceptionUdf': org.apache.hadoop.hive.ql.exec.UDFArgumentException: org.apache.hadoop.hive.ql.metadata.HiveException: XXXXXXX; line 1 pos 7

XXXXXXX为某个强规则的rule_name
```

如果看到显示的是此报错（<span style="color:rgb(255,0,0)"><strong>而不是其它报错</strong></span>），那么说明这句sql确实在正常工作

易知即使有多个强规则违例，这里也只会显示一个 （当然可以酌情改，比如改成concat_ws(',',collect_set(rule_name))，但是没必要，因为后续看情况是走功能的，这里作用就只是令节点挂掉而已）

如果报udf找不到，找数仓加

**Q：为什么不直接写 throw_exception_udf(‘强规则报警’) 而写 throw_exception_udf(rule_name) ？**

A：如果参数是常量，那么sparksql会在where前先运行此UDF，则必然报错；如果参数是变量，那么会优先运行where，如果where不出来行，那么也就不运行这个udf了

> [!note] 批注｜运行环境限制
> 原文描述的是当时平台中该 UDF 的测试表现，不能据此认定 Spark SQL 保证先执行 `WHERE`。迁移或升级后，要用“没有强规则违例”和“确有强规则违例”两组数据分别验证，且核对日志中的规则名。

**Q：为什么搞这么复杂，不能直接运行一句select 吗？**

A：如果直接运行select，sparksql是会正常运行成功的

**Q：为什么要加`${bdp.system.bizdate}`？**

A：考虑批量补数据，如果不带这个，那么所有任务都在增删同一个名为tmp_dqc_0_XXX_的表任务，就大概率会报找不到tmp_dqc_0_XXX而任务失败

### 小时级任务的dqc

如果是小时级节点，比如extra_h或者纯小时的，那么上述从灌表到强规则判错的写法上分区的选取值也要适配（都需要偏移一天，到todaydate的基准线），不要忘了参数配置

目前不存在小时级任务去改bizdate的，都是改todaydate的，所以这里规范定死是dqc结果灌todaydate分区

### step4：测试、调优和检查

1.尽量不要因为追加了dqc而改变环境参数。因为一般来说dqc所需资源是不会超过原表生产过程的

2.测试的时候一定要测试违例的情况确实能产生行/强规则能报错，以此可以避免逻辑写反了、漏写insert overwrite、复制粘贴忘了改细节（比如库表名），等情况

3.之前说的一些易错点，也检查一遍，比如：and和or的运算逻辑、udf需正确报错而不是报其他错

4.运行时间需要控制好，先考虑通过改写法调优，而不是加大资源。比如超大表的dqc。又或者是核心依赖路径上的节点，它们是务必追求运行速度的

5.调一下其它的参数，包括：

①重试次数和间隔时长

不要太夸张（两方面说：1. 由于强规则报错则节点报错会触发重试，所以重试次数不能搞太多；2.下云的时候，一些节点设成了重试10次，每次间隔10分钟，看到了就调小一点）

②起调时间

说的不是含dqc的节点的起调时间，而是它的下游，如果对时间要求很高，可能起调时间可以调前一点

比如 [用户域核心概念（用户 → 虚体 → 商家账号 → 组织）依赖链路的优化](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=80747012235) 里的关键链路，个个都是含dqc的，dqc放到节点里之后，相邻上下游间隔会缩小7分钟，因此起调时间可以提前，以保证链路完成时间在00:30前

6.一般来说只用在ide里面测完就好了，如果要提交节点后试跑的话，那么强规则违例的特征和ide里的时候不一样，具体见第三节“三、实际应用”

## 三、实际应用

在没有任何功能配合的情况下，纯手工下，只能引发的现象为：

### case1.当出现强规则违例时，节点会运行失败

节点运行失败时，需要确认是强规则引起还是其它原因

强规则引起的特征为：

| 特征 | 排查方法与原始记录 |
| --- | --- |
| 特征一 | [[#数栈节点日志]] |
| 特征二 | [[#Spark 阶段和 stdout 日志]] |

#### 数栈节点日志

看数栈节点的日志

```text
{"driverLog": [], "appLog": [{"id":"application_1686016325648_1941179","value":"User class threw exception: com.dtstack.engine.spark.common.exceptions.EnginePluginsSparkException: Execute failed, failed SQL is: create table if not exists tmp_dqc_0_ods_saasaccount_organization_administrator_s_d as select throw_exception_udf(rule_name) as str1 from kdw_ods.dqc_0_ods_saasaccount_organization_administrator_s_d where ds='20230825' and is_blocked=true\n\tat com.dtstack.engine.spark.sql.runner.SparkSQLProxyRunner.lambda$runJob$1(SparkSQLProxyRunner.java:67)\n\tat
```

日志里明确指出了是含有throw_exception_udf这一语句的错误

#### Spark 阶段和 stdout 日志

看spark任务运行过程

报错的stage显示reason为UnknownReason

点进stdout日志，看到caused by为带规则名的org.apache.hadoop.hive.ql.metadata.HiveException

附图

![Spark Stage 的失败任务显示 UnknownReason](附件/16-建dqc规范/image2023-8-26_21-37-32.png)

![stdout 中带有规则名的 HiveException](附件/16-建dqc规范/image2023-8-26_21-41-26.png)

一般看到数栈节点日志就够了，毕竟那句话一般情况下不会出问题

<span style="color:rgb(255,0,0)">所以，当遇到节点报错时，需要区分清楚是强规则报错还是其它原因，一定不要应对错误</span>

## 原始文件

[查看原始代码与日志（未调整 SQL 排版）](附件/16-建dqc规范/原始代码与日志.txt)
