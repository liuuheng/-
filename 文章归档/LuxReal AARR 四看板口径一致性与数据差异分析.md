---
title: "LuxReal AARR 四看板口径一致性与数据差异分析"
platform: confluence
page_id: "81534482673"
page_version: 15
tags:
  - LuxReal
  - 指标口径
  - 数据核对
---

# LuxReal AARR 四看板口径一致性与数据差异分析

更新及复核日期：2026-10-12。范围为[获客](https://kmb.qunhequnhe.com/dashboard/2478)、[激活与活跃](https://kmb.qunhequnhe.com/dashboard/2474)、[留存](https://kmb.qunhequnhe.com/dashboard/2058)、[收入](https://kmb.qunhequnhe.com/dashboard/2059)。完整定义见[指标口径文档](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=81541019280)（[[LuxReal AARR 四看板指标口径|本地笔记]]）。

当前注册主体、团队/测试/qunhe邮箱排除标签、有效支付条件已经统一。两个完整注册周的注册人数、访问人数、工具人数及D0/D7首购人数可以对齐。首购金额漏改已修正，获客和收入统一取real_amt/100。D7/D30日期轴及筛选映射也已改为注册日期。获客次周行为扫描区间已修正；仍有核豆消费历史黑名单需要说明或继续统一。以下均为本次当前线上查询结果；切换前数据不再作为当前差额展示。

## 核对范围和方法

- 主样本：09-21～09-27注册；复核样本：09-28～10-04注册；D30成熟样本：08-31～09-06注册。
- 数据截止日：2026-10-11。用户及订单使用当前查询选择的快照；未选择渠道、商品或支付筛选。活跃和留存选择新注册用户，并固定同一基期注册周。
- 对比获客“全访客”注册cohort；新访客页单独说明。获客次周观测无需延长筛选结束日，09-21～09-27自动观察09-28～10-04。
- 检查120个看板卡片及递归依赖；执行23组保存图表查询，再独立聚合收入模型、交叉比较用户集合，并按订单状态追踪金额差额。
- 63个直接使用用户DIM的查询均具备三类标签排除；相关查询无旧的`pay_amt>0`有效资格条件或`SUCCESS`单状态有效条件。下游复用模型继承这些规则。

统一资格为：注册主体来自`dim_luxreal_usr_user_s_d`、注册时间取`created`；最新不晚于昨日快照中`is_team_tag_user`、`is_test`、`is_qunhemail`任一为真即排除；有效支付为`status IN ('SUCCESS','REFUNDED') AND real_amt>0`。标签空值按false处理。纯访客UV和广告曝光、点击、消耗不按注册标签过滤。

## 已对齐的指标

| 同一注册周的比较项 | 09-21～09-27 | 09-28～10-04 | 比较结果 |
| --- | --- | --- | --- |
| 获客全访客注册／激活注册／收入注册 | 1,012／1,012／1,012 | 1,600／1,600／1,600 | 两周人数一致 |
| 获客注册周访问／新注册访问周活跃 | 997／997 | 1,586／1,586 | 两周一致 |
| 获客注册周工具／新注册工具周活跃／留存基期工具 | 273／273／273 | 444／444／444 | 两周一致 |
| 获客D0首购／收入D0首购 | 49／49 | 69／69 | 人数和率一致：4.841897%、4.3125% |
| 获客D7首购／收入模型按同注册周聚合D7首购 | 63／63 | 78／78 | 人数和率一致：6.225296%、4.875% |
| 获客D0首购金额／收入D0首购净额 | 1,820／1,820元 | 4,571／4,571元 | 金额字段现已统一为real_amt/100 |

主样本的获客与收入注册用户集合也一致：各1,012人，获客独有0人、收入独有0人。主样本原始DIM为1,018人，团队标签6人、测试0人、qunhe邮箱0人，合并排除6人后为1,012人。

D30成熟样本08-31～09-06：获客与收入注册均2,214，D0首购均132、D7均143、D30均150；对应率为5.962060%、6.458898%、6.775068%。观察窗口统一为D0注册当天、D7注册日～+6天、D30注册日～+29天（包含两端）。

## 已修正 首购金额漏改

此前只统一了有效订单条件，获客首购金额字段仍取pay_amt，造成部分退款金额差额。本次已修改6个获客日/周/趋势查询：有效条件保持`status IN ('SUCCESS','REFUNDED') AND real_amt>0`，首购金额统一取`real_amt/100`。

| 08-31～09-06注册cohort（保存后） | 获客首购净额 | 收入首购净额 | 差额 |
| --- | --- | --- | --- |
| D0首购总额 | 4,893.35元 | 4,893.35元 | 0元 |
| 首购人数 | 132 | 132 | 0人 |
| 其中部分退款首购 | 7.35元 | 7.35元 | 0元 |

原支付35元、剩余净额7.35元的那笔订单，现在两页均取7.35元；原27.65元差额已消除。此前获客4,921元仅为修正前历史值。订单明细的“支付原金额”字段仍保留原值展示，不用于收入或首购金额；已扫描120个资产，未再发现获客首购金额取pay_amt的逻辑。

## 已修正 D7/D30趋势关联注册日期

收入四图23280、23281、23284、23285的日期控件、横轴、排序均已改为注册日期；周图按注册自然周。旧观察截止日期不再作为过滤字段，修复截图中的Unknown Field。首购用户与成熟字段也匹配模型元数据真实名称和类型。

| 注册日期筛选 | 日图合计注册／首购 | 周图注册／首购 | 结果 |
| --- | --- | --- | --- |
| D7：09-21～09-27 | 1,012／63 | 1,012／63 | 日周一致，无需平移6天 |
| D30：08-31～09-06 | 2,214／150 | 2,214／150 | 日周一致，无需平移29天 |

日图只纳入完成D7/D30观察的注册日；周图只纳入整个注册自然周已完成观察的cohort。此前同一日期误取983人、80名D7首购的结果为观察截止日期轴的历史表现，已不再是当前映射。支付/消费图继续使用各自业务日期，本次仅改这四张注册cohort趋势图。

## 已修正 获客次周回访独立观察期

23130新访客、23142全访客的注册日期筛选与次周行为扫描已解耦。仅选择注册09-21～09-27，自动读取09-28～10-04站点访问，不将下一周注册用户加入该cohort。实际可用数据仍以昨日为上限，次周七日分区完整后才展示留存。

| 日期选择 | 比较注册周 | 全访客次周回访人数／率 | 新访客次周回访人数／率 |
| --- | --- | --- | --- |
| 09-21～09-27 | 09-21～09-27 | 93／9.189723% | 77／8.226496% |
| 09-21～10-04 | 09-21～09-27 | 93／9.189723% | 77／8.226496% |

两种筛选下，该周注册用户分别保持1012（全访客）、936（新访客）。10-05～10-11的次周尚未结束，两图留存人数及率仍为空。此前仅选注册周返回空值是查询截断问题，已修复。

站点回访与工具留存的行为、分母仍不同：93/1012为站点回访，18/273为工具留存，不应直接比较为同一个指标。

## 仍存在的口径差异和数据差额

### 1. 核豆消费仍有额外历史硬编码用户黑名单

三类标签已统一，但核豆模型18890仍保留旧的用户ID黑名单；当前有29名用户通过公共三类标签资格，却仍在这份名单中。收入旧内部名单在当前公共资格集合中没有额外命中用户（0人）；核豆硬编码名单仍有实际数据影响。

保持其他条件完全相同，仅移除核豆这份历史名单做独立核验，09-01～10-11消费数据如下：

| 指标 | 当前核豆模型 | 不使用历史硬编码名单 | 差额 |
| --- | --- | --- | --- |
| 消费流水数 | 55,515 | 55,931 | 416 |
| 消费用户数 | 822 | 825 | 3 |
| 核豆消耗数 | 16,418,983 | 16,503,368 | 84,385 |

29人是静态名单资格差额；3人是该消费日期范围内实际影响的用户，二者不能混用。核豆数也不能直接解释为现金收入。

建议确认这份名单是否仍是有效业务例外；若目标是完全按统一标签排除，应将需要剔除的用户沉淀到标签后去掉重复硬编码名单。

## 数值不同但不是同指标冲突

| 比较项 | 当前主样本 | 原因 |
| --- | --- | --- |
| 全访客cohort与新访客cohort | 注册1,012 vs 936；工具273 vs 249 | 新访客页额外要求访客资格，不应与全注册活跃直接比较 |
| 每日UV求和与周去重UV | 日合计18,674；周UV17,393，相差1,281 | 同一访客跨日访问，周UV去重，不能直接求和 |
| 激活与工具使用 | D0激活434、D7激活455；注册周工具273 | 激活看符合条件的项目创建；工具看四类任务步骤 |
| 站点次周回访与工具次周留存 | 93/1,012=9.189723%；18/273=6.59341% | 行为及分母不同，两者不是同一留存指标 |
| 下一期独立工具人数与工具留存人数 | 主样本下一期独立28、基期留存18 | 留存柱应为同一基期人群交集18，不是下一周独立用户28 |

获客部分按行为日期/周关联，激活、活跃和留存还限制行为不早于实际注册时间。两个当前周样本的相关人数已对齐，但这不证明所有历史用户的时间边界完全相同；公共事件资格仍可进一步统一。

## 处理建议

1. 首购金额已统一净额，原27.65元差额已消除。
2. 获客次周观测已自动扩展至下一自然周，日期筛选仅限定注册cohort。
3. D7/D30日期映射已改为注册日期，原跨页日期错配及Unknown Field已修正。
4. 确认核豆历史名单是否保留为业务例外；统一标签已落地，不应继续将名单差额归为标签规则未执行。

本次已实际修正获客首购金额漏改并在线验证；D7/D30趋势映射亦已修正；获客次周扫描已修正并验证；核豆名单尚未修改。

## 证据与历史记录

- [23组线上保存图表查询结果](https://cf.qunhequnhe.com/download/attachments/81534482673/saved_query_comparison.json)
- [注册用户集合、D0/D7/D30和退款独立核验](https://cf.qunhequnhe.com/download/attachments/81534482673/deep_comparison.json)
- [修正前27.65元差额的订单状态追踪](https://cf.qunhequnhe.com/download/attachments/81534482673/d0_refund_difference_trace.json)
- [120个资产当前口径检查](https://cf.qunhequnhe.com/download/attachments/81534482673/current_asset_audit.json)
- [公共资格与额外内部标签](https://cf.qunhequnhe.com/download/attachments/81534482673/additional_user_scope.json)
- [核豆硬编码名单人数](https://cf.qunhequnhe.com/download/attachments/81534482673/hedou_legacy_exclusion.json)
- [核豆名单实际数据差额](https://cf.qunhequnhe.com/download/attachments/81534482673/hedou_legacy_exclusion_effect.json)

此前DWD/DIM底表差额、团队标签导致的注册分母差额、SUCCESS单状态与退款正净额的资格差额均已整改；旧核验结果保留在Confluence历史版本及本地`aarr_consistency_evidence`目录，不作为当前差额。

- [首购净额修正后线上对比](https://cf.qunhequnhe.com/download/attachments/81534482673/saved_amount_comparison.json)
- [原支付金额剩余用途检查](https://cf.qunhequnhe.com/download/attachments/81534482673/remaining_original_amount_usage.json)
- [注册日期映射修正验证](https://cf.qunhequnhe.com/download/attachments/81534482673/cohort_registration_date_verification.json)
- [获客次周独立观察期验证](https://cf.qunhequnhe.com/download/attachments/81534482673/nextweek_window_verification.json)

## 跨分区默认近三个月查询限制（2026-10-12）

四看板及依赖共审计120个question/model，56个资产实际更新。未应用日期筛选时，跨多个ds的取数默认当前日期减3个日历月至昨日；当前默认07-12～10-11。已有明确日期区间时遵循所选区间，允许查询早于三个月的数据。

| 分类 | 资产数 | 处理 |
| --- | --- | --- |
| 可筛选日期的原生question | 43 | 24个获客query已默认3个月；19个激活/活跃/留存query由30天改3个月 |
| 投放question | 11 | 参数化来源stage默认3个月，原聚合stage保留；所选日期在ds扫描前生效 |
| 投放model | 2 | 23020/23021默认365天缩短至3个月；下游历史日期查询使用参数化来源 |
| 单快照来源及其下游 | 48 | 只取最新/昨日ds，不新增3个月限制 |
| 昨日/上周等固定窗口 | 16 | 继续固定窗口，已在3个月以内，不扩大累计范围 |

另有24个获客query的DIM快照日期定位改为直接从物理DIM获取max(ds)，不再为选择一个分区扫描剔除标签后的历史用户集合；实际用户资格仍执行统一标签排除。

“近3个月”是日历月，不等于固定90天。只取最新快照的支付、用户、项目、任务数据，不按其历史事件日期机械截断；历史用户、首购排名和累计付费身份继续保留。次日、次周、D7/D30观察区间仍自动延伸到指标所需时间，遵循数据截止及成熟校验。

保存前56个query全部执行完成。默认区间与显式07-12～10-11结果一致；投放06-01～06-07历史消耗28,625.77元，改动前后相同。09-21注册周站点回访仍93/1012=9.189723%；新注册用户工具次周留存仍18/273=6.59341%；D0/D7激活人数仍434/455。

参数化投放来源由统一generate.py从23020/23021业务SQL生成；资产索引记录生成来源。此方案避免Metabase引用模型时无法访问子查询变量而导致历史日期被模型默认边界截断。参考[Metabase官方引用查询说明](https://www.metabase.com/docs/latest/questions/native-editor/referencing-saved-questions-in-queries)。

- [保存前验证](https://cf.qunhequnhe.com/download/attachments/81534482673/three_month_default_preflight.json)
- [默认及历史区间回归](https://cf.qunhequnhe.com/download/attachments/81534482673/three_month_default_regression.json)
- [保存后看板筛选验证](https://cf.qunhequnhe.com/download/attachments/81534482673/three_month_default_saved_verification.json)

默认投放扫描已按执行计划验证：关键词广告表从2,841个分区缩小至92个，搜索词表从2,840个分区缩小至91个；单快照来源仍使用各自最新ds。

## 关键路径业务变化（2026-10-13）

激活tab的23624/23625/23626/23627/23630/23631移除“生成智能镜头”先决条件，现为注册→电脑端登录访问→创建项目→生成资产→生成Shot→导出视频。Shot直接承接资产生成，故Shot及导出阶段人数可能增加，属于路径定义调整；注册、访问、项目、资产阶段人数应保持一致。此调整不改变激活项目创建条件、工具行为定义或留存口径，历史7阶段漏斗不可直接作为新6阶段路径的同口径对比。

- [关键路径调整前后验证](https://cf.qunhequnhe.com/download/attachments/81534482673/hero_path_verification.json)

实测10-12注册D0：注册364、访问357、项目156、资产95均不变；Shot由4→7，导出由4→6。上周注册D7已成熟且日志完整子样本：注册136不变，Shot及导出均由6→8。09-21注册周D7趋势的Shot人数由18→26、导出由13→17，注册分母1012不变。

## 本地附件

- [23组线上保存图表查询结果](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/saved_query_comparison.json)
- [注册用户集合、D0/D7/D30和退款独立核验](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/deep_comparison.json)
- [修正前27.65元差额的订单状态追踪](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/d0_refund_difference_trace.json)
- [120个资产当前口径检查](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/current_asset_audit.json)
- [公共资格与额外内部标签](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/additional_user_scope.json)
- [核豆硬编码名单人数](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/hedou_legacy_exclusion.json)
- [核豆名单实际数据差额](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/hedou_legacy_exclusion_effect.json)
- [首购净额修正后线上对比](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/saved_amount_comparison.json)
- [原支付金额剩余用途检查](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/remaining_original_amount_usage.json)
- [注册日期映射修正验证](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/cohort_registration_date_verification.json)
- [获客次周独立观察期验证](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/nextweek_window_verification.json)
- [保存前验证](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/three_month_default_preflight.json)
- [默认及历史区间回归](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/three_month_default_regression.json)
- [保存后看板筛选验证](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/three_month_default_saved_verification.json)
- [关键路径调整前后验证](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/hero_path_verification.json)

### 原页面未在正文中引用的附件

- [verification.json](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/verification.json)
- [changes.json](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/changes.json)
- [acquisition_observation_window.json](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/acquisition_observation_window.json)
- [date_amount_alignment.json](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/date_amount_alignment.json)
- [difference_attribution.json](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/difference_attribution.json)
- [independent_comparison.json](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/independent_comparison.json)
- [saved_card_comparison.json](附件/LuxReal%20AARR%20四看板口径一致性与数据差异分析/saved_card_comparison.json)
