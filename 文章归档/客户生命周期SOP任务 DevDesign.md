---
title: "客户生命周期SOP任务 dev design"
platform: confluence
page_id: "81266817480"
page_version: 11
tags:
  - 数仓
  - 客户生命周期
  - SOP
  - DevDesign
---

# 客户生命周期SOP任务 DevDesign

> [!note] 批注｜一条表单记录如何变成客户任务
> 第一张 DWD 表先保留表单的 `rowkey`，把生命周期阶段、完成情况和服务角色从编码转换成可读的值。第二张表再按虚体找商家，按 SOP 找产品和客户分层，按服务角色找负责人。两张表都要求 `rowkey` 唯一，补充信息后，同一行任务不应变成多行。

[[#1. 需求分析]] · [[#2. 主题域划分与总线矩阵]] · [[#3. 统计指标汇总]] · [[#4. 模型设计]] · [[#5. 重保任务稳定性盘点]] · [[#6. 风险相关]] · [[#7. 预计耗时]]

[[#4.2 ODS层设计]] · [[#4.3 DWD层设计]] · [[#4.4 DIM层设计]]

参考 研发部 [1.6.2-1-1 【模板】后端 Dev Design文档](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=80275334839) 格式编写。

| User Story |
| --- |
| [客户生命周期SOP任务需求](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=81264050533) |

## 1. 需求分析

这部分除了提供需求背景外，最重要的是定义问题，需要写明白：

- 本次需求的背景、价值简述（对系统业务做详细的了解，收集 分析师、业务、运营同学 对数据的需求）
- 本次工作所对应的技术实现范围，做什么，不做什么。
- 如果有名词解释，请加上描述。

**需求背景及价值：**

公司在推行客户生命周期管理，全国销售中心将作为试点，实施客户生命周期SOP任务线上化管理，任务的完成情况将作为日常管理手段并且考核，需要搭建数仓侧对应模型表，提供分析师侧使用

**需求拆解：**

1、同步当前sop 设计到的ods层的数据：[客户全生命周期SOP任务 dev design](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=81224373925)（已完成）

2、解析sop表单引擎，当前模块名称为空的情况，墨渊需要落到表单

3、依据sop表单为主，构建一个客户生命周期SOP任务的业务过程模型，包括sop创建、sop完成情况的跟踪，另外需要包括产品及客户分层等信息

> [!note]- 批注｜任务配置和执行记录的区别
> 任务配置描述应该做什么；表单记录描述具体任务完成得怎样。原文把 ODS 同步标为已完成，模块名称为空仍需业务侧写入表单。配置表存在模块名，不等于每条执行记录都已带上模块名。

## 2. 主题域划分与总线矩阵

这部分需要明确本次上线内容面向数据域与主题域的内容范围，将数据综合、归类与分析。

明确业务过程所属的主题域，及业务过程与维度的关系。

数据域只能从 [数据域最终责任人划定](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=81167399709) 中选取确定。

**划分主题域：**

- 一级主题域是对数据域的初步划分，二级主题域则更具体，如果无法抽象可以留空
- 主题域内的数据应具有较高的相关性，便于后续数据整合和分析

**梳理业务过程：**

- 详细梳理本次需求对应的每个业务板块的业务过程，如订单创建、支付等
- 全面覆盖所有的业务过程，不遗漏重要的业务过程

| 酷家乐 | 商品域 | 一级主题域 | 二级主题域 | 业务过程 | 商家 | 创建/修改人 | 服务对象 | 时间 | sop任务 | 任务模块 | 任务名称 | 商家生命周期阶段 | 任务完成情况 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  | 服务域 | 客户sop流程追踪 | - | sop任务创建 | √ | √ | √ | √ | √ | √ | √ | √ |  |
|  | 服务域 | 客户sop流程追踪 | - | sop完成情况的跟踪 | √ | √ | √ | √ | √ | √ | √ | √ | √ |

> [!warning]- 原文疑点｜矩阵的域名
> 原文第二列表头是「商品域」，两条业务过程的内容和 DWD 汇总表都写「服务域」。此处按原表呈现。

## 3. 统计指标汇总

根据需求分析中的交付范围，确定交付的指标内容。包括原子指标与派生指标的结算口径。

原子指标 = 业务过程计算度量 + 业务修饰词，例 ：支付（业务修饰词）金额（业务过程计算度量）

派生指标 = 时间周期 + 统计粒度 + 业务限定 + 聚合方式 + 原子指标 ，例 ：近一天（时间周期）不同支付渠道（统计粒度）使用优惠券（业务限定 ）累计（聚合方式）支付金额（原子指标）

| 原需求 | 派生指标定义 | 时间周期 | 业务限定 | 原子指标 | 原子指标所属业务过程 | 聚合方式 | 统计粒度 | 计算复杂度说明 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |

> [!note]- 批注｜完成情况不等于完成率
> 这张指标表只有表头和空行。任务是否必做、删除标记和完成情况都是明细属性，原文未给出完成率的分子、分母或时间窗口。

## 4. 模型设计

模型分层与设计原则如下表所示，以下每一章节内容填写必须遵循表格中的定义原则。

| 固定层级 | 数据特征 | 核心目标 | 输入 | 输出 |
| --- | --- | --- | --- | --- |
| Stage | 原始未处理数据 | 数据暂存与隔离 | 源系统 | ODS层 |
| ODS | 原始数据轻量处理 | 数据备份与管理 | Stage层 | DWD层 |
| DWD | 细粒度规范化数（面向主题域） | 维度建模，数据质量与标准化 | ODS层 | DWB / DWS层 |
| DWB | 轻度汇总宽表（维度尽可能多保留，暂定面向主题域） | 轻度关联主题域数据（可对接看板） | DWD层 | DWS / DM层 / 下游看板 |
| DWS | 轻度聚合指标（面向分析主题） | 分析主题高频需求支持（可对接看板） | DWD/DWB层 | DM层 / 下游看板 |
| DM | 高度聚合业务指标（面向业务交付，跨分析主题） | 直接对接业务线，辅助业务决策（可对接看板） | DWS层 | 应用层 / 下游看板 |

### ~~4.1 Stage层设计~~

#### ~~4.1.1 功能描述~~

~~Stage层仅做数据采集，对原始未处理数据做数据暂存与隔离。~~

~~说清楚如何与源系统隔离，尤其是非cdb数据库（mongo、hbase、三方系统）的同步逻辑。~~

#### ~~4.1.2 数据同步流程~~

### 4.2 ODS层设计

#### 4.2.1 功能描述

ODS层保留源业务系统的原始数据，说清楚本次涉及哪些Stage表需要全保留。

#### 4.2.2 ER图

ODS层的实体会与源系统的核心业务对象保持一一映射的关系，通俗来讲就是将源业务系统的原始结构保存。

在ODS层的ER图中需要明确业务 实体、属性、关联关系。

数据库：kubossstroperation

**任务管理**

`new_sop_task`：SOP任务管理

`new_sop_task_complete_object_rule`：SOP任务完成规则-对象处理，当任务完成条件是字段填写完成时关联

`new_sop_task_module`：SOP任务模块

**SOP管理**

`new_sop`：客户SOP

**SOP和任务关联**

`new_sop_task_relation`：客户SOP和任务关联关系

`new_sop_virtual_relation`：虚体和sop关联关系，用于虚体展示哪些sop处理

![客户生命周期 SOP 配置表 ER 图](附件/客户生命周期SOP任务/d2895aa1169f5.png)

> [!note]- 批注｜读图时注意同名字段
> 一条 `new_sop` 可以对应多个模块，也可通过 `new_sop_virtual_relation` 关联多个虚体。`new_sop_task_relation` 用 `sop_id`、`task_module_id`、`task_id` 把 SOP、模块和任务串起来；任务的字段填写规则用 `task_id` 关联。
>
> 图中 `new_sop.user_purchase_type` 表示首购或非首购，`new_sop_task_relation.user_purchase_type` 却标注为生命周期阶段（实施期、成长期、成熟期、续约期）。下游的购买状态取自前一张表，不宜按同名字段直接替换。

#### 4.2.3 数据表汇总

| 表名 | 中文描述 | 是否新增 | 数据更新频率（i/s/a/z） | 刷新周期 | 生命周期（天） | 上游表 | 资产等级 | dqc质量保证 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `ods_kubossstroperation_new_sop_task_s_d` | SOP任务管理 | 新增 | s | d | 3650 | `stage_kubossstroperation_new_sop_task_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_kubossstroperation_new_sop_task_complete_rule_s_d` | SOP任务完成规则 | 新增 | s | d | 3650 | `stage_kubossstroperation_new_sop_task_complete_rule_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_kubossstroperation_new_sop_task_module_s_d` | SOP任务模块 | 新增 | s | d | 3650 | `stage_kubossstroperation_new_sop_task_module_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_kubossstroperation_new_sop_s_d` | 客户SOP | 新增 | s | d | 3650 | `stage_kubossstroperation_new_sop_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_kubossstroperation_new_sop_task_relation_s_d` | 客户SOP和任务关联关系 | 新增 | s | d | 3650 | `stage_kubossstroperation_new_sop_task_relation_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_kubossstroperation_new_sop_virtual_relation_s_d` | 虚体和sop关联关系，用于虚体展示哪些sop处理 | 否 | s | d | 3650 | `stage_kubossstroperation_new_sop_virtual_relation_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |

#### ~~4.2.4 数据表设计~~

~~ODS层可以添加一些额外的字段，比如导入时间、系统来源等。~~

~~现在业务系统通常都反三范式设计，ODS存储时保留所有字段（冗余字段、重复字段、反三范式字段等），反三范式的字段会在dwd的维度建模中统一处理。~~

##### ~~1）表名ods_xxx（与下列表格第一行保持一致，目录索引使用）~~

~~英文表名（中文描述）~~ · ~~Stage来源表：（需填充）~~

| ~~字段名~~ | ~~字段类型~~ | ~~中文描述~~ | ~~是否额外新增字段~~ |
| --- | --- | --- | --- |
|  |  |  | ~~是 / 否~~ |

### 4.3 DWD层设计

#### 4.3.1 功能描述

dwd层的数据通常直接从ods层的表加工而来，对原始数据做清洗转换，生成明细数据。

通常做的数据处理包括：去重、缺失值异常值处理、命名口径统一等。

特别注意：dwd层是维度建模的开始，dwd存储事实表，ods层冗余的维度信息会移至dim维度表。

#### 4.3.2 数据流图

原则上来说，在ods层往上全部不在是严格意义上的ER图，一是因为采用星型建模后所有的维度全部拍平去除关联关系，二是设计到表的加工关联分层转换。

dwd以上的表后续统一用ER图结合数据流程图去描述。（[draw.io](http://draw.io) 画这个数据流图成本高，推荐大家使用 smartdraw 这个在线绘图工具， [https://www.smartdraw.com/](https://www.smartdraw.com/)）

dwd层表会映射成单个主题域的单个业务过程（事实fact表），要求在图中必须标注采用维度建模后事实表关联的维度表。

#### 1）dwd_serv_freetable_account_sop_s_d 客户sop任务表单明细数据：

![客户SOP任务表单明细数据流图](附件/客户生命周期SOP任务/客户SOP任务表单明细数据流图.png)

#### 2）dwd_serv_org_sop_s_d 客户生命周期SOP任务明细：

![客户生命周期SOP任务明细数据流图](附件/客户生命周期SOP任务/客户生命周期SOP任务明细数据流图.png)

#### 4.3.3 数据表汇总

| 表名 | 中文描述 | 是否新增 | 所属业务板块 | 所属数据域 | 一级主题域 | 二级主题域（选填） | 所属业务过程 | 数据更新频率（i/s/a/z） | 刷新周期 | 生命周期（天） | 上游表 | 调度策略 | 资产等级 | dqc质量保证 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  |  | 新增 / 修改 |  |  |  |  |  |  |  |  |  | 起调时间：<br>资源组：<br>运行参数：<br>环境参数：默认，非默认用以下表格格式填写<br>见表下方的环境参数示例 | A1 / A2 / A3 | 主键唯一性约束；<br>空值率检查；<br>数据分布检查； |
| `dwd_serv_freetable_account_sop_s_d` | 客户sop任务表单明细数据 | 新增 | kjl | 服务域 | 客户sop流程追踪 |  |  | s | d | 1850 | `free_table.account_sop_es`<br>`kdw_dw.dim_lead_kuboss_template_field_attribute_enum_s_d` | 默认 | A2 | 1、rowkey需唯一 |
| `dwd_serv_org_sop_s_d` | 客户生命周期SOP任务明细 | 新增 | kjl | 服务域 | 客户sop流程追踪 |  |  | s | d | 1850 | `kdw_dw.dwd_serv_freetable_account_sop_s_d`<br>`kdw_dw.dwb_usr_org_basic_analysis_s_d`<br>`kdw_ods.ods_kubossstroperation_new_sop_s_d`<br>`kdw_dw.dwd_usr_crm_virtual_line_owner_s_d` | 默认 | A2 | 1、rowkey需唯一 |

> [!example]- 原表内嵌的环境参数示例
> | 参数 | 值 |
> | --- | --- |
> | `driver.cores` | `1` |
> | `driver.memory` | `4g` |
> | `spark.executor.instances` | `10` |
> | `executor.cores` | `5` |
> | `executor.memory` | `10g` |
> | `spark.sql.shuffle.partitions` | `200` |

> [!note]- 批注｜怎样发现关联放大
> 核对两张表同一天的 `rowkey`。若一条表单记录关联到两个商家，左关联后就可能产生两行；若商家不存在，左关联仍会保留记录，但 `org_id` 可能为空。前一种情况查重复，后一种查未匹配，两项不能互相替代。

#### 4.3.4 数据表设计

##### 1）dwd_serv_freetable_account_sop_s_d

dwd_serv_freetable_account_sop_s_d（客户sop任务表单明细数据）

| 字段名 | 字段类型 | 中文名 | 关联维表（选填） | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `rowkey` | string | 行主键 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `delete` | bigint | 删除标记,0-未删除；1-删除 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `createdby` | string | 创建人花名 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `createdtime` | timestamp | 创建日期 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `lastmodifiedby` | string | 最后修改人花名 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `lastmodifiedtime` | timestamp | 最后修改日期 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `form_apinames` | string | 表单引擎api名称列表 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `form_object_id` | string | 表单引擎对象id |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `is_necessary` | bigint | 是否必做：1-必做；2-按需做 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `lifecycle_stage` | string | 生命周期阶段 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `lifecycle_stage_chs` | string | 生命周期阶段-中文 | `dim_lead_kuboss_template_field_attribute_enum_s_d` | 加工 | `dim_lead_kuboss_template_field_attribute_enum_s_d` | [[#生命周期阶段的枚举值]] |  |
| `lifecycle_stage_end_date` | timestamp | 生命周期阶段结束时间 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `lifecycle_stage_start_date` | timestamp | 生命周期阶段开始日期 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `service_roles` | string | 服务角色 |  | 加工 | `free_table.account_sop_es`<br>`kdw_dw.dim_lead_kuboss_template_field_attribute_enum_s_d` | [[#服务角色多选值的拆分与聚合]] | 对于多选字段，需要展开处理，获取对应的服务角色后，然后在合并，并保持顺序不变 |
| `service_role_ids` | string | 服务角色id |  | 加工 | `free_table.account_sop_es`<br>`kdw_dw.dim_lead_kuboss_template_field_attribute_enum_s_d` | [[#服务角色多选值的拆分与聚合]] |  |
| `sop_id` | bigint | sop id |  | 直接取 | `free_table.account_sop_es` |  |  |
| `task_completion` | string | 任务完成情况 | `dim_lead_kuboss_template_field_attribute_enum_s_d` | 加工 | `dim_lead_kuboss_template_field_attribute_enum_s_d` | [[#任务完成情况的枚举值]] |  |
| `task_completion_chs` | string | 任务完成情况-中文 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `task_detail` | string | 任务详情 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `task_end_time` | timestamp | 任务结束时间 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `task_id` | bigint | 任务id |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `task_module_name` | string | 任务模块名称 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `task_name` | string | 任务名称 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `task_remark` | string | 任务备注 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `task_start_time` | timestamp | 任务开始时间 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `virtual_line` | string | 虚体id |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `order_no` | string | 订单号 |  | 直接取 | `free_table.account_sop_es`<br>时间类型字段需要转为timestamp |  |  |
| `ds` | string | 日期分区 |  |  |  |  |  |

###### 生命周期阶段的枚举值

```sql
-- 生命周期阶段(4601)中文解析
SELECT
    field_attribute_value_key
    , field_attribute_value_label
FROM kdw_dw.dim_lead_kuboss_template_field_attribute_enum_s_d
WHERE ds = '${bdp.system.bizdate}'
AND field_id = 4601
```

###### 服务角色多选值的拆分与聚合

```sql
-- 1、针对多选字段做拆分处理
-- 4609 服务角色 multipleSelect field_service_role_ids
-- 拆分多选字段并记录位置索引
CREATE TEMPORARY VIEW enume_open_${bdp.system.bizdate} AS
SELECT
    a.rowkey
    , 4609 AS field_id
    -- 增加位置索引
    , t1.pos AS value_index
    -- 拆分后的单值
    , t1.value AS field_service_role_ids
FROM (
    SELECT
        rowkey
        -- 提取方括号内的内容（移除首尾的["和"]）
        , REGEXP_EXTRACT(field_service_role_ids, '^\\["(.*)\\"\\]$', 1) AS cleaned_values
    FROM free_table.account_sop_es
    WHERE ds = '${bdp.system.bizdate}'
    AND field_service_role_ids IS NOT NULL
) AS a
LATERAL VIEW POSEXPLODE(SPLIT(a.cleaned_values, '","')) t1 AS pos, value;

CACHE TABLE enume_open_${bdp.system.bizdate};

-- 2. 关联枚举表并按索引排序聚合
CREATE TEMPORARY VIEW collect_set_${bdp.system.bizdate} AS
SELECT
    rowkey
    , field_id
    , COLLECT_LIST(COALESCE(field_attribute_value_label, field_service_role_ids)) AS value_label
    , COLLECT_LIST(field_service_role_ids) AS value_key
FROM (
    -- 子查询：关联枚举表并确保数据按正确顺序排序
    SELECT
        t1.rowkey
        , t1.field_id
        , t1.value_index
        , t1.field_service_role_ids
        , enum.field_attribute_value_label
    FROM enume_open_${bdp.system.bizdate} AS t1
    LEFT JOIN (
        SELECT
            field_id
            , field_attribute_value_key
            , field_attribute_value_label
        FROM kdw_dw.dim_lead_kuboss_template_field_attribute_enum_s_d
        WHERE ds = '${bdp.system.bizdate}'
        AND field_id = 4609
    ) AS enum
    ON t1.field_id = enum.field_id
    AND t1.field_service_role_ids = enum.field_attribute_value_key
    -- 关键：确保数据按分组字段分区，并按原始索引顺序排序
    DISTRIBUTE BY t1.rowkey, t1.field_id
    SORT BY t1.rowkey, t1.field_id, t1.value_index
) AS sorted_data
GROUP BY
    rowkey
    , field_id;

CACHE TABLE collect_set_${bdp.system.bizdate};
```

> [!note] 批注｜为什么要保留多选顺序
> 假设一条任务按先后选了角色 B、A。拆分后的索引分别为 0、1。用 4609 的枚举映射时，找不到名称就保留原编码。下游取第 0 项作为首个角色，顺序错了就可能找错负责人。
>
> 视图虽叫 `collect_set_…`，实际用的是 `COLLECT_LIST`。片段在聚合前按索引排序，但不能仅凭前置排序保证聚合后数组仍有序。核对时应比较原始第 0 项和聚合后的第 0 项，并验证编码与名称逐项对应。

###### 任务完成情况的枚举值

```sql
-- 任务完成情况(4596)中文解析
SELECT
    field_attribute_value_key
    , field_attribute_value_label
FROM kdw_dw.dim_lead_kuboss_template_field_attribute_enum_s_d
WHERE ds = '${bdp.system.bizdate}'
AND field_id = 4596
```

> [!warning] 原文疑点｜编码、中文名和集合类型
> 原表把枚举 4596 的解析片段放在 `task_completion` 行，`task_completion_chs` 行却写「直接取」。多选角色的聚合结果 `value_label` 和 `value_key` 是集合，而后续字段按逗号分隔的字符串拆分。原文没有给出中间转换的步骤，不能直接假设两种表示等价。

##### 2）dwd_serv_org_sop_s_d

dwd_serv_org_sop_s_d（客户生命周期SOP任务明细）

| 字段名 | 字段类型 | 中文名 | 关联维表（选填） | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `rowkey` | string | 行主键 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `org_id` | string | 商家id | `kdw_dw.dwb_usr_org_basic_analysis_s_d` | 加工 | `kdw_dw.dwb_usr_org_basic_analysis_s_d` | [[#虚体与商家的关联]] |  |
| `virtual_line` | bigint | 虚体id |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `delete` | bigint | 删除标记,0-未删除；1-删除 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `createdby` | string | 创建人花名 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `createdtime` | timestamp | 创建日期 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `lastmodifiedby` | string | 最后修改人花名 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `lastmodifiedtime` | timestamp | 最后修改日期 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `lifecycle_stage` | string | 生命周期阶段 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `lifecycle_stage_chs` | string | 生命周期阶段-中文 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `lifecycle_stage_end_date` | timestamp | 生命周期阶段结束时间 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `lifecycle_stage_start_date` | timestamp | 生命周期阶段开始日期 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `first_service_user_name` | string | 第一个服务角色对应的人名 |  | 加工 |  | `, SPLIT(service_roles, ',')[0] AS first_service_roles` |  |
| `first_service_roles` | string | 服务角色-如有多个取第一个 |  | 加工 | `kdw_dw.dwd_usr_crm_virtual_line_owner_s_d` | [[#第一个服务角色对应的负责人]] |  |
| `first_service_role_ids` | string | 服务角色id-如有多个取第一个 |  | 加工 |  | `CAST(SPLIT(service_role_ids, ',')[0] AS BIGINT) AS first_service_role_id` |  |
| `sop_id` | bigint | sop id |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `sop_name` | string | SOP名称 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `task_completion` | string | 任务完成情况 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `task_completion_chs` | string | 任务完成情况-中文 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `task_detail` | string | 任务详情 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `task_end_time` | timestamp | 任务结束时间 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `task_id` | bigint | 任务id |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `task_name` | string | 任务名称 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `is_necessary` | bigint | 是否必做：1-必做；2-按需做 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `task_remark` | string | 任务备注 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `task_start_time` | timestamp | 任务开始时间 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `task_module_name` | string | 任务模块名称 |  | 直接取 | `kdw_dw.dwd_serv_freetable_account_sop_s_d` |  |  |
| `product_type` | string | 产品类型 |  | 加工 | `kdw_ods.ods_kubossstroperation_new_sop_s_d` | [[#产品类型与客户分层]] |  |
| `account_layer` | string | 客户分层 |  | 加工 | `kdw_ods.ods_kubossstroperation_new_sop_s_d` | [[#产品类型与客户分层]] |  |
| `product_type_adjust` | string | 产品类型调整 |  | 加工 | `kdw_ods.ods_kubossstroperation_new_sop_s_d` | [[#产品类型与客户分层]] |  |
| `user_purchase_type` | string | 客户购买状态：首购，非首购 |  | 加工 | `kdw_ods.ods_kubossstroperation_new_sop_s_d` | [[#产品类型与客户分层]] |  |
| `ds` | string | 日期分区 |  |  |  |  |  |

###### 虚体与商家的关联

```sql
-- SOP主表关联
LEFT JOIN (
    SELECT
        lifecycle_id
        , org_id
    FROM kdw_dw.dwb_usr_org_basic_analysis_s_d
    WHERE ds = '${bdp.system.bizdate}'
) AS org
ON account.virtual_line = org.lifecycle_id
```

###### 第一个服务角色对应的负责人

```sql
LEFT JOIN (
    -- 获取第一个服务角色对应人的名字
    SELECT
        virtual_line
        , type
        , user_id
        , ldap
        , name
        , ROW_NUMBER() OVER (PARTITION BY virtual_line, type ORDER BY last_modified DESC) AS rank
    FROM kdw_dw.dwd_usr_crm_virtual_line_owner_s_d
    WHERE ds = '${bdp.system.bizdate}'
) AS line
ON account.virtual_line = line.virtual_line
AND line.type = first_service_role_id
AND rank = 1
```

> [!note]- 批注｜同一角色有多条负责人记录时
> 这里先按虚体和角色类型分组，再按 `last_modified` 倒序取排名为 1 的记录。它找的是分区中该角色最近修改的负责人，不一定是任务创建时的负责人。若两行修改时间相同，片段没有给出进一步的排序条件。

###### 产品类型与客户分层

```sql
LEFT JOIN (
    SELECT
        id
        , sop_name
        , product_type
        , account_layer
        , product_type_adjust
        , user_purchase_type
    FROM kdw_ods.ods_kubossstroperation_new_sop_s_d
    WHERE ds = '${bdp.system.bizdate}'
) AS sop
ON account.sop_id = sop.id
```

> [!warning] 原文疑点｜人名、角色名和角色 ID 不要互换
> 原表在 `first_service_user_name` 行写了提取角色名称的表达式，在 `first_service_roles` 行放了查找负责人的关联。`first_service_role_ids` 标成 `string`，但表达式转为 `BIGINT`，别名是单数 `first_service_role_id`。此外 `virtual_line` 在两表分别标为 `string` 和 `bigint`。这些差异按原行保留，落表前需逐项核对。

### 4.4 DIM层设计

#### 4.4.1 功能描述

dim层的数据通常直接从ods层的表加工而来，典型如 用户、商品、时间、地区 等。

需要说清楚本次设计需要引入哪些dim表，需要重点区分哪些是公共维度表。

特别注意：非所有维度表都在dim层，退化维度会直接留在dwd层的事实表中，常见如 订单id、支付id 这些。

#### 4.4.2 数据流图

使用数据流图描述清楚dim层的数据构成，星型建模会剥离维度表之间的关联，因此dim层的表会冗余其它维度的字段。

整个数据流图比较简单，每个dim表都是由上游ods表关联或直接转化而来。

#### 4.4.3 数据表汇总

| 表名 | 中文描述 | 是否新增 | 所属业务板块 | 数据更新频率（s/z） | 刷新周期 | 生命周期（天） | 上游表 | 调度策略 | 资产等级 | dqc质量保证 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |  |  | 起调时间：<br>资源组：<br>运行参数：<br>环境参数：默认，非默认用以下表格格式填写<br>见表下方的环境参数示例 | A1 / A2 / A3 | 主外键一致<br>维度一致性 |
| `kdw_dw.dim_lead_kuboss_template_field_attribute_enum_s_d` | kuboss表单字段枚举值表 | 原有 |  |  |  |  |  |  | A1 |  |
| `kdw_dw.dwb_usr_org_basic_analysis_s_d` | 组织表-分析侧常用字段新梳理 | 原有 |  |  |  |  |  |  | A1 |  |
|  |  |  |  |  |  |  |  |  |  |  |

> [!example]- 原表内嵌的环境参数示例
> | 参数 | 值 |
> | --- | --- |
> | `driver.cores` | `1` |
> | `driver.memory` | `4g` |
> | `spark.executor.instances` | `10` |
> | `executor.cores` | `5` |
> | `executor.memory` | `10g` |
> | `spark.sql.shuffle.partitions` | `200` |

#### ~~4.4.4 数据表设计~~

##### ~~1）表名dim_xxx（与下列表格第一行保持一致，目录索引使用）~~

英文表名（中文描述）

| 字段名 | 字段类型 | 中文名 | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- |
|  |  |  | 直接取数 / 间接计算 |  |  |  |

### ~~4.5 DWB层设计~~

#### 4.5.1 功能描述

dwb层的数据通常对dwd层的明细数据做轻度聚合，目前暂定dwb仍然按主题域去归类，要求聚合的粒度足够细，支持后续任意的聚合与分析。

dwb层设计时需要考虑【统一指标汇总】章节中的哪些指标属于派生指标，派生逻辑如何固化。

特别注意：暂不用考虑dwb层的细粒度直接对接查询看板的性能问题，例如：以订单粒度的聚合可能会产生类似维度爆炸问题，目前查询层StarRocks的物化能力可以解决此类问题。

#### 4.5.2 数据流图

参考dwd层的数据流图，需描述清楚dwb表的数据来源及该表与维度表之间的关联关系。

#### 4.5.3 数据表汇总

| 表名 | 中文描述 | 是否新增 | 所属业务板块 | 所属数据域 | 一级主题域 | 二级主题域（选填） | 数据更新频率（i/s） | 刷新周期 | 生命周期（天） | 上游表 | 调度策略 | 资产等级 | dqc质量保证 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  |  | 新增 / 修改 |  |  |  |  |  |  |  |  | 起调时间：<br>资源组：<br>运行参数：<br>环境参数：默认，非默认用以下表格格式填写<br>见表下方的环境参数示例 | A1 / A2 / A3 | 汇总数据的正确性（比如Coohom用户的下单次数不能超过浏览次数，否则逻辑上就是错的）；<br>汇总数据的趋势符合逻辑； |

> [!example]- 原表内嵌的环境参数示例
> | 参数 | 值 |
> | --- | --- |
> | `driver.cores` | `1` |
> | `driver.memory` | `4g` |
> | `spark.executor.instances` | `10` |
> | `executor.cores` | `5` |
> | `executor.memory` | `10g` |
> | `spark.sql.shuffle.partitions` | `200` |

#### 4.5.4 数据表设计

##### 1）表名dwb_xxx（与下列表格第一行保持一致，目录索引使用）

英文表名（中文描述）

| 字段名 | 字段类型 | 中文名 | 关联维表（选填） | 绑定派生指标（选填） | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  | 直接取数 / 间接计算 |  |  |  |

### ~~4.6 DWS层设计~~

#### 4.6.1 功能描述

dws通常对dwd/dwb层的数据再进行一次高度聚合，与dwb相比聚合的粒度已经大幅度减少，面向业务主题分析。

和dwb一样，虽然在聚合粒度层面大幅度减少，同样需要考虑【统一指标汇总】章节中的哪些指标属于派生指标，派生逻辑如何固化。

特别注意：通用的用户标签通常在dws层处理。

#### 4.6.2 数据流图

参考dwd层的数据流图，需描述清楚dws表的数据来源及该表与维度表之间的关联关系。

#### 4.6.3 数据表汇总

| 表名 | 中文描述 | 是否新增 | 所属业务板块 | 所属数据域 | 一级分析主题 | 二级分析主题（选填） | 数据更新频率（i/s） | 刷新周期 | 生命周期（天） | 上游表 | 调度策略 | 资产等级 | dqc质量保证 | 数据回刷周期（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  |  | 新增 / 修改 |  |  |  |  |  |  |  |  | 起调时间：<br>资源组：<br>运行参数：<br>环境参数：默认，非默认用以下表格格式填写<br>见表下方的环境参数示例 | A1 / A2 / A3 | 汇总数据的正确性（比如Coohom用户的下单次数不能超过浏览次数，否则逻辑上就是错的）；<br>汇总数据的趋势符合逻辑； |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |

> [!example]- 原表内嵌的环境参数示例
> | 参数 | 值 |
> | --- | --- |
> | `driver.cores` | `1` |
> | `driver.memory` | `4g` |
> | `spark.executor.instances` | `10` |
> | `executor.cores` | `5` |
> | `executor.memory` | `10g` |
> | `spark.sql.shuffle.partitions` | `200` |

#### 4.6.4 数据表设计

### ~~4.7 DM层设计~~

#### 4.7.1 功能描述

根据具体的业务需求构建数据集市层dm的数据内容，通常都是跨业务分析主题 合并/聚合 数据，提供定制化的数据视图，大宽表形式交付。

数据可以对接看板，可以对接三方bi工具，也可以通过浑天仪直接对外暴露接口供业务接口调用取数。

特别注意：dm层不存在派生指标的定义。

#### 4.7.2 数据流图

参考dwd层的数据流图，需描述清楚dm表的数据来源及该表与维度表之间的关联关系。

#### 4.7.3 数据表汇总

| 表名 | 中文描述 | 是否新增 | 所属数据集市目录 | 数据更新频率（i/s） | 刷新周期 | 生命周期（天） | 上游表 | 调度策略 | 资产等级 | dqc质量保证 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  |  | 新增 / 修改 |  |  |  |  |  | 起调时间：<br>资源组：<br>运行参数：<br>环境参数：默认，非默认用以下表格格式填写<br>见表下方的环境参数示例 | A1 / A2 / A3 | 特定业务逻辑监控（比如摊销的 x列与y列经过一个复杂的运算规则后必须等于z列，行之间也是类似规则） |
|  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |

> [!example]- 原表内嵌的环境参数示例
> | 参数 | 值 |
> | --- | --- |
> | `driver.cores` | `1` |
> | `driver.memory` | `4g` |
> | `spark.executor.instances` | `10` |
> | `executor.cores` | `5` |
> | `executor.memory` | `10g` |
> | `spark.sql.shuffle.partitions` | `200` |

#### 4.7.4 数据表设计

##### 1）表名dm_xxx（与下列表格第一行保持一致，目录索引使用）

英文表名（中文描述）

| 字段名 | 字段类型 | 中文名 | 关联维表（选填） | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  | 直接取数 / 间接计算 |  |  |  |

## 5. 重保任务稳定性盘点

需重点盘点上述离线任务中哪些任务需要加入基线监控体系，对需要高优先级的重保任务，需要加入高优先级队列，保证夜间资源处理的及时性。

同样，对这部分重保任务定义基线时间，并制定其相关的异常处理应急预案。

暂无

| 重保任务表名 | 基线时间 | 任务资源及队列调度配置 | 应急预案 |
| --- | --- | --- | --- |
|  |  |  |  |

## 6. 风险相关

因业务不完善容易引发统计定义出错的风险，因数据源准确性不高而引发结果不准的风险，因同步过程固有丢失率而引发数据缺失的风险，因同步时间非完美零点而引发的数据缺失的风险，因数栈集群资源不足、计算量巨大、上游基线晚而引发的按时未完成风险

其它的，想到了或者实践中遇到了的，追加在这个模板里

1、sop正式上线后，模型可能需要迭代，dws层的模型也需要做梳理

> [!note]- 批注｜交付范围
> 原文的 Stage、DWB、DWS、DM 标题带删除线，相关模板仍保留。这里的 DWS 梳理属于上线后的迭代风险，不代表原文已经给出汇总模型。

## 7. 预计耗时

| 任务 | 责任人 | 预估时间 |
| --- | --- | --- |
| 需求评审 | 未知用户 (yuanjin) | 2025-07-25 |
| dev design 设计 | 威海 | 2025-07-29 |
| 模型开发及测试 | 威海 | 2025-07-30 |
| 模型上线 | 威海 | 2025-07-30 |
