---
title: "核豆充值、消耗数据建设 dev design"
platform: confluence
page_id: "81191672700"
page_version: 24
tags:
  - 数仓
  - 核豆
  - Kooshot
  - DevDesign
---

# 核豆充值、消耗数据建设 DevDesign

> [!note] 批注｜充值总量和可用余额为什么不同
> 假设商家原来没有核豆，今天成功充值 100 个，消耗 30 个，剩下的余额中又冻结了 10 个。若充值未到期、没有其他流水，那么累计充值量是 100，累计消耗量是 30，余额是 70，可用量是 60。原文的「未到期累计核豆总量」按充值记录的到期日筛选，在这个例子里仍是 100，不能当作可用余额。

[[#1. 需求分析]] · [[#2. 主题域划分与总线矩阵]] · [[#3. 统计指标汇总]] · [[#4. 模型设计]] · [[#5. 重保任务稳定性盘点]] · [[#6. 风险相关]] · [[#7. 预计耗时]]

[[#4.2 ODS层设计]] · [[#4.3 DWD层设计]] · [[#4.4 DIM层设计]] · [[#4.6 DWS层设计]]

参考 研发部 [1.6.2-1-1 【模板】后端 Dev Design文档](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=80275334839) 格式编写。

| User Story |
| --- |
| [7.核豆消耗汇总类需求文档](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=81183695101) |

## 1. 需求分析

这部分除了提供需求背景外，最重要的是定义问题，需要写明白：

- 本次需求的背景、价值简述（对系统业务做详细的了解，收集 分析师、业务、运营同学 对数据的需求）
- 本次工作所对应的技术实现范围，做什么，不做什么。
- 如果有名词解释，请加上描述。

**需求背景及价值：**

4月已推出核豆（原K钻），可以实现实时渲染按量计费后付费消耗模式，目前已在电商侧推广，需要从数据层构建一套充值核豆 → 核豆可用总量 → 消耗核豆 → 核豆剩余量的数据分析链路，已供业务对商家侧核豆的充值和消耗做监控管理，对商家做出及时的运营干预策略；

整体了来看，重点是做3个流程的数据：

1、核豆充值：包括充值明细和汇总相关的指标（具体在指标侧说明）

2、核豆消耗：包括消耗明细和汇总（具体在指标侧说明）

3、核豆余额：商家对应的核豆余额、冻结余额、及可用余额

**20250421迭代需求：产品需要区分2D棚拍和3D棚拍**

**处理内容：**

1、新建Kooshot 权益消费记录表 dwd_itm_kooshot_equity_expend_flow_relation_s_d

2、核豆消耗流水表：dwd_itm_account_balance_flow_pay_detail_s_d、每日商家核豆消耗总量：dws_itm_daily_balance_consume_summary_by_user_sku_i_d 增加kooshot_render_type（3d棚拍 or 2d棚拍）

> [!note]- 批注｜这次迭代改了哪些表
> 2025 年 4 月 21 日的变更把 2D、3D 棚拍分开。先在 Kooshot 权益消费记录中判断类型，再把类型带到核豆消耗明细和每日消耗汇总。要追查一笔消耗归在哪类，先从消耗表的 `sub_pay_id` 找权益表的 `platform_serial_no`。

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

| 酷家乐 | 商品域 | 一级主题域 | 二级主题域 | 业务过程 | 商家 | 子账号 | 用户 | 时间 | 订单 | 商品 | 充值类型 | 状态 | 是否新增 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 酷家乐 | 商品域 | 核豆 |  | 核豆充值<br>`kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d`<br>`serial_type = 1`<br>`kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d` | √ |  |  | √ | √ |  | √ | √ | 新增 |
| 酷家乐 | 商品域 | 核豆 |  | 核豆消耗<br>`kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d`<br>`serial_type = 2`<br>`kdw_ods.ods_saasaccountbalance_account_balance_flow_pay_detail_s_d` | √ | √ | √ | √ | √ | √ |  | √ | 新增 |
| 酷家乐 | 商品域 | 核豆 |  | 核豆退款<br>`kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d`<br>`serial_type IN (5, 6)` | √ |  |  | √ | √ | √ |  | √ | 新增（预留、暂时未有该业务） |
| 酷家乐 | 商品域 | 核豆 |  | 核豆转移<br>`kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d`<br>`serial_type IN (3, 4)` | √ |  |  | √ | √ | √ |  | √ | 新增 （预留、暂时未有该业务） |
| 酷家乐 | 商品域 | 核豆 |  | 核豆余额变化<br>`kdw_ods.ods_saasaccountbalance_org_account_balance_s_d` | √ |  |  | √ |  |  |  | √ | 新增 |

> [!note]- 批注｜先区分流水类型，再看状态
> `serial_type` 说明发生了什么：1 是充值，2 是消耗，3、4 是迁移入和迁移出，5、6 是两类退款。原文把转移和退款列为预留业务。充值表和消耗表各自的 `status` 才用来判定流水是否有效。

## 3. 统计指标汇总

根据需求分析中的交付范围，确定交付的指标内容。包括原子指标与派生指标的结算口径。

原子指标 = 业务过程计算度量 + 业务修饰词，例 ：支付（业务修饰词）金额（业务过程计算度量）

派生指标 = 时间周期 + 统计粒度 + 业务限定 + 聚合方式 + 原子指标 ，例 ：近一天（时间周期）不同支付渠道（统计粒度）使用优惠券（业务限定 ）累计（聚合方式）支付金额（原子指标）

| 原需求 | 派生指标定义 | 时间周期 | 业务限定 | 原子指标 | 原子指标所属业务过程 | 聚合方式 | 统计粒度 | 计算复杂度说明 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 历史至今累计核豆总量 | 历史至今未到期 累计核豆总量 h2p_balance_cnt | 历史至今 | 核豆未到期 | 核豆总量 | 充值、消耗 | 求和 | 商家 |  |
| 当前核豆可用量 | 当前可用 核豆总量<br>current_balance_cnt | 当前最新 | 核豆可用（余额-冻结余额） | 核豆总量 | 充值、消耗 | 余额-冻结余额 | 商家 |  |
| 历史至今累计核豆充值量 | 历史至今 累计核豆 充值 总量<br>h2p_balance_recharge_cnt | 历史至今 | 充值成功（<br>status 限制 1<br>） | 核豆充值量 | 核豆充值 | 求和 | 商家 |  |
| 历史至今累计核豆消耗量 | 历史至今 累计核豆 消耗 总量<br>h2p_balance_consume_cnt | 历史至今 | 有效消耗（<br>status 限制 1<br>） | 核豆消耗量 | 核豆消耗 | 求和 | 商家 |  |
|  | 每日 核豆充值量<br>balance_recharge_cnt | 每日 | 充值成功 | 核豆充值量 | 核豆充值 | 求和 | 商家+充值版本 | 需要关联订单获取充值版本 |
|  | 每日 核豆消耗量<br>balance_consume_cnt | 每日 | 有效消耗 | 核豆消耗量 | 核豆消耗 | 求和 | 用户+商品 |  |

> [!note]- 批注｜日报的两种统计粒度
> 充值按商家和充值类型汇总，消耗按用户和商品汇总。假设同一商家有两种充值类型、三条用户商品汇总行，直接按商家拼接会得到六行。要对比商家当日的充值与消耗，可先分别汇总到商家和日期，再按这两个键关联。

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

![核豆充值消耗ER图](附件/核豆充值、消耗数据建设/核豆充值消耗ER图.png)

[打开可编辑图：核豆充值消耗ER图（draw.io，第 4 版）](附件/核豆充值、消耗数据建设/核豆充值消耗ER图.drawio)

#### 4.2.3 数据表汇总

| 表名 | 中文描述 | 是否新增 | 数据更新频率（i/s/a/z） | 刷新周期 | 生命周期（天） | 上游表 | 资产等级 | dqc质量保证 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `ods_saasaccountbalance_account_balance_flow_detail_s_d` | 核豆链路过程总流水表 | 新增 | s | d | 3650 | `stage_saasaccountbalance_account_balance_flow_detail_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_saasaccountbalance_account_balance_flow_income_detail_s_d` | 核豆充值流水表 | 新增 | s | d | 3650 | `stage_saasaccountbalance_account_balance_flow_income_detail_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_saasaccountbalance_account_balance_flow_pay_detail_s_d` | 核豆消耗流水表 | 新增 | s | d | 3650 | `stage_saasaccountbalance_account_balance_flow_pay_detail_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_saasaccountbalance_org_account_balance_s_d` | 商家核豆余额信息表 | 新增 | s | d | 3650 | `stage_saasaccountbalance_org_account_balance_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_saasaccountbalance_account_balance_pay_order_s_d` | 核豆支付订单信息表 | 新增 | s | d | 3650 | `stage_saasaccountbalance_account_balance_pay_order_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_saasproduct_product_for_sku_s_d` | 商品表 | 否 | s | d | 3650 | `stage_saasproduct_product_for_sku_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_saasproduct_product_price_detail_s_d` | 商品价格明细表 | 否 | s | d | 3650 | `stage_saasproduct_product_price_detail_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_kooshot_equity_expend_flow_relation_s_d` | Kooshot 权益消费记录表 | 新增 | s | d | 3650 | `stage_kooshot_equity_expend_flow_relation_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_kooshot_equity_expend_record_s_d` | Kooshot 权益支出记录表 | 否 | s | d | 3650 | `stage_kooshot_equity_expend_record_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_kooshot_render_task_s_d` | Kooshot 渲染任务表 | 否 | s | d | 3650 | `stage_kooshot_render_task_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_kooshot_image_enhancement_task_s_d` | Kooshot 图像增强任务表 | 否 | s | d | 3650 | `stage_kooshot_image_enhancement_task_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |
| `ods_kooshot_design_works_s_d` | Kooshot方案作品 | fou | s | d | 3650 | `stage_kooshot_design_works_s_d` | A2 | 1、id主键唯一<br>2、表不为空 |

> [!warning]- 原文疑点｜ODS 新增标记
> `ods_kooshot_design_works_s_d` 的「是否新增」原文填的是 `fou`，未据此改成「否」。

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

`dwd_itm_account_balance_flow_detail_s_d` 核豆链路过程总流水表：

![核豆链路过程总流水表](附件/核豆充值、消耗数据建设/核豆链路过程总流水表.png)

[打开可编辑图：核豆链路过程总流水表（draw.io，第 1 版）](附件/核豆充值、消耗数据建设/核豆链路过程总流水表.drawio)

`dwd_itm_account_balance_flow_income_detail_s_d` 核豆充值流水表：

![核豆充值流水表](附件/核豆充值、消耗数据建设/核豆充值流水表.png)

[打开可编辑图：核豆充值流水表（draw.io，第 1 版）](附件/核豆充值、消耗数据建设/核豆充值流水表.drawio)

`dwd_itm_account_balance_flow_pay_detail_s_d` 核豆消耗流水表：

![核豆消耗流水表](附件/核豆充值、消耗数据建设/核豆消耗流水表.png)

[打开可编辑图：核豆消耗流水表（draw.io，第 2 版）](附件/核豆充值、消耗数据建设/核豆消耗流水表.drawio)

`dwd_itm_org_account_balance_change_s_d` 商家核豆余额变化信息表：

![商家核豆余额变化信息表](附件/核豆充值、消耗数据建设/商家核豆余额变化信息表.png)

[打开可编辑图：商家核豆余额变化信息表（draw.io，第 1 版）](附件/核豆充值、消耗数据建设/商家核豆余额变化信息表.drawio)

`dwd_itm_kooshot_equity_expend_flow_relation_s_d`

![Kooshot 权益消费记录表](附件/核豆充值、消耗数据建设/Kooshot%20权益消费记录表.png)

[打开可编辑图：Kooshot 权益消费记录表（draw.io，第 4 版）](附件/核豆充值、消耗数据建设/Kooshot%20权益消费记录表.drawio)

> [!example]+ 原文｜表关联关系说明
> - 目标字段 `platform_serial_no`, `expend_record_id`, `created`, `lastmodified`来自于表 `ods_kooshot_equity_expend_flow_relation_s_d` (`A`)。
> - 字段 `biz_type` 来自表 `ods_kooshot_equity_expend_record_s_d` (`B`)，通过 `expend_record_id = id` 关联。
> - 构造字段 `kooshot_sku_type` 关联了三个表：
>     - `render_type` 来自 `c` (`ods_kooshot_render_task_s_d`)，
>     - `biz_type` 来自 `b`，
>     - `works_type` 来自 `e` (`ods_kooshot_design_works_s_d`)，间接通过 `d` (`ods_kooshot_image_enhancement_task_s_d`) 连接

#### 4.3.3 数据表汇总

| 表名 | 中文描述 | 是否新增 | 所属业务板块 | 所属数据域 | 一级主题域 | 二级主题域（选填） | 所属业务过程 | 数据更新频率（i/s/a/z） | 刷新周期 | 生命周期（天） | 上游表 | 调度策略 | 资产等级 | dqc质量保证 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  |  | 新增 / 修改 |  |  |  |  |  |  |  |  |  | 起调时间：<br>资源组：<br>运行参数：<br>环境参数：默认，非默认用以下表格格式填写<br>见表下方的环境参数示例 | A1 / A2 / A3 | 主键唯一性约束；<br>空值率检查；<br>数据分布检查； |
| `dwd_itm_account_balance_flow_detail_s_d` | 核豆链路过程总流水表 | 新增 | kjl | 商品 | 核豆 |  | 核豆充值、消耗、退款 | s | d | 3650 | `ods_saasaccountbalance_account_balance_flow_detail_s_d` | 默认 | A2 | 1、serial_id 唯一<br>2、表不为空 |
| `dwd_itm_account_balance_flow_income_detail_s_d` | 核豆充值流水表 | 新增 | kjl | 商品 | 核豆 |  | 核豆充值 | s | d | 3650 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d`<br>`kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d`<br>`kdw_dw.dwd_trd_saas_order_s_d`<br>`kdw_dw.dwb_usr_businessaccount_s_d` | 默认 | A2 | 1、serial_id 唯一<br>2、表不为空 |
| `dwd_itm_account_balance_flow_pay_detail_s_d` | 核豆消耗流水表 | 新增 | kjl | 商品 | 核豆 |  | 核豆充值 | s | d | 3650 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_pay_detail_s_d`<br>`kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d`<br>`kdw_ods.ods_saasaccountbalance_account_balance_pay_order_s_d`<br>`kdw_dw.dwb_usr_businessaccount_s_d`<br>`kdw_dw.dwd_itm_bd_sku_s_d`<br>`kdw_dw.dwd_itm_kooshot_equity_expend_flow_relation_s_d` | 默认 | A2 | 1、serial_id 唯一<br>2、表不为空 |
| `dwd_itm_org_account_balance_change_s_d` | 商家核豆余额变化信息表 | 新增 | kjl | 商品 | 核豆 |  | 核豆余额变化 | s | d | 3650 | `kdw_ods.ods_saasaccountbalance_org_account_balance_s_d` | 默认 | A2 | 1、表不为空<br>2、逻辑验证：余额-冻结余额=可用余额 |
| `dwd_itm_kooshot_equity_expend_flow_relation_s_d` | Kooshot 权益消费记录表 | 新增 | kjl | 商品 | 核豆 |  | Kooshot 权益消费记录表 | s | d | 3650 | `kdw_ods.ods_kooshot_equity_expend_flow_relation_s_d`<br>`kdw_ods.ods_kooshot_equity_expend_record_s_d`<br>`kdw_ods.ods_kooshot_render_task_s_d`<br>`kdw_ods.ods_kooshot_image_enhancement_task_s_d`<br>`kdw_ods.ods_kooshot_design_works_s_d` | 默认 | A2 | 1、platform_serial_no 唯一<br>2、表不为空 |

> [!example]- 原表内嵌的环境参数示例
> | 参数 | 值 |
> | --- | --- |
> | `driver.cores` | `1` |
> | `driver.memory` | `4g` |
> | `spark.executor.instances` | `10` |
> | `executor.cores` | `5` |
> | `executor.memory` | `10g` |
> | `spark.sql.shuffle.partitions` | `200` |

> [!warning]- 原文疑点｜消耗流水的业务过程
> 汇总表把核豆消耗流水表的「所属业务过程」写成了「核豆充值」，而总线矩阵列的是核豆消耗。两处均保留，登记业务过程前需确认。

#### 4.3.4 数据表设计

##### 1）dwd_itm_account_balance_flow_detail_s_d

dwd_itm_account_balance_flow_detail_s_d（核豆链路过程总流水表）

| 字段名 | 字段类型 | 中文名 | 关联维表（选填） | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `serial_id` | bigint | 主键id |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d` |  |  |
| `order_id` | string | 订单号 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d` |  |  |
| `source_serial_id` | string | 原流水号（针对流水类型3,4,5,6,），可能需要这个字段 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d` |  |  |
| `serial_type` | bigint | 流水类型1：充值 2：消费 3：迁移入 4：迁移出 5：充值退款 6：商品退款 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d` |  | 转移、退款还没有这个业务，目前只有只有充值和消耗 |
| `org_id` | bigint | 商家id |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d` |  |  |
| `balance` | double | 金额：(单位：核豆) |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d` |  |  |
| `left_total_balance` | double | 剩余金额：(单位：核豆) |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d` |  |  |
| `created` | timestamp | 创建时间 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d` |  |  |
| `lastmodified` | timestamp | 最后修改时间 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d` |  |  |
| `balance_type_id` | bigint | 代币类型id |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d` |  |  |
| `operator_id` | bigint | 操作人id |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d` |  |  |
| `ds` | string |  |  |  |  |  |  |

##### 2）dwd_itm_account_balance_flow_income_detail_s_d

dwd_itm_account_balance_flow_income_detail_s_d（核豆充值流水表）

| 字段名 | 字段类型 | 中文名 | 关联维表（选填） | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `serial_id` | string | 流水号 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d` |  |  |
| `order_id` | string | 订单号 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d` |  |  |
| `instance_no` | string | 实例编号 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d` |  |  |
| `due_time` | timestamp | 到期时间 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d` |  |  |
| `org_id` | bigint | 商家id |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d` |  |  |
| `balance` | double | 金额：(单位：核豆) |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d` |  |  |
| `left_balance` | double | 剩余金额：(单位：核豆) |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d` |  |  |
| `status` | bigint | 状态 1：有效 2：失效 3：到期 4：转移 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d` |  |  |
| `created` | timestamp | 创建时间 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d` |  |  |
| `lastmodified` | timestamp | 最后修改时间 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d` |  |  |
| `pay_way` | bigint | 支付渠道 PAYWAY_WX(1, "微信"), PAYWAY_ALI(2, "支付宝"), PAYWAY_CMBC(4, "民生银行"), PAYWAY_ALLIN_PAY(8, "通联支付"), PAYWAY_STRIPE_PAY(16, "stripe支付"), PAYWAY_PAYPAY(32, "paypal支付"), PAYWAY_OFFLINE(64, "线下支付"), PAYWAY_APPLEPAY(128, "apple 内购"), |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d` |  |  |
| `balance_type_id` | bigint | 代币类型id |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_income_detail_s_d` |  |  |
| `user_id` | bigint | 操作人id |  | 加工 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d` | `operator_id AS user_id` | 当前只有商家可以充值，系统当前统一置为0 |
| `account_id` | bigint | 子账号id | `kdw_dw.dwb_usr_businessaccount_s_d` | 加工 | `kdw_dw.dwb_usr_businessaccount_s_d`<br>flow.operator_id = acco.join_user_id |  | 当前只有商家可以充值，预留该字段，当前为空 |
| `recharge_type` |  | 核豆充值类型：版本内、增购 |  | 加工 | `FROM kdw_dw.dwd_trd_saas_order_s_d` | [[#充值类型与订单类型]] | give :赠送<br>renew,upgrade,new channel_purchase：版本内<br>add_purchase ：增购 |
| `ds` | string |  |  |  |  |  |  |

###### 充值类型与订单类型

```sql
, CASE
    WHEN order_type IN ('renew', 'upgrade', 'new', 'channel_purchase') THEN '版本内'
    WHEN order_type = 'give' THEN '赠送'
    WHEN order_type = 'add_purchase' THEN '增购'
    ELSE NULL
END AS recharge_type
```

> [!note]- 批注｜订单中的充值类型
> `recharge_type` 的中文描述只列出版本内和增购，原文的 `CASE` 还会将 `give` 归为赠送，其他未匹配类型返回空值。字段类型一栏原文为空。

##### 3）dwd_itm_account_balance_flow_pay_detail_s_d

dwd_itm_account_balance_flow_pay_detail_s_d（核豆消耗流水表）

| 字段名 | 字段类型 | 中文名 | 关联维表（选填） | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `serial_id` | string | 流水号 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_pay_detail_s_d` |  |  |
| `order_id` | string | 订单号 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_pay_detail_s_d` |  |  |
| `pay_id` | string | 支付单号 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_pay_detail_s_d` |  |  |
| `org_id` | bigint | 商家id |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_pay_detail_s_d` |  |  |
| `balance` | double | 金额：(单位：核豆) |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_pay_detail_s_d` |  |  |
| `status` | bigint | 状态：1：有效；2：失效 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_pay_detail_s_d` |  |  |
| `created` | timestamp | 创建时间 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_pay_detail_s_d` |  |  |
| `lastmodified` | timestamp | 最后修改时间 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_pay_detail_s_d` |  |  |
| `balance_type_id` | bigint | 代币类型id |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_pay_detail_s_d` |  |  |
| `sub_pay_id` | string | 子支付单 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_pay_detail_s_d` |  |  |
| `sku_code` | string | 商品skucode |  | 加工 | `kdw_ods.ods_saasaccountbalance_account_balance_pay_order_s_d` | `GET_JSON_OBJECT(extension, '$.skuCode') AS sku_code` |  |
| `sku_name` | string | 商品名称 | `kdw_dw.dwd_itm_bd_sku_s_d` | 直接取 |  |  |  |
| `user_id` | bigint | 操作人id |  | 直接取 | `kdw_ods.ods_saasaccountbalance_account_balance_flow_detail_s_d` | `operator_id AS user_id` |  |
| `account_id` | bigint | 子账号id | `kdw_dw.dwb_usr_businessaccount_s_d` | 直接取 | `kdw_dw.dwb_usr_businessaccount_s_d`<br>flow.operator_id = acco.join_user_id |  |  |
| `kooshot_render_type` | string | 3d棚拍 or 2d棚拍 | `dwd_itm_kooshot_equity_expend_flow_relation_s_d` | 直接取 |  |  |  |
| `ds` | string |  |  |  |  |  |  |

##### 4）dwd_itm_org_account_balance_change_s_d

dwd_itm_org_account_balance_change_s_d（商家核豆余额变化信息表）

| 字段名 | 字段类型 | 中文名 | 关联维表（选填） | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `id` | bigint | 主键id |  | 直接取 | `kdw_ods.ods_saasaccountbalance_org_account_balance_s_d` |  |  |
| `org_id` | bigint | 商家id |  | 直接取 | `kdw_ods.ods_saasaccountbalance_org_account_balance_s_d` |  |  |
| `balance_type_id` | bigint | 代币类型id |  | 直接取 | `kdw_ods.ods_saasaccountbalance_org_account_balance_s_d` |  |  |
| `status` | bigint | 状态（保留） |  | 直接取 | `kdw_ods.ods_saasaccountbalance_org_account_balance_s_d` |  |  |
| `balance` | double | 余额：核豆 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_org_account_balance_s_d` |  |  |
| `frozen_balance` | double | 冻结余额：核豆 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_org_account_balance_s_d` |  |  |
| `created` | timestamp | 创建时间 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_org_account_balance_s_d` |  |  |
| `lastmodified` | timestamp | 最后修改时间 |  | 直接取 | `kdw_ods.ods_saasaccountbalance_org_account_balance_s_d` |  |  |
| `ds` | string |  |  |  |  |  |  |

> [!warning]- 原文疑点｜余额明细和汇总怎么对齐
> 数据流图画出了 `available_balance`，质量规则要求「余额 − 冻结余额 = 可用余额」，但本节字段表没有单列 `available_balance`。下游汇总直接使用该字段，实施前需要核对实际表结构。

##### 5）dwd_itm_kooshot_equity_expend_flow_relation_s_d

| 字段名 | 字段类型 | 中文名 | 关联维表（选填） | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `platform_serial_no` | string | 权益平台流水号:对应的是核豆消耗的流水号sub_pay_id |  | 直接取 | `kdw_ods.ods_kooshot_equity_expend_flow_relation_s_d` |  |  |
| `expend_record_id` | bigint | ks维度权益消耗记录id |  | 直接取 | `kdw_ods.ods_kooshot_equity_expend_flow_relation_s_d` |  |  |
| `biz_type` | int | 0-渲染权益,1-AI超分辨率，2-下载图片，3-商品，4-AI权益 |  | 直接取 | `kdw_ods.ods_kooshot_equity_expend_record_s_d` |  |  |
| `kooshot_render_type` | string | 3d棚拍 or 2d棚拍 |  |  |  | [[#棚拍类型的判断顺序]] | 区分2d和3D商品 |
| `created` | timestamp | 创建时间 |  | 直接取 | `kdw_ods.ods_kooshot_equity_expend_flow_relation_s_d` |  |  |
| `lastmodified` | timestamp | 修改时间 |  | 直接取 | `kdw_ods.ods_kooshot_equity_expend_flow_relation_s_d` |  |  |
| `ds` | string |  |  |  |  |  |  |

###### 棚拍类型的判断顺序

```sql
, CASE
    WHEN c.render_type = 3 THEN '2D棚拍'
    WHEN b.biz_type = 0 THEN '3D棚拍'
    WHEN e.works_type = 4 THEN '2D棚拍'
    WHEN b.biz_type = 4 THEN '3D棚拍'
    ELSE b.biz_type
END AS kooshot_sku_type
```

> [!warning] 原文疑点｜同一棚拍类型有两种字段名
> 字段表写 `kooshot_render_type`，图、折叠说明及伪代码别名却写 `kooshot_sku_type`。判断顺序也会影响结果：例如同时满足 `c.render_type = 3` 和 `b.biz_type = 0` 时，第一条规则先命中，结果是 2D 棚拍。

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
| `kdw_dw.dwd_trd_saas_order_s_d` | 订单信息表 | 原有 |  |  |  |  |  |  | A1 |  |
| `kdw_dw.dwb_usr_businessaccount_s_d` | 商家信息表 | 原有 |  |  |  |  |  |  | A1 |  |
| `kdw_dw.dwd_itm_bd_sku_s_d` | skBD系统sku商品信息表 | 原有 |  |  |  |  |  |  | A2 | 需要补dqc<br>1、sku_id 主键唯一<br>2、表不为空 |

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

### 4.6 DWS层设计

#### 4.6.1 功能描述

dws通常对dwd/dwb层的数据再进行一次高度聚合，与dwb相比聚合的粒度已经大幅度减少，面向业务主题分析。

和dwb一样，虽然在聚合粒度层面大幅度减少，同样需要考虑【统一指标汇总】章节中的哪些指标属于派生指标，派生逻辑如何固化。

特别注意：通用的用户标签通常在dws层处理。

#### 4.6.2 数据流图

参考dwd层的数据流图，需描述清楚dws表的数据来源及该表与维度表之间的关联关系。

`dws_itm_h2p_balance_recharge_consume_summary_by_org_s_d` 历史至今核豆充值消耗数据：

![历史至今核豆充值消耗数据](附件/核豆充值、消耗数据建设/历史至今核豆充值消耗数据.png)

[打开可编辑图：历史至今核豆充值消耗数据（draw.io，第 1 版）](附件/核豆充值、消耗数据建设/历史至今核豆充值消耗数据.drawio)

`dws_itm_daily_balance_recharge_summary_by_org_rechargetype_i_d` 每日商家核豆充值总量：

![每日商家核豆充值总量](附件/核豆充值、消耗数据建设/每日商家核豆充值总量.png)

[打开可编辑图：每日商家核豆充值总量（draw.io，第 1 版）](附件/核豆充值、消耗数据建设/每日商家核豆充值总量.drawio)

`dws_itm_daily_balance_consume_summary_by_user_sku_i_d` 每日商家核豆消耗总量 ：

![每日商家核豆消耗总量](附件/核豆充值、消耗数据建设/每日商家核豆消耗总量.png)

[打开可编辑图：每日商家核豆消耗总量（draw.io，第 1 版）](附件/核豆充值、消耗数据建设/每日商家核豆消耗总量.drawio)

#### 4.6.3 数据表汇总

| 表名 | 中文描述 | 是否新增 | 所属业务板块 | 所属数据域 | 一级分析主题 | 二级分析主题（选填） | 数据更新频率（i/s） | 刷新周期 | 生命周期（天） | 上游表 | 调度策略 | 资产等级 | dqc质量保证 | 数据回刷周期（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  |  | 新增 / 修改 |  |  |  |  |  |  |  |  | 起调时间：<br>资源组：<br>运行参数：<br>环境参数：默认，非默认用以下表格格式填写<br>见表下方的环境参数示例 | A1 / A2 / A3 | 汇总数据的正确性（比如Coohom用户的下单次数不能超过浏览次数，否则逻辑上就是错的）；<br>汇总数据的趋势符合逻辑； |  |
| `dws_itm_h2p_balance_recharge_consume_summary_by_org_s_d` | 历史至今核豆充值消耗数据 | 新增 | kjl | 商品 | 核豆充值与消耗分析 |  | s | d | 3650 | `kdw_dw.dwb_usr_org_s_d`<br>`kdw_dw.dwd_itm_account_balance_flow_income_detail_s_d`<br>`kdw_dw.dwd_itm_account_balance_flow_pay_detail_s_d`<br>`kdw_dw.dwd_itm_org_account_balance_change_s_d` | 默认 | A2 | 1、org_id需唯一<br>2、逻辑验证：累计核豆充值量>=累计核豆消耗量 |  |
| `dws_itm_daily_balance_recharge_summary_by_org_rechargetype_i_d` | 每日商家核豆充值总量 | 新增 | kjl | 商品 | 核豆充值与消耗分析 |  | i | d | 3650 | `kdw_dw.dwd_itm_account_balance_flow_income_detail_s_d` | 默认 | A2 | 1、表不为空 | 20250401开始？ |
| `dws_itm_daily_balance_consume_summary_by_user_sku_i_d` | 每日商家核豆消耗总量 | 新增 | kjl | 商品 | 核豆充值与消耗分析 |  | i | d | 3650 | `kdw_dw.kdw_dw.dwd_itm_account_balance_flow_pay_detail_s_d` | 默认 | A2 | 1、表不为空 | 20250401开始？ |

> [!example]- 原表内嵌的环境参数示例
> | 参数 | 值 |
> | --- | --- |
> | `driver.cores` | `1` |
> | `driver.memory` | `4g` |
> | `spark.executor.instances` | `10` |
> | `executor.cores` | `5` |
> | `executor.memory` | `10g` |
> | `spark.sql.shuffle.partitions` | `200` |

> [!warning]- 原文疑点｜回刷起点和库名前缀
> 两张日表的回刷周期都写为「20250401开始？」，这是待确认的日期。消耗日表上游出现了 `kdw_dw.kdw_dw.`，数据流图里只出现一层 `kdw_dw.`。原文两种写法均保留。

#### 4.6.4 数据表设计

##### 1）dws_itm_h2p_balance_recharge_consume_summary_by_org_s_d

dws_itm_h2p_balance_recharge_consume_summary_by_org_s_d（历史至今核豆充值消耗数据）

| 字段名 | 字段类型 | 中文名 | 关联维表（选填） | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `org_id` | bigint | 商家id |  | 直接取 | `kdw_dw.dwb_usr_org_s_d` |  |  |
| `h2p_balance_cnt` | double | 历史至今累计核豆总量 |  | 加工 | `kdw_dw.dwd_itm_account_balance_flow_income_detail_s_d` | `SUM(CASE WHEN DATE_FORMAT(due_time, 'yyyyMMdd') >= '${bdp.system.bizdate}' THEN balance ELSE NULL END) AS h2p_balance_cnt` | 历史至今未到期的核豆充值总量 |
| `current_balance_cnt` | double | 当前核豆可用量 |  | 加工 | `kdw_dw.dwd_itm_org_account_balance_change_s_d` | `SUM(available_balance) AS current_available_balance_cnt` | 当前核豆的余量-冻结余额量 |
| `h2p_balance_recharge_cnt` | double | 历史至今累计核豆充值量 |  | 加工 | `kdw_dw.dwd_itm_account_balance_flow_income_detail_s_d` | `SUM(CASE WHEN status = 1 THEN balance ELSE NULL END) AS h2p_balance_recharge_cnt` | 历史至今核豆充值成功总量 |
| `h2p_balance_consume_cnt` | double | 历史至今累计核豆消耗量 |  | 加工 | `kdw_dw.dwd_itm_account_balance_flow_pay_detail_s_d` | `SUM(CASE WHEN status = 1 THEN balance ELSE NULL END) AS h2p_balance_consume_cnt` | 历史至今核豆有效消耗总量 |
| `ds` | string |  |  |  |  |  |  |

> [!warning] 原文疑点｜同一商家有多条充值、消耗时
> 商家历史汇总要求 `org_id` 唯一。核对时应先分别统计每个商家的充值、消耗和余额，再对照输出。当前可用量在字段表中叫 `current_balance_cnt`，而图和伪代码中叫 `current_available_balance_cnt`。未到期总量的表达式仅比较到期日，没有写充值状态过滤。

##### 2）dws_itm_daily_balance_recharge_summary_by_org_rechargetype_i_d

dws_itm_daily_balance_recharge_summary_by_org_rechargetype_i_d（每日商家核豆充值总量）

| 字段名 | 字段类型 | 中文名 | 关联维表（选填） | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `org_id` | bigint | 商家id |  | 直接取 | [[#每日充值流水筛选条件]] |  |  |
| `recharge_type` | string | 充值类型 |  | 直接取 | [[#每日充值流水筛选条件]] |  |  |
| `balance_recharge_cnt` | double | 充值核豆量 |  | 加工 | [[#每日充值流水筛选条件]] | `SUM(balance) AS balance_recharge_cnt` | 对统计日的核豆充值量求和 |
| `ds` | string |  |  |  |  |  |  |

###### 每日充值流水筛选条件

`kdw_dw.dwd_itm_account_balance_flow_income_detail_s_d`

```sql
WHERE ds = '${bdp.system.bizdate}'
AND DATE_FORMAT(created, 'yyyyMMdd') = '${bdp.system.bizdate}'
AND status = 1
```

##### 3）dws_itm_daily_balance_consume_summary_by_user_sku_i_d

dws_itm_daily_balance_consume_summary_by_user_sku_i_d（每日商家核豆消耗总量）

| 字段名 | 字段类型 | 中文名 | 关联维表（选填） | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `org_id` | bigint | 商家id |  | 直接取 | [[#每日消耗流水筛选条件]] |  |  |
| `account_id` | bigint | 账号id |  | 直接取 | [[#每日消耗流水筛选条件]] |  |  |
| `user_id` | bigint | 用户id |  | 直接取 | [[#每日消耗流水筛选条件]] |  |  |
| `sku_code` | string | 商品skucode |  | 直接取 | [[#每日消耗流水筛选条件]] |  |  |
| `sku_name` | string | 商品名称 |  | 直接取 | [[#每日消耗流水筛选条件]] |  |  |
| `balance_consume_cnt` | double | 消耗核豆量 |  | 加工 | [[#每日消耗流水筛选条件]] | `SUM(balance) AS balance_consume_cnt` | 对统计日的核豆消耗量求和 |
| `kooshot_render_type` | string | 3d棚拍 or 2d棚拍 |  | 直接取 | [[#每日消耗流水筛选条件]] |  |  |
| `ds` | string |  |  |  |  |  |  |

###### 每日消耗流水筛选条件

`kdw_dw.kdw_dw.dwd_itm_account_balance_flow_pay_detail_s_d`

```sql
WHERE ds = '${bdp.system.bizdate}'
AND DATE_FORMAT(created, 'yyyyMMdd') = '${bdp.system.bizdate}'
AND status = 1
```

> [!note]- 批注｜按棚拍类型拆分日报
> 字段表比图中多了 `kooshot_render_type`。若同一用户同一商品既有 2D 又有 3D 消耗，需要确认汇总时是否也按类型分组。原文给出了取数条件和求和表达式，没有给出完整的分组语句。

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

1、后续业务希望核豆的充值，消耗及余额相关的监控做到实时监控，可能有两套方案做改造，不管哪一方处理，数仓都需要二次开发（ods->dws），当前核豆业务还在迭代中，建议观察一段时间在评估开发的必要性

| 应对方案： | 方案内容 | 优缺点 |
| --- | --- | --- |
| 方案一：数仓侧改造 | - ods层需要全面改为增量同步的方式，对应的dwd层需要做简化处理，因为订单、账号、商品相关的数据都是T+1同步，维度上面需要有取舍，最终数据只能监控到商家层对应充值、消耗、余额查询<br>- 数据量后期如果增大，同步数据的间隔需要调大 | 1、需要牺牲部分数据维度<br>2、只需要数仓一方评估排期 |
| 方案二：后端开发侧改造 | - 在开发侧做对应的改造，涉及订单、账号、商品相关的内容，统一都增加到对应的充值、消耗、余额查询模块<br>- 数仓做同步增量改造 | 1、可以保留业务需要的数据维度<br>2、开发和数仓都需要评估排期 |

> [!note]- 批注｜实时监控的两个方案
> 前一种方案先看商家级余额变动，但无法同时得到所有 T+1 维度。后一种把订单、账号和商品信息补到后端接口里，数仓再做增量同步。这里讨论的是后续改造，不能当成已经上线的实时能力。

## 7. 预计耗时

| 任务 | 责任人 | 预估时间 |
| --- | --- | --- |
| 需求评审 | 未知用户 (muci) | 2025-04-09 |
| dev design 设计 | 威海 | 2025-04-15 |
| 模型开发及测试 | 威海 | 2025-04-18 |
| 模型上线 | 威海 | 2025-04-18 |
