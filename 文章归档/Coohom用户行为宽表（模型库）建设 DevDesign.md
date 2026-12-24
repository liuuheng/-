---
title: "<Coohom用户行为宽表（模型库）建设> DevDesign"
platform: confluence
page_id: "81294167244"
page_version: 12
tags:
  - Coohom
  - 数据仓库
  - DevDesign
---

# Coohom用户行为宽表（模型库）建设 DevDesign

> [!note] 批注｜点击次数和点击人数的区别
> 同一名用户在同一类目点击 3 次。按类目统计时，点击次数应累加为 3，去重人数是 1。若还要追到具体模型，先查下方度量粒度表有没有勾选 `brandgood_id`。只按模型分析可对照[[Coohom模型宽表建设 DevDesign|模型宽表]]，跨目录分析见[[Coohom用户行为宽表建设（分目录整合） DevDesign|分目录整合方案]]。

[[#1 需求分析]] · [[#2 模型建设]] · [[#2.1 数据流图]] · [[#2.2 表结构]] · [[#2.3 度量粒度]] · [[#2.4 度量详情]] · [[#3 场景示例]]

## 1 需求分析

### 用户行为偏好分析

理解不同用户群体的行为差异，是实现精准运营和个性化推荐的基础。

- **用户画像与行为交叉分析**：
    - 将核心行为指标（点击、收藏、拖拽使用）与用户维度交叉，分析不同用户群体的偏好：
    - **职业 (`occupation`)**: 室内设计师、装修业主、家具商家等不同职业的用户，其模型偏好和深度使用行为必然存在差异。
    - **用户级别 (`coohom_user_level`) / 类型 (`coohom_user_role`)**: 付费用户与免费用户、VIP用户与普通用户的行为有何不同？高级设计师和新手设计师的使用模式有什么区别？
    - **国家/地区 (`coohom_effect_country_en`)**: 分析不同国家用户的审美和功能偏好（例如，东南亚用户可能更喜欢热带风格的模型，欧洲用户更喜欢现代简约风），这对于国际化运营和内容推荐至关重要。
    - **新老用户 (`is_current_day_new_user、is_current_week_new_user`)**: 对比新用户和老用户的行为路径。新用户可能更依赖热门推荐和搜索，而老用户则更熟悉类目浏览和收藏夹使用。
- **核心用户识别**：
    - 定义“高价值用户”（例如，高频使用模型、高拖拽率、产生优质方案的用户），分析他们的行为特征和偏好，作为拉新和促活的标杆。

### 类目与导航效率分析

模型的分类体系是否合理，导航路径是否顺畅，直接影响用户查找模型的效率。

- **类目热度与效率**：
    - 计算每个**展示类目（`displaycat_id`, `displaycat_name`）** 下的曝光量、点击量、拖拽量。
    - 找出**点击率高**的类目（受欢迎）和**拖拽使用率高**的类目（实用），优化类目结构和模型推荐策略。
    - 识别“曝光高但点击低”的类目，可能需要优化该类目下的模型质量或类目名称。
- **导航路径分析**：
    - 分析用户浏览类目的路径序列。例如，结合`一级/二级/三级展示类目点击次数`和`返回根类目/返回一级类目次数`等指标。
    - 计算**类目深度点击占比**：有多少用户点击了三级甚至更深层类目？这反映了分类系统的精细度和用户使用深度。
    - **返回率分析**：高频次的返回操作可能意味着用户在某个层级的类目下找不到所需模型，该类目的分类或内容可能存在问题。

### 搜索功能分析

搜索是用户主动表达需求的最直接方式，分析搜索行为能发现用户的明确意图和潜在问题。

- **搜索效果评估**：
    - **搜索成功率**：结合 `search_return_result`（是否有结果），分析无结果搜索的比例和对应的`search_keywords`。这些**无结果搜索词**是优化模型标签和补充模型库的关键输入。
    - **搜索词分析**：对 `search_keywords` 进行词频统计和归类，挖掘热门搜索词和长尾搜索词，了解用户的真实查找意图。
- **搜索后行为**：
    - 对比通过搜索找到模型和通过类目浏览找到模型的**后续行为差异**（收藏率、拖拽率）。哪种方式找到的模型更容易被使用？
    - 分析“图搜模型”功能的使用情况及其效果，这是一种新兴且高效的搜索方式。

### 场景与页面分析

用户在不同的入口场景下，其行为目的和模式会有所不同。

- **访问入口分析**：
    - 对比 `工具内访问模型库次数` 和 `主页访问模型库次数`。
    - **工具内访问**的用户通常有明确的设计目标，目的性强，转化率可能更高。
    - **主页访问**的用户可能更偏向浏览和灵感发现，收藏行为可能更多。
- **页面与库类型分析**：
    - 结合 `target_page_type` 和 `library_type`，分析不同页面（如公库、企业库、个人库）和不同库类型下的用户行为差异，评估各库的价值和使用效率。

### 时间序列分析

观察用户行为随时间的变化趋势，可以发现规律、评估活动效果。

- **趋势分析**：观察核心指标（日曝光、点击、拖拽）随时间（`ds`）的变化趋势，是增长、平稳还是下降？是否存在**周期性规律**（如工作日 vs 周末）？
- **关键事件影响分析**：定位新功能上线、大型营销活动等时间点，分析其对用户行为指标的短期和长期影响。

## 2 模型建设

### 2.1 数据流图

![模型库用户行为数据流图](附件/Coohom用户行为宽表（模型库）建设/Coohom模型宽表.png)

[打开可编辑的 draw.io 原图](附件/Coohom用户行为宽表（模型库）建设/Coohom模型宽表.drawio)

> [!note] 批注｜原图与本页表结构的关系
> 原附件名为“Coohom模型宽表”。图中从用户维度表关联行为聚合和语言信息，未画出本页的目标表名。下方字段表和场景示例使用的是模型库用户行为表。

### 2.2 表结构

图例：<span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">稀疏维</span>

#### dwb_coohom_cntnt_1d_user_action_model_library_wide_table_i_d（coohom用户行为宽表-模型库（每日增量））

| 字段名 | 类型 | 中文名 | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- |
| `metric_name` | VARCHAR | 度量名称 | 间接计算 |  |  | 见度量列表 |
| `metric_value` | VARCHAR | 度量值 | 间接计算 |  |  | 见度量列表 |
| `user_id` | BIGINT | 酷家乐userid | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `email` | VARCHAR | 国际站用户登陆邮箱 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `user_name` | VARCHAR | 国际站用户所使用的用户名 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `user_locale_id` | BIGINT | 语言包id（用户偏好语言） | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `user_locale_name` | VARCHAR | 语言包名称（用户偏好语言） | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `locale_name_site` | VARCHAR | 站点locale | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `account_type` | BIGINT | 国际站用户类型:1-open api 2-domain mash 3-sign up | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `occupation` | VARCHAR | 国际站用户职业 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `occupation_code` | BIGINT | 国际站用户职业code | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `occupation_other` | VARCHAR | 国际站用户职业code为其他，对应的输入值 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `created_original` | DATETIME | 国际站用户创建时间(原始时区) | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `created` | DATETIME | 国际站用户创建时间(东八区) | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `created_day` | VARCHAR | 国际站用户创建所在日 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `created_week` | VARCHAR | 国际站用户创建所在周 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `created_month` | VARCHAR | 国际站用户创建所在月 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `lastmodified_original` | DATETIME | 国际站用户最后一次修改时间(原始时区) | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `lastmodified` | DATETIME | 国际站用户最后一次修改时间(东八区) | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `deleted` | BOOLEAN | 国际站用户是否已删除 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `role_id` | BIGINT | 用户的角色id，目前只有11种 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_user_type` | VARCHAR | 用户账户类型{个人用户，企业，APIC} | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_occupation` | VARCHAR | Coohom用户职业 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_user_level` | VARCHAR | Coohom用户级别 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_register_country_en` | VARCHAR | Coohom用户注册国家（英文） | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_register_country_sc` | VARCHAR | Coohom用户注册国家（中文） | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_active_country_en` | VARCHAR | Coohom用户活跃国家（英文） | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_active_country_sc` | VARCHAR | Coohom用户活跃国家（中文） | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_effect_country_en` | VARCHAR | Coohom用户有效国家（英文）- 优先取活跃国家，无则取注册国家 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_effect_country_sc` | VARCHAR | Coohom用户有效国家（中文）- 优先取活跃国家，无则取注册国家 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `first_visit_ads_channel_classify` | VARCHAR | 首次访问时广告来源渠道分类:paid ads | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_register_utmchannel` | VARCHAR | Coohom用户注册来源渠道 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_register_utmsource` | VARCHAR | Coohom用户注册来源渠道（utm_source） | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_register_utmmedium` | VARCHAR | Coohom用户注册来源渠道（utm_medium） | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_register_utmcampaign` | VARCHAR | Coohom用户注册来源渠道（utm_campaign） | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `campaign_type` | VARCHAR | 广告类型 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_register_uri` | VARCHAR | Coohom用户注册落地页 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `is_coohom_paid` | BOOLEAN | Coohom用户是否付费 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `qhdi` | VARCHAR | Coohom用户注册时的qhdi | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `registration_method` | VARCHAR | Coohom用户注册方式 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_register_utmterm` | VARCHAR | Coohom用户注册来源渠道（utm_term） | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_register_platform` | VARCHAR | 注册终端 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_user_role` | VARCHAR | Coohom用户类型{BD,个人业主,管理员,个人设计师,其他} | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_subscription_version` | VARCHAR | 订阅版本 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_register_tool_version` | VARCHAR | Coohom用户注册时分配到的权限：工具4.0/工具5.0 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `is_current_day_new_user` | BOOLEAN | 是否当日新用户 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `is_current_week_new_user` | BOOLEAN | 是否当周新用户 | 直接取值 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">displaycat_id</span> | BIGINT | 叶子类目id(展示类目) | 直接取值 | kdw_log.dwd_log_yuntumodelexposure<br>kdw_log.dwd_log_yuntumodellistclick<br>kdw_log.dwd_log_yuntumodelafterdrag<br>kdw_log.dwd_log_yuntumodellistoperation |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">displaycat_name</span> | VARCHAR | 用户行为所在展示目录名称 | 直接取值 | kdw_log.dwd_log_yuntuModelSearch |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">brandgood_id</span> | BIGINT | 素材id | 直接取值 | kdw_log.dwd_log_yuntumodelexposure<br>kdw_log.dwd_log_yuntumodellistclick<br>kdw_log.dwd_log_yuntumodelafterdrag<br>kdw_log.dwd_log_yuntumodellistoperation<br>kdw_log.dwd_log_yuntuscenecollect<br>kdw_log.dwd_log_yuntumodeloperation |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">design_id</span> | BIGINT | 方案id | 直接取值 | kdw_log.dwd_log_yuntumodelexposure<br>kdw_log.dwd_log_yuntumodellistclick<br>kdw_log.dwd_log_yuntuscenecollect<br>kdw_log.dwd_log_yuntumodelafterdrag<br>kdw_log.dwd_log_yuntumodellistoperation<br>kdw_log.dwd_log_yuntumodeloperation<br>kdw_log.dwd_log_coohom_publiclibrary_searchrecog_operation<br>kdw_log.dwd_log_yuntupubliclibrarytracer<br>kdw_log.dwd_log_yuntuModelSearch |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">target_page_type</span> | VARCHAR | 所在页面 | 直接取值 | kdw_log.dwd_log_yuntumodelexposure <br>kdw_log.dwd_log_yuntumodellistclick <br>kdw_log.dwd_log_yuntumodelafterdrag<br>kdw_log.dwd_log_yuntumodellistoperation |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">library_type</span> | VARCHAR | 所在库 | 直接取值 | kdw_log.dwd_log_yuntumodelexposure<br>kdw_log.dwd_log_yuntumodellistclick <br>kdw_log.dwd_log_yuntuscenecollect<br>kdw_log.dwd_log_yuntumodelafterdrag <br>kdw_log.dwd_log_yuntumodellistoperation <br>kdw_log.dwd_log_yuntuModelSearch |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">search_return_result</span> | VARCHAR | **搜索是否有结果** <br>list：有结果 <br>notData：无结果 | 直接取值 | kdw_log.dwd_log_coohom_publiclibrary_searchrecog_operation |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">search_keywords</span> | VARCHAR | 搜索关键词 | 直接取值 | kdw_log.dwd_log_coohom_publiclibrary_searchrecog_operation |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">search_return_scene</span> | VARCHAR | **搜索返回的场景**<br>1. 检测到了语言并且有现成的语种库<br>2. 检测到了语言但是没有现成的语种库<br>3. 没有检测到语言但是用户ip存在并且有现成的语种库<br>4. 没有检测到语言但是用户ip不存在并且没有现成的语种库 | 直接取值 | kdw_log.dwd_log_coohom_publiclibrary_searchrecog_operation |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">search_locale_set</span> | VARCHAR | 当前setting语言 | 直接取值 | kdw_log.dwd_log_coohom_publiclibrary_searchrecog_operation |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">search_locale_recommend</span> | VARCHAR | 识别的语种里传的locale | 直接取值 | kdw_log.dwd_log_coohom_publiclibrary_searchrecog_operation |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">search_again_scene</span> | VARCHAR | **重新搜索场景**<br>selectRecommendLang：选择识别的语种重搜 <br>translate：翻译再重搜 <br>changeSearchLang：修改searchingLanguage的settings <br>closeSearchLang：关闭搜索语言引导 | 直接取值 | kdw_log.dwd_log_coohom_publiclibrary_searchrecog_operation |  |  |
| `ds` | VARCHAR | 日期，格式YYYYMMDD | 直接取值 |  |  |  |

> [!note] 批注｜先看字段类型
> 这份设计把 `metric_value` 写成 `VARCHAR`，后面的示例直接求和。若实际表也是字符串类型，需要先确认值能否转成数字，以及查询引擎是否允许隐式转换。不能套用模型宽表中 `BIGINT` 的假设。

### 2.3 度量粒度

> [!note] 批注｜字段名与度量名
> 表结构写 `user_id`，有些明细 SQL 将 `userid` 命名为 `operation_user_id`。粒度表中的“返回根类目次数”等，详情表又多写了“展示”二字。要按 `metric_name` 过滤时先核实落表值。

**主键**：下表按原文保留勾选和空白。

| 度量名称 | brandgood_id | displaycat_id | displaycat_name | user_id | design_id | target_page_type | library_type | search_return_result | search_keywords | search_return_scene | search_locale_set | search_locale_recommend | search_again_scene |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 模型曝光次数 | ☑️ | ☑️ |  | ☑️ | ☑️ | ☑️ | ☑️ |  |  |  |  |  |  |
| 模型点击次数 | ☑️ | ☑️ |  | ☑️ | ☑️ | ☑️ | ☑️ |  |  |  |  |  |  |
| 模型收藏次数 | ☑️ | ☑️ |  | ☑️ | ☑️ | ☑️ | ☑️ |  |  |  |  |  |  |
| 场景中的模型收藏次数 | ☑️ |  |  | ☑️ | ☑️ |  | ☑️ |  |  |  |  |  |  |
| 场景中的模型取消收藏次数 | ☑️ |  |  | ☑️ | ☑️ |  |  |  |  |  |  |  |  |
| 模型拖拽到场景中次数 | ☑️ | ☑️ |  | ☑️ | ☑️ | ☑️ | ☑️ |  |  |  |  |  |  |
| 模型编辑次数 | ☑️ |  |  | ☑️ | ☑️ |  |  |  |  |  |  |  |  |
| 模型展示详情次数 | ☑️ | ☑️ |  | ☑️ | ☑️ | ☑️ | ☑️ |  |  |  |  |  |  |
| 模型悬停次数 | ☑️ | ☑️ |  | ☑️ | ☑️ | ☑️ | ☑️ |  |  |  |  |  |  |
| 一级展示类目点击次数 |  | ☑️ |  | ☑️ | ☑️ | ☑️ | ☑️ |  |  |  |  |  |  |
| 二级展示类目点击次数 |  | ☑️ |  | ☑️ | ☑️ | ☑️ | ☑️ |  |  |  |  |  |  |
| 三级展示类目点击次数 |  | ☑️ |  | ☑️ | ☑️ | ☑️ | ☑️ |  |  |  |  |  |  |
| 返回根类目次数 |  |  |  | ☑️ | ☑️ |  |  |  |  |  |  |  |  |
| 返回二级类目次数 |  |  |  | ☑️ | ☑️ |  |  |  |  |  |  |  |  |
| 返回一级类目次数 |  |  |  | ☑️ | ☑️ |  |  |  |  |  |  |  |  |
| 公库搜索次数 |  |  |  | ☑️ | ☑️ |  |  | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ |
| 主页访问模型库次数 |  |  |  | ☑️ |  |  |  |  |  |  |  |  |  |
| 工具内访问模型库次数 |  |  |  | ☑️ | ☑️ |  |  |  |  |  |  |  |  |
| 图搜模型次数 |  |  | ☑️ | ☑️ | ☑️ |  | ☑️ |  |  |  |  |  |  |

### 2.4 度量详情

| 度量名称 | 度量说明 | 数据量 | 度量逻辑 | 备注 |
| --- | --- | --- | --- | --- |
| 模型曝光次数 | 根据libraryType区分是否公库<br>根据targetPageType区分曝光触发的页面<br>例如：<br>公库 + 展示类目页面<br>libraryType = 'public'<br>and targetPageType = 'productList' | 5655624 | [[#01 模型曝光次数]] | 下附原图 |
| 模型点击次数 | 根据libraryType区分是否公库<br>根据targetPageType区分点击触发的页面<br>例如：<br>公库 + latest model页面<br>libraryType = 'public'<br>and targetPageType = 'newRecommend' | 119399 | [[#02 模型点击次数]] | 下附原图 |
| 模型收藏次数 | 根据libraryType区分是否公库<br>根据targetPageType区分点击触发的页面<br>例如：<br>公库 + 搜索结果页面<br>libraryType = 'public'<br>and targetPageType = 'queryPage' | 5283 | [[#03 模型收藏次数]] | 下附原图 |
| 场景中的模型收藏次数 | 被拖拽到场景中的模型收藏动作<br>根据source区分是否公库 |  | [[#04 场景中的模型收藏次数]] | 下附原图 |
| 场景中的模型取消收藏次数 | 被拖拽到场景中的模型收藏动作<br>根据source区分是否公库 |  | [[#05 场景中的模型取消收藏次数]] | 下附原图 |
| 模型拖拽到场景中次数 | 根据libraryType区分是否公库<br>根据targetPageType区分点击触发的页面<br>例如：<br>公库 + 搜索结果页面<br>libraryType = 'ProductPublic'<br>and targetPageType = 'queryPage' |  | [[#06 模型拖拽到场景中次数]] | 下附原图 |
| 模型编辑次数 | 场景中模型被编辑的次数（包括锁定、替换、删除、镜像等，不包含参数修改）<br>该埋点无法区分是否是公库模型 |  | [[#07 模型编辑次数]] | 下附原图 |
| 模型悬停次数 | 根据libraryType区分是否公库<br>根据targetPageType区分点击触发的页面<br>例如：<br>公库 + 替换页面<br>libraryType = 'ProductPublic'<br>and targetPageType = 'replacePage' |  | [[#08 模型悬停次数]] | 鼠标悬停在具体模型上 |
| 模型展示详情次数 | 根据libraryType区分是否公库<br>根据targetPageType区分点击触发的页面<br>例如：<br>公库 + 搜索结果页面<br>libraryType = 'public'<br>and targetPageType = 'replacePage' |  | [[#09 模型展示详情次数]] | 下附原图 |
| 一级展示类目点击次数 | 根据libraryType区分是否公库<br>根据targetPageType区分点击触发的页面<br>例如：<br>公库 + 点击首页类目<br>libraryType = 'public' |  | [[#10 一级展示类目点击次数]] | 下附原图 |
| 二级展示类目点击次数 | 根据libraryType区分是否公库<br>根据targetPageType区分点击触发的页面<br>例如：<br>公库 + 点击二级类目<br>libraryType = 'public' |  | [[#11 二级展示类目点击次数]] | 下附原图 |
| 三级展示类目点击次数 | 根据libraryType区分是否公库<br>根据targetPageType区分点击触发的页面<br>例如：<br>公库 + 点击三级类目<br>libraryType = 'public' |  | [[#12 三级展示类目点击次数]] | 下附原图 |
| 公库搜索次数 | 有搜索结果：<br>case = 'list'<br>无搜索结果:<br>case = 'notData' |  | [[#13 公库搜索次数]] | 下附原图 |
| 主页访问模型次数 |  |  | [[#14 主页访问模型次数]] | 下附原图 |
| 工具内访问模型库次数 |  |  | [[#15 工具内访问模型库次数]] | 下附原图 |
| 返回根展示类目次数 |  |  | [[#16 返回根展示类目次数]] | 下附原图 |
| 返回一级展示类目次数 |  |  | [[#17 返回一级展示类目次数]] | 下附原图 |
| 返回二级展示类目次数 |  |  | [[#18 返回二级展示类目次数]] | 下附原图 |
| 图搜模型次数 |  |  | [[#19 图搜模型次数]] | 下附原图 |

#### 01 模型曝光次数

![模型曝光次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_17-17-18.png)

```sql
SELECT
    userid
    , designid
    , categoryid
    , brandgoodid
    , libraryType
    , targetPageType
    , COUNT(*)
FROM (
    SELECT
        trans_array(6, ',', userid, `_time`, encrypt(categoryid), targetPageType, libraryType, designid, mc_regexp_replace(outputlist, '[\\[\\"\\]]', '')) AS (userid, `_time`, categoryid, targetPageType, libraryType, designid, brandgoodid)
    FROM kdw_log.dwd_log_yuntumodelexposure
    WHERE ds = '${bdp.system.bizdate}'
    -- 20250826 by wodong productList：正常点击类目查找模型的曝光，newRecommend：推荐页的曝光，queryPage：搜索结果的曝光
    AND appid = 31
)
GROUP BY
userid
, categoryid
, brandgoodid
, designid
, targetPageType
, libraryType
```

> [!note] 批注｜曝光为什么先拆列表
> 截图里，用户进入模型库后开始记录曝光，退出或切换目录时返回滑动期间出现的模型 ID 列表。SQL 先拆开 `outputlist` 再按模型聚合，所以一条上报记录可能贡献多个模型的曝光。

#### 02 模型点击次数

![模型点击次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-22-47.png)

```sql
SELECT
    userid
    , designid
    , categoryid
    , brandgoodid
    , libraryType
    , targetPageType
    , COUNT(*)
FROM kdw_log.dwd_log_yuntumodellistclick
WHERE ds = '${bdp.system.bizdate}'
AND brandgoodid IS NOT NULL
AND appid = 31
AND message = 'use'
GROUP BY
categoryid
, brandgoodid
, userid
, designid
, libraryType
, targetPageType
```

#### 03 模型收藏次数

![模型收藏次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-23-32.png)

```sql
SELECT
    userid
    , designid
    , categoryid
    , brandgoodid
    , libraryType
    , targetPageType
    , COUNT(*)
FROM kdw_log.dwd_log_yuntumodellistclick
WHERE ds = '${bdp.system.bizdate}'
AND brandgoodid IS NOT NULL
AND appid = 31
AND message = 'collect'
GROUP BY
categoryid
, brandgoodid
, userid
, designid
, libraryType
, targetPageType
```

#### 04 场景中的模型收藏次数

![场景中的模型收藏次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-23-57.png)

```sql
SELECT
    CAST(brandgoodid AS BIGINT) AS `brandgoodid`
    , userid
    , designid
    , source AS libraryType
    , COUNT(*)
FROM kdw_log.dwd_log_yuntuscenecollect
WHERE ds = '${bdp.system.bizdate}'
AND brandgoodid IS NOT NULL
AND appid = 31
--20250826 by wodong do 收藏 undo 取消收藏
AND collect = 'do'
GROUP BY
brandgoodid
, userid
, designid
, source
```

> [!note] 批注｜两份设计对来源的处理不同
> 本篇保留 `source` 并按它分组；模型宽表同名度量只取 `selectMenu`，并将库类型置空。对比两张表的收藏量前要先统一筛选范围。

#### 05 场景中的模型取消收藏次数

![场景中的模型取消收藏次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-24-23.png)

```sql
SELECT
    CAST(brandgoodid AS BIGINT) AS `brandgoodid`
    , userid
    , designid
    , source AS libraryType
    , COUNT(*)
FROM kdw_log.dwd_log_yuntuscenecollect
WHERE ds = '${bdp.system.bizdate}'
AND brandgoodid IS NOT NULL
AND appid = 31
--20250826 by wodong do 收藏 undo 取消收藏
AND collect = 'undo'
GROUP BY
brandgoodid
, userid
, designid
, source
```

> [!warning] 批注｜核对截图与动作
> 两张场景截图的英文提示分别是 Remove from Favorites 和 Add to Favorites，提示的是点击后能执行的操作。原图仍放在各自对应的行下，区分实际收藏与取消时以埋点 `collect` 的 `do`、`undo` 为准。

#### 06 模型拖拽到场景中次数

![模型拖拽到场景中次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-25-12.png)

```sql
SELECT
    CAST(categoryid AS BIGINT) AS `categoryid`
    , CAST(brandgoodid AS BIGINT) AS `brandgoodid`
    , userid
    , designid
    , librarytype
    , targetpagetype
    , COUNT(*)
FROM kdw_log.dwd_log_yuntumodelafterdrag
WHERE ds = '${bdp.system.bizdate}'
AND brandgoodid IS NOT NULL
AND appid = 31
GROUP BY
categoryid
, brandgoodid
, userid
, designid
, librarytype
, targetpagetype
```

#### 07 模型编辑次数

![模型编辑次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-26-0.png)

```sql
SELECT
    brandgoodid
    , userid
    , designid
    , COUNT(*)
FROM kdw_log.dwd_log_yuntumodeloperation
WHERE ds = 20250827
AND appid = 31
AND message IN ('mirror_lr', 'mirror_fb', 'breakgroup', 'copy', 'hide', 'show', 'lock', 'unlock', 'replace', 'delete')
AND brandgoodid IS NOT NULL
GROUP BY
brandgoodid
, userid
, designid
```

> [!warning] 批注｜示例写死了日期
> 这条查询只读 `20250827`，没有使用其他度量的业务日期变量。原文还说明该埋点不能区分公库模型。

#### 08 模型悬停次数

备注：鼠标悬停在具体模型上

```sql
SELECT
    CAST(categoryid AS BIGINT) AS `categoryid`
    , CAST(brandgoodid AS BIGINT) AS `brandgoodid`
    , userid
    , designid
    , librarytype
    , targetpagetype
    , COUNT(*)
FROM kdw_log.dwd_log_yuntumodellistoperation
WHERE ds = '${bdp.system.bizdate}'
AND brandgoodid IS NOT NULL
AND operation = 'hoverProductItem'
AND appid = 31
GROUP BY
categoryid
, brandgoodid
, userid
, designid
, librarytype
, targetpagetype
```

#### 09 模型展示详情次数

![模型展示详情次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-26-49.png)

```sql
SELECT
    CAST(categoryid AS BIGINT) AS `categoryid`
    , CAST(brandgoodid AS BIGINT) AS `brandgoodid`
    , userid
    , designid
    , librarytype
    , targetpagetype
    , COUNT(*)
FROM kdw_log.dwd_log_yuntumodellistoperation
WHERE ds = '${bdp.system.bizdate}'
AND brandgoodid IS NOT NULL
AND operation = 'showDetail'
AND appid = 31
GROUP BY
categoryid
, brandgoodid
, userid
, designid
, librarytype
, targetpagetype
```

#### 10 一级展示类目点击次数

![一级展示类目点击次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-37-45.png)

```sql
SELECT
    CAST(categoryId AS BIGINT) AS displaycat_id
    , CAST(designid AS BIGINT) AS design_id
    , targetPageType AS target_page_type
    , libraryType AS library_type
    , CAST(userid AS BIGINT) AS operation_user_id
    , COUNT(*)
FROM kdw_log.dwd_log_yuntumodellistoperation
WHERE ds = '${bdp.system.bizdate}'
AND operation IN ('clickCategory')
AND appid = 31
GROUP BY
categoryId
, designid
, targetPageType
, libraryType
, userid
```

#### 11 二级展示类目点击次数

![二级展示类目点击次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-38-29.png)

```sql
SELECT
    CAST(categoryId AS BIGINT) AS displaycat_id
    , CAST(designid AS BIGINT) AS design_id
    , targetPageType AS target_page_type
    , libraryType AS library_type
    , CAST(userid AS BIGINT) AS operation_user_id
    , COUNT(*)
FROM kdw_log.dwd_log_yuntumodellistoperation
WHERE ds = '${bdp.system.bizdate}'
AND operation IN ('clickSubCategory')
AND appid = 31
GROUP BY
categoryId
, designid
, targetPageType
, libraryType
, userid
```

#### 12 三级展示类目点击次数

![三级展示类目点击次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-39-57.png)

```sql
SELECT
    CAST(categoryId AS BIGINT) AS displaycat_id
    , CAST(designid AS BIGINT) AS design_id
    , targetPageType AS target_page_type
    , libraryType AS library_type
    , CAST(userid AS BIGINT) AS operation_user_id
    , COUNT(*)
FROM kdw_log.dwd_log_yuntumodellistoperation
WHERE ds = '${bdp.system.bizdate}'
AND operation IN ('clickCategoryTab')
AND appid = 31
GROUP BY
categoryId
, designid
, targetPageType
, libraryType
, userid
```

#### 13 公库搜索次数

![公库搜索次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-42-39.png)

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , `case` AS search_return_result
    , LOWER(keyWords) AS search_keywords
    , scene AS search_return_scene
    , locale AS search_locale_set
    , recommendLangSearch AS search_locale_recommend
    , operation AS search_again_scene
    , CAST(userid AS BIGINT) AS operation_user_id
    , COUNT(*)
FROM kdw_log.dwd_log_coohom_publiclibrary_searchrecog_operation
WHERE ds = '${bdp.system.bizdate}'
GROUP BY
designid
, `case`
, LOWER(keyWords)
, scene
, locale
, recommendLangSearch
, operation
, userid
```

#### 14 主页访问模型次数

![主页访问模型次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-49-39.png)

```sql
SELECT
    CAST(user_id AS BIGINT) AS operation_user_id
    , COUNT(*)
FROM kdw_dw.dwd_coohom_flw_site_visit_i_d
WHERE ds = '${bdp.system.bizdate}'
AND uri REGEXP 'model|material|library'
AND uri NOT LIKE '%/pub/saas/%'
AND uri NOT LIKE '/case/%'
AND uri NOT LIKE '/article/%'
GROUP BY user_id
```

> [!warning] 批注｜名称与入口范围
> 原表详情叫“主页访问模型次数”，粒度表和场景示例叫“主页访问模型库次数”。这里的 URI 正则还匹配 `material` 与 `library`。仅凭这段匹配不能证明所有访问都从截图中的 3D Models 菜单进入。

#### 15 工具内访问模型库次数

![工具内访问模型库次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-43-33.png)

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , CAST(userid AS BIGINT) AS operation_user_id
    , COUNT(*)
FROM kdw_log.dwd_log_yuntupubliclibrarytracer
WHERE ds = '${bdp.system.bizdate}'
AND _toolname = 'coohom'
AND operation IN ('publicIconClick')
GROUP BY
designid
, userid
```

> [!note] 批注｜原文排版勘误
> 从本条到图搜模型共 5 段 SQL，原文在 `SELECT` 的第一个字段前多了一个逗号。下文仅去掉该前导逗号，保留原字段顺序、过滤条件与分组。

#### 16 返回根展示类目次数

![返回根展示类目次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-42-8.png)

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , CAST(userid AS BIGINT) AS operation_user_id
    , COUNT(*)
FROM kdw_log.dwd_log_yuntupubliclibrarytracer
WHERE ds = '${bdp.system.bizdate}'
AND _toolname = 'coohom'
AND operation IN ('goBackRootCategory')
GROUP BY
designid
, userid
```

#### 17 返回一级展示类目次数

![返回一级展示类目次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-41-14.png)

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , CAST(userid AS BIGINT) AS operation_user_id
    , COUNT(*)
FROM kdw_log.dwd_log_yuntupubliclibrarytracer
WHERE ds = '${bdp.system.bizdate}'
AND _toolname = 'coohom'
AND operation IN ('goBackFirstCategory')
GROUP BY
designid
, userid
```

#### 18 返回二级展示类目次数

![返回二级展示类目次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-40-35.png)

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , CAST(userid AS BIGINT) AS operation_user_id
    , COUNT(*)
FROM kdw_log.dwd_log_yuntupubliclibrarytracer
WHERE ds = '${bdp.system.bizdate}'
AND _toolname = 'coohom'
AND operation IN ('goBackSecondCategory')
GROUP BY
designid
, userid
```

#### 19 图搜模型次数

![图搜模型次数：原表备注截图](附件/Coohom用户行为宽表（模型库）建设/image2025-9-5_16-48-37.png)

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , targetLibrary AS library_type
    , CAST(userid AS BIGINT) AS operation_user_id
    , COUNT(*)
FROM kdw_log.dwd_log_yuntuModelSearch
WHERE ds = '${bdp.system.bizdate}'
AND appid = 31
AND operation = 'imgSearch'
GROUP BY
designid
, targetLibrary
, userid
```

> [!warning] 批注｜图搜的分组字段
> 粒度表勾选了 `displaycat_name`，本段只按 `designid`、`targetLibrary` 和 `userid` 分组，没有展示类目名怎样补入。按展示类目拆解图搜次数之前，需要核实这个字段的来源。

## 3 场景示例

### 当周各个一级展示类目被当周新用户点击的次数

```sql
SELECT
    displaycat_id
    , SUM(metric_value)
FROM dwb_coohom_cntnt_1d_user_action_model_library_wide_table_i_d
WHERE ds >= TRUNC(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'week')
AND metric_name IN ('一级展示类目点击次数')
--公库
AND library_type = 'public'
AND is_current_week_new_user = 1
GROUP BY displaycat_id
```

### 当周各个一级展示类目被当周新用户点击的用户数

```sql
SELECT
    displaycat_id
    , COUNT(DISTINCT user_id)
FROM dwb_coohom_cntnt_1d_user_action_model_library_wide_table_i_d
WHERE ds >= TRUNC(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'week')
AND metric_name IN ('一级展示类目点击次数')
--公库
AND library_type = 'public'
AND is_current_week_new_user = 1
GROUP BY displaycat_id
```

### 近一个月用户在公库搜索无结果的次数

```sql
SELECT
    SUM(metric_value)
FROM dwb_coohom_cntnt_1d_user_action_model_library_wide_table_i_d
WHERE ds >= DATE_SUB(DATE_FORMAT(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'yyyy-MM-dd'), 30)
AND metric_name IN ('公库搜索次数')
AND search_return_result = 'notData'
```

### 当周老用户通过主页3d-model进入模型库用户数

```sql
SELECT
    COUNT(DISTINCT user_id)
FROM dwb_coohom_cntnt_1d_user_action_model_library_wide_table_i_d
WHERE ds >= TRUNC(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'week')
AND metric_name IN ('主页访问模型库次数')
AND is_current_week_new_user = 0
```

### 当天在工具内访问模型库次数

```sql
SELECT
    SUM(metric_value)
FROM dwb_coohom_cntnt_1d_user_action_model_library_wide_table_i_d
WHERE ds >= '${bdp.system.bizdate}'
AND metric_name IN ('工具内访问模型库次数')
AND is_current_week_new_user = 1
```

> [!warning] 批注｜实际范围比标题多一个条件
> 查询要求 `is_current_week_new_user = 1`，只统计当周新用户。`ds` 用的是大于等于业务日，未限制上界。

### 近一周每天使用图搜模型的人数

```sql
SELECT
    ds
    , COUNT(DISTINCT user_id)
FROM dwb_coohom_cntnt_1d_user_action_model_library_wide_table_i_d
WHERE ds >= '${bdp.system.bizdate}'
AND metric_name IN ('图搜模型次数')
AND library_type = 'public'
GROUP BY ds;
```

> [!warning] 批注｜示例没向前取一周
> 日期条件从业务日开始，且只取公库。若最新分区就是业务日，按天分组也只能得到这一天的数据。

返回[[Coohom宽表建设|宽表建设总览]] · [[Coohom宽表来源表及相关指标|来源表及相关指标]]
