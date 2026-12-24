---
title: "国际化PLG看板与表关系梳理"
platform: confluence
page_id: "81274557777"
page_version: 2
tags:
  - Coohom
  - 数据仓库
  - 宽表建设
---

# 国际化PLG看板与表关系梳理

> [!note] 批注｜如何读这张关系表
> 一行记录一条图表、查询 ID 与关联表的对应关系。排序号在每个分类内重新开始，同一查询可以服务多个图表，一个图表也可以关联多张表。反查影响范围时，先搜完整表名，再按分类、目录、图标和查询 ID 核对。
>
> 表头“图标”沿用原文。与[[Coohom宽表来源表及相关指标|按宽表整理的来源与指标]]交叉查看时，优先用查询 ID 匹配。

| 分类 | 关系行数 | 不同查询 ID | 不同非空关联表写法 | 关联表空白行数 |
| --- | --- | --- | --- | --- |
| [[#Acquisition]] | 182 | 43 | 21 | 0 |
| [[#Activation]] | 940 | 111 | 59 | 7 |
| [[#Retention]] | 91 | 30 | 10 | 2 |
| [[#Revenue]] | 306 | 48 | 26 | 2 |
| 全表（去重项单独统计） | 1519 | 232 | 86 | 11 |

[打开可筛选的完整 CSV](附件/国际化PLG看板与表关系梳理/明细.csv)

## Acquisition

### Traffic

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 1 | Acquisition | Traffic | daily effective visitor and new visitor | 31241 | exabrain.dwb_coohom_user_visit_register_i_d |
| 2 | Acquisition | Traffic | daily visitor&amp;register conversion | 31241 | exabrain.dwb_coohom_user_visit_register_i_d |
| 3 | Acquisition | Traffic | weekly effective visitor and new visitor | 31241 | exabrain.dwb_coohom_user_visit_register_i_d |
| 4 | Acquisition | Traffic | weekly visitor&amp;register conversion | 31241 | exabrain.dwb_coohom_user_visit_register_i_d |
| 5 | Acquisition | Traffic | new visitor channel distribution | 31517 | exabrain.dwb_coohom_user_visit_register_i_d |
| 6 | Acquisition | Traffic | new visitor channel distribution | 31517 | exabrain.dwb_coohom_user_visit_register_i_d |
| 7 | Acquisition | Traffic | new visitor country distribution | 31518 | exabrain.dwb_coohom_user_visit_register_i_d |
| 8 | Acquisition | Traffic | new visitor country distribution | 31518 | exabrain.dwb_coohom_user_visit_register_i_d |
| 9 | Acquisition | Traffic | New visitors distribution by channel | 18758 | exabrain.st_coohom_daily_guest_register_visit_conversion_by_type |
| 10 | Acquisition | Traffic | new visitor channel distribution —— lastday | 31517 | exabrain.dwb_coohom_user_visit_register_i_d |
| 11 | Acquisition | Traffic | 访客数大盘 | 31241 | exabrain.dwb_coohom_user_visit_register_i_d |

### Traffic/country distribution

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 12 | Acquisition | Traffic/country distribution | effective visitor and new visitor | 31241 | exabrain.dwb_coohom_user_visit_register_i_d |
| 13 | Acquisition | Traffic/country distribution | visitor&amp;register conversion | 31241 | exabrain.dwb_coohom_user_visit_register_i_d |
| 14 | Acquisition | Traffic/country distribution | new visitor country distribution | 31518 | exabrain.dwb_coohom_user_visit_register_i_d |
| 15 | Acquisition | Traffic/country distribution | new visitor country distribution | 31518 | exabrain.dwb_coohom_user_visit_register_i_d |
| 16 | Acquisition | Traffic/country distribution | register conversion by country | 31518 | exabrain.dwb_coohom_user_visit_register_i_d |

### Traffic/channel distribution

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 17 | Acquisition | Traffic/channel distribution | effective visitor and new visitor | 31241 | exabrain.dwb_coohom_user_visit_register_i_d |
| 18 | Acquisition | Traffic/channel distribution | visitor&amp;register conversion | 31241 | exabrain.dwb_coohom_user_visit_register_i_d |
| 19 | Acquisition | Traffic/channel distribution | new visitor channel distribution | 31517 | exabrain.dwb_coohom_user_visit_register_i_d |
| 20 | Acquisition | Traffic/channel distribution | new visitor channel distribution | 31517 | exabrain.dwb_coohom_user_visit_register_i_d |
| 21 | Acquisition | Traffic/channel distribution | register conversion by channel | 31517 | exabrain.dwb_coohom_user_visit_register_i_d |
| 22 | Acquisition | Traffic/channel distribution | new register channel distribution | 31517 | exabrain.dwb_coohom_user_visit_register_i_d |

### Traffic/全访客【日】landing page明细

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 23 | Acquisition | Traffic/全访客【日】landing page明细 | 全访客【日】landing page明细 【不分渠道】 | 31295 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 24 | Acquisition | Traffic/全访客【日】landing page明细 | 全访客【日】landing page明细 【不分渠道】 | 31295 | exabrain.dwb_usr_coohom_user_s_d |
| 25 | Acquisition | Traffic/全访客【日】landing page明细 | 全访客【日】landing page明细 【分渠道】 | 31331 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 26 | Acquisition | Traffic/全访客【日】landing page明细 | 全访客【日】landing page明细 【分渠道】 | 31331 | exabrain.dwb_usr_coohom_user_s_d |

### Traffic/全访客【周】landing page明细

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 27 | Acquisition | Traffic/全访客【周】landing page明细 | 全访客【周】landing page明细 【不分渠道】 | 31295 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 28 | Acquisition | Traffic/全访客【周】landing page明细 | 全访客【周】landing page明细 【不分渠道】 | 31295 | exabrain.dwb_usr_coohom_user_s_d |
| 29 | Acquisition | Traffic/全访客【周】landing page明细 | 全访客【周】landing page明细 【分渠道】 | 31331 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 30 | Acquisition | Traffic/全访客【周】landing page明细 | 全访客【周】landing page明细 【分渠道】 | 31331 | exabrain.dwb_usr_coohom_user_s_d |
| 31 | Acquisition | Traffic/全访客【周】landing page明细 | 国际化 - 各落地页【分渠道】的注册转化明细（日） | 31048 | kdw_dw.dwd_coohom_flw_site_visit_i_d |

### Traffic/first landingpage转化明细

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 32 | Acquisition | Traffic/first landingpage转化明细 | 国际化 - 注册转化 - 各落地页的注册转化明细 | 19897 | exabrain.st_coohom_weekly_guest_register_visit_conversion_by_landing_page |
| 33 | Acquisition | Traffic/first landingpage转化明细 | 国际化 - 注册转化 - 各落地页的注册转化明细（周） | 30487 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 34 | Acquisition | Traffic/first landingpage转化明细 | 国际化 - 注册转化 - 各落地页的注册转化明细（周） | 30487 | exabrain.dwb_usr_coohom_user_s_d |
| 35 | Acquisition | Traffic/first landingpage转化明细 | 国际化 - 注册转化 - 各落地页的注册转化明细（周） | 30487 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 36 | Acquisition | Traffic/first landingpage转化明细 | 国际化 - 各落地页【分渠道】的注册转化明细（周） | 30645 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 37 | Acquisition | Traffic/first landingpage转化明细 | 国际化 - 各落地页【分渠道】的注册转化明细（周） | 30645 | exabrain.dwb_usr_coohom_user_s_d |
| 38 | Acquisition | Traffic/first landingpage转化明细 | 国际化 - 各落地页【分渠道】的注册转化明细（周） | 30645 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 39 | Acquisition | Traffic/first landingpage转化明细 | 国际化 - 各落地页【分渠道】的注册转化明细（日） | 30657 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 40 | Acquisition | Traffic/first landingpage转化明细 | 国际化 - 各落地页【分渠道】的注册转化明细（日） | 30657 | exabrain.dwb_usr_coohom_user_s_d |

### Traffic/网站模型库页面

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 41 | Acquisition | Traffic/网站模型库页面 | DAU | 23500 | kdw_log.dwd_log_coohomvisitor |
| 42 | Acquisition | Traffic/网站模型库页面 | DAU | 23500 | dwb_usr_coohom_qhdi_extended_s_d |
| 43 | Acquisition | Traffic/网站模型库页面 | WAU | 23500 | kdw_log.dwd_log_coohomvisitor |
| 44 | Acquisition | Traffic/网站模型库页面 | WAU | 23500 | dwb_usr_coohom_qhdi_extended_s_d |
| 45 | Acquisition | Traffic/网站模型库页面 | Retention rate | 23523 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 46 | Acquisition | Traffic/网站模型库页面 | Retention rate | 23523 | dw_flw_wt_coohomvisitor_i_d |
| 47 | Acquisition | Traffic/网站模型库页面 | Signups Conversion rate | 23479 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 48 | Acquisition | Traffic/网站模型库页面 | Signups Conversion rate | 23479 | kdw_dw.dwb_usr_coohom_user_s_d |

### Traffic/设计社区

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 49 | Acquisition | Traffic/设计社区 | Coohom - ideas用户数据看板 | 30484 | kdw_log.dwd_log_CoohomIdeas |
| 50 | Acquisition | Traffic/设计社区 | Coohom - ideas用户数据看板 | 30484 | kdw_dw.dwb_usr_coohom_user_s_d |

### seo

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 51 | Acquisition | seo | 【Coohom】国际化-SEO-全访客季度数据 | 30316 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 52 | Acquisition | seo | 【Coohom】国际化-SEO-全访客季度数据 | 30316 | kdw_dw.dwb_usr_coohom_user_s_d |
| 53 | Acquisition | seo | 【Coohom】国际化-SEO-全访客季度数据 | 30316 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 54 | Acquisition | seo | 【Coohom】国际化-SEO-全访客季度收入数据 | 30317 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 55 | Acquisition | seo | 【Coohom】国际化-SEO-全访客季度收入数据 | 30317 | kdw_dw.dwb_usr_coohom_user_s_d |
| 56 | Acquisition | seo | 【Coohom】国际化-SEO-全访客季度收入数据 | 30317 | exabrain.dws_coohom_trd_invoice_subscription_s_d |

### seo/SEO新访客

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 57 | Acquisition | seo/SEO新访客 | 新访客数和注册转化率趋势（周数据） | 30471 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 58 | Acquisition | seo/SEO新访客 | 新访客数和注册转化率趋势（周数据） | 30471 | kdw_dw.dwb_usr_coohom_user_s_d |
| 59 | Acquisition | seo/SEO新访客 | 新访客数和注册转化率趋势（日数据） | 30471 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 60 | Acquisition | seo/SEO新访客 | 新访客数和注册转化率趋势（日数据） | 30471 | kdw_dw.dwb_usr_coohom_user_s_d |
| 61 | Acquisition | seo/SEO新访客 | 给定时间段内SEO来源占比（默认近7天） | 30472 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 62 | Acquisition | seo/SEO新访客 | 各搜索引擎来源的新访客数和注册转化 （周数据） | 30473 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 63 | Acquisition | seo/SEO新访客 | 各搜索引擎来源的新访客数和注册转化 （周数据） | 30473 | kdw_dw.dwb_usr_coohom_user_s_d |
| 64 | Acquisition | seo/SEO新访客 | SEO - 各内容频道访客数及转化率 | 30476 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 65 | Acquisition | seo/SEO新访客 | SEO - 各内容频道访客数及转化率 | 30476 | exabrain.dwb_usr_coohom_user_s_d |
| 66 | Acquisition | seo/SEO新访客 | SEO - 各内容频道访客数及转化率 | 30476 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 67 | Acquisition | seo/SEO新访客 | SEO落地页日明细 | 30475 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 68 | Acquisition | seo/SEO新访客 | SEO落地页日明细 | 30475 | exabrain.dwb_usr_coohom_user_s_d |
| 69 | Acquisition | seo/SEO新访客 | SEO用户转化留存周看板（新访客） | 30474 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 70 | Acquisition | seo/SEO新访客 | SEO用户转化留存周看板（新访客） | 30474 | exabrain.dwb_usr_coohom_user_s_d |
| 71 | Acquisition | seo/SEO新访客 | SEO用户转化留存周看板（新访客） | 30474 | exabrain.dw_flw_wt_coohomtool_i_d |
| 72 | Acquisition | seo/SEO新访客 | SEO用户转化留存周看板（新访客） | 30474 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 73 | Acquisition | seo/SEO新访客 | SEO用户转化留存周看板（新访客） | 30474 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 74 | Acquisition | seo/SEO新访客 | SEO - 各内容频道注册转化趋势 | 25752 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 75 | Acquisition | seo/SEO新访客 | SEO - 各内容频道注册转化趋势 | 25752 | exabrain.dwb_usr_coohom_user_s_d |
| 76 | Acquisition | seo/SEO新访客 | SEO - 各内容频道注册转化趋势 | 25752 | exabrain.dws_coohom_trd_invoice_subscription_s_d |

### seo/SEO新访客留存

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 77 | Acquisition | seo/SEO新访客留存 | SEO-次周留存率 | 31600 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 78 | Acquisition | seo/SEO新访客留存 | SEO-次周留存率 | 31600 | kdw_dw.dwb_usr_coohom_user_s_d |
| 79 | Acquisition | seo/SEO新访客留存 | SEO-次周留存率 | 31600 | exabrain.dw_flw_wt_coohomtool_i_d |
| 80 | Acquisition | seo/SEO新访客留存 | SEO新访客留存 | 31600 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 81 | Acquisition | seo/SEO新访客留存 | SEO新访客留存 | 31600 | kdw_dw.dwb_usr_coohom_user_s_d |
| 82 | Acquisition | seo/SEO新访客留存 | SEO新访客留存 | 31600 | exabrain.dw_flw_wt_coohomtool_i_d |
| 83 | Acquisition | seo/SEO新访客留存 | SEO-次周留存率 | 31600 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 84 | Acquisition | seo/SEO新访客留存 | SEO-次周留存率 | 31600 | kdw_dw.dwb_usr_coohom_user_s_d |
| 85 | Acquisition | seo/SEO新访客留存 | SEO-次周留存率 | 31600 | exabrain.dw_flw_wt_coohomtool_i_d |
| 86 | Acquisition | seo/SEO新访客留存 | SEO新访客的后续收入 | 31607 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 87 | Acquisition | seo/SEO新访客留存 | SEO新访客的后续收入 | 31607 | kdw_dw.dwb_usr_coohom_user_s_d |
| 88 | Acquisition | seo/SEO新访客留存 | SEO新访客的后续收入 | 31607 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 89 | Acquisition | seo/SEO新访客留存 | SEO新访客的后续收入 | 31607 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 90 | Acquisition | seo/SEO新访客留存 | SEO新访客的后续收入 | 31607 | kdw_dw.dwb_usr_coohom_user_s_d |
| 91 | Acquisition | seo/SEO新访客留存 | SEO新访客的后续收入 | 31607 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 92 | Acquisition | seo/SEO新访客留存 | SEO新访客的后续付费人数 | 31607 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 93 | Acquisition | seo/SEO新访客留存 | SEO新访客的后续付费人数 | 31607 | kdw_dw.dwb_usr_coohom_user_s_d |
| 94 | Acquisition | seo/SEO新访客留存 | SEO新访客的后续付费人数 | 31607 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### seo/SEO全访客

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 95 | Acquisition | seo/SEO全访客 | Coohom - SEO - 全访客数（日数据） | 31270 | kdw_dw.dwb_usr_coohom_user_s_d |
| 96 | Acquisition | seo/SEO全访客 | Coohom - SEO - 全访客数（周数据） | 31270 | kdw_dw.dwb_usr_coohom_user_s_d |
| 97 | Acquisition | seo/SEO全访客 | 给定时间段内SEO来源占比(默认近7天) | 24317 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 98 | Acquisition | seo/SEO全访客 | Coohom - SEO - 各内容频道全访客数 | 30479 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 99 | Acquisition | seo/SEO全访客 | SEO用户转化留存周看板 (全访客) | 30480 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 100 | Acquisition | seo/SEO全访客 | SEO用户转化留存周看板 (全访客) | 30480 | exabrain.dwb_usr_coohom_user_s_d |
| 101 | Acquisition | seo/SEO全访客 | SEO用户转化留存周看板 (全访客) | 30480 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 102 | Acquisition | seo/SEO全访客 | SEO用户转化留存周看板 (全访客) | 30480 | exabrain.dw_flw_wt_coohomtool_i_d |
| 103 | Acquisition | seo/SEO全访客 | SEO用户转化留存周看板 (全访客) | 30480 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 104 | Acquisition | seo/SEO全访客 | SEO用户转化留存周看板 (全访客) | 30480 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 105 | Acquisition | seo/SEO全访客 | 各搜索引擎来源的访客数 | 24315 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 106 | Acquisition | seo/SEO全访客 | SEO落地页优化AB实验 | 25625 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 107 | Acquisition | seo/SEO全访客 | SEO落地页优化AB实验 | 25625 | exabrain.dm_daily_libraabcommonstat_analyze_qhdi_i_d |
| 108 | Acquisition | seo/SEO全访客 | SEO落地页优化AB实验 | 25625 | exabrain.dwb_usr_coohom_user_s_d |
| 109 | Acquisition | seo/SEO全访客 | Coohom - SEO - 全访客数（日数据） | 30478 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 110 | Acquisition | seo/SEO全访客 | Coohom - SEO - 全访客数（日数据） | 30478 | kdw_dw.dwb_usr_coohom_user_s_d |
| 111 | Acquisition | seo/SEO全访客 | Coohom - SEO - 全访客数（周数据） | 30478 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 112 | Acquisition | seo/SEO全访客 | Coohom - SEO - 全访客数（周数据） | 30478 | kdw_dw.dwb_usr_coohom_user_s_d |

### seo/SEO全访客【日】landing page明细

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 113 | Acquisition | seo/SEO全访客【日】landing page明细 | 全访客【日】landing page明细 流量注册转化 | 31331 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 114 | Acquisition | seo/SEO全访客【日】landing page明细 | 全访客【日】landing page明细 流量注册转化 | 31331 | exabrain.dwb_usr_coohom_user_s_d |

### seo/SEO全访客【周】landing page明细

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 115 | Acquisition | seo/SEO全访客【周】landing page明细 | 全访客【周】landing page明细 流量注册转化 | 31331 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 116 | Acquisition | seo/SEO全访客【周】landing page明细 | 全访客【周】landing page明细 流量注册转化 | 31331 | exabrain.dwb_usr_coohom_user_s_d |

### seo/first landingpage转化明细

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 117 | Acquisition | seo/first landingpage转化明细 | 国际化 - 各落地页【分渠道】的注册转化明细（日） | 30905 | exabrain.dwb_coohom_user_visit_register_i_d |
| 118 | Acquisition | seo/first landingpage转化明细 | 国际化 - 各落地页【分渠道】的注册转化明细（日） | 30905 | exabrain.dwb_usr_coohom_user_s_d |

### seo/SEO全访客first visit【日】

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 119 | Acquisition | seo/SEO全访客first visit【日】 | 全访客第一次seo访问【日】landing page明细 | 31491 | kdw_dw.dwd_coohom_flw_site_visit_i_d |
| 120 | Acquisition | seo/SEO全访客first visit【日】 | 全访客第一次seo访问【日】landing page明细 | 31491 | exabrain.dwb_usr_coohom_user_s_d |

### sem

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 121 | Acquisition | sem | 广告投放注册留存 | 30558 | exabrain.dwb_ga_campaign_performance_by_country_i_d |
| 122 | Acquisition | sem | 广告投放注册留存 | 30558 | kdw_dw.dim_ipv4 |
| 123 | Acquisition | sem | 广告投放注册留存 | 30558 | kdw_dw.dwb_usr_coohom_user_s_d |
| 124 | Acquisition | sem | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomtool_i_d |
| 125 | Acquisition | sem | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 126 | Acquisition | sem | 广告投放花费&amp;注册留存 - 重点国家 | 30594 | exabrain.dwb_ga_campaign_performance_by_country_i_d |
| 127 | Acquisition | sem | 广告投放花费&amp;注册留存 - 重点国家 | 30594 | kdw_dw.dim_ipv4 |
| 128 | Acquisition | sem | 广告投放花费&amp;注册留存 - 重点国家 | 30594 | kdw_dw.dwb_usr_coohom_user_s_d |
| 129 | Acquisition | sem | 广告投放花费&amp;注册留存 - 重点国家 | 30594 | exabrain.dw_flw_wt_coohomtool_i_d |
| 130 | Acquisition | sem | 广告投放花费&amp;注册留存 - 重点国家 | 30594 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 131 | Acquisition | sem | 广告投放注册留存 - cost Top10国家 | 30562 | exabrain.dwb_ga_campaign_performance_by_country_i_d |
| 132 | Acquisition | sem | 广告投放注册留存 - cost Top10国家 | 30562 | kdw_dw.dim_ipv4 |
| 133 | Acquisition | sem | 广告投放注册留存 - cost Top10国家 | 30562 | kdw_dw.dwb_usr_coohom_user_s_d |
| 134 | Acquisition | sem | 广告投放注册留存 - cost Top10国家 | 30562 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 135 | Acquisition | sem | 广告投放注册留存 - cost Top10国家 | 30562 | exabrain.dw_flw_wt_coohomtool_i_d |

### sem/映射ROI

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 136 | Acquisition | sem/映射ROI | 美国 总【投入付费ROI】（映射） | 31575 | kdw_dw.dwb_usr_coohom_user_s_d |
| 137 | Acquisition | sem/映射ROI | 美国 总【投入付费ROI】（映射） | 31575 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 138 | Acquisition | sem/映射ROI | 美国 总【投入付费ROI】（映射） | 31575 | exabrain.dwb_ga_campaign_performance_by_country_i_d |
| 139 | Acquisition | sem/映射ROI | 美国 总【投入付费ROI】（映射） | 31575 | kdw_dw.dim_ipv4 |
| 140 | Acquisition | sem/映射ROI | 美国 SEM【投入付费ROAS】（映射） | 31576 | kdw_dw.dwb_usr_coohom_user_s_d |
| 141 | Acquisition | sem/映射ROI | 美国 SEM【投入付费ROAS】（映射） | 31576 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 142 | Acquisition | sem/映射ROI | 美国 SEM【投入付费ROAS】（映射） | 31576 | exabrain.dwb_ga_campaign_performance_by_country_i_d |
| 143 | Acquisition | sem/映射ROI | 美国 SEM【投入付费ROAS】（映射） | 31576 | kdw_dw.dim_ipv4 |

### sem/SEM新注册用户投放&amp;留存

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 144 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dwb_ga_campaign_performance_by_country_i_d |
| 145 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | kdw_dw.dim_ipv4 |
| 146 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | kdw_dw.dwb_usr_coohom_user_s_d |
| 147 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomtool_i_d |
| 148 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 149 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomtool_i_d |
| 150 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dwb_ga_campaign_performance_by_country_i_d |
| 151 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | kdw_dw.dim_ipv4 |
| 152 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | kdw_dw.dwb_usr_coohom_user_s_d |
| 153 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomtool_i_d |
| 154 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 155 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomtool_i_d |
| 156 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dwb_ga_campaign_performance_by_country_i_d |
| 157 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | kdw_dw.dim_ipv4 |
| 158 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | kdw_dw.dwb_usr_coohom_user_s_d |
| 159 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomtool_i_d |
| 160 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 161 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomtool_i_d |
| 162 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dwb_ga_campaign_performance_by_country_i_d |
| 163 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | kdw_dw.dim_ipv4 |
| 164 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | kdw_dw.dwb_usr_coohom_user_s_d |
| 165 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomtool_i_d |
| 166 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 167 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放注册留存 | 30558 | exabrain.dw_flw_wt_coohomtool_i_d |
| 168 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放花费&amp;注册留存 - 重点国家 | 31667 | exabrain.dwb_ga_campaign_performance_by_country_i_d |
| 169 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放花费&amp;注册留存 - 重点国家 | 31667 | kdw_dw.dim_ipv4 |
| 170 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放花费&amp;注册留存 - 重点国家 | 31667 | kdw_dw.dwb_usr_coohom_user_s_d |
| 171 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放花费&amp;注册留存 - 重点国家 | 31667 | exabrain.dw_flw_wt_coohomtool_i_d |
| 172 | Acquisition | sem/SEM新注册用户投放&amp;留存 | 广告投放花费&amp;注册留存 - 重点国家 | 31667 | exabrain.dw_flw_wt_coohomvisitor_i_d |

### sem/Key words

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 173 | Acquisition | sem/Key words | SEO广告投放 - B2C Search Keywords Report expand - retention | 31874 | exabrain.dwb_ga_performance_per_campaign_keyword_i_d |
| 174 | Acquisition | sem/Key words | SEO广告投放 - B2C Search Keywords Report expand - retention | 31874 | kdw_dw.dwb_usr_coohom_user_s_d |
| 175 | Acquisition | sem/Key words | SEO广告投放 - B2C Search Keywords Report expand - retention | 31874 | exabrain.dw_flw_wt_coohomtool_i_d |
| 176 | Acquisition | sem/Key words | SEO广告投放 - B2C Search Keywords Report expand - retention | 31874 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 177 | Acquisition | sem/Key words | SEO广告投放 - B2C Search Keywords Report expand - retention | 31874 | exabrain.dw_trd_wt_coohom_invoice_s_d |
| 178 | Acquisition | sem/Key words | SEO广告投放 - B2C Search Keywords Agg. By Keywords | 31876 | exabrain.dwb_ga_performance_per_campaign_keyword_i_d |
| 179 | Acquisition | sem/Key words | SEO广告投放 - B2C Search Keywords Agg. By Keywords | 31876 | kdw_dw.dwb_usr_coohom_user_s_d |
| 180 | Acquisition | sem/Key words | SEO广告投放 - B2C Search Keywords Agg. By Keywords | 31876 | exabrain.dw_flw_wt_coohomtool_i_d |
| 181 | Acquisition | sem/Key words | SEO广告投放 - B2C Search Keywords Agg. By Keywords | 31876 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 182 | Acquisition | sem/Key words | SEO广告投放 - B2C Search Keywords Agg. By Keywords | 31876 | exabrain.dw_trd_wt_coohom_invoice_s_d |

## Activation

### tool activation/dau

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 1 | Activation | tool activation/dau | 总日活 | 30198 | kdw_dw.dim_calendar |
| 2 | Activation | tool activation/dau | 总日活 | 30198 | exabrain.dw_flw_wt_coohomtool_i_d |
| 3 | Activation | tool activation/dau | 企业用户日活 | 30198 | kdw_dw.dim_calendar |
| 4 | Activation | tool activation/dau | 企业用户日活 | 30198 | exabrain.dw_flw_wt_coohomtool_i_d |
| 5 | Activation | tool activation/dau | 个人用户日活 | 30198 | kdw_dw.dim_calendar |
| 6 | Activation | tool activation/dau | 个人用户日活 | 30198 | exabrain.dw_flw_wt_coohomtool_i_d |
| 7 | Activation | tool activation/dau | APIC日活 | 30198 | kdw_dw.dim_calendar |
| 8 | Activation | tool activation/dau | APIC日活 | 30198 | exabrain.dw_flw_wt_coohomtool_i_d |
| 9 | Activation | tool activation/dau | Daily Tool active users&amp;retention | 30184 | exabrain.dw_flw_wt_coohomtool_i_d |
| 10 | Activation | tool activation/dau | Daily Tool active users&amp;retention (new register) | 30184 | exabrain.dw_flw_wt_coohomtool_i_d |
| 11 | Activation | tool activation/dau | Coohom Daily Tool Activation | 30182 | kdw_dw.dim_calendar |
| 12 | Activation | tool activation/dau | Coohom Daily Tool Activation | 30182 | exabrain.dw_flw_wt_coohomtool_i_d |

### tool activation/wau

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 13 | Activation | tool activation/wau | 本周一截至当前周累计活跃 | 30201 | kdw_dw.dim_calendar |
| 14 | Activation | tool activation/wau | 本周一截至当前周累计活跃 | 30201 | exabrain.dw_flw_wt_coohomtool_i_d |
| 15 | Activation | tool activation/wau | 上周周活跃 | 30201 | kdw_dw.dim_calendar |
| 16 | Activation | tool activation/wau | 上周周活跃 | 30201 | exabrain.dw_flw_wt_coohomtool_i_d |
| 17 | Activation | tool activation/wau | Coohom Weekly Tool Activation | 30201 | kdw_dw.dim_calendar |
| 18 | Activation | tool activation/wau | Coohom Weekly Tool Activation | 30201 | exabrain.dw_flw_wt_coohomtool_i_d |
| 19 | Activation | tool activation/wau | Weekly Tool active users&amp;retention | 30184 | exabrain.dw_flw_wt_coohomtool_i_d |
| 20 | Activation | tool activation/wau | Weekly Tool active users&amp;retention (new register) | 30184 | exabrain.dw_flw_wt_coohomtool_i_d |
| 21 | Activation | tool activation/wau | WAU of advanced tools | 17691 | kdw_dw.dws_notation_u1d3600_activeintools_2_i_d |
| 22 | Activation | tool activation/wau | WAU of advanced tools | 17691 | kdw_dw.dwb_usr_coohom_user_s_d |
| 23 | Activation | tool activation/wau | WAU of advanced tools | 17691 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 24 | Activation | tool activation/wau | Retention of advanced tools | 17691 | kdw_dw.dws_notation_u1d3600_activeintools_2_i_d |
| 25 | Activation | tool activation/wau | Retention of advanced tools | 17691 | kdw_dw.dwb_usr_coohom_user_s_d |
| 26 | Activation | tool activation/wau | Retention of advanced tools | 17691 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |

### signup/daily data

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 27 | Activation | signup/daily data | Daily signups and 2nd day rentention rate | 17344 | exabrain.dwb_usr_coohom_user_s_d |
| 28 | Activation | signup/daily data | Daily signups and 2nd day rentention rate | 17344 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 29 | Activation | signup/daily data | Daily signups and 2nd day rentention rate | 17344 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 30 | Activation | signup/daily data | enter tool, render conversion rate of daily signups | 17857 | exabrain.dwb_usr_coohom_user_s_d |
| 31 | Activation | signup/daily data | enter tool, render conversion rate of daily signups | 17857 | exabrain.dw_flw_wt_coohomtool_i_d |
| 32 | Activation | signup/daily data | enter tool, render conversion rate of daily signups | 17857 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 33 | Activation | signup/daily data | signups first pay in7d and 14d conv | 24686 | exabrain.dwb_usr_coohom_user_s_d |
| 34 | Activation | signup/daily data | signups first pay in7d and 14d conv | 24686 | dws_coohom_trd_invoice_subscription_s_d |
| 35 | Activation | signup/daily data | Daily Signups by occupation | 17401 | kdw_dw.dwb_usr_coohom_user_s_d |
| 36 | Activation | signup/daily data | occupations distributing of users registered yesterday | 17402 | kdw_dw.dwb_usr_coohom_user_s_d |
| 37 | Activation | signup/daily data | Daily signups by region | 17772 | kdw_dw.dwb_usr_coohom_user_s_d |
| 38 | Activation | signup/daily data | region distributing of users registered yesterday | 17403 | kdw_dw.dwb_usr_coohom_user_s_d |
| 39 | Activation | signup/daily data | Daily Signups divided by utm_source | 18264 | kdw_dw.dwb_usr_coohom_user_s_d |
| 40 | Activation | signup/daily data | Daily signups by register-type | 19292 | kdw_dw.dwb_usr_coohom_user_s_d |

### signup/weekly data

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 41 | Activation | signup/weekly data | Weekly signups and retention rate | 17344 | exabrain.dwb_usr_coohom_user_s_d |
| 42 | Activation | signup/weekly data | Weekly signups and retention rate | 17344 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 43 | Activation | signup/weekly data | Weekly signups and retention rate | 17344 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 44 | Activation | signup/weekly data | Weekly signups &amp; enter tool conv、render conv | 24571 | exabrain.dwb_usr_coohom_user_s_d |
| 45 | Activation | signup/weekly data | Weekly signups &amp; enter tool conv、render conv | 24571 | kdw_dw.dwb_usr_coohom_user_s_d |
| 46 | Activation | signup/weekly data | Weekly signups &amp; enter tool conv、render conv | 24571 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 47 | Activation | signup/weekly data | Weekly signups &amp; enter tool conv、render conv | 24571 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 48 | Activation | signup/weekly data | Weekly signups &amp; enter tool conv、render conv | 24571 | exabrain.dw_flw_wt_coohomtool_i_d |
| 49 | Activation | signup/weekly data | Weekly signups &amp; enter tool conv、render conv | 24571 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 50 | Activation | signup/weekly data | Weekly signups &amp; enter tool conv、render conv | 24571 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 51 | Activation | signup/weekly data | Weekly registered new users by occupation | 17401 | kdw_dw.dwb_usr_coohom_user_s_d |
| 52 | Activation | signup/weekly data | signups first pay in7d and 14d conv | 24686 | exabrain.dwb_usr_coohom_user_s_d |
| 53 | Activation | signup/weekly data | signups first pay in7d and 14d conv | 24686 | dws_coohom_trd_invoice_subscription_s_d |
| 54 | Activation | signup/weekly data | Weekly signups by region | 17772 | kdw_dw.dwb_usr_coohom_user_s_d |
| 55 | Activation | signup/weekly data | Signups by occupation during selected period | 17402 | kdw_dw.dwb_usr_coohom_user_s_d |
| 56 | Activation | signup/weekly data | Signups by utm source | 18264 | kdw_dw.dwb_usr_coohom_user_s_d |
| 57 | Activation | signup/weekly data | Signups by region during selected period | 17403 | kdw_dw.dwb_usr_coohom_user_s_d |
| 58 | Activation | signup/weekly data | Daily registration user registration method | 19292 | kdw_dw.dwb_usr_coohom_user_s_d |
| 59 | Activation | signup/weekly data | Retention rate of signups by occupation | 18897 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 60 | Activation | signup/weekly data | 按注册时间用户情况梳理 | 27602 | exabrain.dwb_usr_coohom_user_s_d |
| 61 | Activation | signup/weekly data | 按注册时间用户情况梳理 | 27602 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 62 | Activation | signup/weekly data | 按注册时间用户情况梳理 | 27602 | exabrain.dw_flw_wt_coohomtool_i_d |
| 63 | Activation | signup/weekly data | 按注册时间用户情况梳理 | 27602 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 64 | Activation | signup/weekly data | 按注册时间用户情况梳理 | 27602 | dws_coohom_trd_invoice_subscription_s_d |
| 65 | Activation | signup/weekly data | 按注册时间用户情况梳理 | 27602 | exabrain.dwb_ga_campaign_performance_by_country_i_d |
| 66 | Activation | signup/weekly data | 按注册时间用户情况梳理 | 27602 | kdw_dw.dim_iso3166_1 |
| 67 | Activation | signup/weekly data | 各动机人数分布 | 22707 | kdw_log.dwd_log_coohomuserusetoolmotivation |
| 68 | Activation | signup/weekly data | 各动机人数分布 | 22707 | exabrain.dwb_usr_coohom_user_s_d |
| 69 | Activation | signup/weekly data | Weekly分国家注册&amp;工具留存数据 | 30829 | exabrain.dwb_usr_coohom_user_s_d |
| 70 | Activation | signup/weekly data | Weekly分国家注册&amp;工具留存数据 | 30829 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 71 | Activation | signup/weekly data | Weekly分国家注册&amp;工具留存数据 | 30829 | exabrain.dw_flw_wt_coohomtool_i_d |

### floor plan&amp;design/户型操作活跃留存

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 72 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作WAU | 29770 | kdw_log.dwd_log_bimAddHousetype |
| 73 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作WAU | 29770 | kdw_log.dwd_log_bimImportAndExport |
| 74 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作WAU | 29770 | kdw_log.dwd_log_bimExportDrawing |
| 75 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作WAU | 29770 | exabrain.dwb_usr_coohom_user_s_d |
| 76 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作WAU | 29770 | kdw_dw.dim_calendar |
| 77 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次周留存率 | 29770 | kdw_log.dwd_log_bimAddHousetype |
| 78 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次周留存率 | 29770 | kdw_log.dwd_log_bimImportAndExport |
| 79 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次周留存率 | 29770 | kdw_log.dwd_log_bimExportDrawing |
| 80 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次周留存率 | 29770 | exabrain.dwb_usr_coohom_user_s_d |
| 81 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次周留存率 | 29770 | kdw_dw.dim_calendar |
| 82 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作DAU | 29770 | kdw_log.dwd_log_bimAddHousetype |
| 83 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作DAU | 29770 | kdw_log.dwd_log_bimImportAndExport |
| 84 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作DAU | 29770 | kdw_log.dwd_log_bimExportDrawing |
| 85 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作DAU | 29770 | exabrain.dwb_usr_coohom_user_s_d |
| 86 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作DAU | 29770 | kdw_dw.dim_calendar |
| 87 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次日留存率 | 29770 | kdw_log.dwd_log_bimAddHousetype |
| 88 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次日留存率 | 29770 | kdw_log.dwd_log_bimImportAndExport |
| 89 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次日留存率 | 29770 | kdw_log.dwd_log_bimExportDrawing |
| 90 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次日留存率 | 29770 | exabrain.dwb_usr_coohom_user_s_d |
| 91 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次日留存率 | 29770 | kdw_dw.dim_calendar |
| 92 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作MAU | 29770 | kdw_log.dwd_log_bimAddHousetype |
| 93 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作MAU | 29770 | kdw_log.dwd_log_bimImportAndExport |
| 94 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作MAU | 29770 | kdw_log.dwd_log_bimExportDrawing |
| 95 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作MAU | 29770 | exabrain.dwb_usr_coohom_user_s_d |
| 96 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作MAU | 29770 | kdw_dw.dim_calendar |
| 97 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次月留存率 | 29770 | kdw_log.dwd_log_bimAddHousetype |
| 98 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次月留存率 | 29770 | kdw_log.dwd_log_bimImportAndExport |
| 99 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次月留存率 | 29770 | kdw_log.dwd_log_bimExportDrawing |
| 100 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次月留存率 | 29770 | exabrain.dwb_usr_coohom_user_s_d |
| 101 | Activation | floor plan&amp;design/户型操作活跃留存 | 户型操作次月留存率 | 29770 | kdw_dw.dim_calendar |
| 102 | Activation | floor plan&amp;design/户型操作活跃留存 | 全用户户型环境留存 | 29770 |  |

### floor plan&amp;design/有效方案占比（重点国家）

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 103 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案数_分国家（总数） | 29300 | kdw_log.dwd_log_CoohomTool |
| 104 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案数_分国家（总数） | 29300 | kdw_dw.dwb_usr_user_s_d |
| 105 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案数_分国家（总数） | 29300 | kdw_ods.ods_projectdesign_project_design_s_d |
| 106 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案数_分国家（总数） | 29300 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 107 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案数_分国家（总数） | 29300 | exabrain.dm_design_effective_design |
| 108 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案数_分国家（总数） | 29300 | kdw_dw.dws_notation_u1d_coohom_user_info_1_s_d |
| 109 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案占比（过去90天） | 29297 | kdw_log.dwd_log_CoohomTool |
| 110 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案占比（过去90天） | 29297 | kdw_dw.dwb_usr_user_s_d |
| 111 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案占比（过去90天） | 29297 | kdw_ods.ods_projectdesign_project_design_s_d |
| 112 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案占比（过去90天） | 29297 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 113 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案占比（过去90天） | 29297 | exabrain.dm_design_effective_design |
| 114 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案占比（过去90天） | 29297 | kdw_dw.dws_notation_u1d_coohom_user_info_1_s_d |
| 115 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案数_分国家 | 29300 | kdw_log.dwd_log_CoohomTool |
| 116 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案数_分国家 | 29300 | kdw_dw.dwb_usr_user_s_d |
| 117 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案数_分国家 | 29300 | kdw_ods.ods_projectdesign_project_design_s_d |
| 118 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案数_分国家 | 29300 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 119 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案数_分国家 | 29300 | exabrain.dm_design_effective_design |
| 120 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案数_分国家 | 29300 | kdw_dw.dws_notation_u1d_coohom_user_info_1_s_d |
| 121 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom打开方案数_分国家 | 29300 | kdw_log.dwd_log_CoohomTool |
| 122 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom打开方案数_分国家 | 29300 | kdw_dw.dwb_usr_user_s_d |
| 123 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom打开方案数_分国家 | 29300 | kdw_ods.ods_projectdesign_project_design_s_d |
| 124 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom打开方案数_分国家 | 29300 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 125 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom打开方案数_分国家 | 29300 | exabrain.dm_design_effective_design |
| 126 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom打开方案数_分国家 | 29300 | kdw_dw.dws_notation_u1d_coohom_user_info_1_s_d |
| 127 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案占比_分国家 | 29300 | kdw_log.dwd_log_CoohomTool |
| 128 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案占比_分国家 | 29300 | kdw_dw.dwb_usr_user_s_d |
| 129 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案占比_分国家 | 29300 | kdw_ods.ods_projectdesign_project_design_s_d |
| 130 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案占比_分国家 | 29300 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 131 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案占比_分国家 | 29300 | exabrain.dm_design_effective_design |
| 132 | Activation | floor plan&amp;design/有效方案占比（重点国家） | Coohom有效方案占比_分国家 | 29300 | kdw_dw.dws_notation_u1d_coohom_user_info_1_s_d |
| 133 | Activation | floor plan&amp;design/有效方案占比（重点国家） | 户型绘制方案(有效方案)明细表格 | 29271 | kdw_log.dwd_log_CoohomTool |
| 134 | Activation | floor plan&amp;design/有效方案占比（重点国家） | 户型绘制方案(有效方案)明细表格 | 29271 | kdw_dw.dwb_usr_user_s_d |
| 135 | Activation | floor plan&amp;design/有效方案占比（重点国家） | 户型绘制方案(有效方案)明细表格 | 29271 | kdw_ods.ods_projectdesign_project_design_s_d |
| 136 | Activation | floor plan&amp;design/有效方案占比（重点国家） | 户型绘制方案(有效方案)明细表格 | 29271 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 137 | Activation | floor plan&amp;design/有效方案占比（重点国家） | 户型绘制方案(有效方案)明细表格 | 29271 | exabrain.dm_design_effective_design |
| 138 | Activation | floor plan&amp;design/有效方案占比（重点国家） | 户型绘制方案(有效方案)明细表格 | 29271 | kdw_dw.dws_notation_u1d_coohom_user_info_1_s_d |

### floor plan&amp;design/有效方案（方案来源）

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 139 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案数_分来源（总数） | 29328 | kdw_log.dwd_log_CoohomTool |
| 140 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案数_分来源（总数） | 29328 | kdw_dw.dwb_usr_user_s_d |
| 141 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案数_分来源（总数） | 29328 | kdw_ods.ods_projectdesign_project_design_s_d |
| 142 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案数_分来源（总数） | 29328 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 143 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案数_分来源（总数） | 29328 | exabrain.dm_design_effective_design |
| 144 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案数_分来源（总数） | 29328 | kdw_dw.dws_notation_u1d_coohom_user_info_1_s_d |
| 145 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案占比（过去90天） | 29297 | kdw_log.dwd_log_CoohomTool |
| 146 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案占比（过去90天） | 29297 | kdw_dw.dwb_usr_user_s_d |
| 147 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案占比（过去90天） | 29297 | kdw_ods.ods_projectdesign_project_design_s_d |
| 148 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案占比（过去90天） | 29297 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 149 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案占比（过去90天） | 29297 | exabrain.dm_design_effective_design |
| 150 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案占比（过去90天） | 29297 | kdw_dw.dws_notation_u1d_coohom_user_info_1_s_d |
| 151 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案数_分来源 | 29328 | kdw_log.dwd_log_CoohomTool |
| 152 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案数_分来源 | 29328 | kdw_dw.dwb_usr_user_s_d |
| 153 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案数_分来源 | 29328 | kdw_ods.ods_projectdesign_project_design_s_d |
| 154 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案数_分来源 | 29328 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 155 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案数_分来源 | 29328 | exabrain.dm_design_effective_design |
| 156 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案数_分来源 | 29328 | kdw_dw.dws_notation_u1d_coohom_user_info_1_s_d |
| 157 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案占比_分来源 | 29328 | kdw_log.dwd_log_CoohomTool |
| 158 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案占比_分来源 | 29328 | kdw_dw.dwb_usr_user_s_d |
| 159 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案占比_分来源 | 29328 | kdw_ods.ods_projectdesign_project_design_s_d |
| 160 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案占比_分来源 | 29328 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 161 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案占比_分来源 | 29328 | exabrain.dm_design_effective_design |
| 162 | Activation | floor plan&amp;design/有效方案（方案来源） | Coohom有效方案占比_分来源 | 29328 | kdw_dw.dws_notation_u1d_coohom_user_info_1_s_d |
| 163 | Activation | floor plan&amp;design/有效方案（方案来源） | 户型绘制方案(有效方案)明细表格 | 29271 | kdw_log.dwd_log_CoohomTool |
| 164 | Activation | floor plan&amp;design/有效方案（方案来源） | 户型绘制方案(有效方案)明细表格 | 29271 | kdw_dw.dwb_usr_user_s_d |
| 165 | Activation | floor plan&amp;design/有效方案（方案来源） | 户型绘制方案(有效方案)明细表格 | 29271 | kdw_ods.ods_projectdesign_project_design_s_d |
| 166 | Activation | floor plan&amp;design/有效方案（方案来源） | 户型绘制方案(有效方案)明细表格 | 29271 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 167 | Activation | floor plan&amp;design/有效方案（方案来源） | 户型绘制方案(有效方案)明细表格 | 29271 | exabrain.dm_design_effective_design |
| 168 | Activation | floor plan&amp;design/有效方案（方案来源） | 户型绘制方案(有效方案)明细表格 | 29271 | kdw_dw.dws_notation_u1d_coohom_user_info_1_s_d |

### floor plan&amp;design/户型绘制转换时长-有效方案

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 169 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案平均户型操作总时长 | 29318 | kdw_dw.dwb_cntnt_240d_design_plan_s_d |
| 170 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案转化数 | 30145 | kdw_dw.dwb_cntnt_240d_design_plan_s_d |
| 171 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案转化_转化天数总分布 | 30126 | kdw_dw.dwb_cntnt_240d_design_plan_s_d |
| 172 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 户型绘制方案(有效方案)明细表格（新） | 29915 | kdw_dw.dwb_cntnt_240d_design_plan_s_d |
| 173 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 方案户型时长细查 (单位: min) | 30140 | kdw_log.dwd_log_floorplantoolusagedurationtracker |
| 174 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案转化_时间明细&amp;户型操作时长明细 | 29315 | exabrain.dm_design_effective_design |
| 175 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案转化_时间明细&amp;户型操作时长明细 | 29315 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 176 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案转化_时间明细&amp;户型操作时长明细 | 29315 | kdw_ods.ods_projectdesign_project_design_s_d |
| 177 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案转化_时间明细&amp;户型操作时长明细 | 29315 | exabrain.dm_design_effective_design |
| 178 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案转化_时间明细&amp;户型操作时长明细 | 29315 | kdw_dw.dwb_usr_user_s_d |
| 179 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案转化_时间明细&amp;户型操作时长明细 | 29315 | kdw_log.dwd_log_floorplanToolUsageDurationTracker |
| 180 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案平均户型操作总时长（分国家） | 29360 | exabrain.dm_design_effective_design |
| 181 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案平均户型操作总时长（分国家） | 29360 | kdw_ods.ods_projectdesign_project_design_s_d |
| 182 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案平均户型操作总时长（分国家） | 29360 | exabrain.dm_design_effective_design |
| 183 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案平均户型操作总时长（分国家） | 29360 | kdw_log.dwd_log_floorplanToolUsageDurationTracker |
| 184 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案平均户型操作总时长（分国家） | 29360 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 185 | Activation | floor plan&amp;design/户型绘制转换时长-有效方案 | 有效方案平均户型操作总时长（分国家） | 29360 | kdw_dw.dwb_usr_user_s_d |

### floor plan&amp;design/用户细分

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 186 | Activation | floor plan&amp;design/用户细分 | 有效方案平均户型操作总时长（分国家） | 29360 |  |

### floor plan&amp;design/PTE

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 187 | Activation | floor plan&amp;design/PTE | PTE_P值趋势 | 29181 | kdw_log.dwd_log_bimaddhousetype |
| 188 | Activation | floor plan&amp;design/PTE | PTE_P值趋势 | 29181 | kdw_log.dwd_log_bimimportandexport |
| 189 | Activation | floor plan&amp;design/PTE | PTE_P值趋势 | 29181 | kdw_log.dwd_log_bimexportdrawing |
| 190 | Activation | floor plan&amp;design/PTE | PTE_P值趋势 | 29181 | kdw_log.dwd_log_functionalpanelwallparams |
| 191 | Activation | floor plan&amp;design/PTE | PTE_P值趋势 | 29181 | kdw_log.dwd_log_bimcreatelevelpanelconfirm |
| 192 | Activation | floor plan&amp;design/PTE | PTE_P值趋势 | 29181 | kdw_dw.dwb_usr_user_s_d |

### floor plan&amp;design/激活路径转化

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 193 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活漏斗 | 28829 | exabrain.dwb_usr_coohom_user_s_d |
| 194 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活漏斗 | 28829 | exabrain.dw_flw_wt_coohomtool_i_d |
| 195 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活漏斗 | 28829 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 196 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活漏斗 | 28829 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 197 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活漏斗 | 28829 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 198 | Activation | floor plan&amp;design/激活路径转化 | 国内-新用户工具激活漏斗 | 26211 | dm_kujiale_newuser_activation_i_w |
| 199 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活转化率 | 29468 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 200 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活转化率 | 29468 | exabrain.dwb_usr_coohom_user_s_d |
| 201 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活转化率 | 29468 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 202 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活转化率 | 29468 | exabrain.dw_flw_wt_coohomtool_i_d |
| 203 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活转化率 | 29468 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 204 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活转化率 | 29468 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 205 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活转化人数 | 29468 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 206 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活转化人数 | 29468 | exabrain.dwb_usr_coohom_user_s_d |
| 207 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活转化人数 | 29468 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 208 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活转化人数 | 29468 | exabrain.dw_flw_wt_coohomtool_i_d |
| 209 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活转化人数 | 29468 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 210 | Activation | floor plan&amp;design/激活路径转化 | Coohom工具激活转化人数 | 29468 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 211 | Activation | floor plan&amp;design/激活路径转化 | Weekly conversion 【sign up -&gt; tool -&gt; render】 | 29629 | exabrain.dwb_usr_coohom_user_s_d |
| 212 | Activation | floor plan&amp;design/激活路径转化 | Weekly conversion 【sign up -&gt; tool -&gt; render】 | 29629 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 213 | Activation | floor plan&amp;design/激活路径转化 | Weekly conversion 【sign up -&gt; tool -&gt; render】 | 29629 | exabrain.dw_flw_wt_coohomtool_i_d |
| 214 | Activation | floor plan&amp;design/激活路径转化 | Weekly conversion 【sign up -&gt; tool -&gt; render】 | 29629 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 215 | Activation | floor plan&amp;design/激活路径转化 | Daily conversion 【sign up -&gt; tool -&gt; render】 | 29629 | exabrain.dwb_usr_coohom_user_s_d |
| 216 | Activation | floor plan&amp;design/激活路径转化 | Daily conversion 【sign up -&gt; tool -&gt; render】 | 29629 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 217 | Activation | floor plan&amp;design/激活路径转化 | Daily conversion 【sign up -&gt; tool -&gt; render】 | 29629 | exabrain.dw_flw_wt_coohomtool_i_d |
| 218 | Activation | floor plan&amp;design/激活路径转化 | Daily conversion 【sign up -&gt; tool -&gt; render】 | 29629 | exabrain.dw_flw_wt_coohomrendering_i_d |

### floor plan&amp;design/有效方案细查

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 219 | Activation | floor plan&amp;design/有效方案细查 | Coohom有效方案占比（过去90天） | 29297 | kdw_log.dwd_log_CoohomTool |
| 220 | Activation | floor plan&amp;design/有效方案细查 | Coohom有效方案占比（过去90天） | 29297 | kdw_dw.dwb_usr_user_s_d |
| 221 | Activation | floor plan&amp;design/有效方案细查 | Coohom有效方案占比（过去90天） | 29297 | kdw_ods.ods_projectdesign_project_design_s_d |
| 222 | Activation | floor plan&amp;design/有效方案细查 | Coohom有效方案占比（过去90天） | 29297 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 223 | Activation | floor plan&amp;design/有效方案细查 | Coohom有效方案占比（过去90天） | 29297 | exabrain.dm_design_effective_design |
| 224 | Activation | floor plan&amp;design/有效方案细查 | Coohom有效方案占比（过去90天） | 29297 | kdw_dw.dws_notation_u1d_coohom_user_info_1_s_d |
| 225 | Activation | floor plan&amp;design/有效方案细查 | 户型绘制方案(有效方案)明细表格（新） | 29915 | kdw_dw.dwb_cntnt_240d_design_plan_s_d |
| 226 | Activation | floor plan&amp;design/有效方案细查 | 户型绘制方案(有效方案)明细表格 | 29490 | kdw_dw.dwb_cntnt_120d_design_plan_s_d |

### floor plan&amp;design/新开始设计弹窗转化

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 227 | Activation | floor plan&amp;design/新开始设计弹窗转化 | 户型绘制方案(有效方案)明细表格 | 29490 |  |

### floor plan&amp;design/户型识别效果评分

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 228 | Activation | floor plan&amp;design/户型识别效果评分 | 户型识别评分明细表格 | 31361 | kdw_dw.dwd_cntnt_maastasks_for_cad_model_scoring_s_d |
| 229 | Activation | floor plan&amp;design/户型识别效果评分 | 户型识别评分明细表格 | 31361 | kdw_ods.ods_maasdata_drawing_set_s_d |
| 230 | Activation | floor plan&amp;design/户型识别效果评分 | 户型识别评分明细表格 | 31361 | kdw_dw.dwd_cntnt_maastasks_for_cad_model_scoring_s_d |
| 231 | Activation | floor plan&amp;design/户型识别效果评分 | 户型识别评分明细表格 | 31361 | kdw_ods.ods_maasdata_drawing_set_s_d |

### floor plan&amp;design/09 识别结果量化指标

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 232 | Activation | floor plan&amp;design/09 识别结果量化指标 | 户型识别评分明细表格 | 31361 |  |

### Conversion_with_cohort

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 233 | Activation | Conversion_with_cohort | 1.周转化（固定参数） | 30380 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 234 | Activation | Conversion_with_cohort | 1.周转化（固定参数） | 30380 | exabrain.dwb_usr_coohom_user_s_d |
| 235 | Activation | Conversion_with_cohort | 1.周转化（固定参数） | 30380 | userinfo.userinfo_prod_tag_bitmap |
| 236 | Activation | Conversion_with_cohort | 1.周转化（固定参数） | 30380 | kdw_dw.dwb_usr_coohom_user_s_d |
| 237 | Activation | Conversion_with_cohort | 1.周转化（固定参数） | 30380 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 238 | Activation | Conversion_with_cohort | 1.周转化（固定参数） | 30380 | exabrain.dw_flw_wt_coohomtool_i_d |
| 239 | Activation | Conversion_with_cohort | 1.周转化（固定参数） | 30380 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 240 | Activation | Conversion_with_cohort | 1.周转化（固定参数） | 30380 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 241 | Activation | Conversion_with_cohort | 2.周转化 （可变面积&amp;模型拖拽次数） | 31126 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 242 | Activation | Conversion_with_cohort | 2.周转化 （可变面积&amp;模型拖拽次数） | 31126 | exabrain.dwb_usr_coohom_user_s_d |
| 243 | Activation | Conversion_with_cohort | 2.周转化 （可变面积&amp;模型拖拽次数） | 31126 | userinfo.userinfo_prod_tag_bitmap |
| 244 | Activation | Conversion_with_cohort | 2.周转化 （可变面积&amp;模型拖拽次数） | 31126 | kdw_dw.dwb_usr_coohom_user_s_d |
| 245 | Activation | Conversion_with_cohort | 2.周转化 （可变面积&amp;模型拖拽次数） | 31126 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 246 | Activation | Conversion_with_cohort | 2.周转化 （可变面积&amp;模型拖拽次数） | 31126 | exabrain.dw_flw_wt_coohomtool_i_d |
| 247 | Activation | Conversion_with_cohort | 2.周转化 （可变面积&amp;模型拖拽次数） | 31126 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 248 | Activation | Conversion_with_cohort | 2.周转化 （可变面积&amp;模型拖拽次数） | 31126 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 249 | Activation | Conversion_with_cohort | 3.周转化 （注册 - 进工具 - 有效户型且有效拖模型 - 渲染） | 31143 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 250 | Activation | Conversion_with_cohort | 3.周转化 （注册 - 进工具 - 有效户型且有效拖模型 - 渲染） | 31143 | exabrain.dwb_usr_coohom_user_s_d |
| 251 | Activation | Conversion_with_cohort | 3.周转化 （注册 - 进工具 - 有效户型且有效拖模型 - 渲染） | 31143 | userinfo.userinfo_prod_tag_bitmap |
| 252 | Activation | Conversion_with_cohort | 3.周转化 （注册 - 进工具 - 有效户型且有效拖模型 - 渲染） | 31143 | kdw_dw.dwb_usr_coohom_user_s_d |
| 253 | Activation | Conversion_with_cohort | 3.周转化 （注册 - 进工具 - 有效户型且有效拖模型 - 渲染） | 31143 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 254 | Activation | Conversion_with_cohort | 3.周转化 （注册 - 进工具 - 有效户型且有效拖模型 - 渲染） | 31143 | exabrain.dw_flw_wt_coohomtool_i_d |
| 255 | Activation | Conversion_with_cohort | 3.周转化 （注册 - 进工具 - 有效户型且有效拖模型 - 渲染） | 31143 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 256 | Activation | Conversion_with_cohort | 3.周转化 （注册 - 进工具 - 有效户型且有效拖模型 - 渲染） | 31143 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 257 | Activation | Conversion_with_cohort | 4.周转化 （注册 - 进工具 - 有效户型 - 渲染） | 31142 | exabrain.dwb_usr_coohom_user_s_d |
| 258 | Activation | Conversion_with_cohort | 4.周转化 （注册 - 进工具 - 有效户型 - 渲染） | 31142 | userinfo.userinfo_prod_tag_bitmap |
| 259 | Activation | Conversion_with_cohort | 4.周转化 （注册 - 进工具 - 有效户型 - 渲染） | 31142 | kdw_dw.dwb_usr_coohom_user_s_d |
| 260 | Activation | Conversion_with_cohort | 4.周转化 （注册 - 进工具 - 有效户型 - 渲染） | 31142 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 261 | Activation | Conversion_with_cohort | 4.周转化 （注册 - 进工具 - 有效户型 - 渲染） | 31142 | exabrain.dw_flw_wt_coohomtool_i_d |
| 262 | Activation | Conversion_with_cohort | 4.周转化 （注册 - 进工具 - 有效户型 - 渲染） | 31142 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 263 | Activation | Conversion_with_cohort | 4.周转化 （注册 - 进工具 - 有效户型 - 渲染） | 31142 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 264 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 265 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | exabrain.dwb_usr_coohom_user_s_d |
| 266 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | kdw_dw.dwb_usr_coohom_user_s_d |
| 267 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 268 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | exabrain.dw_flw_wt_coohomtool_i_d |
| 269 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 270 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 271 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 272 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | exabrain.dwb_usr_coohom_user_s_d |
| 273 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | kdw_dw.dwb_usr_coohom_user_s_d |
| 274 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 275 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | exabrain.dw_flw_wt_coohomtool_i_d |
| 276 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 277 | Activation | Conversion_with_cohort | Weekly Conversion Rate Trend | 31147 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 278 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 279 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | exabrain.dwb_usr_coohom_user_s_d |
| 280 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | kdw_dw.dwb_usr_coohom_user_s_d |
| 281 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 282 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | exabrain.dw_flw_wt_coohomtool_i_d |
| 283 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 284 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 285 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 286 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | exabrain.dwb_usr_coohom_user_s_d |
| 287 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | kdw_dw.dwb_usr_coohom_user_s_d |
| 288 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 289 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | exabrain.dw_flw_wt_coohomtool_i_d |
| 290 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 291 | Activation | Conversion_with_cohort | Daily Conversion Rate Trend | 31147 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 292 | Activation | Conversion_with_cohort | Conversion Rate Trend 指标横向展示 | 31147 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 293 | Activation | Conversion_with_cohort | Conversion Rate Trend 指标横向展示 | 31147 | exabrain.dwb_usr_coohom_user_s_d |
| 294 | Activation | Conversion_with_cohort | Conversion Rate Trend 指标横向展示 | 31147 | kdw_dw.dwb_usr_coohom_user_s_d |
| 295 | Activation | Conversion_with_cohort | Conversion Rate Trend 指标横向展示 | 31147 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 296 | Activation | Conversion_with_cohort | Conversion Rate Trend 指标横向展示 | 31147 | exabrain.dw_flw_wt_coohomtool_i_d |
| 297 | Activation | Conversion_with_cohort | Conversion Rate Trend 指标横向展示 | 31147 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 298 | Activation | Conversion_with_cohort | Conversion Rate Trend 指标横向展示 | 31147 | exabrain.dw_flw_wt_coohomrendering_i_d |

### Conversion_with_cohort/体验专项Metrics

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 299 | Activation | Conversion_with_cohort/体验专项Metrics | Weekly signups &amp; enter tool conv、render conv | 24571 | exabrain.dwb_usr_coohom_user_s_d |
| 300 | Activation | Conversion_with_cohort/体验专项Metrics | Weekly signups &amp; enter tool conv、render conv | 24571 | userinfo.userinfo_prod_tag_bitmap |
| 301 | Activation | Conversion_with_cohort/体验专项Metrics | Weekly signups &amp; enter tool conv、render conv | 24571 | kdw_dw.dwb_usr_coohom_user_s_d |
| 302 | Activation | Conversion_with_cohort/体验专项Metrics | Weekly signups &amp; enter tool conv、render conv | 24571 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 303 | Activation | Conversion_with_cohort/体验专项Metrics | Weekly signups &amp; enter tool conv、render conv | 24571 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 304 | Activation | Conversion_with_cohort/体验专项Metrics | Weekly signups &amp; enter tool conv、render conv | 24571 | exabrain.dw_flw_wt_coohomtool_i_d |
| 305 | Activation | Conversion_with_cohort/体验专项Metrics | Weekly signups &amp; enter tool conv、render conv | 24571 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 306 | Activation | Conversion_with_cohort/体验专项Metrics | Weekly signups &amp; enter tool conv、render conv | 24571 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 307 | Activation | Conversion_with_cohort/体验专项Metrics | New WRU and retention | 17849 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 308 | Activation | Conversion_with_cohort/体验专项Metrics | New WRU and retention | 17849 | exabrain.dwb_usr_coohom_user_s_d |
| 309 | Activation | Conversion_with_cohort/体验专项Metrics | New WRU and retention | 17849 | kdw_dw.dwb_usr_coohom_user_s_d |
| 310 | Activation | Conversion_with_cohort/体验专项Metrics | New WRU and retention | 17849 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 311 | Activation | Conversion_with_cohort/体验专项Metrics | New WRU and retention | 17849 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 312 | Activation | Conversion_with_cohort/体验专项Metrics | 公库面板一次使用率（当周注册新用户） | 32038 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 313 | Activation | Conversion_with_cohort/体验专项Metrics | 公库面板一次使用率（当周注册新用户） | 32038 | kdw_log.dwd_log_yuntumodelafterdrag |
| 314 | Activation | Conversion_with_cohort/体验专项Metrics | 公库面板一次使用率（当周注册新用户） | 32038 | exabrain.dwb_usr_coohom_user_s_d |
| 315 | Activation | Conversion_with_cohort/体验专项Metrics | 公库面板一次使用率（当周注册新用户） | 32038 | userinfo.userinfo_prod_tag_bitmap |
| 316 | Activation | Conversion_with_cohort/体验专项Metrics | 公库面板一次使用率（当周注册新用户） | 32038 | kdw_dw.dwb_usr_coohom_user_s_d |
| 317 | Activation | Conversion_with_cohort/体验专项Metrics | 公库面板一次使用率（当周注册新用户） | 32038 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |

### Conversion_with_cohort/Conversion

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 318 | Activation | Conversion_with_cohort/Conversion | Tool Activation Conversion (Last week) | 29630 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 319 | Activation | Conversion_with_cohort/Conversion | Tool Activation Conversion (Last week) | 29630 | exabrain.dwb_usr_coohom_user_s_d |
| 320 | Activation | Conversion_with_cohort/Conversion | Tool Activation Conversion (Last week) | 29630 | exabrain.dw_flw_wt_coohomtool_i_d |
| 321 | Activation | Conversion_with_cohort/Conversion | Tool Activation Conversion (Last week) | 29630 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 322 | Activation | Conversion_with_cohort/Conversion | Tool Activation Conversion (Last week) | 29630 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 323 | Activation | Conversion_with_cohort/Conversion | Weekly Conversion Rate Trend | 29468 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 324 | Activation | Conversion_with_cohort/Conversion | Weekly Conversion Rate Trend | 29468 | exabrain.dwb_usr_coohom_user_s_d |
| 325 | Activation | Conversion_with_cohort/Conversion | Weekly Conversion Rate Trend | 29468 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 326 | Activation | Conversion_with_cohort/Conversion | Weekly Conversion Rate Trend | 29468 | exabrain.dw_flw_wt_coohomtool_i_d |
| 327 | Activation | Conversion_with_cohort/Conversion | Weekly Conversion Rate Trend | 29468 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 328 | Activation | Conversion_with_cohort/Conversion | Weekly Conversion Rate Trend | 29468 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 329 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Rate Trend | 29468 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 330 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Rate Trend | 29468 | exabrain.dwb_usr_coohom_user_s_d |
| 331 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Rate Trend | 29468 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 332 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Rate Trend | 29468 | exabrain.dw_flw_wt_coohomtool_i_d |
| 333 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Rate Trend | 29468 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 334 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Rate Trend | 29468 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 335 | Activation | Conversion_with_cohort/Conversion | Weekly Conversion Amount Trend | 29468 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 336 | Activation | Conversion_with_cohort/Conversion | Weekly Conversion Amount Trend | 29468 | exabrain.dwb_usr_coohom_user_s_d |
| 337 | Activation | Conversion_with_cohort/Conversion | Weekly Conversion Amount Trend | 29468 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 338 | Activation | Conversion_with_cohort/Conversion | Weekly Conversion Amount Trend | 29468 | exabrain.dw_flw_wt_coohomtool_i_d |
| 339 | Activation | Conversion_with_cohort/Conversion | Weekly Conversion Amount Trend | 29468 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 340 | Activation | Conversion_with_cohort/Conversion | Weekly Conversion Amount Trend | 29468 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 341 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Amount Trend | 29468 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 342 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Amount Trend | 29468 | exabrain.dwb_usr_coohom_user_s_d |
| 343 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Amount Trend | 29468 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 344 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Amount Trend | 29468 | exabrain.dw_flw_wt_coohomtool_i_d |
| 345 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Amount Trend | 29468 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 346 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Amount Trend | 29468 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 347 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Detail | 29772 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 348 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Detail | 29772 | exabrain.dwb_usr_coohom_user_s_d |
| 349 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Detail | 29772 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 350 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Detail | 29772 | exabrain.dw_flw_wt_coohomtool_i_d |
| 351 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Detail | 29772 | exabrain.dm_cntnt_i18n_project_design_s_d |
| 352 | Activation | Conversion_with_cohort/Conversion | Daily Conversion Detail | 29772 | exabrain.dw_flw_wt_coohomrendering_i_d |

### Conversion_with_cohort/Conversion户型转化明细

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 353 | Activation | Conversion_with_cohort/Conversion户型转化明细 | Daily Conversion Detail | 29772 |  |

### Conversion_with_cohort/导入户型转化漏斗

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 354 | Activation | Conversion_with_cohort/导入户型转化漏斗 | coohom左侧栏导入户型漏斗 | 30784 | kdw_log.dwd_log_bimexportdrawing |
| 355 | Activation | Conversion_with_cohort/导入户型转化漏斗 | 户型 - Weekly 导入转化率 | 30786 | kdw_log.dwd_log_bimexportdrawing |
| 356 | Activation | Conversion_with_cohort/导入户型转化漏斗 | 户型 - Weekly 导入转化率 | 30786 | kdw_dw.dwb_usr_coohom_user_s_d |
| 357 | Activation | Conversion_with_cohort/导入户型转化漏斗 | 户型 - Weekly 导入转化率 | 30838 | kdw_log.dwd_log_bimexportdrawing |
| 358 | Activation | Conversion_with_cohort/导入户型转化漏斗 | 户型 - Weekly 导入转化率 | 30838 | kdw_dw.dwb_usr_coohom_user_s_d |
| 359 | Activation | Conversion_with_cohort/导入户型转化漏斗 | 户型 - Weekly 导入转化率 | 30838 | kdw_log.dwd_log_NewCoohomCreate3DProject |
| 360 | Activation | Conversion_with_cohort/导入户型转化漏斗 | 户型 - Weekly 导入转化率 | 30838 | kdw_log.dwd_log_bimexportdrawing |

### Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 361 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily - 工作台 - 导入户型总转化 | 30833 | kdw_log.dwd_log_NewCoohomCreate3DProject |
| 362 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily - 工作台 - 导入户型总转化 | 30833 | kdw_log.dwd_log_bimexportdrawing |
| 363 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily - 工作台 - 导入户型总转化 | 30833 | kdw_dw.dwb_usr_coohom_user_s_d |
| 364 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Weekly - 工作台 - 导入户型总转化 | 30832 | kdw_log.dwd_log_NewCoohomCreate3DProject |
| 365 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Weekly - 工作台 - 导入户型总转化 | 30832 | kdw_log.dwd_log_bimexportdrawing |
| 366 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Weekly - 工作台 - 导入户型总转化 | 30832 | kdw_dw.dwb_usr_coohom_user_s_d |
| 367 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom工作台分步骤转化率（总用户） | 30833 | kdw_log.dwd_log_NewCoohomCreate3DProject |
| 368 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom工作台分步骤转化率（总用户） | 30833 | kdw_log.dwd_log_bimexportdrawing |
| 369 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom工作台分步骤转化率（总用户） | 30833 | kdw_dw.dwb_usr_coohom_user_s_d |
| 370 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom工作台分步骤转化率（当周新注册用户） | 30840 | kdw_log.dwd_log_NewCoohomCreate3DProject |
| 371 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom工作台分步骤转化率（当周新注册用户） | 30840 | kdw_log.dwd_log_bimexportdrawing |
| 372 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom工作台分步骤转化率（当周新注册用户） | 30840 | kdw_dw.dwb_usr_coohom_user_s_d |
| 373 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom工作台分步骤转化用户数（总用户） | 30833 | kdw_log.dwd_log_NewCoohomCreate3DProject |
| 374 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom工作台分步骤转化用户数（总用户） | 30833 | kdw_log.dwd_log_bimexportdrawing |
| 375 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom工作台分步骤转化用户数（总用户） | 30833 | kdw_dw.dwb_usr_coohom_user_s_d |
| 376 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom工作台分步骤转化用户数（当周新注册用户） | 30840 | kdw_log.dwd_log_NewCoohomCreate3DProject |
| 377 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom工作台分步骤转化用户数（当周新注册用户） | 30840 | kdw_log.dwd_log_bimexportdrawing |
| 378 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom工作台分步骤转化用户数（当周新注册用户） | 30840 | kdw_dw.dwb_usr_coohom_user_s_d |
| 379 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily - 左侧栏 - 导入户型总转化 | 30841 | kdw_log.dwd_log_bimexportdrawing |
| 380 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily - 左侧栏 - 导入户型总转化 | 30841 | kdw_dw.dwb_usr_coohom_user_s_d |
| 381 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Weekly - 左侧栏 - 导入户型总转化 | 30843 | kdw_log.dwd_log_bimexportdrawing |
| 382 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Weekly - 左侧栏 - 导入户型总转化 | 30843 | kdw_dw.dwb_usr_coohom_user_s_d |
| 383 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom左侧栏分步骤转化率（总用户） | 30841 | kdw_log.dwd_log_bimexportdrawing |
| 384 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom左侧栏分步骤转化率（总用户） | 30841 | kdw_dw.dwb_usr_coohom_user_s_d |
| 385 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom左侧栏分步骤转化率（当周新注册用户） | 30842 | kdw_log.dwd_log_bimexportdrawing |
| 386 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom左侧栏分步骤转化率（当周新注册用户） | 30842 | kdw_dw.dwb_usr_coohom_user_s_d |
| 387 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom左侧栏分步骤转化用户数（总用户） | 30841 | kdw_log.dwd_log_bimexportdrawing |
| 388 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom左侧栏分步骤转化用户数（总用户） | 30841 | kdw_dw.dwb_usr_coohom_user_s_d |
| 389 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom左侧栏分步骤转化用户数（当周新注册用户） | 30842 | kdw_log.dwd_log_bimexportdrawing |
| 390 | Activation | Conversion_with_cohort/导入户型转化漏斗/工作台导入户型转化 | Daily coohom左侧栏分步骤转化用户数（当周新注册用户） | 30842 | kdw_dw.dwb_usr_coohom_user_s_d |

### Conversion_with_cohort/C端总体Conversion

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 391 | Activation | Conversion_with_cohort/C端总体Conversion | 具体周转化 | 31732 | exabrain.dwb_usr_coohom_user_s_d |
| 392 | Activation | Conversion_with_cohort/C端总体Conversion | 具体周转化 | 31732 | userinfo.userinfo_prod_tag_bitmap |
| 393 | Activation | Conversion_with_cohort/C端总体Conversion | 具体周转化 | 31732 | kdw_dw.dwb_usr_coohom_qhdi_s_d |
| 394 | Activation | Conversion_with_cohort/C端总体Conversion | 具体周转化 | 31732 | exabrain.dw_flw_wt_coohomtool_i_d |
| 395 | Activation | Conversion_with_cohort/C端总体Conversion | 具体周转化 | 31732 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 396 | Activation | Conversion_with_cohort/C端总体Conversion | 具体周转化 | 31732 | exabrain.dwb_coohom_user_visit_register_i_d |
| 397 | Activation | Conversion_with_cohort/C端总体Conversion | Weekly Conversion Rate Trend | 31733 | exabrain.dwb_usr_coohom_user_s_d |
| 398 | Activation | Conversion_with_cohort/C端总体Conversion | Weekly Conversion Rate Trend | 31733 | userinfo.userinfo_prod_tag_bitmap |
| 399 | Activation | Conversion_with_cohort/C端总体Conversion | Weekly Conversion Rate Trend | 31733 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 400 | Activation | Conversion_with_cohort/C端总体Conversion | Weekly Conversion Rate Trend | 31733 | exabrain.dw_flw_wt_coohomtool_i_d |
| 401 | Activation | Conversion_with_cohort/C端总体Conversion | Weekly Conversion Rate Trend | 31733 | dws_coohom_trd_daily_toc_invoice_s_d |
| 402 | Activation | Conversion_with_cohort/C端总体Conversion | Weekly Conversion Rate Trend | 31733 | exabrain.dwb_coohom_user_visit_register_i_d |
| 403 | Activation | Conversion_with_cohort/C端总体Conversion | Weekly Conversion Rate Trend | 31733 | exabrain.dwb_usr_coohom_user_s_d |
| 404 | Activation | Conversion_with_cohort/C端总体Conversion | Weekly Conversion Rate Trend | 31733 | userinfo.userinfo_prod_tag_bitmap |
| 405 | Activation | Conversion_with_cohort/C端总体Conversion | Weekly Conversion Rate Trend | 31733 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 406 | Activation | Conversion_with_cohort/C端总体Conversion | Weekly Conversion Rate Trend | 31733 | exabrain.dw_flw_wt_coohomtool_i_d |
| 407 | Activation | Conversion_with_cohort/C端总体Conversion | Weekly Conversion Rate Trend | 31733 | dws_coohom_trd_daily_toc_invoice_s_d |
| 408 | Activation | Conversion_with_cohort/C端总体Conversion | Weekly Conversion Rate Trend | 31733 | exabrain.dwb_coohom_user_visit_register_i_d |
| 409 | Activation | Conversion_with_cohort/C端总体Conversion | Conversion Rate Trend | 31733 | exabrain.dwb_usr_coohom_user_s_d |
| 410 | Activation | Conversion_with_cohort/C端总体Conversion | Conversion Rate Trend | 31733 | userinfo.userinfo_prod_tag_bitmap |
| 411 | Activation | Conversion_with_cohort/C端总体Conversion | Conversion Rate Trend | 31733 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 412 | Activation | Conversion_with_cohort/C端总体Conversion | Conversion Rate Trend | 31733 | exabrain.dw_flw_wt_coohomtool_i_d |
| 413 | Activation | Conversion_with_cohort/C端总体Conversion | Conversion Rate Trend | 31733 | dws_coohom_trd_daily_toc_invoice_s_d |
| 414 | Activation | Conversion_with_cohort/C端总体Conversion | Conversion Rate Trend | 31733 | exabrain.dwb_coohom_user_visit_register_i_d |
| 415 | Activation | Conversion_with_cohort/C端总体Conversion | 阶段时间内平均指标数据 | 31740 | exabrain.dwb_usr_coohom_user_s_d |
| 416 | Activation | Conversion_with_cohort/C端总体Conversion | 阶段时间内平均指标数据 | 31740 | userinfo.userinfo_prod_tag_bitmap |
| 417 | Activation | Conversion_with_cohort/C端总体Conversion | 阶段时间内平均指标数据 | 31740 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 418 | Activation | Conversion_with_cohort/C端总体Conversion | 阶段时间内平均指标数据 | 31740 | exabrain.dw_flw_wt_coohomtool_i_d |
| 419 | Activation | Conversion_with_cohort/C端总体Conversion | 阶段时间内平均指标数据 | 31740 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 420 | Activation | Conversion_with_cohort/C端总体Conversion | 阶段时间内平均指标数据 | 31740 | exabrain.dwb_coohom_user_visit_register_i_d |
| 421 | Activation | Conversion_with_cohort/C端总体Conversion | Conversion Rate Trend | 31764 | exabrain.dwb_usr_coohom_user_s_d |
| 422 | Activation | Conversion_with_cohort/C端总体Conversion | Conversion Rate Trend | 31764 | userinfo.userinfo_prod_tag_bitmap |
| 423 | Activation | Conversion_with_cohort/C端总体Conversion | Conversion Rate Trend | 31764 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 424 | Activation | Conversion_with_cohort/C端总体Conversion | Conversion Rate Trend | 31764 | exabrain.dw_flw_wt_coohomtool_i_d |
| 425 | Activation | Conversion_with_cohort/C端总体Conversion | Conversion Rate Trend | 31764 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 426 | Activation | Conversion_with_cohort/C端总体Conversion | Conversion Rate Trend | 31764 | exabrain.dwb_coohom_user_visit_register_i_d |

### Conversion_with_cohort/C端总体Conversion/工具行为细化

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 427 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | Weekly Conversion Rate Trend | 31733 | exabrain.dwb_usr_coohom_user_s_d |
| 428 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | Weekly Conversion Rate Trend | 31733 | userinfo.userinfo_prod_tag_bitmap |
| 429 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | Weekly Conversion Rate Trend | 31733 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 430 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | Weekly Conversion Rate Trend | 31733 | exabrain.dw_flw_wt_coohomtool_i_d |
| 431 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | Weekly Conversion Rate Trend | 31733 | dws_coohom_trd_daily_toc_invoice_s_d |
| 432 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | Weekly Conversion Rate Trend | 31733 | exabrain.dwb_coohom_user_visit_register_i_d |
| 433 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | Weekly Conversion Rate Trend | 31733 | exabrain.dwb_usr_coohom_user_s_d |
| 434 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | Weekly Conversion Rate Trend | 31733 | userinfo.userinfo_prod_tag_bitmap |
| 435 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | Weekly Conversion Rate Trend | 31733 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 436 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | Weekly Conversion Rate Trend | 31733 | exabrain.dw_flw_wt_coohomtool_i_d |
| 437 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | Weekly Conversion Rate Trend | 31733 | dws_coohom_trd_daily_toc_invoice_s_d |
| 438 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | Weekly Conversion Rate Trend | 31733 | exabrain.dwb_coohom_user_visit_register_i_d |
| 439 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | 阶段时间内平均指标数据 | 31740 | exabrain.dwb_usr_coohom_user_s_d |
| 440 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | 阶段时间内平均指标数据 | 31740 | userinfo.userinfo_prod_tag_bitmap |
| 441 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | 阶段时间内平均指标数据 | 31740 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 442 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | 阶段时间内平均指标数据 | 31740 | exabrain.dw_flw_wt_coohomtool_i_d |
| 443 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | 阶段时间内平均指标数据 | 31740 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 444 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | 阶段时间内平均指标数据 | 31740 | exabrain.dwb_coohom_user_visit_register_i_d |
| 445 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 周平均 - 进入工具 | 31745 | exabrain.dwb_usr_coohom_user_s_d |
| 446 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 周平均 - 进入工具 | 31745 | userinfo.userinfo_prod_tag_bitmap |
| 447 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 周平均 - 进入工具 | 31745 | exabrain.dw_flw_wt_coohomtool_i_d |
| 448 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 周平均 - 进入工具 | 31745 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 449 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 周平均 - 进入工具 | 31745 | kdw_dw.dws_coohom_usr_weekly_activation_label_by_region_s_d |
| 450 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 周平均 - 新签 | 31746 | exabrain.dwb_usr_coohom_user_s_d |
| 451 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 周平均 - 新签 | 31746 | userinfo.userinfo_prod_tag_bitmap |
| 452 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 周平均 - 新签 | 31746 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 453 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 周平均 - 新签 | 31746 | exabrain.dw_flw_wt_coohomtool_i_d |
| 454 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 周平均 - 新签 | 31746 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 455 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 周平均 - 新签 | 31746 | kdw_dw.dws_coohom_usr_weekly_activation_label_by_region_s_d |
| 456 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 | 31743 | exabrain.dwb_usr_coohom_user_s_d |
| 457 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 | 31743 | userinfo.userinfo_prod_tag_bitmap |
| 458 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 | 31743 | kdw_dw.dwb_usr_coohom_qhdi_s_d |
| 459 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 | 31743 | exabrain.dw_flw_wt_coohomtool_i_d |
| 460 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 | 31743 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 461 | Activation | Conversion_with_cohort/C端总体Conversion/工具行为细化 | C段总漏斗 明细总数据 | 31743 | dws_coohom_usr_weekly_activation_label_by_region_s_d |

### Model/Key Metrics/模型激活率 - Model Activation

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 462 | Activation | Model/Key Metrics/模型激活率 - Model Activation | 注册模型激活漏斗 | 31635 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 463 | Activation | Model/Key Metrics/模型激活率 - Model Activation | 注册模型激活漏斗 | 31635 | exabrain.dwb_usr_coohom_user_s_d |
| 464 | Activation | Model/Key Metrics/模型激活率 - Model Activation | 注册模型激活漏斗 | 31635 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 465 | Activation | Model/Key Metrics/模型激活率 - Model Activation | 注册模型激活漏斗 转化率 | 31635 | kdw_log.dwd_log_yuntuModelAfterDrag |
| 466 | Activation | Model/Key Metrics/模型激活率 - Model Activation | 注册模型激活漏斗 转化率 | 31635 | exabrain.dwb_usr_coohom_user_s_d |
| 467 | Activation | Model/Key Metrics/模型激活率 - Model Activation | 注册模型激活漏斗 转化率 | 31635 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |

### Model/Key Metrics/模型打开/使用率

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 468 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗（coohom_newleftbar_clickfeature） | 31659 | kdw_log.dwd_log_coohom_newleftbar_clickfeature |
| 469 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗（coohom_newleftbar_clickfeature） | 31659 | kdw_log.dwd_log_yuntuModelListClick |
| 470 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗（coohom_newleftbar_clickfeature） | 31659 | exabrain.dwb_usr_coohom_user_s_d |
| 471 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗（coohom_newleftbar_clickfeature） | 31659 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 472 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗（coohom_newleftbar_clickfeature） | 31659 | kdw_log.dwd_log_coohom_newleftbar_clickfeature |
| 473 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗（coohom_newleftbar_clickfeature） | 31659 | kdw_log.dwd_log_yuntuModelListClick |
| 474 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗（coohom_newleftbar_clickfeature） | 31659 | exabrain.dwb_usr_coohom_user_s_d |
| 475 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗（coohom_newleftbar_clickfeature） | 31659 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 476 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗（yuntupubliclibrarytracer） | 31665 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 477 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗（yuntupubliclibrarytracer） | 31665 | kdw_log.dwd_log_yuntuModelListClick |
| 478 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗（yuntupubliclibrarytracer） | 31665 | exabrain.dwb_usr_coohom_user_s_d |
| 479 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗（yuntupubliclibrarytracer） | 31665 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 480 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗 （yuntupubliclibrarytracer） | 31665 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 481 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗 （yuntupubliclibrarytracer） | 31665 | kdw_log.dwd_log_yuntuModelListClick |
| 482 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗 （yuntupubliclibrarytracer） | 31665 | exabrain.dwb_usr_coohom_user_s_d |
| 483 | Activation | Model/Key Metrics/模型打开/使用率 | 模型打开&amp;使用率漏斗 （yuntupubliclibrarytracer） | 31665 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |

### Model/Key Metrics/模型网页端指标

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 484 | Activation | Model/Key Metrics/模型网页端指标 | 模型打开&amp;使用率漏斗 （yuntupubliclibrarytracer） | 31665 |  |

### Model/Key Metrics/模型点击位次

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 485 | Activation | Model/Key Metrics/模型点击位次 | 类目搜索平均点击位次（月维度） | 31423 | sts_coohom_commom_model_search_aci_by_request |
| 486 | Activation | Model/Key Metrics/模型点击位次 | 关键词搜索平均点击位次（月维度） | 30756 | sts_coohom_commom_model_search_aci_by_request |
| 487 | Activation | Model/Key Metrics/模型点击位次 | 类目搜索平均点击位次（月维度）（带筛选） | 32023 | kdw_log.dwd_log_yuntumodellistclick |
| 488 | Activation | Model/Key Metrics/模型点击位次 | 类目搜索平均点击位次（月维度）（带筛选） | 32023 | kdw_log.dwd_log_searchi18nbrandgoodsv2 |
| 489 | Activation | Model/Key Metrics/模型点击位次 | 类目搜索平均点击位次（月维度）（带筛选） | 32023 | exabrain.dwb_usr_coohom_user_s_d |
| 490 | Activation | Model/Key Metrics/模型点击位次 | 类目搜索平均点击位次（月维度）（带筛选） | 32023 | kdw_log.dwd_log_yuntumodellistclick |
| 491 | Activation | Model/Key Metrics/模型点击位次 | 类目搜索平均点击位次（月维度）（带筛选） | 32023 | kdw_log.dwd_log_searchi18nbrandgoodsv2 |
| 492 | Activation | Model/Key Metrics/模型点击位次 | 类目搜索平均点击位次（月维度）（带筛选） | 32023 | exabrain.dwb_usr_coohom_user_s_d |

### Model/Model Click

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 493 | Activation | Model/Model Click | Model Click pv&amp;uv | 30058 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 494 | Activation | Model/Model Click | Model Click pv&amp;uv | 30058 | kdw_log.dwd_log_yuntuModelListClick |
| 495 | Activation | Model/Model Click | Model Click pv&amp;uv | 30058 | exabrain.dwb_usr_coohom_user_s_d |
| 496 | Activation | Model/Model Click | Model Click pv&amp;uv | 30058 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 497 | Activation | Model/Model Click | Model Click Total pv&amp;uv | 30086 | kdw_log.dwd_log_yuntuModelListClick |
| 498 | Activation | Model/Model Click | Model Click Total pv&amp;uv | 30086 | exabrain.dwb_usr_coohom_user_s_d |
| 499 | Activation | Model/Model Click | Model Click Total pv&amp;uv | 30086 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |

### Model/Model Click/模型总点击率 进入-点击模型

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 500 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 模型总点击率（进入公库-点击模型） - 所有条件随页面参数动态配置 | 31941 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 501 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 模型总点击率（进入公库-点击模型） - 所有条件随页面参数动态配置 | 31941 | kdw_log.dwd_log_yuntuModelListClick |
| 502 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 模型总点击率（进入公库-点击模型） - 所有条件随页面参数动态配置 | 31941 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 503 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 模型总点击率（进入公库-点击模型） - 所有条件随页面参数动态配置 | 31941 | exabrain.dwb_usr_coohom_user_s_d |
| 504 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 模型总点击率（进入公库-点击模型） - 所有条件随页面参数动态配置 | 31941 | kdw_dw.dwb_usr_coohom_user_s_d |
| 505 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 模型总点击率（进入公库-点击模型） - 所有条件随页面参数动态配置 | 31941 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 506 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 注册用户分locale - daily | 31954 | kdw_dw.dwb_usr_coohom_user_s_d |
| 507 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【所有lang = en_IN用户】模型总点击率（进入公库-点击模型） | 31941 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 508 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【所有lang = en_IN用户】模型总点击率（进入公库-点击模型） | 31941 | kdw_log.dwd_log_yuntuModelListClick |
| 509 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【所有lang = en_IN用户】模型总点击率（进入公库-点击模型） | 31941 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 510 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【所有lang = en_IN用户】模型总点击率（进入公库-点击模型） | 31941 | exabrain.dwb_usr_coohom_user_s_d |
| 511 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【所有lang = en_IN用户】模型总点击率（进入公库-点击模型） | 31941 | kdw_dw.dwb_usr_coohom_user_s_d |
| 512 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【所有lang = en_IN用户】模型总点击率（进入公库-点击模型） | 31941 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 513 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【新注册用户&amp;lang = en_IN】模型总点击率（进入公库-点击模型） | 31941 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 514 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【新注册用户&amp;lang = en_IN】模型总点击率（进入公库-点击模型） | 31941 | kdw_log.dwd_log_yuntuModelListClick |
| 515 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【新注册用户&amp;lang = en_IN】模型总点击率（进入公库-点击模型） | 31941 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 516 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【新注册用户&amp;lang = en_IN】模型总点击率（进入公库-点击模型） | 31941 | exabrain.dwb_usr_coohom_user_s_d |
| 517 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【新注册用户&amp;lang = en_IN】模型总点击率（进入公库-点击模型） | 31941 | kdw_dw.dwb_usr_coohom_user_s_d |
| 518 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【新注册用户&amp;lang = en_IN】模型总点击率（进入公库-点击模型） | 31941 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 519 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【所有lang = en_IN用户】模型总点击率（进入公库-点击本地化India模型） | 31941 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 520 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【所有lang = en_IN用户】模型总点击率（进入公库-点击本地化India模型） | 31941 | kdw_log.dwd_log_yuntuModelListClick |
| 521 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【所有lang = en_IN用户】模型总点击率（进入公库-点击本地化India模型） | 31941 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 522 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【所有lang = en_IN用户】模型总点击率（进入公库-点击本地化India模型） | 31941 | exabrain.dwb_usr_coohom_user_s_d |
| 523 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【所有lang = en_IN用户】模型总点击率（进入公库-点击本地化India模型） | 31941 | kdw_dw.dwb_usr_coohom_user_s_d |
| 524 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【所有lang = en_IN用户】模型总点击率（进入公库-点击本地化India模型） | 31941 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 525 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【新注册用户&amp;lang = en_IN】模型总点击率（进入公库-点击本地化India模型） | 31941 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 526 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【新注册用户&amp;lang = en_IN】模型总点击率（进入公库-点击本地化India模型） | 31941 | kdw_log.dwd_log_yuntuModelListClick |
| 527 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【新注册用户&amp;lang = en_IN】模型总点击率（进入公库-点击本地化India模型） | 31941 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 528 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【新注册用户&amp;lang = en_IN】模型总点击率（进入公库-点击本地化India模型） | 31941 | exabrain.dwb_usr_coohom_user_s_d |
| 529 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【新注册用户&amp;lang = en_IN】模型总点击率（进入公库-点击本地化India模型） | 31941 | kdw_dw.dwb_usr_coohom_user_s_d |
| 530 | Activation | Model/Model Click/模型总点击率 进入-点击模型 | 【新注册用户&amp;lang = en_IN】模型总点击率（进入公库-点击本地化India模型） | 31941 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |

### Model/Model Click/模型点击pv&amp;uv

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 531 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 31942 | kdw_log.dwd_log_yuntuModelListClick |
| 532 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 31942 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 533 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 31942 | exabrain.dwb_usr_coohom_user_s_d |
| 534 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 31942 | kdw_dw.dwb_usr_coohom_user_s_d |
| 535 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 31942 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 536 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 31942 | kdw_log.dwd_log_yuntuModelListClick |
| 537 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 31942 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 538 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 31942 | exabrain.dwb_usr_coohom_user_s_d |
| 539 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 31942 | kdw_dw.dwb_usr_coohom_user_s_d |
| 540 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 31942 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 541 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户】模型点击指标 | 31942 | kdw_log.dwd_log_yuntuModelListClick |
| 542 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户】模型点击指标 | 31942 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 543 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_user_s_d |
| 544 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户】模型点击指标 | 31942 | kdw_dw.dwb_usr_coohom_user_s_d |
| 545 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 546 | Activation | Model/Model Click/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN】模型点击指标 | 31942 | kdw_log.dwd_log_yuntuModelListClick |
| 547 | Activation | Model/Model Click/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN】模型点击指标 | 31942 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 548 | Activation | Model/Model Click/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_user_s_d |
| 549 | Activation | Model/Model Click/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN】模型点击指标 | 31942 | kdw_dw.dwb_usr_coohom_user_s_d |
| 550 | Activation | Model/Model Click/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 551 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击指标 | 31942 | kdw_log.dwd_log_yuntuModelListClick |
| 552 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击指标 | 31942 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 553 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_user_s_d |
| 554 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击指标 | 31942 | kdw_dw.dwb_usr_coohom_user_s_d |
| 555 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 556 | Activation | Model/Model Click/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN&amp;本地化模型】模型点击指标 | 31942 | kdw_log.dwd_log_yuntuModelListClick |
| 557 | Activation | Model/Model Click/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN&amp;本地化模型】模型点击指标 | 31942 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 558 | Activation | Model/Model Click/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN&amp;本地化模型】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_user_s_d |
| 559 | Activation | Model/Model Click/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN&amp;本地化模型】模型点击指标 | 31942 | kdw_dw.dwb_usr_coohom_user_s_d |
| 560 | Activation | Model/Model Click/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN&amp;本地化模型】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 561 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击 topN - 所有条件随页面参数动态配置 | 31944 | kdw_log.dwd_log_yuntuModelListClick |
| 562 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击 topN - 所有条件随页面参数动态配置 | 31944 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 563 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击 topN - 所有条件随页面参数动态配置 | 31944 | exabrain.dwb_usr_coohom_user_s_d |
| 564 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击 topN - 所有条件随页面参数动态配置 | 31944 | kdw_dw.dwb_usr_coohom_user_s_d |
| 565 | Activation | Model/Model Click/模型点击pv&amp;uv | 模型点击 topN - 所有条件随页面参数动态配置 | 31944 | dwb_usr_coohom_qhdi_extended_s_d |
| 566 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击 topN | 31944 | kdw_log.dwd_log_yuntuModelListClick |
| 567 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击 topN | 31944 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 568 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击 topN | 31944 | exabrain.dwb_usr_coohom_user_s_d |
| 569 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击 topN | 31944 | kdw_dw.dwb_usr_coohom_user_s_d |
| 570 | Activation | Model/Model Click/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击 topN | 31944 | dwb_usr_coohom_qhdi_extended_s_d |

### Model/Model Click/Finishes

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 571 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco PV | 30092 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 572 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco PV | 30092 | kdw_log.dwd_log_yuntuModelListClick |
| 573 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco PV | 30092 | kdw_log.dwd_log_decoApplyMaterial |
| 574 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco PV | 30092 | exabrain.dwb_usr_coohom_user_s_d |
| 575 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco PV | 30092 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 576 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco UV | 30092 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 577 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco UV | 30092 | kdw_log.dwd_log_yuntuModelListClick |
| 578 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco UV | 30092 | kdw_log.dwd_log_decoApplyMaterial |
| 579 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco UV | 30092 | exabrain.dwb_usr_coohom_user_s_d |
| 580 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco UV | 30092 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 581 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco PV | 30056 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 582 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco PV | 30056 | kdw_log.dwd_log_yuntuModelListClick |
| 583 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco PV | 30056 | kdw_log.dwd_log_decoApplyMaterial |
| 584 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco PV | 30056 | exabrain.dwb_usr_coohom_user_s_d |
| 585 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco PV | 30056 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 586 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco UV | 30056 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 587 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco UV | 30056 | kdw_log.dwd_log_yuntuModelListClick |
| 588 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco UV | 30056 | kdw_log.dwd_log_decoApplyMaterial |
| 589 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco UV | 30056 | exabrain.dwb_usr_coohom_user_s_d |
| 590 | Activation | Model/Model Click/Finishes | Finishes PublicLibrary&amp;Deco UV | 30056 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |

### Model/Model Click/点击模型次日/次周活跃

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 591 | Activation | Model/Model Click/点击模型次日/次周活跃 | 模型点击次日次周活跃 | 31991 | kdw_log.dwd_log_yuntuModelListClick |
| 592 | Activation | Model/Model Click/点击模型次日/次周活跃 | 模型点击次日次周活跃 | 31991 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 593 | Activation | Model/Model Click/点击模型次日/次周活跃 | 模型点击次日次周活跃 | 31991 | kdw_log.dwd_log_coohomtool |
| 594 | Activation | Model/Model Click/点击模型次日/次周活跃 | 模型点击次日次周活跃 | 31991 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 595 | Activation | Model/Model Click/点击模型次日/次周活跃 | 模型点击次日次周活跃 | 31991 | kdw_log.dwd_log_yuntuModelListClick |
| 596 | Activation | Model/Model Click/点击模型次日/次周活跃 | 模型点击次日次周活跃 | 31991 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 597 | Activation | Model/Model Click/点击模型次日/次周活跃 | 模型点击次日次周活跃 | 31991 | kdw_log.dwd_log_coohomtool |
| 598 | Activation | Model/Model Click/点击模型次日/次周活跃 | 模型点击次日次周活跃 | 31991 | kdw_log.dwd_log_yuntupubliclibrarytracer |

### Model/Model Collect

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 599 | Activation | Model/Model Collect | Model Collect pv&amp;uv | 30100 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 600 | Activation | Model/Model Collect | Model Collect pv&amp;uv | 30100 | kdw_log.dwd_log_yuntuModelListClick |
| 601 | Activation | Model/Model Collect | Model Collect pv&amp;uv | 30100 | exabrain.dwb_usr_coohom_user_s_d |
| 602 | Activation | Model/Model Collect | Model Collect pv&amp;uv | 30100 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 603 | Activation | Model/Model Collect | Model Collect Total pv&amp;uv | 30101 | kdw_log.dwd_log_yuntuModelListClick |
| 604 | Activation | Model/Model Collect | Model Collect Total pv&amp;uv | 30101 | exabrain.dwb_usr_coohom_user_s_d |
| 605 | Activation | Model/Model Collect | Model Collect Total pv&amp;uv | 30101 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 606 | Activation | Model/Model Collect | Model Collect 人均次数的数据分布 | 30525 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 607 | Activation | Model/Model Collect | Model Collect 人均次数的数据分布 | 30525 | kdw_log.dwd_log_yuntuModelListClick |
| 608 | Activation | Model/Model Collect | Model Collect 人均次数的数据分布 | 30525 | exabrain.dwb_usr_coohom_user_s_d |
| 609 | Activation | Model/Model Collect | Model Collect 人均次数的数据分布 | 30525 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 610 | Activation | Model/Model Collect | Model Collect Total 人均次数的数据分布 | 30526 | kdw_log.dwd_log_yuntuModelListClick |
| 611 | Activation | Model/Model Collect | Model Collect Total 人均次数的数据分布 | 30526 | exabrain.dwb_usr_coohom_user_s_d |
| 612 | Activation | Model/Model Collect | Model Collect Total 人均次数的数据分布 | 30526 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |

### Model/Model Drag

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 613 | Activation | Model/Model Drag | Model Drag pv&amp;uv | 30068 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 614 | Activation | Model/Model Drag | Model Drag pv&amp;uv | 30068 | kdw_log.dwd_log_yuntumodelafterdrag |
| 615 | Activation | Model/Model Drag | Model Drag pv&amp;uv | 30068 | exabrain.dwb_usr_coohom_user_s_d |
| 616 | Activation | Model/Model Drag | Model Drag pv&amp;uv | 30068 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 617 | Activation | Model/Model Drag | Model Drag Total pv&amp;uv | 30087 | kdw_log.dwd_log_yuntumodelafterdrag |
| 618 | Activation | Model/Model Drag | Model Drag Total pv&amp;uv | 30087 | exabrain.dwb_usr_coohom_user_s_d |
| 619 | Activation | Model/Model Drag | Model Drag Total pv&amp;uv | 30087 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 620 | Activation | Model/Model Drag | Model Drag pv&amp;uv | 30068 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 621 | Activation | Model/Model Drag | Model Drag pv&amp;uv | 30068 | kdw_log.dwd_log_yuntumodelafterdrag |
| 622 | Activation | Model/Model Drag | Model Drag pv&amp;uv | 30068 | exabrain.dwb_usr_coohom_user_s_d |
| 623 | Activation | Model/Model Drag | Model Drag pv&amp;uv | 30068 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 624 | Activation | Model/Model Drag | Model Drag Total pv&amp;uv | 30087 | kdw_log.dwd_log_yuntumodelafterdrag |
| 625 | Activation | Model/Model Drag | Model Drag Total pv&amp;uv | 30087 | exabrain.dwb_usr_coohom_user_s_d |
| 626 | Activation | Model/Model Drag | Model Drag Total pv&amp;uv | 30087 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 627 | Activation | Model/Model Drag | Model Drag 人均拖拽次数的百分位数分布 | 30523 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 628 | Activation | Model/Model Drag | Model Drag 人均拖拽次数的百分位数分布 | 30523 | kdw_log.dwd_log_yuntumodelafterdrag |
| 629 | Activation | Model/Model Drag | Model Drag 人均拖拽次数的百分位数分布 | 30523 | exabrain.dwb_usr_coohom_user_s_d |
| 630 | Activation | Model/Model Drag | Model Drag 人均拖拽次数的百分位数分布 | 30523 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 631 | Activation | Model/Model Drag | Model Drag 整体百分位数 | 30524 | kdw_log.dwd_log_yuntumodelafterdrag |
| 632 | Activation | Model/Model Drag | Model Drag 整体百分位数 | 30524 | exabrain.dwb_usr_coohom_user_s_d |
| 633 | Activation | Model/Model Drag | Model Drag 整体百分位数 | 30524 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |

### Model/Model Drag/模型总拖拽率 进入-拖拽模型

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 634 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 模型总拖拽率（进入公库 - 拖拽模型）- 所有条件随页面参数动态配置 | 32039 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 635 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 模型总拖拽率（进入公库 - 拖拽模型）- 所有条件随页面参数动态配置 | 32039 | kdw_log.dwd_log_yuntumodelafterdrag |
| 636 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 模型总拖拽率（进入公库 - 拖拽模型）- 所有条件随页面参数动态配置 | 32039 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 637 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 模型总拖拽率（进入公库 - 拖拽模型）- 所有条件随页面参数动态配置 | 32039 | exabrain.dwb_usr_coohom_user_s_d |
| 638 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 模型总拖拽率（进入公库 - 拖拽模型）- 所有条件随页面参数动态配置 | 32039 | kdw_dw.dwb_usr_coohom_user_s_d |
| 639 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 模型总拖拽率（进入公库 - 拖拽模型）- 所有条件随页面参数动态配置 | 32039 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 640 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 注册用户分locale - daily | 31954 | kdw_dw.dwb_usr_coohom_user_s_d |
| 641 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 所有lang = en_IN用户】模型总拖拽率（进入公库-拖拽模型） | 32039 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 642 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 所有lang = en_IN用户】模型总拖拽率（进入公库-拖拽模型） | 32039 | kdw_log.dwd_log_yuntumodelafterdrag |
| 643 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 所有lang = en_IN用户】模型总拖拽率（进入公库-拖拽模型） | 32039 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 644 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 所有lang = en_IN用户】模型总拖拽率（进入公库-拖拽模型） | 32039 | exabrain.dwb_usr_coohom_user_s_d |
| 645 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 所有lang = en_IN用户】模型总拖拽率（进入公库-拖拽模型） | 32039 | kdw_dw.dwb_usr_coohom_user_s_d |
| 646 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 所有lang = en_IN用户】模型总拖拽率（进入公库-拖拽模型） | 32039 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 647 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【新注册用户&amp;lang = en_IN】模型总拖拽率（进入公库-拖拽模型） | 32039 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 648 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【新注册用户&amp;lang = en_IN】模型总拖拽率（进入公库-拖拽模型） | 32039 | kdw_log.dwd_log_yuntumodelafterdrag |
| 649 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【新注册用户&amp;lang = en_IN】模型总拖拽率（进入公库-拖拽模型） | 32039 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 650 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【新注册用户&amp;lang = en_IN】模型总拖拽率（进入公库-拖拽模型） | 32039 | exabrain.dwb_usr_coohom_user_s_d |
| 651 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【新注册用户&amp;lang = en_IN】模型总拖拽率（进入公库-拖拽模型） | 32039 | kdw_dw.dwb_usr_coohom_user_s_d |
| 652 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【新注册用户&amp;lang = en_IN】模型总拖拽率（进入公库-拖拽模型） | 32039 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 653 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【所有lang = en_IN用户】模型总拖拽率（进入公库-拖拽本地化India模型） | 32039 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 654 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【所有lang = en_IN用户】模型总拖拽率（进入公库-拖拽本地化India模型） | 32039 | kdw_log.dwd_log_yuntumodelafterdrag |
| 655 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【所有lang = en_IN用户】模型总拖拽率（进入公库-拖拽本地化India模型） | 32039 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 656 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【所有lang = en_IN用户】模型总拖拽率（进入公库-拖拽本地化India模型） | 32039 | exabrain.dwb_usr_coohom_user_s_d |
| 657 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【所有lang = en_IN用户】模型总拖拽率（进入公库-拖拽本地化India模型） | 32039 | kdw_dw.dwb_usr_coohom_user_s_d |
| 658 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【所有lang = en_IN用户】模型总拖拽率（进入公库-拖拽本地化India模型） | 32039 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 659 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【新注册用户&amp;lang = en_IN】模型总拖拽率（进入公库-拖拽本地化India模） | 32039 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 660 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【新注册用户&amp;lang = en_IN】模型总拖拽率（进入公库-拖拽本地化India模） | 32039 | kdw_log.dwd_log_yuntumodelafterdrag |
| 661 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【新注册用户&amp;lang = en_IN】模型总拖拽率（进入公库-拖拽本地化India模） | 32039 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 662 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【新注册用户&amp;lang = en_IN】模型总拖拽率（进入公库-拖拽本地化India模） | 32039 | exabrain.dwb_usr_coohom_user_s_d |
| 663 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【新注册用户&amp;lang = en_IN】模型总拖拽率（进入公库-拖拽本地化India模） | 32039 | kdw_dw.dwb_usr_coohom_user_s_d |
| 664 | Activation | Model/Model Drag/模型总拖拽率 进入-拖拽模型 | 【新注册用户&amp;lang = en_IN】模型总拖拽率（进入公库-拖拽本地化India模） | 32039 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |

### Model/Model Category Click

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 665 | Activation | Model/Model Category Click | Model Category Click pv&amp;uv | 30070 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 666 | Activation | Model/Model Category Click | Model Category Click pv&amp;uv | 30070 | kdw_log.dwd_log_yuntuModelListOperation |
| 667 | Activation | Model/Model Category Click | Model Category Click pv&amp;uv | 30070 | exabrain.dwb_usr_coohom_user_s_d |
| 668 | Activation | Model/Model Category Click | Model Category Click pv&amp;uv | 30070 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 669 | Activation | Model/Model Category Click | Model Category Click Total pv&amp;uv | 30088 | kdw_log.dwd_log_yuntuModelListOperation |
| 670 | Activation | Model/Model Category Click | Model Category Click Total pv&amp;uv | 30088 | exabrain.dwb_usr_coohom_user_s_d |
| 671 | Activation | Model/Model Category Click | Model Category Click Total pv&amp;uv | 30088 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |

### Model/Model Search

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 672 | Activation | Model/Model Search | Model Search Total pv&amp;uv | 30094 | kdw_log.dwd_log_yuntuModelListOperation |
| 673 | Activation | Model/Model Search | Model Search Total pv&amp;uv | 30094 | exabrain.dwb_usr_coohom_user_s_d |
| 674 | Activation | Model/Model Search | Model Search Total pv&amp;uv | 30094 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |

### Model/Find → Click Model

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 675 | Activation | Model/Find → Click Model | 【A】Daily SubCategory&amp;Search -&gt; ClickModel Event Count | 29737 | kdw_log.dwd_log_yuntuModelListOperation |
| 676 | Activation | Model/Find → Click Model | 【A】Daily SubCategory&amp;Search -&gt; ClickModel Event Count | 29737 | kdw_log.dwd_log_yuntuModelListClick |
| 677 | Activation | Model/Find → Click Model | 【A】Daily SubCategory&amp;Search -&gt; ClickModel Event Count | 29737 | exabrain.dwb_usr_coohom_user_s_d |
| 678 | Activation | Model/Find → Click Model | 【A】Weekly SubCategory&amp;Search -&gt; ClickModel Event Count | 29737 | kdw_log.dwd_log_yuntuModelListOperation |
| 679 | Activation | Model/Find → Click Model | 【A】Weekly SubCategory&amp;Search -&gt; ClickModel Event Count | 29737 | kdw_log.dwd_log_yuntuModelListClick |
| 680 | Activation | Model/Find → Click Model | 【A】Weekly SubCategory&amp;Search -&gt; ClickModel Event Count | 29737 | exabrain.dwb_usr_coohom_user_s_d |
| 681 | Activation | Model/Find → Click Model | 【B】Daily SubCategory&amp;Search ClickModelRate | 29737 | kdw_log.dwd_log_yuntuModelListOperation |
| 682 | Activation | Model/Find → Click Model | 【B】Daily SubCategory&amp;Search ClickModelRate | 29737 | kdw_log.dwd_log_yuntuModelListClick |
| 683 | Activation | Model/Find → Click Model | 【B】Daily SubCategory&amp;Search ClickModelRate | 29737 | exabrain.dwb_usr_coohom_user_s_d |
| 684 | Activation | Model/Find → Click Model | 【B】Weekly SubCategory&amp;Search ClickModelRate | 29737 | kdw_log.dwd_log_yuntuModelListOperation |
| 685 | Activation | Model/Find → Click Model | 【B】Weekly SubCategory&amp;Search ClickModelRate | 29737 | kdw_log.dwd_log_yuntuModelListClick |
| 686 | Activation | Model/Find → Click Model | 【B】Weekly SubCategory&amp;Search ClickModelRate | 29737 | exabrain.dwb_usr_coohom_user_s_d |
| 687 | Activation | Model/Find → Click Model | 【C】Daily SubCategory&amp;Search Average ClickCnt | 29737 | kdw_log.dwd_log_yuntuModelListOperation |
| 688 | Activation | Model/Find → Click Model | 【C】Daily SubCategory&amp;Search Average ClickCnt | 29737 | kdw_log.dwd_log_yuntuModelListClick |
| 689 | Activation | Model/Find → Click Model | 【C】Daily SubCategory&amp;Search Average ClickCnt | 29737 | exabrain.dwb_usr_coohom_user_s_d |
| 690 | Activation | Model/Find → Click Model | 【C】Weekly SubCategory&amp;Search Average ClickCnt | 29737 | kdw_log.dwd_log_yuntuModelListOperation |
| 691 | Activation | Model/Find → Click Model | 【C】Weekly SubCategory&amp;Search Average ClickCnt | 29737 | kdw_log.dwd_log_yuntuModelListClick |
| 692 | Activation | Model/Find → Click Model | 【C】Weekly SubCategory&amp;Search Average ClickCnt | 29737 | exabrain.dwb_usr_coohom_user_s_d |
| 693 | Activation | Model/Find → Click Model | 【D】Daily SubCategory&amp;Search Decision Time (s) | 29741 | kdw_log.dwd_log_yuntuModelListOperation |
| 694 | Activation | Model/Find → Click Model | 【D】Daily SubCategory&amp;Search Decision Time (s) | 29741 | kdw_log.dwd_log_yuntuModelListClick |
| 695 | Activation | Model/Find → Click Model | 【D】Daily SubCategory&amp;Search Decision Time (s) | 29741 | exabrain.dwb_usr_coohom_user_s_d |
| 696 | Activation | Model/Find → Click Model | 【D】Weekly SubCategory&amp;Search Decision Time (s) | 29741 | kdw_log.dwd_log_yuntuModelListOperation |
| 697 | Activation | Model/Find → Click Model | 【D】Weekly SubCategory&amp;Search Decision Time (s) | 29741 | kdw_log.dwd_log_yuntuModelListClick |
| 698 | Activation | Model/Find → Click Model | 【D】Weekly SubCategory&amp;Search Decision Time (s) | 29741 | exabrain.dwb_usr_coohom_user_s_d |
| 699 | Activation | Model/Find → Click Model | 【E】SubCategory Decision to ClickModel Duration Distribution | 29739 | kdw_log.dwd_log_yuntuModelListOperation |
| 700 | Activation | Model/Find → Click Model | 【E】SubCategory Decision to ClickModel Duration Distribution | 29739 | kdw_log.dwd_log_yuntuModelListClick |
| 701 | Activation | Model/Find → Click Model | 【E】SubCategory Decision to ClickModel Duration Distribution | 29739 | exabrain.dwb_usr_coohom_user_s_d |
| 702 | Activation | Model/Find → Click Model | 【E】Search Decision to ClickModel Duration Distribution | 29739 | kdw_log.dwd_log_yuntuModelListOperation |
| 703 | Activation | Model/Find → Click Model | 【E】Search Decision to ClickModel Duration Distribution | 29739 | kdw_log.dwd_log_yuntuModelListClick |
| 704 | Activation | Model/Find → Click Model | 【E】Search Decision to ClickModel Duration Distribution | 29739 | exabrain.dwb_usr_coohom_user_s_d |
| 705 | Activation | Model/Find → Click Model | 【F】SubCategory&amp;Search细查数据 | 29742 | kdw_log.dwd_log_yuntuModelListOperation |
| 706 | Activation | Model/Find → Click Model | 【F】SubCategory&amp;Search细查数据 | 29742 | kdw_log.dwd_log_yuntuModelListClick |

### Model/Find → Click Model/Find → Drag Model

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 707 | Activation | Model/Find → Click Model/Find → Drag Model | SubCategory&amp;Search DragModel Event Count | 29854 | kdw_log.dwd_log_yuntuModelListOperation |
| 708 | Activation | Model/Find → Click Model/Find → Drag Model | SubCategory&amp;Search DragModel Event Count | 29854 | kdw_log.dwd_log_yuntuModelListClick |
| 709 | Activation | Model/Find → Click Model/Find → Drag Model | SubCategory&amp;Search DragModel Event Count | 29854 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 710 | Activation | Model/Find → Click Model/Find → Drag Model | SubCategory&amp;Search DragModel Event Count | 29854 | exabrain.dwb_usr_coohom_user_s_d |
| 711 | Activation | Model/Find → Click Model/Find → Drag Model | ClickModelRate&amp;DragModelRate | 29854 | kdw_log.dwd_log_yuntuModelListOperation |
| 712 | Activation | Model/Find → Click Model/Find → Drag Model | ClickModelRate&amp;DragModelRate | 29854 | kdw_log.dwd_log_yuntuModelListClick |
| 713 | Activation | Model/Find → Click Model/Find → Drag Model | ClickModelRate&amp;DragModelRate | 29854 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 714 | Activation | Model/Find → Click Model/Find → Drag Model | ClickModelRate&amp;DragModelRate | 29854 | exabrain.dwb_usr_coohom_user_s_d |
| 715 | Activation | Model/Find → Click Model/Find → Drag Model | Model Event Total Num | 29854 | kdw_log.dwd_log_yuntuModelListOperation |
| 716 | Activation | Model/Find → Click Model/Find → Drag Model | Model Event Total Num | 29854 | kdw_log.dwd_log_yuntuModelListClick |
| 717 | Activation | Model/Find → Click Model/Find → Drag Model | Model Event Total Num | 29854 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 718 | Activation | Model/Find → Click Model/Find → Drag Model | Model Event Total Num | 29854 | exabrain.dwb_usr_coohom_user_s_d |
| 719 | Activation | Model/Find → Click Model/Find → Drag Model | Average Num (hover, showDetail, clickModel, dragModel) | 29854 | kdw_log.dwd_log_yuntuModelListOperation |
| 720 | Activation | Model/Find → Click Model/Find → Drag Model | Average Num (hover, showDetail, clickModel, dragModel) | 29854 | kdw_log.dwd_log_yuntuModelListClick |
| 721 | Activation | Model/Find → Click Model/Find → Drag Model | Average Num (hover, showDetail, clickModel, dragModel) | 29854 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 722 | Activation | Model/Find → Click Model/Find → Drag Model | Average Num (hover, showDetail, clickModel, dragModel) | 29854 | exabrain.dwb_usr_coohom_user_s_d |

### Model/Find → Click Model/Language Distribution

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 723 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Query language distribution | 29747 | kdw_log.dwd_log_yuntuModelListOperation |
| 724 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Query language distribution | 29747 | kdw_log.dwd_log_yuntuModelListClick |
| 725 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Query language distribution | 29747 | exabrain.dwb_usr_coohom_user_s_d |
| 726 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Search clickModelRate language distribution | 29747 | kdw_log.dwd_log_yuntuModelListOperation |
| 727 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Search clickModelRate language distribution | 29747 | kdw_log.dwd_log_yuntuModelListClick |
| 728 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Search clickModelRate language distribution | 29747 | exabrain.dwb_usr_coohom_user_s_d |
| 729 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Search by lang | 29747 | kdw_log.dwd_log_yuntuModelListOperation |
| 730 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Search by lang | 29747 | kdw_log.dwd_log_yuntuModelListClick |
| 731 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Search by lang | 29747 | exabrain.dwb_usr_coohom_user_s_d |
| 732 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Search avg clickCnt by lang | 29747 | kdw_log.dwd_log_yuntuModelListOperation |
| 733 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Search avg clickCnt by lang | 29747 | kdw_log.dwd_log_yuntuModelListClick |
| 734 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Search avg clickCnt by lang | 29747 | exabrain.dwb_usr_coohom_user_s_d |
| 735 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Search clickModelRate by lang | 29747 | kdw_log.dwd_log_yuntuModelListOperation |
| 736 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Search clickModelRate by lang | 29747 | kdw_log.dwd_log_yuntuModelListClick |
| 737 | Activation | Model/Find → Click Model/Language Distribution | SubCategory&amp;Search clickModelRate by lang | 29747 | exabrain.dwb_usr_coohom_user_s_d |

### Model/Find → Click Model/Category Distribution

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 738 | Activation | Model/Find → Click Model/Category Distribution | ClickSubCategory Event Count | 29873 | kdw_log.dwd_log_yuntuModelListOperation |
| 739 | Activation | Model/Find → Click Model/Category Distribution | ClickSubCategory Event Count | 29873 | kdw_log.dwd_log_yuntuModelListClick |
| 740 | Activation | Model/Find → Click Model/Category Distribution | ClickSubCategory Event Count | 29873 | kdw_log.dwd_log_yuntuPublicLibraryTracer |
| 741 | Activation | Model/Find → Click Model/Category Distribution | ClickSubCategory Event Count | 29873 | exabrain.dwb_usr_coohom_user_s_d |
| 742 | Activation | Model/Find → Click Model/Category Distribution | ClickSubCategory Event Count | 29873 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 743 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModel Event Count | 29873 | kdw_log.dwd_log_yuntuModelListOperation |
| 744 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModel Event Count | 29873 | kdw_log.dwd_log_yuntuModelListClick |
| 745 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModel Event Count | 29873 | kdw_log.dwd_log_yuntuPublicLibraryTracer |
| 746 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModel Event Count | 29873 | exabrain.dwb_usr_coohom_user_s_d |
| 747 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModel Event Count | 29873 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 748 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModelRate （%） | 29873 | kdw_log.dwd_log_yuntuModelListOperation |
| 749 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModelRate （%） | 29873 | kdw_log.dwd_log_yuntuModelListClick |
| 750 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModelRate （%） | 29873 | kdw_log.dwd_log_yuntuPublicLibraryTracer |
| 751 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModelRate （%） | 29873 | exabrain.dwb_usr_coohom_user_s_d |
| 752 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModelRate （%） | 29873 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 753 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average ClickCnt | 29873 | kdw_log.dwd_log_yuntuModelListOperation |
| 754 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average ClickCnt | 29873 | kdw_log.dwd_log_yuntuModelListClick |
| 755 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average ClickCnt | 29873 | kdw_log.dwd_log_yuntuPublicLibraryTracer |
| 756 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average ClickCnt | 29873 | exabrain.dwb_usr_coohom_user_s_d |
| 757 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average ClickCnt | 29873 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 758 | Activation | Model/Find → Click Model/Category Distribution | SubCategory DragModelRate（%） | 29873 | kdw_log.dwd_log_yuntuModelListOperation |
| 759 | Activation | Model/Find → Click Model/Category Distribution | SubCategory DragModelRate（%） | 29873 | kdw_log.dwd_log_yuntuModelListClick |
| 760 | Activation | Model/Find → Click Model/Category Distribution | SubCategory DragModelRate（%） | 29873 | kdw_log.dwd_log_yuntuPublicLibraryTracer |
| 761 | Activation | Model/Find → Click Model/Category Distribution | SubCategory DragModelRate（%） | 29873 | exabrain.dwb_usr_coohom_user_s_d |
| 762 | Activation | Model/Find → Click Model/Category Distribution | SubCategory DragModelRate（%） | 29873 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 763 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average DragCnt | 29873 | kdw_log.dwd_log_yuntuModelListOperation |
| 764 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average DragCnt | 29873 | kdw_log.dwd_log_yuntuModelListClick |
| 765 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average DragCnt | 29873 | kdw_log.dwd_log_yuntuPublicLibraryTracer |
| 766 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average DragCnt | 29873 | exabrain.dwb_usr_coohom_user_s_d |
| 767 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average DragCnt | 29873 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 768 | Activation | Model/Find → Click Model/Category Distribution | ClickSubCategory Event Count | 29989 | kdw_log.dwd_log_yuntuModelListOperation |
| 769 | Activation | Model/Find → Click Model/Category Distribution | ClickSubCategory Event Count | 29989 | kdw_log.dwd_log_yuntuModelListClick |
| 770 | Activation | Model/Find → Click Model/Category Distribution | ClickSubCategory Event Count | 29989 | kdw_log.dwd_log_yuntuPublicLibraryTracer |
| 771 | Activation | Model/Find → Click Model/Category Distribution | ClickSubCategory Event Count | 29989 | exabrain.dwb_usr_coohom_user_s_d |
| 772 | Activation | Model/Find → Click Model/Category Distribution | ClickSubCategory Event Count | 29989 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 773 | Activation | Model/Find → Click Model/Category Distribution | ClickSubCategory Event Count | 29989 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 774 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModel Event Count | 29989 | kdw_log.dwd_log_yuntuModelListOperation |
| 775 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModel Event Count | 29989 | kdw_log.dwd_log_yuntuModelListClick |
| 776 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModel Event Count | 29989 | kdw_log.dwd_log_yuntuPublicLibraryTracer |
| 777 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModel Event Count | 29989 | exabrain.dwb_usr_coohom_user_s_d |
| 778 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModel Event Count | 29989 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 779 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModel Event Count | 29989 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 780 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModelRate （%） | 29989 | kdw_log.dwd_log_yuntuModelListOperation |
| 781 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModelRate （%） | 29989 | kdw_log.dwd_log_yuntuModelListClick |
| 782 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModelRate （%） | 29989 | kdw_log.dwd_log_yuntuPublicLibraryTracer |
| 783 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModelRate （%） | 29989 | exabrain.dwb_usr_coohom_user_s_d |
| 784 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModelRate （%） | 29989 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 785 | Activation | Model/Find → Click Model/Category Distribution | SubCategory ClickModelRate （%） | 29989 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 786 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average ClickCnt | 29989 | kdw_log.dwd_log_yuntuModelListOperation |
| 787 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average ClickCnt | 29989 | kdw_log.dwd_log_yuntuModelListClick |
| 788 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average ClickCnt | 29989 | kdw_log.dwd_log_yuntuPublicLibraryTracer |
| 789 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average ClickCnt | 29989 | exabrain.dwb_usr_coohom_user_s_d |
| 790 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average ClickCnt | 29989 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 791 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average ClickCnt | 29989 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 792 | Activation | Model/Find → Click Model/Category Distribution | SubCategory DragModelRate（%） | 29989 | kdw_log.dwd_log_yuntuModelListOperation |
| 793 | Activation | Model/Find → Click Model/Category Distribution | SubCategory DragModelRate（%） | 29989 | kdw_log.dwd_log_yuntuModelListClick |
| 794 | Activation | Model/Find → Click Model/Category Distribution | SubCategory DragModelRate（%） | 29989 | kdw_log.dwd_log_yuntuPublicLibraryTracer |
| 795 | Activation | Model/Find → Click Model/Category Distribution | SubCategory DragModelRate（%） | 29989 | exabrain.dwb_usr_coohom_user_s_d |
| 796 | Activation | Model/Find → Click Model/Category Distribution | SubCategory DragModelRate（%） | 29989 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 797 | Activation | Model/Find → Click Model/Category Distribution | SubCategory DragModelRate（%） | 29989 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |
| 798 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average DragCnt | 29989 | kdw_log.dwd_log_yuntuModelListOperation |
| 799 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average DragCnt | 29989 | kdw_log.dwd_log_yuntuModelListClick |
| 800 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average DragCnt | 29989 | kdw_log.dwd_log_yuntuPublicLibraryTracer |
| 801 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average DragCnt | 29989 | exabrain.dwb_usr_coohom_user_s_d |
| 802 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average DragCnt | 29989 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 803 | Activation | Model/Find → Click Model/Category Distribution | SubCategory Average DragCnt | 29989 | kdw_ods.ods_i18nbrandgood_displaycategory_s_d |

### Model/Find → Click Model/两种获取模型途径数据

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 804 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 3种组合方式用户寻找模型方式 周用户数 | 31370 | kdw_log.dwd_log_yuntuModelListOperation |
| 805 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 3种组合方式用户寻找模型方式 周用户数 | 31370 | kdw_log.dwd_log_yuntuModelListClick |
| 806 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 3种组合方式用户寻找模型方式 周用户数 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 807 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 3种组合方式用户寻找模型方式 周用户数 | 31370 | exabrain.dwb_usr_coohom_user_s_d |
| 808 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 3种组合方式用户寻找模型方式 周用户数 | 31370 | exabrain.dw_flw_wt_coohomtool_i_d |
| 809 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 3种组合方式用户寻找模型方式 周用户数 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 810 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 3种组合方式用户寻找模型方式 周用户数 | 31370 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 811 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存率 | 31370 | kdw_log.dwd_log_yuntuModelListOperation |
| 812 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存率 | 31370 | kdw_log.dwd_log_yuntuModelListClick |
| 813 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存率 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 814 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存率 | 31370 | exabrain.dwb_usr_coohom_user_s_d |
| 815 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存率 | 31370 | exabrain.dw_flw_wt_coohomtool_i_d |
| 816 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存率 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 817 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存率 | 31370 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 818 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 模型留存率 | 31370 | kdw_log.dwd_log_yuntuModelListOperation |
| 819 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 模型留存率 | 31370 | kdw_log.dwd_log_yuntuModelListClick |
| 820 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 模型留存率 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 821 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 模型留存率 | 31370 | exabrain.dwb_usr_coohom_user_s_d |
| 822 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 模型留存率 | 31370 | exabrain.dw_flw_wt_coohomtool_i_d |
| 823 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 模型留存率 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 824 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 模型留存率 | 31370 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 825 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 用户付费率 | 31370 | kdw_log.dwd_log_yuntuModelListOperation |
| 826 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 用户付费率 | 31370 | kdw_log.dwd_log_yuntuModelListClick |
| 827 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 用户付费率 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 828 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 用户付费率 | 31370 | exabrain.dwb_usr_coohom_user_s_d |
| 829 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 用户付费率 | 31370 | exabrain.dw_flw_wt_coohomtool_i_d |
| 830 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 用户付费率 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 831 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 用户付费率 | 31370 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 832 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存人数 | 31370 | kdw_log.dwd_log_yuntuModelListOperation |
| 833 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存人数 | 31370 | kdw_log.dwd_log_yuntuModelListClick |
| 834 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存人数 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 835 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存人数 | 31370 | exabrain.dwb_usr_coohom_user_s_d |
| 836 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存人数 | 31370 | exabrain.dw_flw_wt_coohomtool_i_d |
| 837 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存人数 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 838 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 留存人数 | 31370 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 839 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 公库留存人数 | 31370 | kdw_log.dwd_log_yuntuModelListOperation |
| 840 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 公库留存人数 | 31370 | kdw_log.dwd_log_yuntuModelListClick |
| 841 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 公库留存人数 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 842 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 公库留存人数 | 31370 | exabrain.dwb_usr_coohom_user_s_d |
| 843 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 公库留存人数 | 31370 | exabrain.dw_flw_wt_coohomtool_i_d |
| 844 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 公库留存人数 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 845 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 公库留存人数 | 31370 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 846 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 30天内付费人数 | 31370 | kdw_log.dwd_log_yuntuModelListOperation |
| 847 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 30天内付费人数 | 31370 | kdw_log.dwd_log_yuntuModelListClick |
| 848 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 30天内付费人数 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 849 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 30天内付费人数 | 31370 | exabrain.dwb_usr_coohom_user_s_d |
| 850 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 30天内付费人数 | 31370 | exabrain.dw_flw_wt_coohomtool_i_d |
| 851 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 30天内付费人数 | 31370 | kdw_log.dwd_log_yuntupubliclibrarytracer |
| 852 | Activation | Model/Find → Click Model/两种获取模型途径数据 | 30天内付费人数 | 31370 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### Model/Model Tag

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 853 | Activation | Model/Model Tag | 30天内付费人数 | 31370 |  |

### Model/模型点击pv&amp;uv

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 854 | Activation | Model/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 32006 | kdw_log.dwd_log_yuntuModelListClick |
| 855 | Activation | Model/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 32006 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 856 | Activation | Model/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 32006 | exabrain.dwb_usr_coohom_user_s_d |
| 857 | Activation | Model/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 32006 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 858 | Activation | Model/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 32006 | kdw_log.dwd_log_yuntuModelListClick |
| 859 | Activation | Model/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 32006 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 860 | Activation | Model/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 32006 | exabrain.dwb_usr_coohom_user_s_d |
| 861 | Activation | Model/模型点击pv&amp;uv | 模型点击指标 - 所有条件随页面参数动态配置 | 32006 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 862 | Activation | Model/模型点击pv&amp;uv | 【所有lang = en_IN用户】模型点击指标 | 31942 | kdw_log.dwd_log_yuntuModelListClick |
| 863 | Activation | Model/模型点击pv&amp;uv | 【所有lang = en_IN用户】模型点击指标 | 31942 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 864 | Activation | Model/模型点击pv&amp;uv | 【所有lang = en_IN用户】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_user_s_d |
| 865 | Activation | Model/模型点击pv&amp;uv | 【所有lang = en_IN用户】模型点击指标 | 31942 | kdw_dw.dwb_usr_coohom_user_s_d |
| 866 | Activation | Model/模型点击pv&amp;uv | 【所有lang = en_IN用户】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 867 | Activation | Model/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN】模型点击指标 | 31942 | kdw_log.dwd_log_yuntuModelListClick |
| 868 | Activation | Model/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN】模型点击指标 | 31942 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 869 | Activation | Model/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_user_s_d |
| 870 | Activation | Model/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN】模型点击指标 | 31942 | kdw_dw.dwb_usr_coohom_user_s_d |
| 871 | Activation | Model/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 872 | Activation | Model/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击指标 | 31942 | kdw_log.dwd_log_yuntuModelListClick |
| 873 | Activation | Model/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击指标 | 31942 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 874 | Activation | Model/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_user_s_d |
| 875 | Activation | Model/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击指标 | 31942 | kdw_dw.dwb_usr_coohom_user_s_d |
| 876 | Activation | Model/模型点击pv&amp;uv | 【所有lang = en_IN用户&amp;本地化模型】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 877 | Activation | Model/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN&amp;本地化模型】模型点击指标 | 31942 | kdw_log.dwd_log_yuntuModelListClick |
| 878 | Activation | Model/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN&amp;本地化模型】模型点击指标 | 31942 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |
| 879 | Activation | Model/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN&amp;本地化模型】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_user_s_d |
| 880 | Activation | Model/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN&amp;本地化模型】模型点击指标 | 31942 | kdw_dw.dwb_usr_coohom_user_s_d |
| 881 | Activation | Model/模型点击pv&amp;uv | 【新注册用户&amp;lang = en_IN&amp;本地化模型】模型点击指标 | 31942 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |

### Render

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 882 | Activation | Render | 注册渲染激活漏斗 | 31609 | exabrain.dwb_usr_coohom_user_s_d |
| 883 | Activation | Render | 注册渲染激活漏斗 | 31609 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 884 | Activation | Render | 注册渲染激活漏斗 | 31609 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 885 | Activation | Render | 注册渲染激活漏斗 转化率 | 31609 | exabrain.dwb_usr_coohom_user_s_d |
| 886 | Activation | Render | 注册渲染激活漏斗 转化率 | 31609 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 887 | Activation | Render | 注册渲染激活漏斗 转化率 | 31609 | exabrain.dw_flw_wt_coohomrendering_i_d |

### Render/渲染激活率 - Render Activation

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 888 | Activation | Render/渲染激活率 - Render Activation | 注册渲染激活漏斗 | 31609 | exabrain.dwb_usr_coohom_user_s_d |
| 889 | Activation | Render/渲染激活率 - Render Activation | 注册渲染激活漏斗 | 31609 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 890 | Activation | Render/渲染激活率 - Render Activation | 注册渲染激活漏斗 | 31609 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 891 | Activation | Render/渲染激活率 - Render Activation | 注册渲染激活漏斗 转化率 | 31609 | exabrain.dwb_usr_coohom_user_s_d |
| 892 | Activation | Render/渲染激活率 - Render Activation | 注册渲染激活漏斗 转化率 | 31609 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 893 | Activation | Render/渲染激活率 - Render Activation | 注册渲染激活漏斗 转化率 | 31609 | exabrain.dw_flw_wt_coohomrendering_i_d |

### Render/Render Entry (register)

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 894 | Activation | Render/Render Entry (register) | Weekly conversion | 29641 | exabrain.dwb_usr_coohom_user_s_d |
| 895 | Activation | Render/Render Entry (register) | Weekly conversion | 29641 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 896 | Activation | Render/Render Entry (register) | Weekly conversion | 29641 | exabrain.dw_flw_wt_coohomtool_i_d |
| 897 | Activation | Render/Render Entry (register) | Weekly conversion | 29641 | kdw_log.dwd_log_yunrender_entry |
| 898 | Activation | Render/Render Entry (register) | Weekly conversion | 29641 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 899 | Activation | Render/Render Entry (register) | Weekly Render Conversion | 29641 | exabrain.dwb_usr_coohom_user_s_d |
| 900 | Activation | Render/Render Entry (register) | Weekly Render Conversion | 29641 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 901 | Activation | Render/Render Entry (register) | Weekly Render Conversion | 29641 | exabrain.dw_flw_wt_coohomtool_i_d |
| 902 | Activation | Render/Render Entry (register) | Weekly Render Conversion | 29641 | kdw_log.dwd_log_yunrender_entry |
| 903 | Activation | Render/Render Entry (register) | Weekly Render Conversion | 29641 | exabrain.dw_flw_wt_coohomrendering_i_d |

### Render/Weekly data

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 904 | Activation | Render/Weekly data | WRU and retention | 17849 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 905 | Activation | Render/Weekly data | WRU and retention | 17849 | exabrain.dwb_usr_coohom_user_s_d |
| 906 | Activation | Render/Weekly data | WRU and retention | 17849 | kdw_dw.dwb_usr_coohom_user_s_d |
| 907 | Activation | Render/Weekly data | WRU and retention | 17849 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 908 | Activation | Render/Weekly data | WRU and retention | 17849 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 909 | Activation | Render/Weekly data | New WRU and retention | 17849 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 910 | Activation | Render/Weekly data | New WRU and retention | 17849 | exabrain.dwb_usr_coohom_user_s_d |
| 911 | Activation | Render/Weekly data | New WRU and retention | 17849 | kdw_dw.dwb_usr_coohom_user_s_d |
| 912 | Activation | Render/Weekly data | New WRU and retention | 17849 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 913 | Activation | Render/Weekly data | New WRU and retention | 17849 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 914 | Activation | Render/Weekly data | WRU and retention | 30989 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 915 | Activation | Render/Weekly data | WRU and retention | 30989 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 916 | Activation | Render/Weekly data | Weekly renders by image type | 17395 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 917 | Activation | Render/Weekly data | Weekly renders by image type | 17395 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 918 | Activation | Render/Weekly data | Weekly Renders by resolution | 17395 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 919 | Activation | Render/Weekly data | Weekly Renders by resolution | 17395 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 920 | Activation | Render/Weekly data | Weekly renders distributed by time period | 17395 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 921 | Activation | Render/Weekly data | Weekly renders distributed by time period | 17395 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 922 | Activation | Render/Weekly data | Weekly renders, avg renders by users | 17369 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 923 | Activation | Render/Weekly data | WRU by region | 18140 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 924 | Activation | Render/Weekly data | WRU by region | 18140 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 925 | Activation | Render/Weekly data | Weekly renders divided by active countries | 18143 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 926 | Activation | Render/Weekly data | Weekly renders divided by active countries | 18143 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 927 | Activation | Render/Weekly data | WRU by occupation | 18559 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 928 | Activation | Render/Weekly data | WRU by occupation | 18559 | kdw_dw.dwb_usr_coohom_user_s_d |
| 929 | Activation | Render/Weekly data | New users rendering conversion rate by utm_campagin | 17991 | exabrain.dwb_usr_coohom_user_s_d |
| 930 | Activation | Render/Weekly data | New users rendering conversion rate by utm_campagin | 17991 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 931 | Activation | Render/Weekly data | New users rendering conversion rate by utm_source | 17991 | exabrain.dwb_usr_coohom_user_s_d |
| 932 | Activation | Render/Weekly data | New users rendering conversion rate by utm_source | 17991 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 933 | Activation | Render/Weekly data | New users rendering conversion rate by register region | 17991 | exabrain.dwb_usr_coohom_user_s_d |
| 934 | Activation | Render/Weekly data | New users rendering conversion rate by register region | 17991 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 935 | Activation | Render/Weekly data | New users rendering conversion rate by occupation | 18560 | exabrain.dwb_usr_coohom_user_s_d |
| 936 | Activation | Render/Weekly data | New users rendering conversion rate by occupation | 18560 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 937 | Activation | Render/Weekly data | Weekly rendering retention rate by region | 18681 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 938 | Activation | Render/Weekly data | Weekly total renders and avg renders | 17369 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 939 | Activation | Render/Weekly data | WRU Renders by resolution | 17395 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 940 | Activation | Render/Weekly data | WRU Renders by resolution | 17395 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |

## Retention

### Weekly Retention

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 1 | Retention | Weekly Retention | 工具次周留存比率 | 30221 | exabrain.dw_flw_wt_coohomtool_i_d |
| 2 | Retention | Weekly Retention | Coohomtool Weekly Retention（用户分层） | 30221 | exabrain.dw_flw_wt_coohomtool_i_d |
| 3 | Retention | Weekly Retention | Weekly Tool retention | 30246 | exabrain.dw_flw_wt_coohomtool_i_d |
| 4 | Retention | Weekly Retention | Weekly Tool retention (new register) | 30243 | exabrain.dw_flw_wt_coohomtool_i_d |
| 5 | Retention | Weekly Retention | Weekly Tool active users | 30246 | exabrain.dw_flw_wt_coohomtool_i_d |
| 6 | Retention | Weekly Retention | Weekly Tool active users (new register) | 30243 | exabrain.dw_flw_wt_coohomtool_i_d |
| 7 | Retention | Weekly Retention | Weekly Tool retention（C端）重点国家 | 30648 | exabrain.dw_flw_wt_coohomtool_i_d |

### Weekly Retention/注册TopN国家周留存

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 8 | Retention | Weekly Retention/注册TopN国家周留存 | 注册TopN国家 Weekly Tool retention（可以筛选新老用户） | 31850 | exabrain.dw_flw_wt_coohomtool_i_d |
| 9 | Retention | Weekly Retention/注册TopN国家周留存 | 注册TopN国家 Weekly Tool retention（可以筛选新老用户） | 31850 | kdw_dw.dwb_usr_coohom_user_s_d |
| 10 | Retention | Weekly Retention/注册TopN国家周留存 | 注册TopN国家 Weekly Tool retention（可以筛选新老用户） | 31850 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 11 | Retention | Weekly Retention/注册TopN国家周留存 | 注册TopN国家 Weekly Tool retention 明细（可以筛选新老用户） | 31850 | exabrain.dw_flw_wt_coohomtool_i_d |
| 12 | Retention | Weekly Retention/注册TopN国家周留存 | 注册TopN国家 Weekly Tool retention 明细（可以筛选新老用户） | 31850 | kdw_dw.dwb_usr_coohom_user_s_d |
| 13 | Retention | Weekly Retention/注册TopN国家周留存 | 注册TopN国家 Weekly Tool retention 明细（可以筛选新老用户） | 31850 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |

### Weekly Retention/重点国家周留存

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 14 | Retention | Weekly Retention/重点国家周留存 | Weekly Tool retention（C端全用户）重点国家 | 30648 | exabrain.dw_flw_wt_coohomtool_i_d |
| 15 | Retention | Weekly Retention/重点国家周留存 | Weekly Tool retention（C端新注册用户）重点国家 | 30648 | exabrain.dw_flw_wt_coohomtool_i_d |
| 16 | Retention | Weekly Retention/重点国家周留存 | Weekly Tool retention（C端老用户）重点国家 | 30648 | exabrain.dw_flw_wt_coohomtool_i_d |

### Monthly Retention

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 17 | Retention | Monthly Retention | Monthly Tool retention (new register) | 31102 | exabrain.dw_flw_wt_coohomtool_i_d |
| 18 | Retention | Monthly Retention | Monthly Tool retention (new register) | 31102 | exabrain.dw_flw_wt_coohomtool_i_d |

### Retetion Analysis/进工具次数&amp;天数

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 19 | Retention | Retetion Analysis/进工具次数&amp;天数 | 进工具次数&amp;天数 周 | 30227 | exabrain.dw_flw_wt_coohomtool_i_d |
| 20 | Retention | Retetion Analysis/进工具次数&amp;天数 | 进工具次数&amp;天数 - 总数 | 30229 | exabrain.dw_flw_wt_coohomtool_i_d |
| 21 | Retention | Retetion Analysis/进工具次数&amp;天数 | 进工具次数 - 总数 | 30230 | exabrain.dw_flw_wt_coohomtool_i_d |
| 22 | Retention | Retetion Analysis/进工具次数&amp;天数 | 进工具次数 - 总数（未留存用户） | 30234 | exabrain.dw_flw_wt_coohomtool_i_d |
| 23 | Retention | Retetion Analysis/进工具次数&amp;天数 | 进工具天数 - 总数 | 30264 | exabrain.dw_flw_wt_coohomtool_i_d |
| 24 | Retention | Retetion Analysis/进工具次数&amp;天数 | 进工具天数 - 总数（未留存用户） | 30265 | exabrain.dw_flw_wt_coohomtool_i_d |

### Retetion Analysis/渲染次数

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 25 | Retention | Retetion Analysis/渲染次数 | 渲染次数 周 | 30247 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 26 | Retention | Retetion Analysis/渲染次数 | 渲染次数 周 | 30247 | exabrain.dw_flw_wt_coohomtool_i_d |
| 27 | Retention | Retetion Analysis/渲染次数 | 渲染次数 - 总数 | 30241 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 28 | Retention | Retetion Analysis/渲染次数 | 渲染次数 - 总数 | 30241 | exabrain.dw_flw_wt_coohomtool_i_d |
| 29 | Retention | Retetion Analysis/渲染次数 | 渲染次数 分布 | 30248 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 30 | Retention | Retetion Analysis/渲染次数 | 渲染次数 分布 | 30248 | exabrain.dw_flw_wt_coohomtool_i_d |
| 31 | Retention | Retetion Analysis/渲染次数 | 渲染次数 分布（未留存用户） | 30239 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 32 | Retention | Retetion Analysis/渲染次数 | 渲染次数 分布（未留存用户） | 30239 | exabrain.dw_flw_wt_coohomtool_i_d |

### Retetion Analysis/有效方案数

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 33 | Retention | Retetion Analysis/有效方案数 | 有效方案数 周 | 30240 |  |

### Retetion Analysis/模型拖拽次数

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 34 | Retention | Retetion Analysis/模型拖拽次数 | 留存用户 模型拖拽数 周 | 31711 | exabrain.dw_flw_wt_coohomtool_i_d |
| 35 | Retention | Retetion Analysis/模型拖拽次数 | 留存用户 模型拖拽数 周 | 31711 | kdw_log.dwd_log_yuntumodelafterdrag |
| 36 | Retention | Retetion Analysis/模型拖拽次数 | 未留存 模型拖拽数 周 | 31711 | exabrain.dw_flw_wt_coohomtool_i_d |
| 37 | Retention | Retetion Analysis/模型拖拽次数 | 未留存 模型拖拽数 周 | 31711 | kdw_log.dwd_log_yuntumodelafterdrag |
| 38 | Retention | Retetion Analysis/模型拖拽次数 | 留存用户 总拖拽模型数 分布 | 31713 | exabrain.dw_flw_wt_coohomtool_i_d |
| 39 | Retention | Retetion Analysis/模型拖拽次数 | 留存用户 总拖拽模型数 分布 | 31713 | kdw_log.dwd_log_yuntumodelafterdrag |
| 40 | Retention | Retetion Analysis/模型拖拽次数 | 未留存用户 总拖拽模型数 分布 | 31713 | exabrain.dw_flw_wt_coohomtool_i_d |
| 41 | Retention | Retetion Analysis/模型拖拽次数 | 未留存用户 总拖拽模型数 分布 | 31713 | kdw_log.dwd_log_yuntumodelafterdrag |
| 42 | Retention | Retetion Analysis/模型拖拽次数 | 留存且当周拖拽用户 拖拽模型数 分布 | 31713 | exabrain.dw_flw_wt_coohomtool_i_d |
| 43 | Retention | Retetion Analysis/模型拖拽次数 | 留存且当周拖拽用户 拖拽模型数 分布 | 31713 | kdw_log.dwd_log_yuntumodelafterdrag |
| 44 | Retention | Retetion Analysis/模型拖拽次数 | 未留存且当周拖拽用户 拖拽模型数 分布 | 31713 | exabrain.dw_flw_wt_coohomtool_i_d |
| 45 | Retention | Retetion Analysis/模型拖拽次数 | 未留存且当周拖拽用户 拖拽模型数 分布 | 31713 | kdw_log.dwd_log_yuntumodelafterdrag |

### Retetion Analysis/户型操作时间

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 46 | Retention | Retetion Analysis/户型操作时间 | 户型操作时长 分布 | 30259 |  |

### Retetion Analysis/访问Pricing页面的累计次数

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 47 | Retention | Retetion Analysis/访问Pricing页面的累计次数 | 访问Pricing页面次数 周 | 30272 | exabrain.dw_flw_wt_coohomtool_i_d |
| 48 | Retention | Retetion Analysis/访问Pricing页面的累计次数 | 访问Pricing页面次数 周 | 30272 | kdw_log.dwd_log_CoohomVisitor |
| 49 | Retention | Retetion Analysis/访问Pricing页面的累计次数 | 访问Pricing页面【4周内】 - 总数 | 30273 | exabrain.dw_flw_wt_coohomtool_i_d |
| 50 | Retention | Retetion Analysis/访问Pricing页面的累计次数 | 访问Pricing页面【4周内】 - 总数 | 30273 | kdw_log.dwd_log_CoohomVisitor |
| 51 | Retention | Retetion Analysis/访问Pricing页面的累计次数 | 访问Pricing明细 分布 | 30270 | exabrain.dw_flw_wt_coohomtool_i_d |
| 52 | Retention | Retetion Analysis/访问Pricing页面的累计次数 | 访问Pricing明细 分布 | 30270 | kdw_log.dwd_log_CoohomVisitor |
| 53 | Retention | Retetion Analysis/访问Pricing页面的累计次数 | 访问Pricing页面分布（未留存用户） | 30271 | exabrain.dw_flw_wt_coohomtool_i_d |
| 54 | Retention | Retetion Analysis/访问Pricing页面的累计次数 | 访问Pricing页面分布（未留存用户） | 30271 | kdw_log.dwd_log_CoohomVisitor |

### Retetion Analysis/访问过支付页面的累计次数进入支付弹窗数 周

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 55 | Retention | Retetion Analysis/访问过支付页面的累计次数进入支付弹窗数 周 | 访问Pricing页面分布（未留存用户） | 30268 | exabrain.dw_flw_wt_coohomtool_i_d |
| 56 | Retention | Retetion Analysis/访问过支付页面的累计次数进入支付弹窗数 周 | 访问Pricing页面分布（未留存用户） | 30268 | kdw_log.dwd_log_coohomEnterPayment |
| 57 | Retention | Retetion Analysis/访问过支付页面的累计次数进入支付弹窗数 周 | 进入支付弹窗数【4周内】 - 总数 | 30269 | exabrain.dw_flw_wt_coohomtool_i_d |
| 58 | Retention | Retetion Analysis/访问过支付页面的累计次数进入支付弹窗数 周 | 进入支付弹窗数【4周内】 - 总数 | 30269 | kdw_log.dwd_log_coohomEnterPayment |
| 59 | Retention | Retetion Analysis/访问过支付页面的累计次数进入支付弹窗数 周 | 访问支付页面的累计次数 分布 | 30266 | exabrain.dw_flw_wt_coohomtool_i_d |
| 60 | Retention | Retetion Analysis/访问过支付页面的累计次数进入支付弹窗数 周 | 访问支付页面的累计次数 分布 | 30266 | kdw_log.dwd_log_coohomEnterPayment |
| 61 | Retention | Retetion Analysis/访问过支付页面的累计次数进入支付弹窗数 周 | 访问过支付页面的累计次数分布（未留存用户） | 30267 | exabrain.dw_flw_wt_coohomtool_i_d |
| 62 | Retention | Retetion Analysis/访问过支付页面的累计次数进入支付弹窗数 周 | 访问过支付页面的累计次数分布（未留存用户） | 30267 | kdw_log.dwd_log_coohomEnterPayment |

### Model Retention

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 63 | Retention | Model Retention | 新用户 Coohom公库次周留存 | 30491 | kdw_log.dwd_log_yuntumodelafterdrag |
| 64 | Retention | Model Retention | 新用户 Coohom公库次周留存 | 30491 | exabrain.dwb_usr_coohom_user_s_d |
| 65 | Retention | Model Retention | 新用户 Coohom公库次周留存 | 30491 | kdw_dw.dwb_usr_coohom_user_s_d |
| 66 | Retention | Model Retention | 新用户 Coohom公库次周留存 | 30491 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 67 | Retention | Model Retention | 老用户 Coohom公库次周留存 | 30491 | kdw_log.dwd_log_yuntumodelafterdrag |
| 68 | Retention | Model Retention | 老用户 Coohom公库次周留存 | 30491 | exabrain.dwb_usr_coohom_user_s_d |
| 69 | Retention | Model Retention | 老用户 Coohom公库次周留存 | 30491 | kdw_dw.dwb_usr_coohom_user_s_d |
| 70 | Retention | Model Retention | 老用户 Coohom公库次周留存 | 30491 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 71 | Retention | Model Retention | 新用户 Coohom公库次周留存 | 30491 | kdw_log.dwd_log_yuntumodelafterdrag |
| 72 | Retention | Model Retention | 新用户 Coohom公库次周留存 | 30491 | exabrain.dwb_usr_coohom_user_s_d |
| 73 | Retention | Model Retention | 新用户 Coohom公库次周留存 | 30491 | kdw_dw.dwb_usr_coohom_user_s_d |
| 74 | Retention | Model Retention | 新用户 Coohom公库次周留存 | 30491 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 75 | Retention | Model Retention | 老用户 Coohom公库次周留存 | 30491 | kdw_log.dwd_log_yuntumodelafterdrag |
| 76 | Retention | Model Retention | 老用户 Coohom公库次周留存 | 30491 | exabrain.dwb_usr_coohom_user_s_d |
| 77 | Retention | Model Retention | 老用户 Coohom公库次周留存 | 30491 | kdw_dw.dwb_usr_coohom_user_s_d |
| 78 | Retention | Model Retention | 老用户 Coohom公库次周留存 | 30491 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 79 | Retention | Model Retention | 全用户 Coohom公库次周留存 | 30491 | kdw_log.dwd_log_yuntumodelafterdrag |
| 80 | Retention | Model Retention | 全用户 Coohom公库次周留存 | 30491 | exabrain.dwb_usr_coohom_user_s_d |
| 81 | Retention | Model Retention | 全用户 Coohom公库次周留存 | 30491 | kdw_dw.dwb_usr_coohom_user_s_d |
| 82 | Retention | Model Retention | 全用户 Coohom公库次周留存 | 30491 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |

### Architect

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 83 | Retention | Architect | 【全用户】 Coohom别墅次周留存 | 30662 | kdw_log.dwd_log_coohomtool |
| 84 | Retention | Architect | 【全用户】 Coohom别墅次周留存 | 30662 | exabrain.dwb_usr_coohom_user_s_d |
| 85 | Retention | Architect | 【全用户】 Coohom别墅次周留存 | 30662 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 86 | Retention | Architect | 新用户 Coohom别墅次周留存 | 30662 | kdw_log.dwd_log_coohomtool |
| 87 | Retention | Architect | 新用户 Coohom别墅次周留存 | 30662 | exabrain.dwb_usr_coohom_user_s_d |
| 88 | Retention | Architect | 新用户 Coohom别墅次周留存 | 30662 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 89 | Retention | Architect | 老用户 Coohom别墅次周留存 | 30662 | kdw_log.dwd_log_coohomtool |
| 90 | Retention | Architect | 老用户 Coohom别墅次周留存 | 30662 | exabrain.dwb_usr_coohom_user_s_d |
| 91 | Retention | Architect | 老用户 Coohom别墅次周留存 | 30662 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |

## Revenue

### revenue

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 1 | Revenue | revenue | 24年6月至今 clv分布 | 30745 | exabrain.dw_flw_wt_coohomtool_i_d |
| 2 | Revenue | revenue | 24年6月至今 clv分布 | 30745 | kdw_dw.dwb_coohom_flw_daily_tool_use_record_by_tool_i_d |
| 3 | Revenue | revenue | 24年6月至今 clv分布 | 30745 | kdw_dw.dwb_coohom_flw_daily_tool_use_record_by_tool_i_d |
| 4 | Revenue | revenue | 24年6月至今 clv分布 | 30745 | exabrain.dws_coohom_trd_invoice_subscription_s_d |

### Revenue用户分层（新）

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 5 | Revenue | Revenue用户分层（新） | Revenue账单分层&amp;总在约人数 | 30807 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 6 | Revenue | Revenue用户分层（新） | Revenue账单分层&amp;总在约人数 | 30807 | kdw_dw.dwd_coohom_trd_toc_current_subscription_user_s_d |
| 7 | Revenue | Revenue用户分层（新） | Revenue账单分层&amp;总在约人数 | 30807 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 8 | Revenue | Revenue用户分层（新） | Revenue每日收入及分布 | 30808 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 9 | Revenue | Revenue用户分层（新） | Daily Paid Revenue | 30810 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 10 | Revenue | Revenue用户分层（新） | Daily Paid Revenue | 30810 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 11 | Revenue | Revenue用户分层（新） | Daily Paid Revenue | 31326 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 12 | Revenue | Revenue用户分层（新） | Revenue账单分层&amp;总在约人数 （有使用、代理、freetrial去除的内容） | 31099 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 13 | Revenue | Revenue用户分层（新） | Revenue账单分层&amp;总在约人数 （有使用、代理、freetrial去除的内容） | 31099 | kdw_dw.dwd_coohom_trd_toc_current_subscription_user_s_d |
| 14 | Revenue | Revenue用户分层（新） | Revenue账单分层&amp;总在约人数 （有使用、代理、freetrial去除的内容） | 31099 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |

### Revenue用户分层（新）/Revenue账单明细

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 15 | Revenue | Revenue用户分层（新）/Revenue账单明细 | 账单明细 | 30813 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### Revenue用户分层（新）/新签

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 16 | Revenue | Revenue用户分层（新）/新签 | Daily Paid Amount | 30810 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 17 | Revenue | Revenue用户分层（新）/新签 | Daily 账单数 | 30810 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 18 | Revenue | Revenue用户分层（新）/新签 | Daily新签sku金额分布 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 19 | Revenue | Revenue用户分层（新）/新签 | Daily新签账单sku分布 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 20 | Revenue | Revenue用户分层（新）/新签 | Daily新签账单sku客单价 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### Revenue用户分层（新）/连续续约

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 21 | Revenue | Revenue用户分层（新）/连续续约 | Daily Paid Amount | 30810 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 22 | Revenue | Revenue用户分层（新）/连续续约 | Daily 账单数 | 30810 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 23 | Revenue | Revenue用户分层（新）/连续续约 | Daily连续续约sku金额分布 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 24 | Revenue | Revenue用户分层（新）/连续续约 | Daily连续续约账单sku分布 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 25 | Revenue | Revenue用户分层（新）/连续续约 | Daily连续续约账单sku客单价 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 26 | Revenue | Revenue用户分层（新）/连续续约 | 账单明细 | 30813 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### Revenue用户分层（新）/升级

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 27 | Revenue | Revenue用户分层（新）/升级 | Daily Paid Amount | 30810 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 28 | Revenue | Revenue用户分层（新）/升级 | Daily 账单数 | 30810 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 29 | Revenue | Revenue用户分层（新）/升级 | Daily升级sku金额分布 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 30 | Revenue | Revenue用户分层（新）/升级 | Daily升级账单 升级的sku分布 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 31 | Revenue | Revenue用户分层（新）/升级 | Daily升级账单 sku客单价 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 32 | Revenue | Revenue用户分层（新）/升级 | 账单明细 | 30813 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### Revenue用户分层（新）/降级

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 33 | Revenue | Revenue用户分层（新）/降级 | Daily Paid Amount | 30810 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 34 | Revenue | Revenue用户分层（新）/降级 | Daily 账单数 | 30810 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 35 | Revenue | Revenue用户分层（新）/降级 | Daily升级sku金额分布 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 36 | Revenue | Revenue用户分层（新）/降级 | Daily升级账单 升级的sku分布 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 37 | Revenue | Revenue用户分层（新）/降级 | Daily升级账单 sku客单价 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 38 | Revenue | Revenue用户分层（新）/降级 | 账单明细 | 30813 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### Revenue用户分层（新）/召回

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 39 | Revenue | Revenue用户分层（新）/召回 | Daily Paid Amount | 30810 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 40 | Revenue | Revenue用户分层（新）/召回 | Daily 账单数 | 30810 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 41 | Revenue | Revenue用户分层（新）/召回 | Daily升级sku金额分布 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 42 | Revenue | Revenue用户分层（新）/召回 | Daily升级账单 升级的sku分布 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 43 | Revenue | Revenue用户分层（新）/召回 | Daily升级账单 sku客单价 | 30811 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 44 | Revenue | Revenue用户分层（新）/召回 | 账单明细 | 30813 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### Revenue用户分层（新）/代理

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 45 | Revenue | Revenue用户分层（新）/代理 | 代理收入 【分国家】 | 31304 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 46 | Revenue | Revenue用户分层（新）/代理 | 过去3周代理收入 【分国家】 | 31327 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 47 | Revenue | Revenue用户分层（新）/代理 | 过去3周代理收入 【分国家】 | 31327 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 48 | Revenue | Revenue用户分层（新）/代理 | 过去14天代理收入 【分国家】 | 31304 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 49 | Revenue | Revenue用户分层（新）/代理 | 代理收入 【分国家】 | 31304 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### Revenue用户分层（新）/Revenue用户分层（旧）

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 50 | Revenue | Revenue用户分层（新）/Revenue用户分层（旧） | Revenue用户分层 | 29220 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 51 | Revenue | Revenue用户分层（新）/Revenue用户分层（旧） | Revenue用户分层 | 29220 | exabrain.dm_dim_calendar |
| 52 | Revenue | Revenue用户分层（新）/Revenue用户分层（旧） | Revenue用户分层 | 29220 | exabrain.dwb_coohom_usr_upgrade_s_d |
| 53 | Revenue | Revenue用户分层（新）/Revenue用户分层（旧） | Revenue收入分布（按用户分层） | 29240 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 54 | Revenue | Revenue用户分层（新）/Revenue用户分层（旧） | Revenue收入分布（按用户分层） | 29240 | exabrain.dwb_coohom_usr_upgrade_s_d |
| 55 | Revenue | Revenue用户分层（新）/Revenue用户分层（旧） | Daily Paid Revenue | 29139 | exabrain.dws_coohom_trd_invoice_subscription_s_d |

### Revenue用户分层（新）/Renewal Revenue Analysis

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 56 | Revenue | Revenue用户分层（新）/Renewal Revenue Analysis | Daily Paid Revenue | 29139 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 57 | Revenue | Revenue用户分层（新）/Renewal Revenue Analysis | Daily Paid Revenue | 29139 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 58 | Revenue | Revenue用户分层（新）/Renewal Revenue Analysis | Daily Revenue By Plan Name | 29106 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 59 | Revenue | Revenue用户分层（新）/Renewal Revenue Analysis | Daily Revenue By Submode Vip Plan | 29120 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 60 | Revenue | Revenue用户分层（新）/Renewal Revenue Analysis | Daily Revenue By Country Top N | 29110 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 61 | Revenue | Revenue用户分层（新）/Renewal Revenue Analysis | Revenue By Country | 29113 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 62 | Revenue | Revenue用户分层（新）/Renewal Revenue Analysis | Daily_用户升级plan | 29147 | exabrain.dwb_coohom_usr_upgrade_s_d |
| 63 | Revenue | Revenue用户分层（新）/Renewal Revenue Analysis | Daily_用户升级plan | 29147 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 64 | Revenue | Revenue用户分层（新）/Renewal Revenue Analysis | Coohom用户升级plan明细 | 29146 | exabrain&#96;.&#96;dwb_coohom_usr_upgrade_s_d&#96; |
| 65 | Revenue | Revenue用户分层（新）/Renewal Revenue Analysis | Coohom用户升级plan明细 | 29146 | exabrain.dws_coohom_trd_invoice_subscription_s_d |

### Key Metrics/支付漏斗/支付弹窗转化

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 66 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化pv&amp;uv 趋势 | 31625 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 67 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化pv&amp;uv 趋势 | 31625 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 68 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化pv&amp;uv 趋势 | 31625 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 69 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化pv&amp;uv 趋势 | 31625 | kdw_log.dwd_log_coohom_payment_webhook |
| 70 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化pv&amp;uv 趋势 | 31625 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 71 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化pv&amp;uv 趋势 | 31625 | exabrain.dwb_usr_coohom_user_s_d |
| 72 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化核心【步骤转化率】趋势 | 31625 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 73 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化核心【步骤转化率】趋势 | 31625 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 74 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化核心【步骤转化率】趋势 | 31625 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 75 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化核心【步骤转化率】趋势 | 31625 | kdw_log.dwd_log_coohom_payment_webhook |
| 76 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化核心【步骤转化率】趋势 | 31625 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 77 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化核心【步骤转化率】趋势 | 31625 | exabrain.dwb_usr_coohom_user_s_d |
| 78 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 打开支付弹窗 - 支付成功 总转化 | 31625 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 79 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 打开支付弹窗 - 支付成功 总转化 | 31625 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 80 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 打开支付弹窗 - 支付成功 总转化 | 31625 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 81 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 打开支付弹窗 - 支付成功 总转化 | 31625 | kdw_log.dwd_log_coohom_payment_webhook |
| 82 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 打开支付弹窗 - 支付成功 总转化 | 31625 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 83 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 打开支付弹窗 - 支付成功 总转化 | 31625 | exabrain.dwb_usr_coohom_user_s_d |
| 84 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化聚合数据明细 | 31625 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 85 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化聚合数据明细 | 31625 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 86 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化聚合数据明细 | 31625 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 87 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化聚合数据明细 | 31625 | kdw_log.dwd_log_coohom_payment_webhook |
| 88 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化聚合数据明细 | 31625 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 89 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化聚合数据明细 | 31625 | exabrain.dwb_usr_coohom_user_s_d |
| 90 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化聚合数据 - openposition 分布 | 31554 | exabrain.dwd_coohom_user_click_pricetab_result_i_d |
| 91 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化聚合数据 - openposition 分布 | 31554 | exabrain.dwb_usr_coohom_user_s_d |
| 92 | Revenue | Key Metrics/支付漏斗/支付弹窗转化 | 支付弹窗转化聚合数据 - openposition 分布 | 31554 | kdw_log.dwd_log_coohom_payment_intentToPay |

### Key Metrics/支付漏斗/pricing页面转化-旧口径

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 93 | Revenue | Key Metrics/支付漏斗/pricing页面转化-旧口径 | coohom收入支付转化漏斗 | 31413 | kdw_log.dwd_log_coohomvisitor |
| 94 | Revenue | Key Metrics/支付漏斗/pricing页面转化-旧口径 | coohom收入支付转化漏斗 | 31413 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 95 | Revenue | Key Metrics/支付漏斗/pricing页面转化-旧口径 | coohom收入支付转化漏斗 | 31413 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 96 | Revenue | Key Metrics/支付漏斗/pricing页面转化-旧口径 | coohom收入支付转化漏斗 | 31413 | kdw_log.dwd_log_coohomvisitor |
| 97 | Revenue | Key Metrics/支付漏斗/pricing页面转化-旧口径 | coohom收入支付转化漏斗 | 31413 | kdw_log.dwd_log_coohomvisitor |
| 98 | Revenue | Key Metrics/支付漏斗/pricing页面转化-旧口径 | coohom收入支付转化漏斗 | 31413 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 99 | Revenue | Key Metrics/支付漏斗/pricing页面转化-旧口径 | coohom收入支付转化漏斗 | 31413 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 100 | Revenue | Key Metrics/支付漏斗/pricing页面转化-旧口径 | coohom收入支付转化漏斗 | 31413 | kdw_log.dwd_log_coohomvisitor |
| 101 | Revenue | Key Metrics/支付漏斗/pricing页面转化-旧口径 | coohom收入支付转化漏斗 | 31413 | kdw_log.dwd_log_coohomvisitor |
| 102 | Revenue | Key Metrics/支付漏斗/pricing页面转化-旧口径 | coohom收入支付转化漏斗 | 31413 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 103 | Revenue | Key Metrics/支付漏斗/pricing页面转化-旧口径 | coohom收入支付转化漏斗 | 31413 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 104 | Revenue | Key Metrics/支付漏斗/pricing页面转化-旧口径 | coohom收入支付转化漏斗 | 31413 | kdw_log.dwd_log_coohomvisitor |
| 105 | Revenue | Key Metrics/支付漏斗/pricing页面转化-旧口径 | Pricing页面访问UV BY 访问入口 | 24499 | exabrain.dw_flw_wt_coohomvisitor_i_d |

### Key Metrics/支付漏斗/pricing页面转化

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 106 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化pv&amp;uv 趋势 | 31463 | kdw_log.dwd_log_coohomvisitor |
| 107 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化pv&amp;uv 趋势 | 31463 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 108 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化pv&amp;uv 趋势 | 31463 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 109 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化pv&amp;uv 趋势 | 31463 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 110 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化pv&amp;uv 趋势 | 31463 | kdw_log.dwd_log_coohom_payment_webhook |
| 111 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化pv&amp;uv 趋势 | 31463 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 112 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化pv&amp;uv 趋势 | 31463 | exabrain.dwb_usr_coohom_user_s_d |
| 113 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【步骤转化率】趋势 | 31463 | kdw_log.dwd_log_coohomvisitor |
| 114 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【步骤转化率】趋势 | 31463 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 115 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【步骤转化率】趋势 | 31463 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 116 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【步骤转化率】趋势 | 31463 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 117 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【步骤转化率】趋势 | 31463 | kdw_log.dwd_log_coohom_payment_webhook |
| 118 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【步骤转化率】趋势 | 31463 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 119 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【步骤转化率】趋势 | 31463 | exabrain.dwb_usr_coohom_user_s_d |
| 120 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | 进入pricing页面 - 支付成功 总转化 | 31463 | kdw_log.dwd_log_coohomvisitor |
| 121 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | 进入pricing页面 - 支付成功 总转化 | 31463 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 122 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | 进入pricing页面 - 支付成功 总转化 | 31463 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 123 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | 进入pricing页面 - 支付成功 总转化 | 31463 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 124 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | 进入pricing页面 - 支付成功 总转化 | 31463 | kdw_log.dwd_log_coohom_payment_webhook |
| 125 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | 进入pricing页面 - 支付成功 总转化 | 31463 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 126 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | 进入pricing页面 - 支付成功 总转化 | 31463 | exabrain.dwb_usr_coohom_user_s_d |
| 127 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化聚合数据明细 | 31463 | kdw_log.dwd_log_coohomvisitor |
| 128 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化聚合数据明细 | 31463 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 129 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化聚合数据明细 | 31463 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 130 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化聚合数据明细 | 31463 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 131 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化聚合数据明细 | 31463 | kdw_log.dwd_log_coohom_payment_webhook |
| 132 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化聚合数据明细 | 31463 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 133 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化聚合数据明细 | 31463 | exabrain.dwb_usr_coohom_user_s_d |
| 134 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | Pricing页面访问UV BY 访问入口 | 24499 | exabrain.dw_flw_wt_coohomvisitor_i_d |
| 135 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【每一步转化率】 | 31463 | kdw_log.dwd_log_coohomvisitor |
| 136 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【每一步转化率】 | 31463 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 137 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【每一步转化率】 | 31463 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 138 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【每一步转化率】 | 31463 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 139 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【每一步转化率】 | 31463 | kdw_log.dwd_log_coohom_payment_webhook |
| 140 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【每一步转化率】 | 31463 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 141 | Revenue | Key Metrics/支付漏斗/pricing页面转化 | pricing页面转化核心【每一步转化率】 | 31463 | exabrain.dwb_usr_coohom_user_s_d |

### Key Metrics/支付漏斗/新版实验 - 支付弹窗转化

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 142 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 UV v1 | 32010 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 143 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 UV v1 | 32010 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 144 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 UV v1 | 32010 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 145 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 UV v1 | 32010 | kdw_log.dwd_log_coohom_payment_webhook |
| 146 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 UV v1 | 32010 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 147 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 UV v1 | 32010 | exabrain.dwb_usr_coohom_user_s_d |
| 148 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 UV v3 | 32010 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 149 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 UV v3 | 32010 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 150 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 UV v3 | 32010 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 151 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 UV v3 | 32010 | kdw_log.dwd_log_coohom_payment_webhook |
| 152 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 UV v3 | 32010 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 153 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 UV v3 | 32010 | exabrain.dwb_usr_coohom_user_s_d |
| 154 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗【步骤转化率】趋势 v1 | 32010 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 155 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗【步骤转化率】趋势 v1 | 32010 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 156 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗【步骤转化率】趋势 v1 | 32010 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 157 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗【步骤转化率】趋势 v1 | 32010 | kdw_log.dwd_log_coohom_payment_webhook |
| 158 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗【步骤转化率】趋势 v1 | 32010 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 159 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗【步骤转化率】趋势 v1 | 32010 | exabrain.dwb_usr_coohom_user_s_d |
| 160 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗【步骤转化率】趋势 v3 | 32010 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 161 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗【步骤转化率】趋势 v3 | 32010 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 162 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗【步骤转化率】趋势 v3 | 32010 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 163 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗【步骤转化率】趋势 v3 | 32010 | kdw_log.dwd_log_coohom_payment_webhook |
| 164 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗【步骤转化率】趋势 v3 | 32010 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 165 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗【步骤转化率】趋势 v3 | 32010 | exabrain.dwb_usr_coohom_user_s_d |
| 166 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 总转化 v1 | 32010 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 167 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 总转化 v1 | 32010 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 168 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 总转化 v1 | 32010 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 169 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 总转化 v1 | 32010 | kdw_log.dwd_log_coohom_payment_webhook |
| 170 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 总转化 v1 | 32010 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 171 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 总转化 v1 | 32010 | exabrain.dwb_usr_coohom_user_s_d |
| 172 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 总转化 v3 | 32010 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 173 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 总转化 v3 | 32010 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 174 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 总转化 v3 | 32010 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 175 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 总转化 v3 | 32010 | kdw_log.dwd_log_coohom_payment_webhook |
| 176 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 总转化 v3 | 32010 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 177 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 总转化 v3 | 32010 | exabrain.dwb_usr_coohom_user_s_d |
| 178 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 数据明细 v1 | 32010 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 179 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 数据明细 v1 | 32010 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 180 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 数据明细 v1 | 32010 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 181 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 数据明细 v1 | 32010 | kdw_log.dwd_log_coohom_payment_webhook |
| 182 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 数据明细 v1 | 32010 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 183 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 数据明细 v1 | 32010 | exabrain.dwb_usr_coohom_user_s_d |
| 184 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 数据明细 v3 | 32010 | kdw_log.dwd_log_coohom_paymentModal_opened |
| 185 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 数据明细 v3 | 32010 | kdw_log.dwd_log_coohom_payment_intentToPay |
| 186 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 数据明细 v3 | 32010 | kdw_log.dwd_log_coohom_payment_checkout_create |
| 187 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 数据明细 v3 | 32010 | kdw_log.dwd_log_coohom_payment_webhook |
| 188 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 数据明细 v3 | 32010 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 189 | Revenue | Key Metrics/支付漏斗/新版实验 - 支付弹窗转化 | 支付弹窗漏斗 数据明细 v3 | 32010 | exabrain.dwb_usr_coohom_user_s_d |

### Key Metrics/支付成功率

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 190 | Revenue | Key Metrics/支付成功率 | 【a】账单每日支付成功率 | 30721 | kdw_dw.dwd_coohom_trd_toc_invoice_payment_s_d |
| 191 | Revenue | Key Metrics/支付成功率 | 【b】账单每日支付明细 | 30722 | kdw_dw.dwd_coohom_trd_toc_invoice_payment_s_d |
| 192 | Revenue | Key Metrics/支付成功率 | 【c】首个账单首次支付成功率 | 30731 | kdw_dw.dwd_coohom_trd_toc_invoice_payment_s_d |
| 193 | Revenue | Key Metrics/支付成功率 | 【d】每日账单首次支付成功率 | 30732 | kdw_dw.dwd_coohom_trd_toc_invoice_payment_s_d |
| 194 | Revenue | Key Metrics/支付成功率 | 【e】支付渠道比例和金额 | 30734 | kdw_dw.dwd_coohom_trd_toc_invoice_payment_s_d |
| 195 | Revenue | Key Metrics/支付成功率 | 【e】支付渠道比例和金额 | 30734 | exabrain.dwb_usr_coohom_user_s_d |

### Key Metrics/注册新签转化率

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 196 | Revenue | Key Metrics/注册新签转化率 | 注册30天内新签率 | 31396 | exabrain.dwb_usr_coohom_user_s_d |
| 197 | Revenue | Key Metrics/注册新签转化率 | 注册30天内新签率 | 31396 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 198 | Revenue | Key Metrics/注册新签转化率 | 注册30天内新签率 | 31396 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 199 | Revenue | Key Metrics/注册新签转化率 | 注册n天内新签率（可自由探索） | 31404 | exabrain.dwb_usr_coohom_user_s_d |
| 200 | Revenue | Key Metrics/注册新签转化率 | 注册n天内新签率（可自由探索） | 31404 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 201 | Revenue | Key Metrics/注册新签转化率 | 注册30天内新签（分是否freetrial） | 31396 | exabrain.dwb_usr_coohom_user_s_d |
| 202 | Revenue | Key Metrics/注册新签转化率 | 注册30天内新签（分是否freetrial） | 31396 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 203 | Revenue | Key Metrics/注册新签转化率 | 注册30天内新签（分是否freetrial） | 31396 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 204 | Revenue | Key Metrics/注册新签转化率 | 注册新签率(转化周期分布) | 31405 | exabrain.dwb_usr_coohom_user_s_d |
| 205 | Revenue | Key Metrics/注册新签转化率 | 注册新签率(转化周期分布) | 31405 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 206 | Revenue | Key Metrics/注册新签转化率 | 注册新签人数(转化周期分布) | 31405 | exabrain.dwb_usr_coohom_user_s_d |
| 207 | Revenue | Key Metrics/注册新签转化率 | 注册新签人数(转化周期分布) | 31405 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 208 | Revenue | Key Metrics/注册新签转化率 | 注册新签人数(转化周期分布) | 31405 | exabrain.dwb_usr_coohom_user_s_d |
| 209 | Revenue | Key Metrics/注册新签转化率 | 注册新签人数(转化周期分布) | 31405 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 210 | Revenue | Key Metrics/注册新签转化率 | 注册30天内新签率 | 31396 | exabrain.dwb_usr_coohom_user_s_d |
| 211 | Revenue | Key Metrics/注册新签转化率 | 注册30天内新签率 | 31396 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 212 | Revenue | Key Metrics/注册新签转化率 | 注册30天内新签率 | 31396 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |
| 213 | Revenue | Key Metrics/注册新签转化率 | 注册30天内新签率 渠道分布 | 31801 | exabrain.dwb_usr_coohom_user_s_d |
| 214 | Revenue | Key Metrics/注册新签转化率 | 注册30天内新签率 渠道分布 | 31801 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 215 | Revenue | Key Metrics/注册新签转化率 | 注册30天内新签率 渠道分布 | 31801 | exabrain.dwb_usr_coohom_qhdi_extended_s_d |

### Key Metrics/订阅下周期续约率

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 216 | Revenue | Key Metrics/订阅下周期续约率 | 续约率 （以上一订阅期的创建时间为横坐标） | 31493 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 217 | Revenue | Key Metrics/订阅下周期续约率 | 续约率明细 （以上一订阅期为基准） | 31493 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 218 | Revenue | Key Metrics/订阅下周期续约率 | 购买人数/续约人数 （以上一订阅期的创建时间为横坐标） | 31493 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### Key Metrics/到期应续续约率

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 219 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 220 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | dwb_coohom_payment_subscription_plan_s_d |
| 221 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | exabrain.dm_trd_coohom_currency_exchangerate_s_d |
| 222 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | kdw_ods.ods_apiexchangerate_exchange_rates_i_d |
| 223 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 224 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | dwb_coohom_payment_subscription_plan_s_d |
| 225 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | exabrain.dm_trd_coohom_currency_exchangerate_s_d |
| 226 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | kdw_ods.ods_apiexchangerate_exchange_rates_i_d |
| 227 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 228 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | dwb_coohom_payment_subscription_plan_s_d |
| 229 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | exabrain.dm_trd_coohom_currency_exchangerate_s_d |
| 230 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | kdw_ods.ods_apiexchangerate_exchange_rates_i_d |
| 231 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 232 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | dwb_coohom_payment_subscription_plan_s_d |
| 233 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | exabrain.dm_trd_coohom_currency_exchangerate_s_d |
| 234 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | kdw_ods.ods_apiexchangerate_exchange_rates_i_d |
| 235 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 236 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | dwb_coohom_payment_subscription_plan_s_d |
| 237 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | exabrain.dm_trd_coohom_currency_exchangerate_s_d |
| 238 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | kdw_ods.ods_apiexchangerate_exchange_rates_i_d |
| 239 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 240 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | dwb_coohom_payment_subscription_plan_s_d |
| 241 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | exabrain.dm_trd_coohom_currency_exchangerate_s_d |
| 242 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | kdw_ods.ods_apiexchangerate_exchange_rates_i_d |
| 243 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 244 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | dwb_coohom_payment_subscription_plan_s_d |
| 245 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | exabrain.dm_trd_coohom_currency_exchangerate_s_d |
| 246 | Revenue | Key Metrics/到期应续续约率 | 总续约率 （以上一订阅过期时间为横坐标） | 31499 | kdw_ods.ods_apiexchangerate_exchange_rates_i_d |
| 247 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 248 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | dwb_coohom_payment_subscription_plan_s_d |
| 249 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | exabrain.dm_trd_coohom_currency_exchangerate_s_d |
| 250 | Revenue | Key Metrics/到期应续续约率 | 续约率 （以上一订阅过期时间为横坐标） | 31500 | kdw_ods.ods_apiexchangerate_exchange_rates_i_d |

### Weekly Total Revenue

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 251 | Revenue | Weekly Total Revenue | Weekly 总收入 | 31326 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 252 | Revenue | Weekly Total Revenue | Weekly 支付人数 | 31326 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 253 | Revenue | Weekly Total Revenue | Weekly 客单价 | 31326 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### Weekly Total Revenue/当周

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 254 | Revenue | Weekly Total Revenue/当周 | Coohom Weekly Revenue | 30217 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 255 | Revenue | Weekly Total Revenue/当周 | Coohom Weekly Revenue | 30217 | exabrain.dwb_coohom_usr_upgrade_s_d |

### Weekly Total Revenue/订阅模式

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 256 | Revenue | Weekly Total Revenue/订阅模式 | Weekly 连续订阅模式总收入 | 31326 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 257 | Revenue | Weekly Total Revenue/订阅模式 | Weekly 连续订阅支付人数 | 31326 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 258 | Revenue | Weekly Total Revenue/订阅模式 | Weekly 连续订阅客单价 | 31326 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### Weekly Total Revenue/单品购买

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 259 | Revenue | Weekly Total Revenue/单品购买 | Weekly 单品购买会员总收入 | 31326 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 260 | Revenue | Weekly Total Revenue/单品购买 | Weekly 单品购买会员支付人数 | 31326 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 261 | Revenue | Weekly Total Revenue/单品购买 | Weekly 单品购买会员客单价 | 31326 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### Monthly Total Revenue

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 262 | Revenue | Monthly Total Revenue | Monthly 总收入 | 31326 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 263 | Revenue | Monthly Total Revenue | Monthly 支付人数 | 31326 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 264 | Revenue | Monthly Total Revenue | Monthly 客单价 | 31326 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### Total Revenue

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 265 | Revenue | Total Revenue | 总收入 | 31698 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 266 | Revenue | Total Revenue | 总支付人数 | 31698 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |
| 267 | Revenue | Total Revenue | 总客单价 | 31698 | kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d |

### ROI

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 268 | Revenue | ROI | 投放费用，用户首购收入和新订ROI total spending, first purchase and newsubscribe roi | 24175 | exabrain.dwb_ga_campaign_performance_by_country_i_d |
| 269 | Revenue | ROI | 投放费用，用户首购收入和新订ROI total spending, first purchase and newsubscribe roi | 24175 | kdw_dw.dim_iso3166_1 |
| 270 | Revenue | ROI | 投放费用，用户首购收入和新订ROI total spending, first purchase and newsubscribe roi | 24175 | exabrain.dws_coohom_trd_invoice_subscription_s_d |

### LTV

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 271 | Revenue | LTV | 24年6月至今 clv分布 | 30745 | exabrain.dw_flw_wt_coohomtool_i_d |
| 272 | Revenue | LTV | 24年6月至今 clv分布 | 30745 | kdw_dw.dwb_coohom_flw_daily_tool_use_record_by_tool_i_d |
| 273 | Revenue | LTV | 24年6月至今 clv分布 | 30745 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 274 | Revenue | LTV | 24年6月至今 clv分布 | 30745 | exabrain.dw_flw_wt_coohomtool_i_d |
| 275 | Revenue | LTV | 24年6月至今 clv分布 | 30745 | kdw_dw.dwb_coohom_flw_daily_tool_use_record_by_tool_i_d |
| 276 | Revenue | LTV | 24年6月至今 clv分布 | 30745 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 277 | Revenue | LTV | 24年6月至今 活跃用户arpu | 30748 | exabrain.dw_flw_wt_coohomtool_i_d |
| 278 | Revenue | LTV | 24年6月至今 活跃用户arpu | 30748 | kdw_dw.dwb_coohom_flw_daily_tool_use_record_by_tool_i_d |
| 279 | Revenue | LTV | 24年6月至今 活跃用户arpu | 30748 | exabrain.dws_coohom_trd_invoice_subscription_s_d |

### LTV/准工具用户LTV

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 280 | Revenue | LTV/准工具用户LTV | 24年6月至今 clv分布 | 30745 | exabrain.dw_flw_wt_coohomtool_i_d |
| 281 | Revenue | LTV/准工具用户LTV | 24年6月至今 clv分布 | 30745 | kdw_dw.dwb_coohom_flw_daily_tool_use_record_by_tool_i_d |
| 282 | Revenue | LTV/准工具用户LTV | 24年6月至今 clv分布 | 30745 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 283 | Revenue | LTV/准工具用户LTV | 24年6月至今 clv分布 | 30745 | exabrain.dw_flw_wt_coohomtool_i_d |
| 284 | Revenue | LTV/准工具用户LTV | 24年6月至今 clv分布 | 30745 | kdw_dw.dwb_coohom_flw_daily_tool_use_record_by_tool_i_d |
| 285 | Revenue | LTV/准工具用户LTV | 24年6月至今 clv分布 | 30745 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 286 | Revenue | LTV/准工具用户LTV | 24年6月至今 活跃用户arpu | 30748 | exabrain.dw_flw_wt_coohomtool_i_d |
| 287 | Revenue | LTV/准工具用户LTV | 24年6月至今 活跃用户arpu | 30748 | kdw_dw.dwb_coohom_flw_daily_tool_use_record_by_tool_i_d |
| 288 | Revenue | LTV/准工具用户LTV | 24年6月至今 活跃用户arpu | 30748 | exabrain.dws_coohom_trd_invoice_subscription_s_d |

### LTV/付费用户LTV

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 289 | Revenue | LTV/付费用户LTV | 24年7月至今 付费用户clv分布 | 30760 |  |
| 290 | Revenue | LTV/付费用户LTV | 24年7月至今 付费用户clv分布 | 30760 |  |
| 291 | Revenue | LTV/付费用户LTV | 24年7月至今 付费用户(本月付费)arpu | 30765 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 292 | Revenue | LTV/付费用户LTV | 24年7月至今 付费用户clv分布 （day） | 31617 | exabrain.dw_flw_wt_coohomtool_i_d |
| 293 | Revenue | LTV/付费用户LTV | 24年7月至今 付费用户clv分布 （day） | 31617 | exabrain.dws_coohom_trd_invoice_subscription_s_d |

### Revenue断约

| 排序 | 分类 | 看板目录 | 图标 | 查询id | 关联表 |
| --- | --- | --- | --- | --- | --- |
| 294 | Revenue | Revenue断约 | Revenue用户分层 | 29220 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 295 | Revenue | Revenue断约 | Revenue用户分层 | 29220 | exabrain.dm_dim_calendar |
| 296 | Revenue | Revenue断约 | Revenue用户分层 | 29220 | exabrain.dwb_coohom_usr_upgrade_s_d |
| 297 | Revenue | Revenue断约 | 断约人数 | 29673 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 298 | Revenue | Revenue断约 | 断约人数 | 29673 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 299 | Revenue | Revenue断约 | Cancel subscribe country distribution | 29676 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 300 | Revenue | Revenue断约 | Cancel subscribe country distribution | 29676 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 301 | Revenue | Revenue断约 | Cancel subscribe plan distribution | 29677 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 302 | Revenue | Revenue断约 | Cancel subscribe plan distribution | 29677 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
| 303 | Revenue | Revenue断约 | Cancel subscribe Details | 29678 | exabrain.dws_coohom_trd_invoice_subscription_s_d |
| 304 | Revenue | Revenue断约 | Cancel subscribe Details | 29678 | kdw_dw.dwb_flw_yuntutooluserecord_valid_group_lasts_i_d |
| 305 | Revenue | Revenue断约 | Cancel subscribe Details | 29678 | exabrain.dw_flw_wt_coohomrendering_i_d |
| 306 | Revenue | Revenue断约 | Cancel subscribe Details | 29678 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |
