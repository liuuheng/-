---
title: "Coohom宽表建设"
platform: confluence
page_id: "81280524728"
page_version: 26
tags:
  - Coohom
  - 数据仓库
  - 宽表建设
---

# Coohom宽表建设

> [!note] 批注｜从分析问题找表
> 看目标和时间安排：[[COOHOM AARRR 数仓H2规划-卧东|H2 规划]]。查某张图依赖哪些表：[[国际化PLG看板与表关系梳理|PLG 看板与查询 ID]]。查宽表计划承接哪些指标：[[Coohom宽表来源表及相关指标|来源表与指标]]。
>
> 看用户从哪里来、是否付费：[[Coohom用户维度宽表建设 DevDesign|用户维度]]。看某个模型的使用情况：[[Coohom模型宽表建设 DevDesign|模型宽表]]。看用户怎样搜索和浏览：[[Coohom用户行为宽表（模型库）建设 DevDesign|模型库行为]]。跨目录分析时看[[Coohom用户行为宽表建设（分目录整合） DevDesign|用户行为的分目录整合]]。
>
> 计算账单收入先看[[Coohom Invoice宽表建设 DevDesign|Invoice 宽表]]；需要把订单或账单对应到具体活动时再看[[Coohom营销活动宽表建设 DevDesign|营销活动宽表]]。

## 宽表清单

### 宽表详情

由于来源表及涉及指标过多，下述图表未列全所有来源表及涉及的指标，详情见以下文档：

[[Coohom宽表来源表及相关指标]]

### 待建设清单

| 宽表/维表 | 责任人 | 完成时间 | 备注 | 状态 |
| --- | --- | --- | --- | --- |
| 素材宽表（dwb_coohom_cntnt_1d_brandgood_wide_table_i_d） | 卧东 | 2025-09-03 | 从各种维度支持对模型操作的分析，探查模型使用情况 | <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">已完成</span> |
| 用户维表-用户属性表（dim_coohom_usr_user_extend_s_d） | 卧东 | 2025-09-24 | 补全各种用户属性，作为用户态主要关联维表 | <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">已完成</span> |
| 用户行为宽表（整合纳兹梳理的coohom埋点资产） | 卧东 | 2025-10-22 | 将埋点数据中关联性高的行为整合进用户行为宽表以支持用户多维分析 | <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">已完成</span> |
| 账单营销活动分析宽表（dws_coohom_trd_toc_invoice_promotion_info_s_d） | 漫游 | 2025-09-15 | 计算活动促成账单数，判断不同营销活动的效果 | <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">已完成</span> |
| 账单营收分析宽表（dws_coohom_trd_daily_toc_invoice_s_d ） | 漫游 | 2025-09-30 | 计算每日营收，来源分类，探索优质渠道 | <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">已完成</span> |
| 支付漏斗 | 漫游 | 2025-09-19 | 查看支付链路流失原因，断约挽回效果分析 | <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">已完成</span> |
| 渲染宽表（dwb_coohom_cntnt_1d_render_wide_table_i_d） | 漫游 | 2025-10-24 | 渲染结果表，探究用户渲染明细 | <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">已完成</span> |
| 图册宽表 | 漫游 | 2025-10-31 | 探究图册使用情况，下载，分享量等 |  |
| 用户行为宽表-模型库 | 卧东 |  | 按照事件目录，将模型库相关埋点单独整理一张宽表 | <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">已完成</span> |
| 用户行为宽表-户型 | 卧东 | 2025-11-14 | 按照事件目录，将户型相关埋点单独整理一张宽表 | <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">已完成</span> |
| 用户行为宽表-硬装 | 卧东 | 2025-11-14 | 按照事件目录，将硬装相关埋点单独整理一张宽表 | <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">已完成</span> |
| 用户行为宽表-施工图 | 卧东 | 2025-11-21 | 按照事件目录，将施工图相关埋点单独整理一张宽表 |  |
| 用户行为宽表-定制 | 卧东 | 2025-11-21 | 按照事件目录，将定制相关埋点单独整理一张宽表 | <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">已完成</span> |
| 用户行为宽表-工作台 | 卧东 | 2025-11-28 | 按照事件目录，将工作台相关埋点单独整理一张宽表 |  |
| 用户行为宽表-智能设计 | 卧东 | 2025-11-28 | 按照事件目录，将智能设计相关埋点单独整理一张宽表 |  |

> [!note] 批注｜日期与完成状态分开看
> 清单共 15 项，11 项标为“已完成”，4 项没有填状态。渲染宽表在这里标为“已完成”，下文仍写“规划中”。两处不一致，日期也不能单独证明已经上线。

### 用户维表宽表

用户维表用户将看板涉及到的用户属性整合到一张维度宽表中，减少类似于渠道从访客表取、活跃国家从dws标签表取从而导致看板需要多表关联查询，逻辑冗余严重的情况。

![用户维度宽表数据流图](附件/Coohom宽表建设/用户维度宽表.png)

[打开可编辑的 draw.io 原图](附件/Coohom宽表建设/用户维度宽表.drawio)

### 访客宽表

主要支持Aquisition场景。

访客宽表主要用于按渠道、国家、终端聚合的各种有效访客、新访客、访客注册转化、留存的分析以及对于seo的分析。

![访客宽表数据流图](附件/Coohom宽表建设/访客宽表.png)

[打开可编辑的 draw.io 原图](附件/Coohom宽表建设/访客宽表.drawio)

### 落地页宽表

主要支持Aquisition场景。

落地页宽表主要用于按访客落地页汇总的新客pv、uv、注册转化以及留存的分析。

![落地页宽表数据流图](附件/Coohom宽表建设/落地页宽表.png)

[打开可编辑的 draw.io 原图](附件/Coohom宽表建设/落地页宽表.drawio)

### 用户行为宽表

主要支持Acquisition、Activation、Retention场景。

用户行为宽表尽可能涵盖从访问到工具使用的各个常用埋点场景，支持工具激活、用户活跃、模型操作、方案产出、用户留存、SEM注册、SEM留存、ROI等场景的分析。

![用户行为宽表数据流图](附件/Coohom宽表建设/用户行为宽表.png)

[打开可编辑的 draw.io 原图](附件/Coohom宽表建设/用户行为宽表.drawio)

### 模型宽表

主要支持Acquisition场景。

主要用于分析不同国家、新老用户对于某一模型的使用率，涵盖模型的搜索曝光、点击、拖拽、收藏等模型操作行为。

![模型宽表数据流图](附件/Coohom宽表建设/模型宽表.png)

[打开可编辑的 draw.io 原图](附件/Coohom宽表建设/模型宽表.drawio)

### 用户支付漏斗宽表

主要用于Revenue场景。

用于支付路径的漏斗分析强调行为的时序性，因此用户支付相关埋点单独领出来作为一张宽表，支持从广告弹窗到支付成功再到账单的全路径分析。

![用户支付漏斗宽表数据流图](附件/Coohom宽表建设/用户支付漏斗宽表.png)

[打开可编辑的 draw.io 原图](附件/Coohom宽表建设/用户支付漏斗宽表.drawio)

### 账单宽表

主要用于Revenue场景。

账单宽表与其他宽表不通，数据主要来源于业务系统的业务数据，而非前后端埋点，该表目前已经覆盖了Revenue收入相关的各种分析场景，实现了单表完成看板查询，后续工作主要集中在对看板的一些常用casewhen逻辑沉淀进表。

详见kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d

![账单宽表数据流图](附件/Coohom宽表建设/账单宽表.png)

[打开可编辑的 draw.io 原图](附件/Coohom宽表建设/账单宽表.drawio)

### 渲染宽表

主要用于Activation场景。

规划中

## 高频逻辑

**用户表相关表互相关联补充用户属性**

主表：exabrain.dwb_usr_coohom_user_s_d

取首次访问来源渠道：exabrain.dwb_usr_coohom_qhdi_extended_s_d

取站点locale和语言locale：kdw_dw.dwb_usr_coohom_user_s_d

取当天用户活跃国家：kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d

**工具激活路径转化**

注册：exabrain.dwb_usr_coohom_user_s_d、exabrain.dwb_usr_coohom_qhdi_extended_s_d

进入工具：exabrain.dw_flw_wt_coohomtool_i_d

画户型：exabrain.dw_flw_wt_coohomtool_i_d

模型拖拽：kdw_log.dwd_log_yuntuModelAfterDrag

渲染：exabrain.dw_flw_wt_coohomrendering_i_d

**访客到新签路径转化**

访客：exabrain.dwb_coohom_user_visit_register_i_d

注册：exabrain.dwb_usr_coohom_user_s_d、exabrain.dwb_usr_coohom_qhdi_extended_s_d

进入工具：exabrain.dw_flw_wt_coohomtool_i_d

新签：kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d

**支付弹窗到支付成功路径转化**

打开支付页面：kdw_log.dwd_log_coohom_paymentModal_opened

点击支付方式：kdw_log.dwd_log_coohom_payment_intentToPay

创建支付连接：kdw_log.dwd_log_coohom_payment_checkout_create

返回支付结果：kdw_log.dwd_log_coohom_payment_webhook

获取收入：exabrain.dws_coohom_trd_invoice_subscription_s_d

**留存**

最常见的场景是exabrain.dw_flw_wt_coohomtool_i_d 关联下一个周期的exabrain.dw_flw_wt_coohomtool_i_d判断留存用户，其他还有基于用户其他的一些操作计算留存的特殊逻辑，如模型留存、渲染留存等。

留存率统一通过关联下个周期的行为宽表取下个周期已经聚合好的指标汇总值判断，而不是在看板上计算

## 一些注意点

1. 对于指标相同逻辑不同的，会统一指标口径，如看板中有基于3张同的表（kdw_log.dwd_log_coohom_tool_videoTemplate_resolution、kdw_log.dwd_log_coohom_saas_videorender_render、exabrain.dw_flw_wt_coohomrendering_i_d）计算渲染用户数，如果是业务含义上相同的指标则统一口径，否则修改指标名称
2. 对于来源表为exabrain库的，统一下沉到kdw_dw中并作历史数据回刷
3. 当天的行为必须关联当天的用户属性，主要原因是同一个用户每天的活跃国家可能不同
4. 次周留存的逻辑依旧通过看板实现，留存指标是通过统计上个周期和当前周期的行为次数得出的，如果要把留存相关逻辑也固化到宽表中就要在宽表里基于不同的留存逻辑添加无数个留存属性字段（如是否云图4.0次周留存用户、是否云图5.0次周留存用户，是否xx模型上日留存用户。。。。，明显不合理）
5. 对于用户属性类指标，由于粒度比用户粗，所以只在宽表中做属性沉淀，看板自行做聚合，对于行为属性类标签（如，工具版本，操作类型），不适合沉淀到宽表中作为属性字段，原因是会改变宽表数据粒度，考虑到埋点行为表众多，若为了方便看板灵活配置而全部做属性沉淀，会导致宽表粒度无限变细，数据量指数增加，因此，应通过在汇总时做数据筛选将指标横向拆解为多个指标字段（如，户型操作指标，对于wau没有区分 4.0 wau 5.0 wau 和总wau，而是通过筛选参数在同一看板上展示着三类指标，在宽表设计中，会把这三个指标横向加工成3个字段保存）
6. seo主要分析的是访客中organic search部分的数据，seo的内容沉淀到访客宽表中，sem则主要分析用户中注册来源于广告投放用户的留存、投放金额、成本、roi等数据
7. 宽表由于来源表众多，要重点考虑数据产出基线问题（**木桶效应**），如用户行为表依赖的kdw_dw.dwb_cntnt_240d_design_plan_s_d产出晚，会导致宽表整体产出晚，进而导致看板，自助分析受影响

> [!note] 批注｜下一周期取什么，在哪里算留存
> 可以把上文两种说法分开理解：宽表先保存每个周期的行为汇总值，看板再比较前后两个周期。例如上周进过工具的 100 人中有 30 人本周又进入，次周留存率是 30%，不能直接用本周全部活跃人数除以上周人数。

## 目标

1. 对看板中的逻辑进行下沉，把尽可能的逻辑处理成标准属性字段
2. 所有宽表要对齐用户属性（登录态、访客态）
3. 字段命名、描述统一，避免同一字段不同描述或者不同字段统一描述，为可能的AI分析能力奠定基础
4. 尽量做到metabase模型、看板查询只需用到一张宽表（原则上不允许出现多于三张表的关联逻辑出现），确保metabase模型、看板不出现开窗、casewhen等逻辑冗长逻辑，只做过滤聚合操作
5. 对于Coohom看板涉及到的指标，后续会做统一命名归档，明确指标中文名、指标英文名、指标业务含义、指标技术口径（后续规划）
