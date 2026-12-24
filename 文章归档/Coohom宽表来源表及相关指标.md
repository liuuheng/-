---
title: "Coohom宽表来源表及相关指标"
platform: confluence
page_id: "81280524751"
page_version: 1
tags:
  - Coohom
  - 数据仓库
  - 宽表建设
---

# Coohom宽表来源表及相关指标

> [!note] 批注｜怎样从指标追到看板
> 例如，访客宽表列出的查询 ID 包含 `31241`。在[[国际化PLG看板与表关系梳理|看板关系表]]里搜索这个编号，可以找到 Traffic 下多个图表。原表的查询 ID 按整张宽表合并，不能据此认定每个查询都用了组内每张来源表。
>
> 原表的合并单元格按宽表分组展示。指标与可上卷指标仍分两列；空白不表示 0。建设状态见[[Coohom宽表建设|宽表建设总览]]。

[[#访客宽表]] · [[#落地页宽表]] · [[#用户行为宽表]] · [[#模型宽表]] · [[#用户支付漏斗宽表]] · [[#账单宽表]]

[打开可筛选的完整 CSV](附件/Coohom宽表来源表及相关指标/明细.csv)

## 访客宽表

**分析主题**：Acquisition　**实体**：访客

**小站 query_id**：31241、23500、23523、30471、30472、30473

| 来源表 | 属性 | 度量 | 指标（默认当日、当月、当周、近30天） | 可上卷指标（默认当日、当月、当周、近30天） | 备注 |
| --- | --- | --- | --- | --- | --- |
| exabrain.dwb_coohom_user_visit_register_i_d | 全属性 |  | 1 | 有效访客数、新访客数、注册数、注册转化率、有效访客注册数、有效访客注册转化率、新访客注册数、新访客注册转化率、seo访客数、seo注册数、seo注册转化率 |  |
| kdw_log.dwd_log_coohomvisitor |  |  |  |  |  |
| exabrain.dwb_usr_coohom_qhdi_extended_s_d |  |  |  | dau、wau |  |
| kdw_dw.dwb_usr_coohom_user_s_d |  |  |  |  |  |
| exabrain.dw_flw_wt_coohomvisitor_i_d |  |  |  | 次日留存数、3日留存数 |  |

> [!note] 批注｜原表里的数字 1
> 第一行“指标”一栏只有 `1`，旁边“可上卷指标”才列出有效访客数等具体名称。没有将这个 `1` 扩写成指标定义。

## 落地页宽表

**分析主题**：Acquisition　**实体**：落地页

**小站 query_id**：31331、31295、19897、30476、30475

| 来源表 | 属性 | 度量 | 指标（默认当日、当月、当周、近30天） | 可上卷指标（默认当日、当月、当周、近30天） | 备注 |
| --- | --- | --- | --- | --- | --- |
| kdw_dw.dwd_coohom_flw_site_visit_i_d | uri、qhdi、ads_channel_classify、_time |  | 页面访客数、页面访客数（注册过）、当天总注册数 |  |  |
| exabrain.dwb_usr_coohom_user_s_d | userid |  |  |  |  |
| exabrain.st_coohom_weekly_guest_register_visit_conversion_by_landing_page | landing_page、new_effective_guest_cnt |  | 有效访客数、新访客数、新访客注册数、新访客注册转化率 |  |  |

## 用户行为宽表

**分析主题**：Acquisition、Activation、Retention　**实体**：用户

**小站 query_id**：30474、31370、30648、39468、30184、30198、31733、31147、29770、29468、29873、32039、31941、31609

| 来源表 | 属性 | 度量 | 指标（默认当日、当月、当周、近30天） | 可上卷指标（默认当日、当月、当周、近30天） | 备注 |
| --- | --- | --- | --- | --- | --- |
| exabrain.dwb_usr_coohom_qhdi_extended_s_d | qhdi、is_cur_day_new_valid_visitor、first_visit_country_en、first_visit_country_sc |  |  |  |  |
| exabrain.dwb_usr_coohom_user_s_d | created_day、created_week、created_month、coohom_user_type、coohom_user_level、coohom_register_tool_version、coohom_register_platform、coohom_register_utmsource、international_user_id、account_id |  |  | 新注册用户数（当日、当周、当月）、注册渲染转化率、按渠道、频道聚合用户数、SEM注册用户数、ROI、SEM访问留存、SEM工具留存、SEM工具留存成本、SEM访问留存成本、 |  |
| exabrain.dw_flw_wt_coohomtool_i_d | tool_name |  | 用户进入工具次数 | 进入工具用户数（当日、当周、当月）、工具留存率、进入工具到画户型转化率、dau、wau |  |
| exabrain.dws_coohom_trd_invoice_subscription_s_d | order_type_user、pay_success_day、user_register_day | amount | 用户付费金额、用户新签付费金额、用户续约订单金额 | 付费用户数（当日、当周、当月、近30天） |  |
| kdw_dw.dwb_usr_coohom_user_s_d | coohom_register_utmcampaign、locale_site、locale |  |  |  |  |
| kdw_log.dwd_log_yuntuModelListOperation |  |  | 用户点击类目次数、用户搜索模型次数 | 三种模型组合操作方式用户数（周） |  |
| kdw_log.dwd_log_yuntuModelListClick |  |  | 用户点击模型次数 | 三种模型组合操作方式用户数（周） |  |
| kdw_log.dwd_log_yuntupubliclibrarytracer |  |  | 用户拖拽模型次数 | 三种模型组合操作方式用户数（周） |  |
| kdw_log.dwd_log_yuntuIconClick |  |  |  |  | 参考dws_coohom_usr_weekly_activation_label_by_region_s_d |
| exabrain.dm_cntnt_i18n_project_design_s_d | is_coohom_original、copylog_parent_id、area |  | 用户画户型次数 | 有效画户型用户数、画户型到模型拖拽转化率 |  |
| kdw_dw.dwb_cntnt_240d_design_plan_s_d |  |  | 用户有效方案次数 |  | 参考dws_coohom_usr_weekly_activation_label_by_region_s_d |
| kdw_dw.dwb_coohom_flw_daily_render_by_render_task_i_d |  |  | 用户进入硬装次数 |  | 参考dws_coohom_usr_weekly_activation_label_by_region_s_d |
| kdw_log.dwd_log_coohom_tool_videoTemplate_resolution |  |  | 用户渲染次数 |  | 参考dws_coohom_usr_weekly_activation_label_by_region_s_d |
| kdw_log.dwd_log_coohom_saas_videorender_render |  |  | 用户渲染次数 |  | 参考dws_coohom_usr_weekly_activation_label_by_region_s_d |
| exabrain.dw_flw_wt_coohomrendering_i_d |  |  | 用户渲染次数 | 渲染用户数、模型拖拽到渲染转化率 |  |
| kdw_log.dwd_log_coohomenterrendering |  |  |  |  |  |
| kdw_log.dwd_log_yuntuModelAfterDrag | appid、librarytype、targetpagetype |  | 用户拖拽模型次数 | 有效拖模型用户数 |  |
| kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d | order_type_user、pay_success_day、amt_usd |  | 1 | 新签用户数 |  |
| userinfo.userinfo_prod_tag_bitmap | tag_id、user_bitmap |  |  |  | 用户标签 |
| kdw_log.dwd_log_bimAddHousetype | appid |  | 用户户型操作次数 |  |  |
| kdw_log.dwd_log_bimImportAndExport | appid、message |  | 用户户型操作次数、当周画户型动作次数 |  |  |
| kdw_log.dwd_log_bimExportDrawing | appid |  | 用户户型操作次数、用户导入户型次数 |  |  |
| kdw_dw.dwb_coohom_flw_daily_tool_use_record_by_tool_i_d |  |  | 用户使用工具时间、用户使用硬装时间 |  | 参考dws_coohom_usr_weekly_activation_label_by_region_s_d |
| kdw_log.dwd_log_entrydrawingpage | toolname |  | 用户进入施工图图纸次数 |  | 参考dws_coohom_usr_weekly_activation_label_by_region_s_d |
| kdw_log.dwd_log_entrydrawingview | toolname |  | 用户进入施工图视图次数 |  | 参考dws_coohom_usr_weekly_activation_label_by_region_s_d |
| kdw_log.dwd_log_entercustomizedtool | toolname |  | 用户进入定制工具次数 |  | 参考dws_coohom_usr_weekly_activation_label_by_region_s_d |
| kdw_log.dwd_log_CoohomVisitor | uri |  | 用户访问pricing页面次数 |  | 参考dws_coohom_usr_weekly_activation_label_by_region_s_d |
| kdw_log.dwd_log_coohomEnterPayment |  |  | 用户进入支付弹窗次数 |  | 参考dws_coohom_usr_weekly_activation_label_by_region_s_d |
| kdw_log.dwd_log_decoentry |  |  | 用户进入硬装次数 |  | 参考dws_coohom_usr_weekly_activation_label_by_region_s_d |
| exabrain.dw_flw_wt_coohomvisitor_i_d |  |  |  |  |  |

## 模型宽表

**分析主题**：Activation　**实体**：模型

**小站 query_id**：31942、29989、29737、29747、29854

| 来源表 | 属性 | 度量 | 指标（默认当日、当月、当周、近30天） | 可上卷指标（默认当日、当月、当周、近30天） | 备注 |
| --- | --- | --- | --- | --- | --- |
| kdw_dw.dim_coohom_cntnt_brandgood_s_d | 全属性 |  |  |  | 参考dwb_coohom_cntnt_daily_public_brandgood_apply_usertype_i_d |
| kdw_ods.ods_brandgoodbusiness_auditbrandgoodsoplog_s_d | created |  |  |  | 参考dwb_coohom_cntnt_daily_public_brandgood_apply_usertype_i_d |
| kdw_log.dwd_log_yuntumodelexposure | appid、librarytype、targetpagetype |  | 模型曝光次数 |  | 参考dwb_coohom_cntnt_daily_public_brandgood_apply_usertype_i_d |
| kdw_log.dwd_log_yuntumodellistclick | appid、librarytype、targetpagetype、message |  | 模型点击次数、模型收藏次数、模型点击用户数、其他 | 每用户平均点击模型个数、每用户平均点击模型次数、每个模型平均点击次数 | 参考dwb_coohom_cntnt_daily_public_brandgood_apply_usertype_i_d |
| kdw_log.dwd_log_yuntumodelafterdrag | appid、librarytype、targetpagetype |  | 模型拖拽次数 |  | 参考dwb_coohom_cntnt_daily_public_brandgood_apply_usertype_i_d |
| kdw_dw.dwb_usr_coohom_user_s_d | created、coohom_register_country_en、coohom_register_country_sc、coohom_register_utmcampaign、locale_site、locale |  |  |  | 参考dwb_coohom_cntnt_daily_public_brandgood_apply_usertype_i_d |
| kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d | active_country_en、active_country_sc |  |  |  | 参考dwb_coohom_cntnt_daily_public_brandgood_apply_usertype_i_d |
| kdw_dw.dim_coohom_cntnt_displaycategory_s_d | 全属性 |  |  | 不同展示类目下的模型点击数 | 参考dwb_coohom_cntnt_daily_public_brandgood_apply_usertype_i_d |
| dwd_log_yuntupubliclibrarytracer | vrc、operation |  |  |  |  |

> [!note] 批注｜分析主题有两种写法
> 本表把模型宽表归在 Activation，[[Coohom宽表建设|建设总览]]的模型宽表小节则写 Acquisition。查实际口径可从[[Coohom模型宽表建设 DevDesign|模型宽表度量详情]]核对事件和字段。

## 用户支付漏斗宽表

**分析主题**：Revenue　**实体**：用户

**小站 query_id**：32010、31463、31625

| 来源表 | 属性 | 度量 | 指标（默认当日、当月、当周、近30天） | 可上卷指标（默认当日、当月、当周、近30天） | 备注 |
| --- | --- | --- | --- | --- | --- |
| kdw_log.dwd_log_coohom_paymentModal_opened | openposition、qhdi、userid |  |  | 打开支付弹窗pv、打开支付弹窗uv、打开支付弹窗-&gt;点击PayNow转化率 |  |
| kdw_log.dwd_log_coohom_payment_intentToPay | _time、trackerid、userid、paysource、type、mode |  |  | 点击paynow uv、点击PayNow-&gt;创建Paylink转化率 |  |
| kdw_log.dwd_log_coohom_payment_checkout_create | trackerid、sessionid、userid、_time |  |  | 点击paylink uv、创建Paylink-&gt;支付成功转化率 |  |
| kdw_log.dwd_log_coohom_payment_webhook | _time、userid、sessionid、subscriptionid、webhook_type、invoiceid |  |  | 支付成功uv |  |
| exabrain.dws_coohom_trd_invoice_subscription_s_d | invoice_token、stat_plan_name、is_sub_single | amount |  | 支付金额 |  |
| exabrain.dwb_usr_coohom_user_s_d | kujiale_user_id、created_day、created_week、coohom_register_country_en、coohom_register_country_sc |  |  |  |  |

## 账单宽表

**分析主题**：Revenue　**实体**：账单

**小站 query_id**：30811、31326、30810、31370、30813

| 来源表 | 属性 | 度量 | 指标（默认当日、当月、当周、近30天） | 可上卷指标（默认当日、当月、当周、近30天） | 备注 |
| --- | --- | --- | --- | --- | --- |
| kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d | 全属性 | amt_usd |  | 总收入、新签收入、续约收入、客单价、付费用户数、新签用户数、续约用户数、总客单价、新签客单价、续约客单价 |  |
