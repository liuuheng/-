---
title: "<Coohom用户维度宽表建设>DevDesign"
platform: confluence
page_id: "81280526263"
page_version: 18
tags:
  - Coohom
  - 数据仓库
  - DevDesign
---

# Coohom用户维度宽表建设 DevDesign

> [!note] 批注｜先确定需要哪个时间点的属性
> 按注册地分析新客时看注册国家；分析某天发生的行为时，按用户标识和当天分区取相应属性。同一用户的活跃国家可能发生变化，拿今天的属性回填历史会改变分组。[[Coohom宽表建设|宽表建设总览]]中的“高频逻辑”列出了此前需要分别关联的表。

[[#1 需求分析]] · [[#2 调研结论]] · [[#3 模型建设]] · [[#3.1 数据流图]] · [[#3.2 表结构]] · [[#3.3 度量粒度]] · [[#3.4 度量详情]] · [[#4 场景示例]]

## 1 需求分析

### 一、用户画像与群体分析

**目标**：理解你的用户是谁，他们来自哪里，有什么特征。

1. **地理分布分析**：
    - **语言偏好**：按 `locale_name` 分析用户的语言分布，这与地理分布结合，可以指导本地化内容和运营策略。
    - **注册 vs. 活跃国家**：对比 `register_country_en` 和 `active_country_en`，分析不同注册/活跃国家的工具使用情况
2. **用户属性分析**：
    - **职业分析**：按 `occupation_en` 分组，了解用户主要是室内设计师、装修业主、还是3D艺术家等。这对于产品定位和功能开发至关重要。
    - **用户类型与角色**：分析 `user_type`（个人、企业、APIC）和 `coohom_user_role`（BD、设计师、业主、管理员等）的构成，理解不同角色的用户规模。

### 二、用户增长与生命周期分析

**目标**：了解用户如何而来，以及他们的生命周期状态。

1. **渠道来源分析（至关重要！）**：
    - **渠道效果评估**：按 `register_utmchannel/source/medium/campaign` 等UTM参数分组，统计各渠道带来的用户数量、付费用户数量、企业用户数量。**这是评估市场营销ROI的核心**。
    - **广告活动分析**：按 `campaign_type` 和 `utm_campaign` 分析不同广告活动的拉新效果。
    - **落地页分析**：分析 `register_uri`，哪些落地页的注册转化率更高？
    - **注册终端**：分析 `register_platform`，用户更喜欢在PC端还是移动端注册？
2. **用户增长趋势**：
    - 按 `created_day`（创建日期）统计每日新增用户数，绘制增长曲线。观察增长趋势，是否受特定营销活动、产品更新或季节因素影响。
    - 分析 `registration_method`（注册方式），了解哪种注册路径最受欢迎。
3. **用户生命周期状态**：
    - 利用 `created`（注册时间）、`first_login_time`（首次登录）、`last_login_time`（末次登录）字段，可以计算用户**活跃度**和**流失风险**。
    - 结合 `is_current_day_new_user`（当日新用户）可以进行新老用户对比分析。

### 三、商业化与付费用户分析

**目标**：分析收入来源，识别高价值用户，优化变现策略。

1. **付费用户画像**：
    - 筛选 `is_coohom_paid = TRUE` 的用户，分析付费用户的特征：他们来自哪个国家？是什么职业？通过什么渠道而来？是企业还是个人？
    - **对比付费用户与免费用户**的画像差异，找到付费用户的核心特征，用于指导精准营销。
2. **会员套餐分析**：
    - 分析 `sku`, `type`, `interval`（周期），了解哪些会员套餐最受欢迎。
    - 分析 `pay_mode`（支付模式：单次 vs. 订阅），订阅模式的占比和续费率是关键指标。
    - 识别 `is_first_pay`（是否首次购买），关注新付费用户的转化。
3. **客户健康度与留存**：
    - **在约状态**：监控 is_active（是否在约）的用户比例变化，是业务健康度的晴雨表。
    - **免费VIP**：分析
        order_type_user
        （是否免费会员）的规模，这部分用户是潜在付费转化对象。

## 2 调研结论

country、state、city：来源表99%都是控制空值，取国家的时候不用该字段

register_country_en、register_country_chs：根据用户注册埋点（包含前、后端注册埋点）的IP解析，约6.7%为空

active_country_en、active_country_chs：根据用户访问埋点（包含web、app两端的访问埋点）加工，保存的是用户最后一次访问前一个月内访问次数最多的国家作为活跃国家

occupation、occupation_code、occupation_other：业务数据里的用户职业，判断职业一般不用该字段，45%为空 occupation、occupation_other应该是用户表单填写的，乱七八糟，occupation_code 应该是表单下拉菜单里选择的，occupation_en也是基于这个字段映射的

occupation_en：判断职业一般用该字段，是基于occupation_code的进一步加工，空值转化成了UNKOWN

user_level：用户权限级别，目前不知道具体用于什么分析场景，但最好不要用着个字段判断是否在约，Basic权限的用户大都不在约

user_role：用户角色，关联酷家乐用户表获取，国内一般以该字段作为过滤个人用户的属性，默认coohom_user_role&lt;&gt;'BD'的为个人用户

locale_name：用户偏好语言，历史存在大量混乱的数据，已做过一次处理，但仍存在20%的语言数据有问题（残缺）

order_id、subscription_token、invoice_token：这三个字段主要用于定位用户最新一笔会员订单/账单

account_type：参考[2. 用户身份id与账号体系](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=80268679285)

user_type：coohom根据该字段判断是否是C端用户，逻辑为有account_id的记录为企业用户，有partner_id的用户为api c用户（open api没有B类用户），其余算作C类用户

user_role：取自酷家乐用户表的用户类型字段，酷家乐判断B类、C类用户的字段，酷家乐用户表包含Coohom用户

## 3 模型建设

### 3.1 数据流图

![Coohom用户维度宽表数据流图](附件/Coohom用户维度宽表建设/Coohom用户维度宽表.png)

[打开可编辑的 draw.io 原图](附件/Coohom用户维度宽表建设/Coohom用户维度宽表.drawio)

> [!note] 批注｜图中两条输入同名
> “用户行为”和“用户画像”两个框都标注了 `kdw_dw.dws_coohom_usr_tag_user_action_by_user_s_d`。不能据此认定两者一定来自不同表。

### 3.2 表结构

字段详细解释请查看：[DataPortal-dim_coohom_usr_user_extend_s_d](<https://dataportal.qunhequnhe.com/app/data-assets/urn:li:dataset:(urn:li:dataPlatform:table_hive,kdw_dw.dim_coohom_usr_user_extend_s_d,PROD)/>)

图例：<span style="background-color:#c1c7d0;color:#172b4d;padding:1px 5px;border-radius:3px">非核心属性</span>

#### dim_coohom_usr_user_extend_s_d（coohom用户扩展表）

| 字段名 | 类型 | 中文名 | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- |
| `international_user_id` | BIGINT | 国际站用户id | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  | id |
| `kujiale_user_id` | BIGINT | 酷家乐userid | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  | kujiale_user_id |
| `email` | VARCHAR | 国际站用户登陆邮箱 | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  | 需唯一 |
| `user_name` | VARCHAR | 国际站用户所使用的用户名 | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  | user_name |
| `locale_name` | VARCHAR | 国际站用户所处locale(语言) | 间接计算 | kdw_ods.ods_i18nrdsauth_account_s_d | [[#locale_name 取值逻辑]] | 历史数据很乱，各种混乱的字符 |
| `locale_name_site` | VARCHAR | 站点locale | 间接计算 | kdw_ods.ods_auth_account_extinfo_s_d<br>kdw_ods.ods_l10nplatform_site_region_relation_s_d<br>kdw_ods.ods_l10nplatform_site_config_s_d | [[#locale_name_site 取值逻辑]] | 根据用户注册国家关联到用户所属的站点locale |
| <span style="background-color:#c1c7d0;color:#172b4d;padding:1px 5px;border-radius:3px">account_type</span> | BIGINT | 国际站用户类型:1-open api 2-domain mash 3-sign up | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  | 0：1：2：3：5：83%为空 |
| `occupation_code` | BIGINT | 国际站用户职业code | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  |  |
| `created_original` | DATETIME | 国际站用户创建时间(原始时区) | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  |  |
| `created` | DATETIME | 国际站用户创建时间(东八区) | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  |  |
| `created_day` | VARCHAR | 国际站用户创建所在日 | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  | 注册当日 |
| `created_week` | VARCHAR | 国际站用户创建所在周 | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  | 注册当周周一 |
| `created_month` | VARCHAR | 国际站用户创建所在月 | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  | 注册当月1号 |
| <span style="background-color:#c1c7d0;color:#172b4d;padding:1px 5px;border-radius:3px">lastmodified_original</span> | DATETIME | 国际站用户最后一次修改时间(原始时区) | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  |  |
| <span style="background-color:#c1c7d0;color:#172b4d;padding:1px 5px;border-radius:3px">lastmodified</span> | DATETIME | 国际站用户最后一次修改时间(东八区) | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  |  |
| `deleted` | BOOLEAN | 国际站用户是否已删除 | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  |  |
| `user_type` | VARCHAR | 用户账户类型{个人用户，企业，APIC} | 间接计算 | kdw_ods.ods_i18nrdsauth_account_s_d inter_account<br>kdw_dw.dwb_usr_businessaccount_s_d account_info<br>kdw_ods.ods_fenshua123_partnerusermappingrelation_s_d api | [[#user_type 取值逻辑]] | 关联用户账户表和api表，关联得上的为对应类型，关联不上为个人用户 |
| `occupation_en` | VARCHAR | 用户职业 | 间接计算 | kdw_ods.ods_i18nrdsauth_account_s_d | [[#occupation_en 取值逻辑]] | 对主表occupation_code的进一步加工 |
| `user_level` | VARCHAR | 用户级别 | 间接计算 | kdw_ods.ods_authority_account_authority_s_d | [[#user_level 取值逻辑]] | 判断用户当前生效的会员类别 |
| `register_country_en` | VARCHAR | 用户注册国家（英文） | 直接取值 | kdw_dw.dwd_coohom_flw_signuppage_visit_s_d |  | ip_iso3166_en_name 根据用户注册时所属网段解析出来的国家 约6.7%为空 |
| `register_country_chs` | VARCHAR | 用户注册国家（中文） | 直接取值 | kdw_dw.dwd_coohom_flw_signuppage_visit_s_d |  | ip_iso3166_sc_name 根据用户注册时所属网段解析出来的国家 约6.7%为空 |
| `active_country_en` | VARCHAR | 用户活跃国家（英文） | 直接取值 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |  | 根据用户最后一次登陆近一月登陆最多的国家为活跃国家，用户不登陆则不刷新 |
| `active_country_chs` | VARCHAR | 用户活跃国家（中文） | 直接取值 | kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |  | 根据用户最后一次登陆近一月登陆最多的国家为活跃国家，用户不登陆则不刷新 |
| `eff_country_en` | VARCHAR | 用户有效国家（英文）- 优先取活跃国家，无则取注册国家 | 直接取值 | kdw_dw.dwd_coohom_flw_signuppage_visit_s_d<br>kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |  |  |
| `eff_country_chs` | VARCHAR | 用户有效国家（中文）- 优先取活跃国家，无则取注册国家 | 直接取值 | kdw_dw.dwd_coohom_flw_signuppage_visit_s_d<br>kdw_dw.dws_notation_u1d_coohomvisitor_1_i_d |  |  |
| `first_visit_ads_channel_classify` | VARCHAR | 首次访问时广告来源渠道分类:paid ads | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  | 取访客埋点（包括web埋点和应用埋点）最早的来源渠道 |
| `register_utmchannel` | VARCHAR | 用户注册来源渠道 | 直接取值 | kdw_dw.dwd_coohom_flw_signuppage_visit_s_d |  | 注册埋点里面的utm_channel |
| `register_utmsource` | VARCHAR | 用户注册来源渠道（utm_source） | 间接计算 | kdw_dw.dwd_coohom_flw_signuppage_visit_s_d | `egexp_extract (utm_channel, '(?<=utm_source=)([^&]*)', 1)` | 注册埋点里面的utm_channel |
| `register_utmmedium` | VARCHAR | 用户注册来源渠道（utm_medium） | 间接计算 | kdw_dw.dwd_coohom_flw_signuppage_visit_s_d | `REGEXP_EXTRACT(utm_channel, '(?<=utm_medium=)([^&]*)', 1)` | 注册埋点里面的utm_channel |
| `register_utmcampaign` | VARCHAR | 用户注册来源渠道（utm_campaign） | 间接计算 | kdw_dw.dwd_coohom_flw_signuppage_visit_s_d | `REGEXP_EXTRACT(utm_channel, '(?<=utm_campaign=)([^&]*)', 1)` | 注册埋点里面的utm_channel |
| `register_uri` | VARCHAR | 用户注册落地页 | 直接取值 | kdw_dw.dwd_coohom_flw_signuppage_visit_s_d |  | uri |
| `is_history_pay` | BOOLEAN | 是否历史付费用户 |  | kdw_ods.ods_payment_invoice_s_d | [[#is_history_pay 取值逻辑]] | 这个逻辑没懂，为什么关联主表的kujiale_user_id不为空就是false，其他的就是null（可能是非酷家乐用户直接为null过滤掉，不去做是否付费的判断？） |
| `register_qhdi` | VARCHAR | 用户注册时的qhdi | 直接取值 | kdw_dw.dwd_coohom_flw_signuppage_visit_s_d |  | qhdi |
| `register_method` | VARCHAR | 用户注册方式 | 间接计算 | kdw_ods.ods_i18nrdsauth_account_s_d | [[#register_method 取值逻辑]] |  |
| `register_utmterm` | VARCHAR | 用户注册来源渠道（utm_term） | 间接计算 |  | `REGEXP_EXTRACT(utm_channel, '(?<=utm_term=)([^&]*)', 1)` | 注册埋点里面的utm_channel |
| `register_platform` | VARCHAR | 注册终端 | 间接计算 | kdw_dw.dwd_coohom_flw_signuppage_visit_s_d | [[#register_platform 取值逻辑]] |  |
| `user_role` | VARCHAR | Coohom用户类型{BD,个人业主,管理员,个人设计师,其他} | 直接取值 | kdw_dw.dwb_usr_user_s_d |  | user_type_chs，这个字段在酷家乐主要用于区分个人还是商家用户，商家用户为‘BD’，其他为个人用户,仅26个用户未关联到酷家乐user |
| `register_tool_version` | VARCHAR | 用户注册时分配到的权限：工具4.0/工具5.0 | 间接计算 | kdw_log.dwd_log_coohom_enter_tool_v4_v5 | [[#register_tool_version 取值逻辑]] |  |
| `is_current_day_new_user` | BOOLEAN | 是否当日新用户 | 间接计算 | kdw_ods.ods_i18nrdsauth_account_s_d | [[#is_current_day_new_user 取值逻辑]] |  |
| `is_current_week_new_user` | BOOLEAN | 是否当周新用户 | 间接计算 | kdw_ods.ods_i18nrdsauth_account_s_d | [[#is_current_week_new_user 取值逻辑]] |  |
| `is_current_month_new_user` | BOOLEAN | 是否当月新用户 | 间接计算 | kdw_ods.ods_i18nrdsauth_account_s_d | [[#is_current_month_new_user 取值逻辑]] |  |
| `is_last7d_new_user` | BOOLEAN | 是否近七天新用户 | 间接计算 | kdw_ods.ods_i18nrdsauth_account_s_d | [[#is_last7d_new_user 取值逻辑]] |  |
| `is_last1m_new_user` | BOOLEAN | 是否近一月新用户 | 间接计算 | kdw_ods.ods_i18nrdsauth_account_s_d | [[#is_last1m_new_user 取值逻辑]] |  |
| `is_active` | BOOLEAN | 是否在约 | 直接取数 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  | 用户订阅表active为1激活切为最近的一笔账单 |
| `order_type_user` | VARCHAR | 会员订阅类型(用户) （新签, 续约, 试用） | 直接取数 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  |  |
| `real_period_start` | DATETIME | 会员订阅起始时间UTC8 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  |  |
| `real_period_end` | DATETIME | 会员订阅结束时间UTC8 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  |  |
| `sku` | VARCHAR | 会员sku | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  | 用户最新一个账单的会员sku |
| `sku_type` | VARCHAR | 会员类型 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  | 用户最新一个账单的会员类型 |
| `sku_interval` | VARCHAR | 会员订阅周期 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  | 用户最新一个账单的会员订阅周期 |
| `sku_mode` | VARCHAR | 会员扣款方式 (ONCE: 一次性, CYCLE: 周期性) | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  | 用户最新一个账单的会员支付模式 |
| `order_id` | BIGINT | 会员订单id | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  | 用户最新一个账单的会员订单id |
| `subscription_token` | VARCHAR | 会员订阅token | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  |  |
| `invoice_token` | VARCHAR | 会员账单token | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  |  |
| `amt_usd` | DOUBLE | 会员账单金额(单位美元) | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  |  |
| `is_first_buy` | VARCHAR | 是否首次支付 (true: 是, false: 否) | 间接计算 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  | 包含账单金额为0的会员，如活动或者试用会员 |
| `history_pay_cnt` | BIGINT | 历史付费次数 | 间接计算 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d | [[#history_pay_cnt 取值逻辑]] | 统计用户历史至今付费账单数（包含渲染券等单品）<br>RFM模型用于用户分类的属性 |
| `history_pay_amt_usd_sum` | BIGINT | 历史付费金额（单位美元） | 间接计算 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d | [[#history_pay_amt_usd_sum 取值逻辑]] | 统计用户历史至今付费金额（美元）（包含渲染券等单品）<br>RFM模型用于用户分类的属性 |
| `recent_pay_success_date` | TIMESTAMP | 最近一次付费成功时间 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  |  |
| `recent_pay_interval` | TIMESTAMP | 最近一次付费成功时间至今的间隔天数 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_consumption_by_user_s_d |  | RFM模型用于用户分类的属性 |
| `first_login_time` | DATETIME | 首次登陆时间 | 直接取值 | kdw_ods.ods_i18nrdsauth_account_s_d |  | 首次登陆时间取用户创建时间，同访客表逻辑保持一致 |
| `last_login_time` | DATETIME | 末次登陆时间 | 直接取值 | kdw_dw.dws_u1d_2_coohomuserlogin_i_d |  | 末次登陆时间取用户登陆埋点的最大_time<br>（20230619以后的埋点数据） |
| `is_loss_risk` | BOOLEAN | 是否流失风险用户 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_portrait_by_user_s_d |  | 距离到期7天且近7天未使用渲染 |
| `is_potential_vip` | BOOLEAN | 是否潜在会员用户 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_portrait_by_user_s_d |  | 历史打开过两次以上支付弹窗或者使用过5次以上渲染且未付费过 |
| `is_sleep` | BOOLEAN | 是否沉睡用户 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_portrait_by_user_s_d |  | 近一个月未登录过coohom |
| `is_wake_up` | BOOLEAN | 是否沉睡唤醒用户 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_portrait_by_user_s_d |  | 近一年曾经是沉睡用户且近一周登陆过coohom |
| `is_deep_user` | BOOLEAN | 是否深度用户 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_portrait_by_user_s_d |  | 基于多种行为整合判断，后续维护到dataportal上 |
| `first_visit_coohom_time` | DATETIME | 首次访问coohom时间 | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `last_visit_coohom_time` | DATETIME | 最近一次访问coohom时间 | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_utm_channel` | VARCHAR | 首次访问时的utm_channel | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_utm_source` | VARCHAR | 首次访问时的utm_source | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_ads_pay_type` | VARCHAR | 首次访问时广告付费类型:paid/free | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_utm_medium` | VARCHAR | 首次访问时的utm_medium | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_utm_campaign` | VARCHAR | 首次访问时的utm_campaign | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_utm_content` | VARCHAR | 首次访问时的utm_content | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_utm_term` | VARCHAR | 首次访问时的utm_term | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_url` | VARCHAR | 首次访问时的url | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_referer` | VARCHAR | 首次访问时的referer | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_referer_uri_group` | VARCHAR | 首次访问时的referer对应的uri分组 | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_ua` | VARCHAR | 首次访问时的ua | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_deviceid` | VARCHAR | 首次访问时的deviceid | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_clientversion` | VARCHAR | 首次访问时的clientversion | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_querystring` | VARCHAR | 首次访问时的querystring | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_host` | VARCHAR | 首次访问时的host | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_abtest` | VARCHAR | 首次访问时的abtest | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_country_chs` | VARCHAR | 首次访问时的所在国家(中文) | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_country_en` | VARCHAR | 首次访问时的所在国家（英文） | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `first_visit_log_source` | VARCHAR | 访问来源的标识 首次来源是pc/app | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `is_current_day_valid_visitor` | VARCHAR | 是否当天（业务日期，下同）有效访客 | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `is_current_day_new_valid_visitor` | VARCHAR | 是否当天新访客 | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `is_current_week_valid_visitor` | VARCHAR | 是否当周有效访客 | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `is_current_week_new_valid_visitor` | VARCHAR | 是否当周新访客 | 直接取值 | kdw_dw.dwb_coohom_usr_visit_tag_by_qhdi_s_d |  |  |
| `workspace_1d_coohomtool_cnt` | BIGINT | 工作台_当天工具使用次数 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_action_by_user_s_d |  |  |
| `workspace_7d_coohomtool_cnt` | BIGINT | 工作台_近7天工具使用次数 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_action_by_user_s_d |  |  |
| `workspace_30d_coohomtool_cnt` | BIGINT | 工作台_近30天工具使用次数 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_action_by_user_s_d |  |  |
| `workspace_w2p_coohomtool_cnt` | BIGINT | 工作台_当周工具使用次数 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_action_by_user_s_d |  |  |
| `workspace_m2p_coohomtool_cnt` | BIGINT | 工作台_当月工具使用次数 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_action_by_user_s_d |  |  |
| `workspace_7d_coohomtool_cnt_day` | BIGINT | 工作台_近7天工具使用天数 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_action_by_user_s_d |  |  |
| `workspace_30d_coohomtool_cnt_day` | BIGINT | 工作台_近30天工具使用天数 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_action_by_user_s_d |  |  |
| `workspace_w2p_coohomtool_cnt_day` | BIGINT | 工作台_当周工具使用天数 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_action_by_user_s_d |  |  |
| `workspace_m2p_coohomtool_cnt_day` | BIGINT | 工作台_当周工具使用天数 | 直接取值 | kdw_dw.dws_coohom_usr_tag_user_action_by_user_s_d |  |  |
| ...... | ...... | ...... | ...... | ...... | ...... | ...... |
| `ds` | VARCHAR | 日期，格式YYYYMMDD |  |  |  |  |

#### 字段取值伪代码

##### locale_name 取值逻辑

```sql
REPLACE(REGEXP_REPLACE(locale, '"|%|\\d', ''), '-', '_')
```

##### locale_name_site 取值逻辑

```sql
SELECT
    user_id
    , COALESCE(c.default_locale, 'en_US') AS locale_site
FROM (
    SELECT
        user_id
        , register_country
    FROM kdw_ods.ods_auth_account_extinfo_s_d
    WHERE ds = '${bdp.system.bizdate}'
) AS a
LEFT JOIN (
    SELECT
        site_id
        , region_code
        , ldap
    FROM kdw_ods.ods_l10nplatform_site_region_relation_s_d
    WHERE ds = '${bdp.system.bizdate}'
    AND deleted = FALSE
) AS b
ON a.register_country = b.region_code
LEFT JOIN (
    SELECT
        id
        , default_locale
    FROM kdw_ods.ods_l10nplatform_site_config_s_d
    WHERE ds = '${bdp.system.bizdate}'
    AND deleted = 0
) AS c
ON b.site_id = c.id
```

##### user_type 取值逻辑

```sql
CASE
    WHEN account_info.account_id IS NOT NULL THEN '企业'
    WHEN api.user_id IS NOT NULL THEN 'APIC'
    ELSE '个人用户'
END
```

##### occupation_en 取值逻辑

```sql
CASE
    WHEN occupation_code = 1 THEN 'Interior Designer'
    WHEN occupation_code = 2 THEN 'Casual Designer'
    WHEN occupation_code = 3 THEN 'Architect'
    WHEN occupation_code = 4 THEN 'Student'
    WHEN occupation_code = 5 THEN 'Real Estate Agent'
    WHEN occupation_code = 6 THEN 'House Owner'
    WHEN occupation_code = 7 THEN 'Interior Decorator'
    WHEN occupation_code = 8 THEN 'Kitchen & Bath Designer'
    WHEN occupation_code = 10 THEN 'Design Enthusiast'
    WHEN occupation_code = 11 THEN 'Furniture Industry Professional'
    WHEN occupation_code = 12 THEN 'General Contractor'
    WHEN occupation_code = 13 THEN '3D Artist'
    WHEN occupation_code = 99 THEN 'Other'
    ELSE 'Unknown'
END
```

##### user_level 取值逻辑

```sql
CASE
    WHEN type.is_Elite = TRUE THEN 'Elite'
    WHEN type.is_Premium = TRUE THEN 'Premium'
    WHEN type.is_Pro = TRUE THEN 'Pro'
    WHEN type.is_Saas = TRUE THEN 'Saas'
    WHEN type.is_Plus = TRUE THEN 'Plus'
    WHEN type.is_Basic = TRUE THEN 'Basic'
END
```

##### is_history_pay 取值逻辑

```sql
CASE
    WHEN paid.user_id IS NOT NULL THEN TRUE
    WHEN inter_account.kujiale_user_id IS NOT NULL THEN FALSE
END
```

> [!note] 批注｜未付费和未知不是同一组
> 命中 `paid.user_id` 为真；未命中但有酷家乐用户 ID 才为假。两个条件都不满足时，因为没有 `ELSE`，结果是 `NULL`。筛选假值不会包含这部分用户。

##### register_method 取值逻辑

```sql
CASE
    WHEN inter_account.registration_method = '' THEN NULL
    ELSE TRIM(inter_account.registration_method)
END
```

##### register_platform 取值逻辑

```sql
CASE
    WHEN signup.ua RLIKE 'CoohomApp Android' THEN 'Android'
    WHEN signup.ua RLIKE 'CoohomApp iOS' THEN 'IOS'
    WHEN LOWER(signup.ua) RLIKE 'android' THEN 'm_site Android'
    WHEN LOWER(signup.ua) RLIKE 'ios' THEN 'm_site iOS'
    WHEN LOWER(signup.ua) RLIKE 'coohom' THEN 'PC Apps'
    ELSE 'WEB'
END
```

##### register_tool_version 取值逻辑

```sql
CASE
    WHEN behaviorValue = 'OPTIMIZED' THEN '5.0'
    ELSE '4.0'
END
```

##### is_current_day_new_user 取值逻辑

```sql
CASE
    WHEN created_day = ds THEN TRUE
    ELSE FALSE
END AS is_current_day_new_user
```

##### is_current_week_new_user 取值逻辑

```sql
CASE
    WHEN created_week = DATE_FORMAT(TRUNC(TO_DATE(ds, 'yyyyMMdd'), 'week'), 'yyyyMMdd') THEN TRUE
    ELSE FALSE
END AS is_current_week_new_user
```

##### is_current_month_new_user 取值逻辑

```sql
CASE
    WHEN created_month = DATE_FORMAT(TRUNC(TO_DATE(ds, 'yyyyMMdd'), 'month'), 'yyyyMMdd') THEN TRUE
    ELSE FALSE
END AS is_current_week_new_user
```

##### is_last7d_new_user 取值逻辑

```sql
CASE
    WHEN created_day > DATE_FORMAT(TO_DATE('20250915', 'yyyyMMdd') + INTERVAL -7 DAY, 'yyyyMMdd') THEN TRUE
    ELSE FALSE
END AS is_last7d_new_user
```

##### is_last1m_new_user 取值逻辑

```sql
CASE
    WHEN created_day > DATE_FORMAT(TO_DATE('20250915', 'yyyyMMdd') + INTERVAL -7 DAY, 'yyyyMMdd') THEN TRUE
    ELSE FALSE
END AS is_last1m_new_user
```

> [!warning] 批注｜近一个月与近七天使用了同一个下界
> 原文这两段都以 `20250915` 为基准减 7 天，不能按字段名将后者解释为滚动一个月。上方当月新用户的表达式还把别名写成了 `is_current_week_new_user`。条件与别名均按原文保留。

##### history_pay_cnt 取值逻辑

```sql
SELECT
    kjl_user_id
    , COUNT(DISTINCT invoice_token, subscription_token) AS history_pay_cnt
    , SUM(amt_usd) AS history_pay_amt_usd_sum
FROM kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d
WHERE ds = '${bdp.system.bizdate}'
--试用（免费订单）
AND order_type_user <> 'FreeCharge'
GROUP BY kjl_user_id
```

##### history_pay_amt_usd_sum 取值逻辑

```sql
SELECT
    kjl_user_id
    , COUNT(DISTINCT invoice_token, subscription_token) AS history_pay_cnt
    , SUM(amt_usd) AS history_pay_amt_usd_sum
FROM kdw_dw.dws_coohom_trd_daily_toc_invoice_s_d
WHERE ds = '${bdp.system.bizdate}'
--试用（免费订单）
AND order_type_user <> 'FreeCharge'
GROUP BY kjl_user_id
```

> [!warning] 批注｜对照字段表与示例
> 场景示例的 `effect_country_chs` 在字段表中写作 `eff_country_chs`。`register_utmsource` 的函数名写成了 `egexp_extract`，同组其他字段使用 `regexp_extract`。职业的默认值在调研段写作 `UNKOWN`，在伪代码里是 `Unknown`。拼写和大小写会影响查询，均未擅自替换。

### 3.3 度量粒度

> [!note] 批注｜原节留空
> 原文只有这个标题，没有提供内容。

### 3.4 度量详情

> [!note] 批注｜原节留空
> 原文只有这个标题，没有提供内容。

## 4 场景示例

### 对不同国家的用户进行分析：

eff_country_en、effect_country_chs

### 对不同注册来源渠道的用户进行分析：

register_utmchannel、register_utmsource、register_utmmedium、register_utmcampaign、register_utmterm

### 对不同流量来源渠道的用户进行分析（指该用户首次访问coohom的渠道来源）：

first_visit_ads_channel_classify

### 判断用户是否有流失风险（如在约用户最近一次登陆在n天前）：

is_active、last_login_time

### 对付费、未付费用户分群分析：

is_history_pay

### 对新老用户分群分析：

is_current_day_new_user、is_current_week_new_user

### 对免费会员用户进行分析（指该会员来自于活动/奖励或者试用等非付费场景）：

order_type_user = 'FreeCharge'

### 对不同vip类型的用户进行分析：

sku_type（pro、premium、pro_plus、elite等）

### 对不同付费模式的用户进行分析：

sku_mode（单次支付、连续订阅）

### 对不同工具版本的用户进行分析：

register_tool_version（云图4.0 / 5.0）

### 对不同职业的用户进行分析：

occupation_en （学生、户主、个人设计师等）

### 对当日、当周、当月注册的用户进行分析：

created_day、created_week、created_month

### 对自然流量来源用户进行分析：

first_visit_ads_channel_classify = 'organic search'

### 对付费广告来源的用户进行分析：

first_visit_ads_channel_classify = 'paid ads'

> [!note] 批注｜付费标签和在约状态回答不同的问题
> `is_history_pay` 关注过去是否有付费，`is_active` 关注当前是否在约。曾经付费但已经到期的人，前者可以为真、后者为假。核对账期时见[[Coohom Invoice宽表建设 DevDesign|Invoice 宽表]]。

返回[[Coohom宽表建设|宽表建设总览]] · [[Coohom宽表来源表及相关指标|来源表及相关指标]]
