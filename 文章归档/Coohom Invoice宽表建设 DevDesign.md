---
title: "<Coohom Invoice宽表建设> DevDesign"
platform: confluence
page_id: "81303604588"
page_version: 7
tags:
  - Coohom
  - 数据仓库
  - DevDesign
---

# Coohom Invoice宽表建设 DevDesign

> [!note] 批注｜先分清账单和用户
> 一名用户可以有多张账单。原文要求在同一分区按 `invoice_token` 和 `subscription_token` 的组合检查唯一性。统计人数还要确认用哪个用户标识去重。若要分析账单命中的活动，见[[Coohom营销活动宽表建设 DevDesign|营销活动宽表]]；只想查用户当前属性，可对照[[Coohom用户维度宽表建设 DevDesign|用户维度宽表]]。

[[#1 需求分析]] · [[#2 模型建设]] · [[#2.1 数据流图]] · [[#2.2 表结构]] · [[#3 使用手册]]

## 1 需求分析

针对COOHOM C端账单表进行分析,统一美元,统一时区,修正因历史原因导致的在约缺失,账单起始结束时间不准等问题

### KEY_METRICS 能力：

支持对不同国家,支付方式,商品sku,不同订阅层级进行分析,助力分析关键影响点.

1，在约人数的变化分析（支持日期，国家,sku筛选）

2，不同账单分层的人数和总额变化分析（支持日期，国家,sku筛选）

3, 不同支付方式的人数和总额变化,优化支付类型（支持日期，国家筛选）

4, 代理订单带来的收入和代理的消耗

## 2 模型建设

### 2.1 数据流图

注意: log层粉色 , ods层紫色 , dw层蓝色 ,目标表橙色.子查询单独一列展示

dws_coohom_trd_daily_toc_invoice_s_d(Coohom toc账单详情表)

```mermaid
flowchart TD
%% 定义节点
invoice["invoice<br/>(dwd_coohom_trd_toc_invoice_payment_s_d)"]
subscription_user["subscription_user<br/>(dwd_coohom_trd_toc_current_subscription_user_s_d)"]
member_change["member_change<br/>(dwd_coohom_trd_toc_member_change_record_s_d)"]
member_invoice["member_invoice<br/>(dwd_coohom_trd_toc_invoice_payment_s_d)"]
active_user["active_user<br/>(dwd_coohom_trd_toc_current_subscription_user_s_d)"]
coohom_user["coohom_user<br/>(dwb_usr_coohom_user_s_d)"]
deepuser["deepuser<br/>(dws_coohom_usr_tag_deepuser_by_user_s_d)"]
active_country["active_country<br/>(dws_notation_u1d_coohomvisitor_1_i_d)"]
target_table["target_table<br/>(dws_coohom_trd_daily_toc_invoice_s_d)"]

%% 样式定义
classDef dwd fill:#e1f5fe,stroke:#01579b,stroke-width:2px
classDef dwb fill:#e1f5fe,stroke:#01579b,stroke-width:2px
classDef dws fill:#e1f5fe,stroke:#01579b,stroke-width:2px
classDef target fill:#ffe082,stroke:#f57f17,stroke-width:2px

%% 应用样式
class invoice,member_invoice dwd
class subscription_user,active_user dwd
class member_change dwd
class coohom_user dwb
class deepuser,active_country dws
class target_table target

%% 关系连接及关联类型和字段
invoice -->|left join by order_id| subscription_user
invoice -->|left join by order_id| member_change
invoice -->|left join by invoice_token and subscription_token| member_invoice

main_invoice -->|left join by user_id| active_user
main_invoice -->|left join by invoice_token and subscription_token| member_invoice
main_invoice -->|left join by user_id| coohom_user
main_invoice -->|left join by user_id| deepuser
main_invoice -->|left join by user_id| active_country

%% 目标表关系（虚线箭头）
invoice -.-> target_table
subscription_user -.-> target_table
member_change -.-> target_table
member_invoice -.-> target_table
active_user -.-> target_table
coohom_user -.-> target_table
deepuser -.-> target_table
active_country -.-> target_table
```

> [!note] 批注｜图中有一个未展开的中间节点
> 前半段以 `invoice` 为起点，关联在约、用户和国家等信息时改从 `main_invoice` 出发。原图没有画出两者之间的加工步骤。不能仅凭两组连线判断在关联前是否已经去重。

### 2.2 表结构

dws_coohom_trd_daily_toc_invoice_s_d

#### dws_coohom_trd_daily_toc_invoice_s_d(Coohom toc账单详情表)

| 字段名 | 类型 | 中文名 | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- |
| `user_id` | BIGINT | 用户id | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `kjl_user_id` | BIGINT | k_id | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `email` | STRING | 用户邮箱 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `subscription_token` | STRING | 订阅token | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `invoice_token` | STRING | 账单token | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `card_brand` | STRING | 支付卡品牌 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `card_number` | STRING | 支付卡后四位 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `description` | STRING | 商品描述 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `plan_id` | STRING | 订阅id | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `sku` | STRING | sku | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `sku_interval` | STRING | 订阅周期 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `sku_type` | STRING | 商品类型 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `sku_mode` | STRING | 扣款方式 (ONCE: 一次性, CYCLE: 周期性) | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `sub_mode_type` | STRING | 购买类型 (渲染券, 单品, 订阅) | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `pay_mode` | STRING | 支付模式 (payment: 单次, subscription: 订阅) | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `amount` | BIGINT | 金额 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `order_origin_amt` | BIGINT | 订单原始金额 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `previous_membership_deduction` | BIGINT | 升级后返回金额 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `currency` | STRING | 币种 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `amt_usd` | DOUBLE | 金额(单位美元) | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `real_period_start` | TIMESTAMP | 订阅起始时间UTC8 |  |  | [[#real_period_start 取值逻辑]] |  |
| `real_period_end` | TIMESTAMP | 订阅结束时间UTC8 |  |  | [[#real_period_end 取值逻辑]] |  |
| `created_date` | TIMESTAMP | 账单创建时间UTC8 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `created_time` | TIMESTAMP | 创建时间UTC8 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `last_modified` | TIMESTAMP | 更新时间UTC8 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `pay_success` | BOOLEAN | 支付状态 (true: 成功, false: 失败) | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `pay_success_date` | TIMESTAMP | 用户支付成功对应的时间UTC8 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `pay_success_day` | STRING | 支付账单成功所在日UTC8 |  |  | `DATE_FORMAT(main_invoice.pay_success_date, 'yyyyMMdd')` |  |
| `pay_success_week` | STRING | 支付账单成功所在周UTC8 |  |  | `DATE_FORMAT(DATE_TRUNC('WEEK', main_invoice.pay_success_date), 'yyyyMMdd')` |  |
| `pay_success_month` | STRING | 支付账单成功所在月UTC8 |  |  | `DATE_FORMAT(DATE_TRUNC('MONTH', main_invoice.pay_success_date), 'yyyyMMdd')` |  |
| `pay_reason_chs` | STRING | 付款原因-中文 (1: 创建订阅, 2: 续约, 其它) | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `pay_fail_code` | STRING | 支付失败code | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `pay_fail_reason` | STRING | 支付失败原因 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `pay_fail_detail` | STRING | 支付失败的详细原因 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `is_issued` | BOOLEAN | 判断账单是否完成开发票 (默认0) (true: 已完成, false: 未完成) | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `title` | STRING | 发票的抬头 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `address` | STRING | 发票地址 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `dollar_amount` | BIGINT | stripe返回美元金额(单位美分) | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `payment_country` | STRING | stripe返回付费卡所属国家 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `payment_link` | STRING | 支付凭证链接 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `pay_source` | STRING | 支付渠道 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `pay_type` | STRING | 支付方式 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `payment_method` | STRING | paymermax支付方式类型 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `target_org` | STRING | 目标机构 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `is_freetrial` | BOOLEAN | 是否免费试用 (true: 是, false: 否) | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `is_freecharge` | BOOLEAN | 是否免费赠送 (true: 是, false: 否) |  |  | [[#is_freecharge 取值逻辑]] |  |
| `order_id` | BIGINT | 订单id | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `product_number` | BIGINT | 商品数量 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `order_status_chs` | STRING | 订单状态-中文 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `order_local_created_time` | TIMESTAMP | 订单本地创建时间 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `order_local_last_modified` | TIMESTAMP | 订单本地更新时间 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `country` | STRING | 下单国家cc | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `country_chs` | STRING | 下单国家中文 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `cc` | STRING | 国家ISO3166双字母缩写 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `iso3166_sc_name` | STRING | cc的iso3166里的中文名 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `country_name` | STRING | Country name based on ISO 3166. | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `region_name` | STRING | Region or state name. | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `city_name` | STRING | City name. | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `active_country_en` | STRING | 活跃访问属地（国家/地区）英文 | 直接取数 | dws_notation_u1d_coohomvisitor_1_i_d |  |  |
| `active_country_sc` | STRING | 活跃访问属地（国家/地区）中文 | 直接取数 | dws_notation_u1d_coohomvisitor_1_i_d |  |  |
| `active_cc` | STRING | 活跃访问属地（国家/地区）代码（ISO3166双字母缩写） | 直接取数 | dws_notation_u1d_coohomvisitor_1_i_d |  |  |
| `operator` | STRING | 订单操作人 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `platform` | STRING | 操作平台 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `trial_days` | BIGINT | 试用天数 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `is_proxy` | BOOLEAN | 是否代理订单 (true: 是, false: 否) |  |  | `IF(platform IN ('BANK_TRANSFER'), TRUE, FALSE)` |  |
| `is_proxy_advance_payment` | BOOLEAN | 是否代理预付款 (true: 是, false: 否) |  |  | [[#is_proxy_advance_payment 取值逻辑]] |  |
| `member_status_chs` | STRING | 会员生效状态-中文 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `source_chs` | STRING | 来源-中文 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `is_frozen` | BOOLEAN | 是否冻结过 (true: 是, false: 否) |  |  | `IF(freeze_related_id IS NOT NULL, TRUE, FALSE)` |  |
| `is_active` | BOOLEAN | 账单当前是否在约 (true: 是, false: 否) |  |  | [[#is_active 取值逻辑]] |  |
| `order_type_user` | STRING | 订阅类型(用户) （新签, 续约, 试用, 渲染券） |  |  | [[#order_type_user 取值逻辑]] |  |
| `member_level` | STRING | 用户账单分层 （新签, 连续续约, 升级, 降级, 召回, 其他） |  |  | [[#member_level 取值逻辑]] |  |
| `coohom_user_type` | STRING | 用户账户类型 （个人用户, 企业, APIC） | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `coohom_occupation` | STRING | Coohom用户职业 | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `coohom_user_level` | STRING | Coohom用户级别 | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `coohom_register_country_en` | STRING | Coohom用户注册国家（英文） | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `coohom_register_country_sc` | STRING | Coohom用户注册国家（中文） | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `coohom_register_utmchannel` | STRING | Coohom用户注册来源渠道 | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `coohom_register_utmsource` | STRING | Coohom用户注册来源渠道（utm_source） | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `coohom_register_utmmedium` | STRING | Coohom用户注册来源渠道（utm_medium） | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `coohom_register_utmcampaign` | STRING | Coohom用户注册来源渠道（utm_campaign） | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `coohom_register_uri` | STRING | Coohom用户注册落地页 | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `is_coohom_paid` | BOOLEAN | Coohom用户是否付费 (true: 是, false: 否) | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `registration_method` | STRING | Coohom用户注册方式 | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `coohom_register_utmterm` | STRING | Coohom用户注册来源渠道（utm_term） | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `coohom_register_platform` | STRING | 注册终端 | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `coohom_user_role` | STRING | Coohom用户类型（BD, 个人业主, 管理员, 个人设计师, 其他） | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `coohom_subscription_version` | STRING | 订阅版本 | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `user_register_time` | TIMESTAMP | 国际站用户注册时间UTC8 | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `user_register_day` | STRING | 国际站用户创建所在日 | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `user_register_week` | STRING | 国际站用户创建所在周 | 直接取数 | dwb_usr_coohom_user_s_d |  |  |
| `is_deep_user` | BOOLEAN | 是否深度用户 (true: 是, false: 否) | 直接取数 | dws_coohom_usr_tag_deepuser_by_user_s_d |  |  |
| `is_first_buy` | BOOLEAN | 是否首次支付 (true: 是, false: 否) |  |  | `IF(first_use_rn = 1, TRUE, FALSE)` |  |
| `last_sku` | STRING | 用户上一个sku |  |  | `LAG(sku) OVER (PARTITION BY user_id ORDER BY created_time, last_modified)` |  |
| `sku_level` | STRING | sku等级 |  |  | [[#sku_level 取值逻辑]] |  |
| `country_en` | STRING | 下单国家英文 | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `subscription_status` | INT | 订阅状态 (0: 订阅中, 1: 取消, 2: 过期, 3: 无效, 4: 试用, -1: 标识不在用, 其它) | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `subscription_status_chs` | STRING | 订阅状态-中文 (订阅中, 取消, 过期, 无效, 试用, 标识不在用, 其它) | 直接取数 | dwd_coohom_trd_toc_invoice_payment_s_d |  |  |
| `ds` | string | 分区字段 |  |  |  |  |

#### 字段取值伪代码

> [!note] 批注｜怎样读账期的两段伪代码
> 日期判断按原文保留。`real_period_start` 和 `real_period_end` 开头的逗号表示它们是查询的后续投影列，不能把单独一段当作完整查询执行。

##### real_period_start 取值逻辑

```sql
-- 如果账单创建时间在2024年12月1日之后，并且是第一个记录（或被冻结），并且有有效的开始时间，则使用 real_effective_start_time 作为 real_period_start
, CASE
    WHEN invoice.created_time > TO_DATE('20241201', 'yyyyMMdd') AND (first_rn = 1 OR is_frozen = TRUE) AND real_effective_start_time IS NOT NULL THEN real_effective_start_time
    -- 如果支付成功并且支付模式是订阅，则使用 period_start 作为 real_period_start
    WHEN pay_success = TRUE AND pay_mode = 'subscription' THEN period_start
    -- 如果会员状态是已生效、已取消、冻结中或已过期，并且支付成功但没有有效的开始时间，则使用 period_start 作为 real_period_start
    --历史脏数据的处理
    WHEN member_status_chs IN ('已生效', '已取消', '冻结中', '已过期') AND pay_success = TRUE AND real_effective_start_time IS NULL THEN period_start
    -- 如果支付成功并且订阅模式是单次优惠券，则使用 period_start 作为 real_period_start
    --coupon
    WHEN pay_success = TRUE AND invoice.sub_mode_type = 'single_coupon_mode' THEN period_start
    -- 如果支付成功但 member_repository_id 为空，则使用 period_start 作为 real_period_start
    --关联不上的订单,处理历史缺失数据
    WHEN pay_success = TRUE AND member_repository_id IS NULL THEN period_start
    -- 其他情况下的默认值
    ELSE NULL
END AS real_period_start
```

##### real_period_end 取值逻辑

```sql
-- 如果账单创建时间在2024年12月1日之后，并且是第一个记录，支付模式是订阅，period_end 小于 real_effective_end_time 或 expire_time，金额不为零，并且有有效的开始时间，
-- 则使用 real_effective_start_time 加上相应的订阅周期作为 real_period_end
, CASE
    WHEN invoice.created_time > TO_DATE('20241201', 'yyyyMMdd') AND first_rn = 1 AND pay_mode = 'subscription' AND period_end < COALESCE(real_effective_end_time, expire_time) AND amount <> 0 AND real_effective_start_time IS NOT NULL THEN real_effective_start_time + (
        CASE
            WHEN member_change.sku_interval = 'MONTH' THEN INTERVAL '1' MONTH
            WHEN member_change.sku_interval = 'THREE_MONTHS' THEN INTERVAL '3' MONTH
            WHEN member_change.sku_interval = 'SIX_MONTHS' THEN INTERVAL '6' MONTH
            WHEN member_change.sku_interval = 'NINE_MONTHS' THEN INTERVAL '9' MONTH
            WHEN member_change.sku_interval = 'YEAR' THEN INTERVAL '1' YEAR
            ELSE NULL
        END)
    -- 如果账单创建时间在2024年12月1日之后，并且是第一个记录，支付模式是订阅，金额为零，并且有有效的开始时间，
    -- 则使用 real_effective_start_time 加上 period_end 和 period_start 的时间差作为 real_period_end
    WHEN invoice.created_time > TO_DATE('20241201', 'yyyyMMdd') AND first_rn = 1 AND pay_mode = 'subscription' AND amount = 0 AND real_effective_start_time IS NOT NULL THEN TIMESTAMP_SECONDS(UNIX_TIMESTAMP(real_effective_start_time) + (UNIX_TIMESTAMP(period_end) - UNIX_TIMESTAMP(period_start)))
    -- 如果账单创建时间在2024年12月1日之后，并且是第一个记录或被冻结，并且有有效的结束时间，则使用 real_effective_end_time 作为 real_period_end
    WHEN invoice.created_time > TO_DATE('20241201', 'yyyyMMdd') AND (first_rn = 1 OR is_frozen = TRUE) AND real_effective_end_time IS NOT NULL THEN real_effective_end_time
    -- 如果账单创建时间在2024年12月1日之后，并且是第一个记录或被冻结，并且没有有效的结束时间，但用户是活跃的，则使用 expire_time 作为 real_period_end
    WHEN invoice.created_time > TO_DATE('20241201', 'yyyyMMdd') AND (first_rn = 1 OR is_frozen = TRUE) AND real_effective_end_time IS NULL AND subscription_user.active = TRUE THEN expire_time
    -- 如果支付成功并且支付模式是订阅，则使用 period_end 作为 real_period_end
    WHEN pay_success = TRUE AND pay_mode = 'subscription' THEN period_end
    -- 如果支付成功并且订阅模式是单次优惠券，则使用 period_end 作为 real_period_end
    WHEN pay_success = TRUE AND invoice.sub_mode_type = 'single_coupon_mode' THEN period_end
    -- 如果会员状态是已生效、已取消、冻结中或已过期，并且支付成功但没有有效的开始时间，则使用 period_end 作为 real_period_end
    WHEN member_status_chs IN ('已生效', '已取消', '冻结中', '已过期') AND pay_success = TRUE AND real_effective_start_time IS NULL THEN period_end
    -- 如果支付成功但 member_repository_id 为空，则使用 period_end 作为 real_period_end
    -- 处理关联不上的订单
    --关联不上的订单,处理历史缺失数据
    WHEN pay_success = TRUE AND member_repository_id IS NULL THEN period_end
    ELSE NULL
END AS real_period_end
```

> [!note] 批注｜多个条件同时满足时取哪一条
> `CASE` 从上往下判断，第一条为真的分支决定结果。比如首笔订阅金额为零且符合第二个分支时，会沿用原账期的时长推算截止时间，不会再用下面的结束时间分支覆盖。

##### is_freecharge 取值逻辑

```sql
CASE
    WHEN amount = 0 AND is_freetrial = FALSE AND (operator IS NULL OR platform IN ('REWARDS', 'ACTIVITY', 'ZALO')) THEN TRUE
    ELSE FALSE
END AS is_freecharge
```

##### is_proxy_advance_payment 取值逻辑

```sql
IF(platform IN ('BANK_TRANSFER') AND kjl_user_id IN (52663724, 61126061, 52845917, 64725320), TRUE, FALSE)
```

##### is_active 取值逻辑

```sql
-- 注释：取数逻辑为关联上order_id的取最后一笔，关联不上的取整个用户的最后一笔，可能有稍许误差
CASE
    WHEN main_invoice.is_mark = 0 AND main_invoice.last_rn = 1 AND active_user.user_id IS NOT NULL THEN TRUE
    WHEN main_invoice.is_active = 1 THEN TRUE
    ELSE FALSE
END AS is_active
```

##### order_type_user 取值逻辑

```sql
CASE
    WHEN member_invoice.rn = 1 THEN 'NewSubscribe'
    WHEN member_invoice.rn > 1 THEN 'Renewal'
    WHEN invoice.amount > 0 THEN 'Coupon'
    ELSE 'FreeCharge'
END AS order_type_user
```

##### member_level 取值逻辑

```sql
-- 注释：限制金额<>0的
CASE
    WHEN rn = 1 THEN '新签'
    WHEN (last_subscription_token = main_invoice.subscription_token OR diffday <= 7 AND main_invoice.pro_num = last_pro_num) THEN '连续续约'
    WHEN diffday <= 7 AND main_invoice.pro_num > last_pro_num THEN '升级'
    WHEN diffday <= 7 AND main_invoice.pro_num < last_pro_num THEN '降级'
    WHEN diffday > 7 THEN '召回'
    WHEN amount = 0 THEN '试用'
    ELSE '其他'
END AS member_level
```

##### sku_level 取值逻辑

```sql
CASE
    WHEN FLOOR(main_invoice.pro_num / 100) > FLOOR(last_pro_num / 100) THEN '单品转订阅'
    WHEN FLOOR(main_invoice.pro_num / 100) < FLOOR(last_pro_num / 100) THEN '订阅转单品'
    WHEN FLOOR((main_invoice.pro_num / 10) % 10) > FLOOR((last_pro_num / 10) % 10) THEN '权益等级升级'
    WHEN FLOOR((main_invoice.pro_num / 10) % 10) < FLOOR((last_pro_num / 10) % 10) THEN '权益等级降级'
    WHEN main_invoice.pro_num % 10 > last_pro_num % 10 THEN '权益周期升级'
    WHEN main_invoice.pro_num % 10 < last_pro_num % 10 THEN '权益周期降级'
    WHEN main_invoice.pro_num = last_pro_num THEN '权益不变'
END AS sku_level
```

> [!warning] 批注｜分层里的试用分支
> `member_level` 的注释写了限制金额不等于 0，后面又有 `amount = 0` 的“试用”分支。如果上游已经过滤零金额账单，这个分支就不会命中。确认时需要查进入这段判断之前的过滤条件。

## 3 使用手册

dws_coohom_trd_daily_toc_invoice_s_d表是面向分析的主表，下游exabrain.dws_coohom_trd_invoice_subscription_s_d是revenue旧看板的主表。

dws_coohom_trd_daily_toc_invoice_s_d 的主键为invoice_token，因为历史一些脏数据的影响，实际限制为invoice_token,subscription_token 需组合唯一。

> [!note] 批注｜核对账单唯一性
> 遇到相同的 `invoice_token`，先看 `subscription_token` 是否也一样；只用前一个字段去重，可能把原文要求保留的历史记录合并。

dws_coohom_trd_daily_toc_invoice_s_d的基线要求每天夜间3点前产出。

分析维度包含

1，商品维度：sku，订阅周期，商品类型，商品模式， 购买类型 (渲染券, 单品, 订阅)  
2，支付维度：支付模式 (payment: 单次, subscription: 订阅)，支付失败原因，发票的抬头，发票地址，支付凭证链接，支付渠道，支付方式，paymermax支付方式类型  
3，时间维度：账单起始时间，账单结束时间，创建时间，更新时间，账单支付时间（月，周，日）  
4，国家维度：下单国家，活跃国家，注册国家  
5，人工操作：工单操作人，工单操作平台，试用天数，是否代理订单，是否代理预付款  
6，账单状态：是否免费试用，是否免费赠送，会员生效状态，是否冻结过，是否在约，账单分层 （新签, 连续续约, 升级, 降级, 召回, 其他），是否首次支付，上一个sku，sku等级，订阅状态  
7，用户维度：用户账户类型 （个人用户, 企业, APIC），Coohom用户职业，Coohom用户级别，注册来源渠道，用户类型（BD, 个人业主, 管理员, 个人设计师, 其他），是否深度用户

度量：本地金额，订单原始金额，升级后返回金额，统一美元金额

### 计算当前在约人数

```sql
SELECT
    COUNT(1) AS cnt
FROM hive_prod.kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d
WHERE ds = '${bdp.system.bizdate}'
AND is_active = TRUE
```

> [!warning] 批注｜这段实际数的是记录
> `COUNT(1)` 统计在约记录行数，并没有按用户去重。如果同一用户有两条在约记录，示例返回 2，人头数才是 1。

### 计算近7天来自美国的账单数

```sql
SELECT
    COUNT(1) AS cnt
FROM hive_prod.kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d
WHERE ds = '${bdp.system.bizdate}'
AND pay_success_date BETWEEN DATE_SUB(CURRENT_DATE(), INTERVAL 7 DAY) AND CURRENT_DATE()
AND COALESCE(country_chs, active_country_sc, coohom_register_country_sc) = '美国'
```

> [!warning] 批注｜业务日期和执行日期不同
> `ds` 取业务日期，支付时间范围却根据执行时的 `CURRENT_DATE()` 计算。`BETWEEN` 两端都包含，支付时间又是时间戳。回跑历史分区时应先核对实际起止时刻和时区。

### 计算25年Q2季度代理订单的收入

```sql
SELECT
    ROUND(SUM(amt_usd), 2) AS proxy_amt
FROM hive_prod.kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d
WHERE ds = '${bdp.system.bizdate}'
AND is_proxy_advance_payment = TRUE
AND pay_success_date BETWEEN '2025-04-01 00:00:00' AND '2025-06-30 23:59:59'
```

> [!note] 批注｜这里筛的是代理预付款
> 过滤字段是 `is_proxy_advance_payment`，不是 `is_proxy`。字段表里前者比后者多了用户 ID 范围限制，不能直接解释为全部代理订单收入。

返回[[Coohom宽表建设|宽表建设总览]] · [[Coohom宽表来源表及相关指标|来源表及相关指标]]
