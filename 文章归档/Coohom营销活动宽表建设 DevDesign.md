---
title: "<Coohom营销活动宽表建设> DevDesign"
platform: confluence
page_id: "81300197667"
page_version: 45
tags:
  - Coohom
  - 数据仓库
  - DevDesign
---

# Coohom营销活动宽表建设 DevDesign

> [!note] 批注｜同一订单可以出现在多个活动里
> 假设一张 100 美元的账单同时命中活动 A 和 B，关联后两行都带着 100 美元。分活动看，两组都能看到这笔账单；若直接相加，总额就成了 200 美元。核对总收入时应先回到[[Coohom Invoice宽表建设 DevDesign|账单明细]]的唯一键，按业务规则确认活动归属。

[[#1 需求分析]] · [[#2 模型建设]] · [[#2.1 数据流图]] · [[#2.2 表结构]] · [[#3 使用手册]]

## 1 需求分析

针对COOHOM C端营销侧数据宽表建设，广告活动包含打折活动、优惠券、折扣码活动、拼团活动、满减、满赠，大转盘活动当前并未测试，数仓侧不进行开发。

### KEY_METRICS 能力：

支持对不同国家进行个性化投放，找出最适宜的人群，地区和定价，实现营收最大化

1，对每个营销活动计算订单数，购买人数，总收入（支持日期，国家筛选）

2，探查不同折扣码使用明细+完成支付比例

3，探查不同拼团活动对收入的影响（支持日期，国家筛选）

## 2 模型建设

### 2.1 数据流图

注意: log层粉色 , ods层紫色 , dw层蓝色 ,目标表橙色.子查询单独一列展示

1,dwd_coohom_trd_toc_order_promotion_info_s_d(Coohom toc订单活动详情表)

```mermaid
flowchart TD
%% 定义节点
order["order<br/>(dwd_coohom_trd_toc_order_detail_s_d)"]
order_promotion["order_promotion<br/>(ods_payment_order_promotion_s_d)"]
promotion["promotion<br/>(dim_coohom_toc_promotion_s_d)"]
order_coupon["order_coupon<br/>(ods_payment_order_promotion_s_d)"]
coupon["coupon<br/>(dim_coohom_toc_coupon_s_d)"]
order_market["order_market<br/>(ods_payment_order_promotion_s_d)"]
group_purchase["group_purchase<br/>(ods_payment_user_group_purchase_record_s_d)"]
market["market<br/>(ods_payment_group_purchase_s_d)"]
target_table["target_table<br/>(dwd_coohom_trd_toc_order_promotion_info_s_d)"]

%% 样式定义
classDef dwd fill:#e1f5fe,stroke:#01579b,stroke-width:2px
classDef ods fill:#f3e5f5,stroke:#4a148c,stroke-width:2px
classDef dim fill:#e8f5e8,stroke:#1b5e20,stroke-width:2px
classDef target fill:#ffe082,stroke:#f57f17,stroke-width:2px

%% 应用样式
class order dwd
class order_promotion,order_coupon,order_market,group_purchase ods
class promotion,coupon dim
class market ods
class target_table target

%% 关系连接及关联类型和字段
order -->|left join by order_id| order_promotion
order -->|left join by order_id| order_coupon
order -->|left join by order_id| order_market
order_market -->|left join by order_id| group_purchase
order_market -->|left join by promotion_id| market
market -->|inner join by group_purchase_id| group_purchase

order_promotion -->|inner join by promotion_id| promotion
order_coupon -->|inner join by promotion_id| coupon

%% 目标表关系（虚线箭头）
order -.-> target_table
order_promotion -.-> target_table
promotion -.-> target_table
order_coupon -.-> target_table
coupon -.-> target_table
order_market -.-> target_table
group_purchase -.-> target_table
market -.-> target_table
```

2,dws_coohom_trd_toc_invoice_promotion_info_s_d(Coohom toc账单支付与促销详情表)

```mermaid
flowchart TD
%% 定义节点
invoice["invoice<br/>(dws_coohom_trd_daily_toc_invoice_s_d)"]
stay_subscription["stay_subscription<br/>(dwd_log_coohom_stay_subscription_pro_year)"]
promotion["promotion<br/>(dwd_coohom_trd_toc_order_promotion_info_s_d)"]
invoice_rn["invoice_rn<br/>(dws_coohom_trd_daily_toc_invoice_s_d)"]
target_table["target_table<br/>(dws_coohom_trd_toc_invoice_promotion_info_s_d)"]

%% 样式定义
classDef dws fill:#e1f5fe,stroke:#01579b,stroke-width:2px
classDef kdw_log fill:#ffcdd2,stroke:#d32f2f,stroke-width:2px
classDef dwd fill:#e1f5fe,stroke:#01579b,stroke-width:2px
classDef target fill:#ffe082,stroke:#f57f17,stroke-width:2px

%% 应用样式
class invoice,invoice_rn dws
class stay_subscription kdw_log
class promotion dwd
class target_table target

%% 关系连接及关联类型和字段
invoice -->|left join by subscription_token| stay_subscription
invoice -->|left join by invoice_token and subscription_token| filtered_promotion

invoice -.->|inner join by user_id and _time between real_period_start and next_start| stay_subscription
promotion -.->|inner join by order_id| invoice_rn

%% 目标表关系（虚线箭头）
invoice -.-> target_table
stay_subscription -.-> target_table
promotion -.-> target_table
```

> [!note] 批注｜活动怎样落到账单上
> 图中订单活动与账单序号按 `order_id` 关联，账单与 `filtered_promotion` 则按两个 token 关联。原图没有展开 `filtered_promotion` 的生成步骤。下方 `promo_id` 行的伪代码说明了按序号判断活动是否生效的条件。

### 2.2 表结构

#### dwd_coohom_trd_toc_order_promotion_info_s_d（Coohom toc 订单营销活动宽表）

| 字段名 | 类型 | 中文名 | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- |
| `order_id` | BIGINT | 订单id | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `product_id` | BIGINT | 商品id | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `product_number` | BIGINT | 商品数量 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `product_currency` | STRING | 购买货币 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `product_amt` | BIGINT | 商品金额 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `product_type` | BIGINT | 商品类型 (1: 一次性购买, 2: 订阅) | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `product_name` | STRING | 商品名称 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `sku` | STRING | sku | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `plan_id` | STRING | 订阅id | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `sku_interval` | STRING | 订阅周期 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `sku_type` | STRING | 商品类型 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `sku_mode` | STRING | 扣款方式 (ONCE: 一次性, CYCLE: 周期性) | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `is_trial` | BIGINT | 是否试用方案 (1: true, 0: false) | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `sub_mode_type` | STRING | 购买类型 (渲染券, 单品, 订阅) | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `order_origin_amt` | BIGINT | 订单原始金额 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `order_amt` | BIGINT | 订单实际金额 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `order_amt_usd` | DOUBLE | 统一美元金额 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `order_currency` | STRING | 订单金额币种 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `previous_membership_deduction` | BIGINT | 升级后返回金额 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `user_id` | BIGINT | 用户id | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `kjl_user_id` | BIGINT | k_id | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `order_status` | BIGINT | 订单状态 (1: 待支付, 2: 已付款,待生效, 3: 生效中, 4: 已生效, 5: 已关闭) | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `order_status_chs` | STRING | 订单状态-中文 (待支付, 已付款,待生效, 生效中, 已生效, 已关闭) | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `created_time` | TIMESTAMP | 创建时间UTC8 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `last_modified` | TIMESTAMP | 更新时间UTC8 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `local_created_time` | TIMESTAMP | 本地创建时间 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `local_last_modified` | TIMESTAMP | 本地更新时间 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `country` | STRING | 下单国家cc | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `country_chs` | STRING | 下单国家中文 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `cc` | STRING | 国家ISO3166双字母缩写 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `iso3166_sc_name` | STRING | cc的iso3166里的中文名 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `country_name` | STRING | Country name based on ISO 3166. | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `region_name` | STRING | Region or state name. | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `city_name` | STRING | City name. | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `operator` | STRING | 订单操作人 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `platform` | STRING | 操作平台 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `trial_days` | BIGINT | 试用天数 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `country_en` | STRING | 下单国家英文 | 直接取数 | dwd_coohom_trd_toc_order_detail_s_d |  |  |
| `promo_type` | STRING | 促销类型 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_id` | BIGINT | 促销ID | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_name` | STRING | 促销名称 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_priority` | BIGINT | 优先级 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_provide_type` | STRING | 优惠券领取形式 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_actv_type` | STRING | 促销活动类型 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_actv_type_chs` | STRING | 促销活动类型中文描述 (GOODS: 商品活动, COUPON: 优惠券活动, FULL_REDUCTION: 满减活动, FULL_SEND: 满送活动, 其它) | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_start_time` | TIMESTAMP | 开始时间 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_end_time` | TIMESTAMP | 结束时间 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `audit_status` | STRING | 审批状态 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `audit_status_chs` | STRING | 审批状态中文描述 (0: 不可用, 1: 可用, -1: 预览（线下环境可用）, 其它) | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `buy_count` | BIGINT | 购买数量，满赠/满减活动时有效 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `free_count` | BIGINT | 优惠数量，满赠/满减活动时有效 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_group_ids` | STRING | 支持人群 ，分割 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_skus` | STRING | 试用商品 ,分割 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_currency` | STRING | 币种 ,分割 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_scene` | BIGINT | 场景ID | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_scene_name` | STRING | 场景名称 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `promo_scene_desc` | STRING | 场景的描述 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `discount_deduct_json` | STRING | 多币种抵扣金额 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `discount_max_deduct` | STRING | 最高扣减金额 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `discount_name` | STRING | 折扣名称 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `discount_type` | STRING | 折扣类型 (DISCOUNT: 百分比折扣, DEDUCT: 现金抵扣, 其它) | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `discount_type_chs` | STRING | 折扣类型中文描述 (DISCOUNT: 百分比折扣, DEDUCT: 现金抵扣, 其它) | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `discount_value` | DOUBLE | 折扣百分比 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `discount_coupon_id` | STRING | 折扣优惠券 | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `discount_usage_mode` | BIGINT | 优惠券持续时间 (0: 单次有效, 1: 永久有效, 其它) | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `discount_usage_mode_chs` | STRING | 优惠券持续时间中文描述 (0: 单次有效, 1: 永久有效, 其它) | 直接取数 | dim_coohom_toc_promotion_s_d |  |  |
| `coupon_code` | STRING | 优惠券code | 直接取数 | dim_coohom_toc_coupon_s_d |  |  |
| `coupon_type` | STRING | 优惠类型 (Coupon: 优惠券, Promo Code: 优惠码) | 直接取数 | dim_coohom_toc_coupon_s_d |  |  |
| `group_audit_status` | bigint | 审批状态 | 直接取数 | ods_payment_group_purchase_s_d |  |  |
| `group_discount` | double | 团员商品折扣 | 直接取数 | ods_payment_group_purchase_s_d |  |  |
| `group_start_time` | timestamp | 开始时间 | 直接取数 | ods_payment_group_purchase_s_d |  |  |
| `group_end_time` | timestamp | 结束时间 | 直接取数 | ods_payment_group_purchase_s_d |  |  |
| `group_leader_discount` | string | 团长折扣 JSON数据 | 直接取数 | ods_payment_group_purchase_s_d |  |  |
| `group_people_count` | bigint | 拼团人数 | 直接取数 | ods_payment_group_purchase_s_d |  |  |
| `group_quota` | bigint | 团购限购数量 | 直接取数 | ods_payment_group_purchase_s_d |  |  |
| `group_time` | bigint | 拼团失效， 单位（h） | 直接取数 | ods_payment_group_purchase_s_d |  |  |
| `group_name` | string | 拼团活动名称 | 直接取数 | ods_payment_group_purchase_s_d |  |  |
| `group_sku_type` | string | 商品类型 | 直接取数 | ods_payment_group_purchase_s_d |  |  |
| `group_stripe_coupon_code` | string | 团员折扣StripeCouponCode | 直接取数 | ods_payment_group_purchase_s_d |  |  |
| `group_total` | bigint | 总库存 | 直接取数 | ods_payment_group_purchase_s_d |  |  |
| `is_virtual_group` | bigint | 是否虚拟成团 | 直接取数 | ods_payment_group_purchase_s_d |  |  |
| `group_purchase_pay_success` | bigint | 用户是否支付成功 | 直接取数 | ods_payment_user_group_purchase_record_s_d |  |  |
| `group_purchase_role` | string | 用户在团内角色 | 直接取数 | ods_payment_user_group_purchase_record_s_d |  |  |
| `user_group_purchase_id` | bigint | 用户团id | 直接取数 | ods_payment_user_group_purchase_record_s_d |  |  |
| `group_id` | bigint | 拼团活动id | 直接取数 | ods_payment_user_group_purchase_record_s_d |  |  |
| `ds` | string | 分区字段 |  |  |  |  |

#### dws_coohom_trd_toc_invoice_promotion_info_s_d（Coohom toc账单支付与促销详情表）

| 字段名 | 类型 | 中文名 | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- |
| `user_id` | BIGINT | 用户id | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `kjl_user_id` | BIGINT | k_id | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `email` | STRING | 用户邮箱 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `subscription_token` | STRING | 订阅token | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `invoice_token` | STRING | 账单token | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `card_brand` | STRING | 支付卡品牌 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `card_number` | STRING | 支付卡后四位 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `description` | STRING | 商品描述 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `plan_id` | STRING | 订阅id | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `sku` | STRING | sku | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `sku_interval` | STRING | 订阅周期 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `sku_type` | STRING | 商品类型 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `sku_mode` | STRING | 扣款方式 (ONCE: 一次性, CYCLE: 周期性) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `sub_mode_type` | STRING | 购买类型 (渲染券, 单品, 订阅) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `pay_mode` | STRING | 支付模式 (payment: 单次, subscription: 订阅) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `amount` | BIGINT | 金额 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `order_origin_amt` | BIGINT | 订单原始金额 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `previous_membership_deduction` | BIGINT | 升级后返回金额 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `currency` | STRING | 币种 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `amt_usd` | DOUBLE | 金额(单位美元) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `real_period_start` | TIMESTAMP | 订阅起始时间UTC8 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `real_period_end` | TIMESTAMP | 订阅结束时间UTC8 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `created_date` | TIMESTAMP | 账单创建时间UTC8 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `created_time` | TIMESTAMP | 创建时间UTC8 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `last_modified` | TIMESTAMP | 更新时间UTC8 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `pay_success` | BOOLEAN | 支付状态 (true: 成功, false: 失败) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `pay_success_date` | TIMESTAMP | 用户支付成功对应的时间UTC8 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `pay_success_day` | STRING | 支付账单成功所在日UTC8 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `pay_success_week` | STRING | 支付账单成功所在周UTC8 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `pay_success_month` | STRING | 支付账单成功所在月UTC8 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `pay_reason_chs` | STRING | 付款原因-中文 (1: 创建订阅, 2: 续约, 其它) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `pay_fail_code` | STRING | 支付失败code | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `pay_fail_reason` | STRING | 支付失败原因 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `pay_fail_detail` | STRING | 支付失败的详细原因 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `is_issued` | BOOLEAN | 判断账单是否完成开发票 (默认0) (true: 已完成, false: 未完成) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `title` | STRING | 发票的抬头 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `address` | STRING | 发票地址 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `dollar_amount` | BIGINT | stripe返回美元金额(单位美分) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `payment_country` | STRING | stripe返回付费卡所属国家 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `payment_link` | STRING | 支付凭证链接 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `pay_source` | STRING | 支付渠道 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `pay_type` | STRING | 支付方式 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `payment_method` | STRING | paymermax支付方式类型 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `target_org` | STRING | 目标机构 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `is_freetrial` | BOOLEAN | 是否免费试用 (true: 是, false: 否) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `is_freecharge` | BOOLEAN | 是否免费赠送 (true: 是, false: 否) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `order_id` | BIGINT | 订单id | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `product_number` | BIGINT | 商品数量 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `order_status_chs` | STRING | 订单状态-中文 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `order_local_created_time` | TIMESTAMP | 订单本地创建时间 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `order_local_last_modified` | TIMESTAMP | 订单本地更新时间 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `country` | STRING | 下单国家cc | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `country_chs` | STRING | 下单国家中文 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `cc` | STRING | 国家ISO3166双字母缩写 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `iso3166_sc_name` | STRING | cc的iso3166里的中文名 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `country_name` | STRING | Country name based on ISO 3166. | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `region_name` | STRING | Region or state name. | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `city_name` | STRING | City name. | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `active_country_en` | STRING | 活跃访问属地（国家/地区）英文 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `active_country_sc` | STRING | 活跃访问属地（国家/地区）中文 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `active_cc` | STRING | 活跃访问属地（国家/地区）代码（ISO3166双字母缩写） | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `operator` | STRING | 订单操作人 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `platform` | STRING | 操作平台 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `trial_days` | BIGINT | 试用天数 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `is_proxy` | BOOLEAN | 是否代理订单 (true: 是, false: 否) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `is_proxy_advance_payment` | BOOLEAN | 是否代理预付款 (true: 是, false: 否) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `member_status_chs` | STRING | 会员生效状态-中文 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `source_chs` | STRING | 来源-中文 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `is_frozen` | BOOLEAN | 是否冻结过 (true: 是, false: 否) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `is_active` | BOOLEAN | 账单当前是否在约 (true: 是, false: 否) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `order_type_user` | STRING | 订阅类型(用户) （新签, 续约, 试用, 渲染券） | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `member_level` | STRING | 用户账单分层 （新签, 连续续约, 升级, 降级, 召回, 其他） | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_user_type` | STRING | 用户账户类型 （个人用户, 企业, APIC） | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_occupation` | STRING | Coohom用户职业 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_user_level` | STRING | Coohom用户级别 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_register_country_en` | STRING | Coohom用户注册国家（英文） | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_register_country_sc` | STRING | Coohom用户注册国家（中文） | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_register_utmchannel` | STRING | Coohom用户注册来源渠道 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_register_utmsource` | STRING | Coohom用户注册来源渠道（utm_source） | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_register_utmmedium` | STRING | Coohom用户注册来源渠道（utm_medium） | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_register_utmcampaign` | STRING | Coohom用户注册来源渠道（utm_campaign） | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_register_uri` | STRING | Coohom用户注册落地页 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `is_coohom_paid` | BOOLEAN | Coohom用户是否付费 (true: 是, false: 否) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `registration_method` | STRING | Coohom用户注册方式 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_register_utmterm` | STRING | Coohom用户注册来源渠道（utm_term） | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_register_platform` | STRING | 注册终端 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_user_role` | STRING | Coohom用户类型（BD, 个人业主, 管理员, 个人设计师, 其他） | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `coohom_subscription_version` | STRING | 订阅版本 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `user_register_time` | TIMESTAMP | 国际站用户注册时间UTC8 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `user_register_day` | STRING | 国际站用户创建所在日 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `user_register_week` | STRING | 国际站用户创建所在周 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `is_deep_user` | BOOLEAN | 是否深度用户 (true: 是, false: 否) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `is_first_buy` | BOOLEAN | 是否首次支付 (true: 是, false: 否) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `last_sku` | STRING | 用户上一个sku | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `sku_level` | STRING | sku等级 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `country_en` | STRING | 下单国家英文 | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `subscription_status` | INT | 订阅状态 (0: 订阅中, 1: 取消, 2: 过期, 3: 无效, 4: 试用, -1: 标识不在用, 其它) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `subscription_status_chs` | STRING | 订阅状态-中文 (订阅中, 取消, 过期, 无效, 试用, 标识不在用, 其它) | 直接取数 | dws_coohom_trd_daily_toc_invoice_s_d |  |  |
| `is_subscription_win_back` | BOOLEAN | 是否为订阅召回 |  | dwd_log_coohom_stay_subscription_pro_year.coupon = 'lU2Hm5wn'<br>_time BETWEEN real_period_start and COALESCE (next_start,real_period_end)<br>当前队则为实付金额为订单原价的50%,且埋点时间位于账单时间之前 |  |  |
| `promo_id` | BIGINT | 促销ID |  | dwd_coohom_trd_toc_order_promotion_info_s_d | [[#promo_id 取值逻辑]] | 活动相关,下同<br>不同的活动作用到账单的笔数不同 |
| `promo_type` | STRING | 促销类型 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `promo_name` | STRING | 促销名称 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `promo_priority` | BIGINT | 优先级 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `promo_provide_type` | STRING | 优惠券领取形式 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `promo_actv_type` | STRING | 促销活动类型 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `promo_actv_type_chs` | STRING | 促销活动类型中文描述 (GOODS: 商品活动, COUPON: 优惠券活动, FULL_REDUCTION: 满减活动, FULL_SEND: 满送活动, 其它) | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `promo_start_time` | TIMESTAMP | 促销开始时间UTC8 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `promo_end_time` | TIMESTAMP | 促销结束时间UTC8 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `audit_status` | STRING | 审批状态 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `audit_status_chs` | STRING | 审批状态中文描述 (0: 不可用, 1: 可用, -1: 预览（线下环境可用）, 其它) | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `buy_count` | BIGINT | 购买数量，满赠/满减活动时有效 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `free_count` | BIGINT | 优惠数量，满赠/满减活动时有效 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `promo_group_ids` | STRING | 支持人群 ，分割 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `promo_skus` | STRING | 试用商品 ,分割 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `promo_currency` | STRING | 币种 ,分割 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `promo_scene` | BIGINT | 场景ID | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `promo_scene_name` | STRING | 场景名称 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `promo_scene_desc` | STRING | 场景的描述 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `discount_deduct_json` | STRING | 多币种抵扣金额 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `discount_max_deduct` | STRING | 最高扣减金额 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `discount_name` | STRING | 折扣名称 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d<br>dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `discount_type` | STRING | 折扣类型 (DISCOUNT: 百分比折扣, DEDUCT: 现金抵扣, 其它) | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `discount_type_chs` | STRING | 折扣类型中文描述 (DISCOUNT: 百分比折扣, DEDUCT: 现金抵扣, 其它) | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `discount_value` | DOUBLE | 折扣百分比 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `discount_coupon_id` | STRING | 折扣优惠券 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `discount_usage_mode` | BIGINT | 优惠券持续时间 (0: 单次有效, 1: 永久有效, 其它) | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `discount_usage_mode_chs` | STRING | 优惠券持续时间中文描述 (0: 单次有效, 1: 永久有效, 其它) | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `coupon_code` | STRING | 优惠券code | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `coupon_type` | STRING | 优惠类型 (Coupon: 优惠券, Promo Code: 优惠码) | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_audit_status` | bigint | 审批状态 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_discount` | double | 团员商品折扣 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_start_time` | timestamp | 开始时间 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_end_time` | timestamp | 结束时间 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_leader_discount` | string | 团长折扣 JSON数据 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_people_count` | bigint | 拼团人数 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_quota` | bigint | 团购限购数量 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_time` | bigint | 拼团失效， 单位（h） | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_name` | string | 拼团活动名称 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_sku_type` | string | 商品类型 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_stripe_coupon_code` | string | 团员折扣StripeCouponCode | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_total` | bigint | 总库存 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `is_virtual_group` | bigint | 是否虚拟成团 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_purchase_pay_success` | bigint | 用户是否支付成功 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `group_purchase_role` | string | 用户在团内角色 | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `user_group_purchase_id` | bigint | 用户团id | 直接取数 | dwd_coohom_trd_toc_order_promotion_info_s_d |  |  |
| `ds` | string | 分区字段 |  |  |  |  |

#### 字段取值伪代码

##### promo_id 取值逻辑

```sql
CASE
    WHEN promotion.discount_usage_mode = 0 AND (promotion.promo_id = 5 OR promo_name LIKE '%free trial%' OR promo_name LIKE '%试用%') AND invoice_rn.rn <= 2 THEN 1
    WHEN promotion.discount_usage_mode = 0 AND COALESCE(promotion.promo_id, 0) <> 5 AND invoice_rn.rn < 2 THEN 1
    WHEN promotion.discount_usage_mode = 1 THEN 1
    WHEN promotion.discount_usage_mode IS NULL AND (promotion.promo_name IS NOT NULL OR coupon_code IS NOT NULL) AND invoice_rn.rn < 2 THEN 1
    ELSE 0
END AS is_valid_promotion
```

> [!warning] 批注｜字段名与计算结果不一致
> 账单活动表 `promo_id` 这一行的伪代码返回 1 或 0，别名是 `is_valid_promotion`。它判断活动是否适用于当前账单，不能把 1 或 0 当成活动 ID。原表没有在这里给出实际 ID 的完整取值逻辑。

## 3 使用手册

dwd_coohom_trd_toc_order_promotion_info_s_d表粒度为订单+活动，一笔订单会对应多个活动（如order_id = 532015），业务之后会慢慢做成1V1的限制.

dws_coohom_trd_toc_invoice_promotion_info_s_d 表粒度为账单+活动,当前活动可能对一笔账单有效,也可能是永久有效,特殊情况为使用订单作用于两笔

对于拼团活动,存在order_id和拼团活动关联关系缺失的情况,.原因是用户选择了拼团并创建订单,未买,一段时间后再次点击此团,创建了订单,上一次的绑定关系会缺失.

### 计算不同营销活动+sku对应的订单数

```sql
SELECT
    sku
    , promo_name
    , COUNT(DISTINCT order_id) AS order_cnt
FROM hive_prod.kdw_dw.dwd_coohom_trd_toc_order_promotion_info_s_d
WHERE ds = '${bdp.system.bizdate}'
AND promo_id IS NOT NULL
GROUP BY
sku
, promo_name
ORDER BY COUNT(DISTINCT order_id) DESC
```

> [!note] 批注｜按组去重不能跨组相加
> 每个 SKU 和活动名组合内部按 `order_id` 去重。如果同一订单参加两个活动，两个组合都计 1，合计不等于全局唯一订单数。

### 计算不同优惠券类型对应的订单数

```sql
SELECT
    coupon_type
    , COUNT(DISTINCT order_id) AS order_cnt
FROM hive_prod.kdw_dw.dwd_coohom_trd_toc_order_promotion_info_s_d
WHERE ds = '${bdp.system.bizdate}'
AND coupon_code IS NOT NULL
GROUP BY coupon_type
```

### 计算营销活动带来的订单占比

```sql
SELECT
    COUNT(DISTINCT IF(promo_name IS NOT NULL, order_id, NULL)) AS promo_order
    , COUNT(DISTINCT order_id) AS order_cnt
    , ROUND(100 * COUNT(DISTINCT IF(promo_name IS NOT NULL, order_id, NULL)) / COUNT(DISTINCT order_id), 2) AS promo_order_ratio
FROM hive_prod.kdw_dw.dwd_coohom_trd_toc_order_promotion_info_s_d
WHERE ds = '20250909'
```

> [!note] 批注｜占比的分子与分母
> 示例固定在 `20250909` 分区。分子以 `promo_name` 非空判断是否有活动，分母是该表这个分区内的不同订单数。核对全站占比时，还要确认无活动订单是否都进了这张表。

返回[[Coohom宽表建设|宽表建设总览]] · [[Coohom宽表来源表及相关指标|来源表及相关指标]]
