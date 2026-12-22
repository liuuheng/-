---
title: "<Coohom用户行为宽表建设> DevDesign"
platform: confluence
page_id: "81316934161"
page_version: 10
tags:
  - Coohom
  - 数据仓库
  - DevDesign
---

# &lt;Coohom用户行为宽表建设&gt; DevDesign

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

![Coohom 用户行为宽表数据流图](附件/Coohom用户行为宽表建设/coohom用户行为宽表.png)

流程图源文件：[coohom用户行为宽表.drawio](附件/Coohom用户行为宽表建设/coohom用户行为宽表.drawio)

### 2.2 表结构

图例：<span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">密集维</span>

`dwb_coohom_cntnt_1d_user_action_wide_table_i_d`（coohom用户行为宽表-模型库（每日增量））

| 字段名 | 类型 | 中文名 | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">metric_name</span> | string | 度量名称 | 直接取值 |  |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">metric_value</span> | string | 度量值 | 直接取值 |  |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">metric_catalog</span> | string | 度量目录 | 直接取值 |  |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">user_id</span> | bigint | 酷家乐userid | 直接取值 |  |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">qhdi</span> | string | 访客id | 直接取值 |  |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">yundesign_version</span> | string | 云设计版本 | 直接取值 |  |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">utm_channel</span> | string | ' | 直接取值 |  |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">utm_source</span> | string | ' | 直接取值 |  |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">utm_medium</span> | string | ' | 直接取值 |  |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">utm_campaign</span> | string | ' | 直接取值 |  |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">utm_content</span> | string | ' | 直接取值 |  |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">utm_term</span> | string | ' | 直接取值 |  |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">ua</span> | string | 用户代理 | 直接取值 |  |  |  |
| `displaycat_id` | bigint | 类目id（展示类目） | 直接取值 |  |  |  |
| `displaycat_name` | string | 类目名称（展示类目） | 直接取值 |  |  |  |
| `brandgood_id` | bigint | 素材id | 直接取值 |  |  |  |
| `brandgood_name` | string | 素材名称 | 直接取值 |  |  |  |
| `brand_id` | bigint | 品牌id | 直接取值 |  |  |  |
| `brand_name` | string | 品牌名称 | 直接取值 |  |  |  |
| `design_id` | bigint | 方案id | 直接取值 |  |  |  |
| `target_page_type` | string | 所在页面 | 直接取值 |  |  |  |
| `library_type` | string | 所在库 | 直接取值 |  |  |  |
| `model_topic_id` | bigint | 所在的模型专题id | 直接取值 |  |  |  |
| `action_locale_name` | string | 语言包名称（埋点行为） | 直接取值 |  |  |  |
| `search_return_result` | string | 搜索是否有结果 | 直接取值 |  |  |  |
| `search_keywords` | string | 搜索关键词 | 直接取值 |  |  |  |
| `search_return_scene` | string | 搜索返回的场景 | 直接取值 |  |  |  |
| `search_locale_set` | string | 搜索当前setting语言 | 直接取值 |  |  |  |
| `search_locale_recommend` | string | 搜索识别的语种里传的locale | 直接取值 |  |  |  |
| `search_again_scene` | string | 重新搜索场景 | 直接取值 |  |  |  |
| `referer` | string | 来源页地址 | 直接取值 |  |  |  |
| `action_type` | string | 行为类型 | 直接取值 |  |  |  |
| `task_task_explosure_type` | string | 任务曝光类型 | 直接取值 |  |  |  |
| `task_progress` | string | 任务进度 | 直接取值 |  |  |  |
| `payment_scene` | string | 支付场景 | 直接取值 |  |  |  |
| `country` | string | 国家 | 直接取值 |  |  |  |
| `payment_method` | string | 支付方式 | 直接取值 |  |  |  |
| `product_type` | string | 产品类型 | 直接取值 |  |  |  |
| `payment_mode` | string | 支付模式 | 直接取值 |  |  |  |
| `subscription_interval` | string | 订阅周期 | 直接取值 |  |  |  |
| `enter_payment_page_position` | string | 进入payment支付页的位置 | 直接取值 |  |  |  |
| `is_quick_pay` | boolean | 是否快速支付 | 直接取值 |  |  |  |
| `duration_of_stay` | double | 停留时长 | 直接取值 |  |  |  |
| `uri` | string | 落地页地址 | 直接取值 |  |  |  |
| `open_payment_modal_time` | string | 打开弹窗时间 | 直接取值 |  |  |  |
| `coupon_type` | string | 优惠券类型 | 直接取值 |  |  |  |
| `render_type` | string | 触发埋点时的渲染类型 | 直接取值 |  |  |  |
| `component_type` | string | 户型构件类型 | 直接取值 |  |  |  |
| `floorplan_import_position` | string | 户型导入位置 | 直接取值 |  |  |  |
| `status` | boolean | 状态 | 直接取值 |  |  |  |
| `image_resolution` | string | 分辨率 | 直接取值 |  |  |  |
| `image_type` | string | 渲染的图片类型 | 直接取值 |  |  |  |
| `render_entry_menu` | string | 进入渲染位置 | 直接取值 |  |  |  |
| `decocat_id` | bigint | 硬装类目id | 直接取值 |  |  |  |
| `decocat_name` | string | 硬装类目名称 | 直接取值 |  |  |  |
| `decocat_level` | string | 硬装类目级别 | 直接取值 |  |  |  |
| `root_decocat_type` | string | 硬装根类目类型 | 直接取值 |  |  |  |
| `deco_scene` | string | 硬装场景 | 直接取值 |  |  |  |

### 2.3 度量详情

> [!note] 归档说明
> 点击表中的 SQL 或截图可跳到对应度量。空白单元格与原文一致。原文有 27 段 SQL 在首个字段前多了逗号，笔记排版时已去掉，未改动字段顺序和过滤条件。[查看原始 SQL 文本](附件/Coohom用户行为宽表建设/SQL原文.txt)

| 目录 | 度量名称 | 度量相关属性 | 数据量 | 度量逻辑 | 备注 |
| --- | --- | --- | --- | --- | --- |
| 主站 | 进入主站模型库 | user_id、referer、qhdi、utm_channel、utm_source、utm_medium、utm_campaign、utm_content、utm_term |  | [[#01 进入主站模型库\|SQL 01]] | [[#01 进入主站模型库\|截图 01]] |
| 主站 | 进入主站3D建模 | user_id、referer、qhdi、utm_channel、utm_source、utm_medium、utm_campaign、utm_content、utm_term |  | [[#02 进入主站3D建模\|SQL 02]] | [[#02 进入主站3D建模\|截图 02]] |
| 主站 | 进入主站帮助中心 | user_id、referer、qhdi、utm_channel、utm_source、utm_medium、utm_campaign、utm_content、utm_term |  | [[#03 进入主站帮助中心\|SQL 03]] | [[#03 进入主站帮助中心\|截图 03]] |
| 主站 | 主站设计方案筛选方案 | user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content |  | [[#04 主站设计方案筛选方案\|SQL 04]] | [[#04 主站设计方案筛选方案\|截图 04]] |
| 主站 | 主站设计方案访问列表 | user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content |  | [[#05 主站设计方案访问列表\|SQL 05]] |  |
| 主站 | 进入主站教学视频 | user_id、referer、qhdi、utm_channel、utm_source、utm_medium、utm_campaign、utm_content、utm_term |  | [[#06 进入主站教学视频\|SQL 06]] | [[#06 进入主站教学视频\|截图 06]] |
| 工作台 | 创建空户型 | userid、qhdi、utm_source、utm_medium、utm_campaign、utm_content、version |  | [[#07 创建空户型\|SQL 07]] | [[#07 创建空户型\|截图 07]] |
| 工作台 | 项目卡片复制 | userid、qhdi、utm_source、utm_medium、utm_campaign、utm_content |  | [[#08 项目卡片复制\|SQL 08]] | [[#08 项目卡片复制\|截图 08]] |
| 工作台 | 进入工作台 | user_id、referer、qhdi、utm_channel、utm_source、utm_medium、utm_campaign、utm_content、utm_term |  | [[#09 进入工作台\|SQL 09]] | [[#09 进入工作台\|截图 09]] |
| 工作台 | 工作台家居设计方案使用方案 | userid、qhdi、design_id、<br>utm_source、utm_medium、utm_campaign、utm_content、version |  | [[#10 工作台家居设计方案使用方案\|SQL 10]] | [[#10 工作台家居设计方案使用方案\|截图 10]] |
| 新手任务 | 工作台首页任务模块 | userid、qhdi、<br>utm_source、utm_medium、utm_campaign、utm_content、task_action_type、task_view_type、task_step |  | [[#11 工作台首页任务模块\|SQL 11]] | [[#11 工作台首页任务模块\|截图 11]] |
| 支付 | 点击支付 | userid、qhdi、utm_channel、utm_source、utm_medium、utm_campaign、utm_content、version、scene、country、pay_source、type、mode、interval、sku_id、open_position、ua、is_quick_pay |  | [[#12 点击支付\|SQL 12]] | [[#12 点击支付\|截图 12]] |
| 支付 | 支付弹窗操作 | userid、qhdi、utm_source、utm_medium、utm_campaign、utm_content、pay_source、ua、duration_of_stay、product_name |  | [[#13 支付弹窗操作\|SQL 13]] | [[#13 支付弹窗操作\|截图 13]] |
| 支付 | 进入支付页面 | userid、qhdi、utm_source、utm_medium、utm_campaign、utm_content、open_position、ua、uri |  | [[#14 进入支付页面\|SQL 14]] | [[#14 进入支付页面\|截图 14]] |
| 支付 | 打开支付弹窗 | userid、qhdi、referera、utm_source、utm_medium、utm_campaign、utm_content、version、scene、country、type、mode、open_position、ua、open_modal_time、plan_type、coupon_type、render_type |  | [[#15 打开支付弹窗\|SQL 15]] | [[#15 打开支付弹窗\|截图 15]] |
| 户型 | 画户型（门窗等） | design_id、user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content、version、action_type、ua、component_type |  | [[#16 画户型（门窗等）\|SQL 16]] | [[#16 画户型（门窗等）\|截图 16]] |
| 户型 | 工具内导入户型 | design_id、user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content、version、action_type、ua、position、status |  | [[#17 工具内导入户型\|SQL 17]] | [[#17 工具内导入户型\|截图 17]] |
| 户型 | 进入户型工具 | design_id、user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua |  | [[#18 进入户型工具\|SQL 18]] | [[#18 进入户型工具\|截图 18]] |
| 户型 | 户型使用时长 | user_id,design_id |  | [[#19 户型使用时长\|SQL 19]] |  |
| 施工图 | 进入施工图视图环境 | design_id、user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua、version |  | [[#20 进入施工图视图环境\|SQL 20]] | [[#20 进入施工图视图环境\|截图 20]] |
| 施工图 | 施工图下载 | design_id、user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua、status |  | [[#21 施工图下载\|SQL 21]] |  |
| 施工图 | 进入户型图纸 | design_id、user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua、version |  | [[#22 进入户型图纸\|SQL 22]] | [[#22 进入户型图纸\|截图 22]] |
| 渲染 | 渲染按钮点击 | design_id、user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua、version、resolution、image_type |  | [[#23 渲染按钮点击\|SQL 23]] |  |
| 渲染 | 进入渲染 | design_id、user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua、version、render_entry_position |  | [[#24 进入渲染\|SQL 24]] | [[#24 进入渲染\|截图 24]] |
| 渲染 | 渲染进入图册 | design_id、user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua、version |  | [[#25 渲染进入图册\|SQL 25]] | [[#25 渲染进入图册\|截图 25]] |
| 硬装 | 应用硬装素材 | design_id、user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua、version、displaycat_id、brandgood_id、library_type |  | [[#26 应用硬装素材\|SQL 26]] | [[#26 应用硬装素材\|截图 26]] |
| 硬装 | 进入硬装 | design_id、user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua、version |  | [[#27 进入硬装\|SQL 27]] | [[#27 进入硬装\|截图 27]] |
| 硬装 | 硬装类目点击 | design_id、user_id、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua、version、scene、decocat_id、decocat_name、decocat_level、root_decocat_type |  | [[#28 硬装类目点击\|SQL 28]] | [[#28 硬装类目点击\|截图 28]] |
| 模型库 | 公库模型曝光 | displaycat_id、brandgood_id、design_id、target_page_type、library_type、model_topic_id、action_locale_name、metric_name、user_id、metric_catalog | 5655624 | [[#29 公库模型曝光\|SQL 29]] | [[#29 公库模型曝光\|截图 29]] |
| 模型库 | 公库使用模型 | displaycat_id、brandgood_id、design_id、target_page_type、library_type、model_topic_id、action_locale_name、metric_name、user_id、metric_catalog、qhdi、utm_source、utm_medium、utm_campaign、utm_content、version、ua | 119399 | [[#30 公库使用模型\|SQL 30]] | [[#30 公库使用模型\|截图 30]] |
| 模型库 | 公库收藏模型 | displaycat_id、brandgood_id、design_id、target_page_type、library_type、model_topic_id、action_locale_name、metric_name、user_id、metric_catalog、qhdi、utm_source、utm_medium、utm_campaign、utm_content、version、ua | 5283 | [[#31 公库收藏模型\|SQL 31]] | [[#31 公库收藏模型\|截图 31]] |
| 模型库 | 公库模型拖入场景中 | displaycat_id、brandgood_id、design_id、target_page_type、library_type、action_locale_name、metric_name、user_id、metric_catalog、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua | 117494 | [[#32 公库模型拖入场景中\|SQL 32]] | [[#32 公库模型拖入场景中\|截图 32]] |
| 模型库 | 最新推荐模型使用 | displaycat_id、brandgood_id、design_id、target_page_type、library_type、action_locale_name、metric_name、user_id、metric_catalog、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua | 212 | [[#33 最新推荐模型使用\|SQL 33]] |  |
| 模型库 | 公库模型悬停 | displaycat_id、brandgood_id、design_id、target_page_type、library_type、model_topic_id、action_locale_name、metric_name、user_id、metric_catalog、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua |  | [[#34 公库模型悬停\|SQL 34]] | [[#34 公库模型悬停\|截图 34]] |
| 模型库 | 公库模型展示详情 | displaycat_id、brandgood_id、design_id、target_page_type、library_type、model_topic_id、action_locale_name、metric_name、user_id、metric_catalog、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua |  | [[#35 公库模型展示详情\|SQL 35]] | [[#35 公库模型展示详情\|截图 35]] |
| 模型库 | 公库一级展示类目点击 | displaycat_id、brandgood_id、design_id、target_page_type、library_type、model_topic_id、action_locale_name、metric_name、user_id、metric_catalog、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua |  | [[#36 公库一级展示类目点击\|SQL 36]] | [[#36 公库一级展示类目点击\|截图 36]] |
| 模型库 | 公库二级展示类目点击 | displaycat_id、brandgood_id、design_id、target_page_type、library_type、model_topic_id、action_locale_name、metric_name、user_id、metric_catalog、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua |  | [[#37 公库二级展示类目点击\|SQL 37]] | [[#37 公库二级展示类目点击\|截图 37]] |
| 模型库 | 公库三级展示类目点击 | displaycat_id、brandgood_id、design_id、target_page_type、library_type、model_topic_id、action_locale_name、metric_name、user_id、metric_catalog、qhdi、utm_source、utm_medium、utm_campaign、utm_content、ua |  | [[#38 公库三级展示类目点击\|SQL 38]] | [[#38 公库三级展示类目点击\|截图 38]] |
|  | 公库搜索次数 | 有搜索结果：<br>case = 'list'<br>无搜索结果:<br>case = 'notData' |  |  | [[#39 公库搜索次数\|截图 39]] |
|  | 主页访问模型次数 |  |  |  | [[#40 主页访问模型次数\|截图 40]] |
|  | 工具内访问模型库次数 |  |  |  | [[#41 工具内访问模型库次数\|截图 41]] |
|  | 返回根展示类目次数 |  |  |  | [[#42 返回根展示类目次数\|截图 42]] |
|  | 返回一级展示类目次数 |  |  |  | [[#43 返回一级展示类目次数\|截图 43]] |
|  | 返回二级展示类目次数 |  |  |  | [[#44 返回二级展示类目次数\|截图 44]] |
|  | 图搜模型次数 |  |  |  | [[#45 图搜模型次数\|截图 45]] |

#### 01 进入主站模型库

```sql
SELECT
    '进入主站模型库' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '主站' AS metric_catalog
    , referer AS referer
    , qhdi AS qhdi
    , utmchannel AS utm_channel
    , utmsource AS utm_source
    , utmmedium AS utm_medium
    , utmcampaign AS utm_campaign
    , utmcontent AS utm_content
    , utmterm AS utm_term
FROM kdw_log.dwd_log_coohomvisitor
WHERE ds = '${bdp.system.bizdate}'
AND userid IS NOT NULL
AND uri IN ('/3d-models', '/in/3d-models')
```

![进入主站模型库](附件/Coohom用户行为宽表建设/image2025-8-20_14-31-33.png)

#### 02 进入主站3D建模

```sql
SELECT
    '进入主站3D建模' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '主站' AS metric_catalog
    , referer AS referer
    , qhdi AS qhdi
    , utmchannel AS utm_channel
    , utmsource AS utm_source
    , utmmedium AS utm_medium
    , utmcampaign AS utm_campaign
    , utmcontent AS utm_content
    , utmterm AS utm_term
FROM kdw_log.dwd_log_coohomvisitor
WHERE ds = '${bdp.system.bizdate}'
AND userid IS NOT NULL
AND uri = '/case/3d-modeling'
```

![进入主站3D建模](附件/Coohom用户行为宽表建设/image2025-8-20_14-31-33.png)

#### 03 进入主站帮助中心

```sql
SELECT
    '进入主站帮助中心' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '主站' AS metric_catalog
    , referer AS referer
    , qhdi AS qhdi
    , utmchannel AS utm_channel
    , utmsource AS utm_source
    , utmmedium AS utm_medium
    , utmcampaign AS utm_campaign
    , utmcontent AS utm_content
    , utmterm AS utm_term
FROM kdw_log.dwd_log_coohomvisitor
WHERE ds = '${bdp.system.bizdate}'
AND userid IS NOT NULL
AND uri LIKE '%/helpcenter'
```

![进入主站帮助中心](附件/Coohom用户行为宽表建设/image2025-8-20_14-59-27.png)

#### 04 主站设计方案筛选方案

```sql
SELECT
    '主站设计方案筛选方案' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '主站' AS metric_catalog
    , _qhdi AS qhdi
    , NULL AS utm_channel
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
FROM kdw_log.dwd_log_coohomideas
WHERE ds = '${bdp.system.bizdate}'
AND operation = '使用筛选标签'
```

![主站设计方案筛选方案](附件/Coohom用户行为宽表建设/image2025-8-20_14-38-9.png)

#### 05 主站设计方案访问列表

```sql
SELECT
    '主站设计方案访问列表' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '主站' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
FROM kdw_log.dwd_log_coohomideas
WHERE ds = '${bdp.system.bizdate}'
AND operation = '访问列表'
```

#### 06 进入主站教学视频

```sql
SELECT
    '进入主站教学视频' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '主站' AS metric_catalog
    , referer AS referer
    , qhdi AS qhdi
    , utmchannel AS utm_channel
    , utmsource AS utm_source
    , utmmedium AS utm_medium
    , utmcampaign AS utm_campaign
    , utmcontent AS utm_content
    , utmterm AS utm_term
FROM kdw_log.dwd_log_coohomvisitor
WHERE ds = '${bdp.system.bizdate}'
AND userid IS NOT NULL
AND uri IN ('/learn', '/in/learn')
```

![进入主站教学视频](附件/Coohom用户行为宽表建设/image2025-8-20_14-56-37.png)

#### 07 创建空户型

```sql
SELECT
    '创建空户型' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '工作台' AS metric_catalog
    , qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , version AS version
FROM kdw_log.dwd_log_newcoohomcreate3dproject
WHERE ds = '${bdp.system.bizdate}'
AND action = 'createProject'
AND createProjectWay = 'basic'
```

![创建空户型](附件/Coohom用户行为宽表建设/image2025-8-20_11-41-30.png)

#### 08 项目卡片复制

```sql
SELECT
    '项目卡片复制' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '工作台' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
FROM kdw_log.dwd_log_projectcard_operation
WHERE ds = '${bdp.system.bizdate}'
AND _globaldomain = 'coohom'
```

![项目卡片复制](附件/Coohom用户行为宽表建设/image2025-8-20_11-24-51.png)

#### 09 进入工作台

```sql
SELECT
    '进入工作台' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '工作台' AS metric_catalog
    , referer AS referer
    , qhdi AS qhdi
    , utmchannel AS utm_channel
    , utmsource AS utm_source
    , utmmedium AS utm_medium
    , utmcampaign AS utm_campaign
    , utmcontent AS utm_content
    , utmterm AS utm_term
FROM kdw_log.dwd_log_coohomvisitor
WHERE ds = '${bdp.system.bizdate}'
AND `uri` = '/pub/saas/workbench'
```

![进入工作台](附件/Coohom用户行为宽表建设/image2025-8-20_9-23-13.png)

#### 10 工作台家居设计方案使用方案

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , '工作台家居设计方案使用方案' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '工作台' AS metric_catalog
    , qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , version AS version
FROM kdw_log.dwd_log_coohom_workspace_hometemplates
WHERE ds = '${bdp.system.bizdate}'
AND _globaldomain = 'coohom'
AND action = 'useProject'
```

![工作台家居设计方案使用方案](附件/Coohom用户行为宽表建设/image2025-8-20_9-31-10.png)

#### 11 工作台首页任务模块

```sql
SELECT
    '工作台首页任务模块' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '新手任务' AS metric_catalog
    , qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , actiontype AS task_action_type
    , viewtype AS task_view_type
    , step AS task_step
FROM kdw_log.dwd_log_coohom_homepage_getstartedchecklist
WHERE ds = '${bdp.system.bizdate}'
```

![工作台首页任务模块](附件/Coohom用户行为宽表建设/image2025-8-20_16-20-28.png)

#### 12 点击支付

```sql
SELECT
    '点击支付' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '支付' AS metric_catalog
    , qhdi AS qhdi
    , utmchannel AS utm_channel
    , utmsource AS utm_source
    , utmmedium AS utm_medium
    , utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , version AS version
    , scene AS scene
    , country AS country
    , paysource AS pay_source
    , type AS type
    , mode AS mode
    , interval AS interval
    , skuid AS sku_id
    , openposition AS open_position
    , ua AS ua
    , quickpay AS is_quick_pay
FROM kdw_log.dwd_log_coohom_payment_intenttopay
WHERE ds = '${bdp.system.bizdate}'
```

![点击支付](附件/Coohom用户行为宽表建设/image2025-8-18_17-15-45.png)

#### 13 支付弹窗操作

```sql
SELECT
    '支付弹窗操作' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '支付' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , action AS action_type
    , paymethod AS pay_source
    , _ua AS ua
    , durationofstay AS duration_of_stay
    , productName AS product_name
FROM kdw_log.dwd_log_coohom_payment_click
WHERE ds = '${bdp.system.bizdate}'
```

![支付弹窗操作](附件/Coohom用户行为宽表建设/image2025-8-18_17-21-50.png)

#### 14 进入支付页面

```sql
SELECT
    '进入支付页面' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '支付' AS metric_catalog
    , qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , openposition AS open_position
    , ua AS ua
    , uri AS uri
FROM kdw_log.dwd_log_coohomenterpayment
WHERE ds = '${bdp.system.bizdate}'
```

![进入支付页面](附件/Coohom用户行为宽表建设/image2025-8-18_17-13-2.png)

#### 15 打开支付弹窗

```sql
SELECT
    '打开支付弹窗' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '支付' AS metric_catalog
    , referer AS referer
    , qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , version AS version
    , scene AS scene
    , country AS country
    , type AS type
    , mode AS mode
    , interval AS interval
    , openposition AS open_position
    , _ua AS ua
    , url AS uri
    , openModalTime AS open_modal_time
    , planType AS plan_type
    , couponType AS coupon_type
    , renderType AS render_type
FROM kdw_log.dwd_log_coohom_paymentmodal_opened
WHERE ds = '${bdp.system.bizdate}'
```

![打开支付弹窗](附件/Coohom用户行为宽表建设/image2025-8-18_17-7-48.png)

#### 16 画户型（门窗等）

```sql
SELECT
    CAST(designId AS BIGINT) AS design_id
    , '画户型（门窗等）' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '户型' AS metric_catalog
    , qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , toolName AS version
    , action AS action_type
    , _ua AS ua
    , addClick AS component_type
FROM kdw_log.dwd_log_bimaddhousetype
WHERE ds = '${bdp.system.bizdate}'
AND _globalDomain = 'coohom'
```

![画户型（门窗等）](附件/Coohom用户行为宽表建设/image2025-8-18_11-1-13.png)

#### 17 工具内导入户型

```sql
SELECT
    CAST(designId AS BIGINT) AS design_id
    , '工具内导入户型' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '户型' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , toolName AS version
    , message AS action_type
    , _ua AS ua
    , position AS position
    , status AS status
FROM kdw_log.dwd_log_bimexportdrawing
WHERE ds = '${bdp.system.bizdate}'
AND _globalDomain = 'coohom'
AND message IN ('onConfirm')
```

![工具内导入户型](附件/Coohom用户行为宽表建设/image2025-8-18_10-50-49.png)

#### 18 进入户型工具

```sql
SELECT
    CAST(designId AS BIGINT) AS design_id
    , '进入户型工具' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '户型' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , toolName AS version
    , _ua AS ua
FROM kdw_log.dwd_log_enterfloorplan
WHERE ds = '${bdp.system.bizdate}'
AND _globalDomain = 'coohom'
```

![进入户型工具](附件/Coohom用户行为宽表建设/image2025-8-18_10-37-32.png)

#### 19 户型使用时长

```sql
SELECT
    CAST(design_id AS BIGINT) AS design_id
    , '户型使用时长' AS metric_name
    , CAST(user_id AS BIGINT) AS user_id
    , '户型' AS metric_catalog
FROM kdw_dw.dwd_flw_floorplan_use_record_i_d
WHERE ds = '${bdp.system.bizdate}'
AND vrc IN ('V0140R0201', 'V0150R0205')
```

#### 20 进入施工图视图环境

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , '进入施工图视图环境' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '施工图' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , toolName AS version
    , _ua AS ua
FROM kdw_log.dwd_log_entrydrawingview
WHERE ds = '${bdp.system.bizdate}'
AND _globaldomain = 'coohom'
```

![进入施工图视图环境](附件/Coohom用户行为宽表建设/image2025-8-18_15-19-43.png)

#### 21 施工图下载

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , '施工图下载' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '施工图' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , _ua AS ua
    , succeed AS status
FROM kdw_log.dwd_log_constrmodelviewdownloadstatistics
WHERE ds = '${bdp.system.bizdate}'
AND `from` = 'Coohom'
```

#### 22 进入户型图纸

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , '进入户型图纸' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '施工图' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , toolName AS version
    , _ua AS ua
FROM kdw_log.dwd_log_clickcolorplan
WHERE ds = '${bdp.system.bizdate}'
AND _globaldomain = 'coohom'
```

![进入户型图纸](附件/Coohom用户行为宽表建设/image2025-8-18_15-24-16.png)

#### 23 渲染按钮点击

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , '渲染按钮点击' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '渲染' AS metric_catalog
    , qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , toolName AS version
    , _ua AS ua
    , resolution AS resolution
    , image_type AS image_type
FROM kdw_log.dwd_log_coohomrendering
WHERE ds = '${bdp.system.bizdate}'
```

#### 24 进入渲染

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , '进入渲染' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '渲染' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , toolName AS version
    , _ua AS ua
    , menu AS render_entry_menu
FROM kdw_log.dwd_log_yunrender_entry
WHERE ds = '${bdp.system.bizdate}'
AND _globaldomain = 'coohom'
```

![进入渲染](附件/Coohom用户行为宽表建设/image2025-8-18_13-41-12.png)

#### 25 渲染进入图册

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , '渲染进入图册' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '渲染' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , toolName AS version
    , _ua AS ua
FROM kdw_log.dwd_log_yunrender_gallery_entry
WHERE ds = '${bdp.system.bizdate}'
AND _globaldomain = 'coohom'
```

![渲染进入图册](附件/Coohom用户行为宽表建设/image2025-8-18_13-50-23.png)

#### 26 应用硬装素材

```sql
SELECT
    CAST(catId AS BIGINT) AS displaycat_id
    , CAST(brandGoodId AS BIGINT) AS brandgood_id
    , CAST(designid AS BIGINT) AS design_id
    , source AS library_type
    , '应用硬装素材' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '硬装' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , toolName AS version
    , _ua AS ua
FROM kdw_log.dwd_log_decoapplymaterial
WHERE ds = '${bdp.system.bizdate}'
AND _globalDomain = 'coohom'
AND type = 'material'
```

![应用硬装素材](附件/Coohom用户行为宽表建设/image2025-8-18_15-46-52.png)

#### 27 进入硬装

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , '进入硬装' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '硬装' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , toolName AS version
    , _ua AS ua
FROM kdw_log.dwd_log_decoentry
WHERE ds = '${bdp.system.bizdate}'
AND _globalDomain = 'coohom'
```

![进入硬装](附件/Coohom用户行为宽表建设/image2025-8-18_15-44-53.png)

#### 28 硬装类目点击

```sql
SELECT
    CAST(designid AS BIGINT) AS design_id
    , '硬装类目点击' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '硬装' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , toolName AS version
    , scene AS scene
    , _ua AS ua
    , CAST(catid AS BIGINT) AS decocat_id
    , catname AS decocat_name
    , catlevel AS decocat_level
    , type AS root_decocat_type
FROM kdw_log.dwd_log_decoselectmaterialcategory
WHERE ds = '${bdp.system.bizdate}'
AND _globalDomain = 'coohom'
```

![硬装类目点击](附件/Coohom用户行为宽表建设/image2025-8-18_15-46-18.png)

#### 29 公库模型曝光

```sql
SELECT
    CAST(displaycat_id AS BIGINT)
    , CAST(brandgood_id AS BIGINT)
    , CAST(design_id AS BIGINT)
    , target_page_type
    , library_type
    , CAST(model_topic_id AS BIGINT)
    , lang AS action_locale_name
    , '公库模型曝光' AS metric_name
    , CAST(user_id AS BIGINT) AS user_id
    , '模型库' AS metric_catalog
FROM kdw_dw.dwd_coohom_flw_model_exposure_i_d
WHERE ds = '${bdp.system.bizdate}'
```

![公库模型曝光](附件/Coohom用户行为宽表建设/image2025-9-5_17-17-18.png)

#### 30 公库使用模型

```sql
SELECT
    CAST(categoryId AS BIGINT) AS displaycat_id
    , CAST(brandgoodid AS BIGINT) AS brandgood_id
    , CAST(designid AS BIGINT) AS design_id
    , targetPageType AS target_page_type
    , libraryType AS library_type
    , CAST(modelTopicId AS BIGINT) AS model_topic_id
    , lang AS action_locale_name
    , CASE
        WHEN message = 'collect' THEN '公库收藏模型'
        WHEN message = 'use' THEN '公库使用模型'
    END AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '模型库' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , toolname AS version
    , _ua AS ua
FROM kdw_log.dwd_log_yuntumodellistclick
WHERE ds = '${bdp.system.bizdate}'
AND brandgoodid IS NOT NULL
AND message IN ('collect', 'use')
AND _globalDomain = 'coohom'
```

![公库使用模型](附件/Coohom用户行为宽表建设/image2025-9-5_16-22-47.png)

#### 31 公库收藏模型

```sql
SELECT
    CAST(categoryId AS BIGINT) AS displaycat_id
    , CAST(brandgoodid AS BIGINT) AS brandgood_id
    , CAST(designid AS BIGINT) AS design_id
    , targetPageType AS target_page_type
    , libraryType AS library_type
    , CAST(modelTopicId AS BIGINT) AS model_topic_id
    , lang AS action_locale_name
    , CASE
        WHEN message = 'collect' THEN '公库收藏模型'
        WHEN message = 'use' THEN '公库使用模型'
    END AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '模型库' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , toolname AS version
    , _ua AS ua
FROM kdw_log.dwd_log_yuntumodellistclick
WHERE ds = '${bdp.system.bizdate}'
AND brandgoodid IS NOT NULL
AND message IN ('collect', 'use')
AND _globalDomain = 'coohom'
```

![公库收藏模型](附件/Coohom用户行为宽表建设/image2025-9-5_16-23-32.png)

#### 32 公库模型拖入场景中

```sql
SELECT
    CAST(categoryId AS BIGINT) AS displaycat_id
    , CAST(brandgoodid AS BIGINT) AS brandgood_id
    , CAST(designid AS BIGINT) AS design_id
    , targetPageType AS target_page_type
    , libraryType AS library_type
    , lang AS action_locale_name
    , '公库模型拖入场景中' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '模型库' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , _ua AS ua
FROM kdw_log.dwd_log_yuntumodelafterdrag
WHERE ds = '${bdp.system.bizdate}'
AND brandgoodid IS NOT NULL
AND libraryType IN ('ProductPublic')
AND _globalDomain = 'coohom'
AND targetPageType = 'productList'
```

![公库模型拖入场景中](附件/Coohom用户行为宽表建设/image2025-9-5_16-25-12.png)

#### 33 最新推荐模型使用

```sql
SELECT
    CAST(categoryId AS BIGINT) AS displaycat_id
    , CAST(brandgoodid AS BIGINT) AS brandgood_id
    , CAST(designid AS BIGINT) AS design_id
    , targetPageType AS target_page_type
    , libraryType AS library_type
    , lang AS action_locale_name
    , '最新推荐模型使用' AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '模型库' AS metric_catalog
    , _qhdi AS qhdi
    , NULL AS utm_channel
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , _ua AS ua
FROM kdw_log.dwd_log_yuntumodelafterdrag
WHERE ds = '${bdp.system.bizdate}'
AND brandgoodid IS NOT NULL
AND libraryType IN ('ProductPublic')
AND _globalDomain = 'coohom'
AND targetPageType = 'newRecommend'
```

#### 34 公库模型悬停

```sql
SELECT
    CAST(categoryId AS BIGINT) AS displaycat_id
    , CAST(brandgoodid AS BIGINT) AS brandgood_id
    , CAST(designid AS BIGINT) AS design_id
    , targetPageType AS target_page_type
    , libraryType AS library_type
    , CAST(topicId AS BIGINT) AS model_topic_id
    , lang AS action_locale_name
    , CASE
        WHEN operation = 'hoverProductItem' THEN '公库模型悬停'
        WHEN operation = 'showDetail' THEN '公库模型展示详情'
        WHEN operation = 'clickCategory' THEN '公库一级展示类目点击'
        WHEN operation = 'clickSubCategory' THEN '公库二级展示类目点击'
        WHEN operation = 'clickCategoryTab' THEN '公库三级展示类目点击'
    END AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '模型库' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , _ua AS ua
FROM kdw_log.dwd_log_yuntumodellistoperation
WHERE ds = '${bdp.system.bizdate}'
AND operation IN ('hoverProductItem')
AND appid = 31
```

![公库模型悬停](附件/Coohom用户行为宽表建设/image2025-9-5_16-26-0.png)

#### 35 公库模型展示详情

```sql
SELECT
    CAST(categoryId AS BIGINT) AS displaycat_id
    , CAST(brandgoodid AS BIGINT) AS brandgood_id
    , CAST(designid AS BIGINT) AS design_id
    , targetPageType AS target_page_type
    , libraryType AS library_type
    , CAST(topicId AS BIGINT) AS model_topic_id
    , lang AS action_locale_name
    , CASE
        WHEN operation = 'hoverProductItem' THEN '公库模型悬停'
        WHEN operation = 'showDetail' THEN '公库模型展示详情'
        WHEN operation = 'clickCategory' THEN '公库一级展示类目点击'
        WHEN operation = 'clickSubCategory' THEN '公库二级展示类目点击'
        WHEN operation = 'clickCategoryTab' THEN '公库三级展示类目点击'
    END AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '模型库' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , _ua AS ua
FROM kdw_log.dwd_log_yuntumodellistoperation
WHERE ds = '${bdp.system.bizdate}'
AND operation IN ('showDetail')
AND appid = 31
```

![公库模型展示详情](附件/Coohom用户行为宽表建设/image2025-9-5_16-26-49.png)

#### 36 公库一级展示类目点击

```sql
SELECT
    CAST(categoryId AS BIGINT) AS displaycat_id
    , CAST(brandgoodid AS BIGINT) AS brandgood_id
    , CAST(designid AS BIGINT) AS design_id
    , targetPageType AS target_page_type
    , libraryType AS library_type
    , CAST(topicId AS BIGINT) AS model_topic_id
    , lang AS action_locale_name
    , CASE
        WHEN operation = 'hoverProductItem' THEN '公库模型悬停'
        WHEN operation = 'showDetail' THEN '公库模型展示详情'
        WHEN operation = 'clickCategory' THEN '公库一级展示类目点击'
        WHEN operation = 'clickSubCategory' THEN '公库二级展示类目点击'
        WHEN operation = 'clickCategoryTab' THEN '公库三级展示类目点击'
    END AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '模型库' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , _ua AS ua
FROM kdw_log.dwd_log_yuntumodellistoperation
WHERE ds = '${bdp.system.bizdate}'
AND operation IN ('clickCategory')
AND appid = 31
```

![公库一级展示类目点击](附件/Coohom用户行为宽表建设/image2025-9-5_16-37-45.png)

#### 37 公库二级展示类目点击

```sql
SELECT
    CAST(categoryId AS BIGINT) AS displaycat_id
    , CAST(brandgoodid AS BIGINT) AS brandgood_id
    , CAST(designid AS BIGINT) AS design_id
    , targetPageType AS target_page_type
    , libraryType AS library_type
    , CAST(topicId AS BIGINT) AS model_topic_id
    , lang AS action_locale_name
    , CASE
        WHEN operation = 'hoverProductItem' THEN '公库模型悬停'
        WHEN operation = 'showDetail' THEN '公库模型展示详情'
        WHEN operation = 'clickCategory' THEN '公库一级展示类目点击'
        WHEN operation = 'clickSubCategory' THEN '公库二级展示类目点击'
        WHEN operation = 'clickCategoryTab' THEN '公库三级展示类目点击'
    END AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '模型库' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , _ua AS ua
FROM kdw_log.dwd_log_yuntumodellistoperation
WHERE ds = '${bdp.system.bizdate}'
AND operation IN ('clickSubCategory')
AND appid = 31
```

![公库二级展示类目点击](附件/Coohom用户行为宽表建设/image2025-9-5_16-38-29.png)

#### 38 公库三级展示类目点击

```sql
SELECT
    CAST(categoryId AS BIGINT) AS displaycat_id
    , CAST(brandgoodid AS BIGINT) AS brandgood_id
    , CAST(designid AS BIGINT) AS design_id
    , targetPageType AS target_page_type
    , libraryType AS library_type
    , CAST(topicId AS BIGINT) AS model_topic_id
    , lang AS action_locale_name
    , CASE
        WHEN operation = 'hoverProductItem' THEN '公库模型悬停'
        WHEN operation = 'showDetail' THEN '公库模型展示详情'
        WHEN operation = 'clickCategory' THEN '公库一级展示类目点击'
        WHEN operation = 'clickSubCategory' THEN '公库二级展示类目点击'
        WHEN operation = 'clickCategoryTab' THEN '公库三级展示类目点击'
    END AS metric_name
    , CAST(userid AS BIGINT) AS user_id
    , '模型库' AS metric_catalog
    , _qhdi AS qhdi
    , _utmsource AS utm_source
    , _utmmedium AS utm_medium
    , _utmcampaign AS utm_campaign
    , _utmcontent AS utm_content
    , _ua AS ua
FROM kdw_log.dwd_log_yuntumodellistoperation
WHERE ds = '${bdp.system.bizdate}'
AND operation IN ('clickCategoryTab')
AND appid = 31
```

![公库三级展示类目点击](附件/Coohom用户行为宽表建设/image2025-9-5_16-39-57.png)

#### 39 公库搜索次数

![公库搜索次数](附件/Coohom用户行为宽表建设/image2025-9-5_16-42-39.png)

#### 40 主页访问模型次数

![主页访问模型次数](附件/Coohom用户行为宽表建设/image2025-9-5_16-49-39.png)

#### 41 工具内访问模型库次数

![工具内访问模型库次数](附件/Coohom用户行为宽表建设/image2025-9-5_16-43-33.png)

#### 42 返回根展示类目次数

![返回根展示类目次数](附件/Coohom用户行为宽表建设/image2025-9-5_16-42-8.png)

#### 43 返回一级展示类目次数

![返回一级展示类目次数](附件/Coohom用户行为宽表建设/image2025-9-5_16-41-14.png)

#### 44 返回二级展示类目次数

![返回二级展示类目次数](附件/Coohom用户行为宽表建设/image2025-9-5_16-40-35.png)

#### 45 图搜模型次数

![图搜模型次数](附件/Coohom用户行为宽表建设/image2025-9-5_16-48-37.png)

## 3 场景示例

当周各个一级展示类目被当周新用户点击的次数

```sql
SELECT
    displaycat_id
    , SUM(metric_value)
FROM dwb_coohom_cntnt_1d_user_action_wide_table_i_d
WHERE ds >= TRUNC(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'week')
AND metric_name IN ('一级展示类目点击次数')
AND library_type = 'public' --公库
AND is_current_week_new_user = 1
GROUP BY displaycat_id
```

当周各个一级展示类目被当周新用户点击的用户数

```sql
SELECT
    displaycat_id
    , COUNT(DISTINCT user_id)
FROM dwb_coohom_cntnt_1d_user_action_wide_table_i_d
WHERE ds >= TRUNC(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'week')
AND metric_name IN ('一级展示类目点击次数')
AND library_type = 'public' --公库
AND is_current_week_new_user = 1
GROUP BY displaycat_id
```

近一个月用户在公库搜索无结果的次数

```sql
SELECT
    SUM(metric_value)
FROM dwb_coohom_cntnt_1d_user_action_wide_table_i_d
WHERE ds >= DATE_SUB(DATE_FORMAT(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'yyyy-MM-dd'), 30)
AND metric_name IN ('公库搜索次数')
AND search_return_result = 'notData'
```

当周老用户通过主页3d-model进入模型库用户数

```sql
SELECT
    COUNT(DISTINCT user_id)
FROM dwb_coohom_cntnt_1d_user_action_wide_table_i_d
WHERE ds >= TRUNC(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'week')
AND metric_name IN ('主页访问模型库次数')
AND is_current_week_new_user = 0
```

当天在工具内访问模型库次数

```sql
SELECT
    SUM(metric_value)
FROM dwb_coohom_cntnt_1d_user_action_wide_table_i_d
WHERE ds >= '${bdp.system.bizdate}'
AND metric_name IN ('工具内访问模型库次数')
AND is_current_week_new_user = 1
```

近一周每天使用图搜模型的人数

```sql
SELECT
    ds
    , COUNT(DISTINCT user_id)
FROM dwb_coohom_cntnt_1d_user_action_wide_table_i_d
WHERE ds >= '${bdp.system.bizdate}'
AND metric_name IN ('图搜模型次数')
AND library_type = 'public'
GROUP BY ds;
```

## 附件归档（正文未引用）

- [image2025-9-5_16-23-57.png](附件/Coohom用户行为宽表建设/image2025-9-5_16-23-57.png)
- [image2025-9-5_16-21-40.png](附件/Coohom用户行为宽表建设/image2025-9-5_16-21-40.png)
- [Coohom模型宽表.png](附件/Coohom用户行为宽表建设/Coohom模型宽表.png)
- [Coohom模型宽表.drawio](附件/Coohom用户行为宽表建设/Coohom模型宽表.drawio)
- [image2025-8-18_11-42-34.png](附件/Coohom用户行为宽表建设/image2025-8-18_11-42-34.png)
- [image2025-8-18_11-44-25.png](附件/Coohom用户行为宽表建设/image2025-8-18_11-44-25.png)
- [image2025-8-28_11-59-53.png](附件/Coohom用户行为宽表建设/image2025-8-28_11-59-53.png)
- [image2025-9-11_10-30-48.png](附件/Coohom用户行为宽表建设/image2025-9-11_10-30-48.png)
- [image2025-9-11_10-29-14.png](附件/Coohom用户行为宽表建设/image2025-9-11_10-29-14.png)
- [image2025-9-11_10-29-4.png](附件/Coohom用户行为宽表建设/image2025-9-11_10-29-4.png)
- [image2025-9-5_16-24-23.png](附件/Coohom用户行为宽表建设/image2025-9-5_16-24-23.png)
- [image2025-9-11_10-32-52.png](附件/Coohom用户行为宽表建设/image2025-9-11_10-32-52.png)
