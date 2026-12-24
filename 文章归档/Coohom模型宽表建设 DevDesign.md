---
title: "<Coohom模型宽表建设> DevDesign"
platform: confluence
page_id: "81285773419"
page_version: 29
tags:
  - Coohom
  - 数据仓库
  - DevDesign
---

# Coohom模型宽表建设 DevDesign

> [!note] 批注｜从一个模型追到一次操作
> 先按 `metric_name` 选定要统计的行为，再按 `brandgood_id` 找模型。若某人同一天在两个方案里操作了同一个模型，按方案聚合后可能有两行；总次数要汇总度量值，人数要按 `operation_user_id` 去重。分析类目导航和搜索路径时改看[[Coohom用户行为宽表（模型库）建设 DevDesign|模型库用户行为宽表]]。

[[#1 需求分析]] · [[#2 模型建设]] · [[#2.1 数据流图]] · [[#2.2 表结构]] · [[#2.3 度量粒度]] · [[#2.4 度量详情]] · [[#3 场景示例]]

## 1 需求分析

### 整体模型健康度与效率分析

这是最基础的分析，旨在了解模型库整体的表现和效率。

1. **核心指标总量与趋势**：
    - 计算每日/每周的`总曝光次数`、`总点击次数`、`总收藏次数`、`总编辑次数`。通过时间序列折线图观察其变化趋势，判断整体流量是增长还是萎缩。
    - 结合`public_time`（公开时间），分析新模型上线对整体指标的影响。
2. **效率与转化率分析（关键！）**：
    - **点击率**：`点击次数 / 曝光次数`。衡量模型缩略图/标题的吸引力。低点击率可能意味着模型预览图不够吸引人或标题不准确。
    - **收藏率**：`收藏次数 / 点击次数`。衡量模型的质量和受欢迎程度。用户点击后选择收藏，说明模型符合预期，有价值。
    - **编辑使用率**：`编辑次数 / 点击次数` 或 `编辑次数 / 收藏次数`。这是**最终转化率**，直接衡量模型被真正投入到设计中的概率，是最高价值的指标。
    - **漏斗分析**：构建 `曝光 -> 点击 -> 拖拽 -> 编辑` 的转化漏斗，识别哪个环节流失最严重。

### 模型维度深度分析

目标是找出“明星模型”和“问题模型”，并总结成功规律。

1. **单个模型表现TOP榜与垫底榜**：
    - 按`brandgood_id`和`brandgood_name`分组，计算每个模型的总曝光、点击、收藏、编辑次数以及上述的点击率、收藏率。
    - 列出各项指标排名前10和后10的模型。分析头部模型有哪些共同特征（如类目、品牌、标签、图片质量等），分析尾部模型为何表现不佳。
2. **模型属性分析**：
    - **类目分析**：按`prodcat`或`displaycat`的各层级（一级、二级...）分组聚合。找出哪个类目的模型最受欢迎（绝对数量）和最高效（转化率）。例如：“客厅沙发”类目的曝光量最大，但“中式吊灯”的收藏率最高。
    - **品牌分析**：按`brand_name`分组。分析哪些品牌的模型更受用户信赖和喜爱。
    - **标签分析**：利用`tag_names`字段。通过文本拆分和统计，找出与高点击率、高收藏率强关联的热门标签（例如：“极简”、“轻奢”、“网红同款”）。
    - **素材类型分析**：按`item_type_chs`（如模型、贴图）分析，比较不同类型素材的使用模式差异。
3. **模型质量与状态分析**：
    - `public`： 分析公库和私库模型的使用差异。
    - `translate_type`： 分析人工翻译、机翻和未翻译模型的点击率是否有显著差异，证明翻译投入的价值。

### 用户维度分析

了解不同用户群体的行为偏好，实现精细化运营。

1. **新老用户行为对比**：
    - 对比新用户和老用户在模型选择上的偏好（喜欢的类目、品牌）和行为差异（他们的点击率、收藏率有何不同）。新用户可能更倾向于使用热门和推荐模型，而老用户则更善于搜索和发现长尾模型。
2. **地域/国家分析**：
    - 分析不同国家用户的审美偏好差异（例如：东南亚用户可能更喜欢热带风格的模型，欧美用户更喜欢现代简约风）。这对于国际化运营和内容推荐至关重要。
3. **语言偏好分析**：
    - 分析使用不同语言界面的用户其行为模式有何不同。

### 来源页面分析

对不同来源page的流量进行分析，判断不同国家、不同语言对于模型目录、推荐页、搜索功能来源流量的偏好，从而进行针对性功能优化。

### 时间序列与生命周期分析

1. **模型生命周期**：
    - 选取一批特定时间的模型，跟踪它们在上线后第1天、第7天、第30天的曝光、点击、收藏数据，绘制生命周期曲线。分析新模型的冷启动效果如何，多久会达到流量峰值。
2. **新鲜度效应**：
    - 分析`created`（创建时间）或`public_time`（公开时间）不同的模型，其近期（如最近7天）的流量表现。判断用户是更喜欢新模型，还是一些经典老模型持续拥有活力。

## 2 模型建设

### 2.1 数据流图

![Coohom模型宽表数据流图](附件/Coohom模型宽表建设/Coohom模型宽表.png)

[打开可编辑的 draw.io 原图](附件/Coohom模型宽表建设/Coohom模型宽表.drawio)

### 2.2 表结构

图例：<span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">稀疏维</span>

#### dwb_coohom_cntnt_1d_brandgood_wide_table_i_d（Coohom模型宽表-按日增量）

| 字段名 | 类型 | 中文名 | 取值方式 | 取值来源表 | 非直接取值伪代码描述（选填） | 取值说明（选填） |
| --- | --- | --- | --- | --- | --- | --- |
| `metric_name` | varchar | 度量名称 | 间接计算 |  |  | 见度量列表 |
| `metric_value` | bigint | 度量值 | 间接计算 |  |  | 见度量列表 |
| `brandgood_id` | bigint | 素材id | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `brandgood_name` | varchar | 商品名称 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `operation_user_id` | bigint | 操作用户id | 直接取数 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `design_id` | bigint | 方案id | 直接取数 | 各埋点表中 |  |  |
| `prodcat_locale_id` | bigint | 语言包id（真分类类目） | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `prodcat_locale_name` | archer | 语言包名称（真分类类目） | 直接取数 | kdw_ods.ods_fenshua123_localeinfo_s_d |  |  |
| `prodcat_id` | varchar | 叶子类目id(真分类类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `prodcat_name` | varchar | 叶子类目名(真分类类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `prodcat_level` | bigint | 类目等级(真分类类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `prodcat1_id` | bigint | 一级类目id(真分类类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `prodcat1_name` | varchar | 一级类目名(真分类类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `prodcat2_id` | bigint | 二级类目id(真分类类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `prodcat2_name` | varchar | 二级类目名(真分类类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `prodcat3_id` | bigint | 三级类目id(真分类类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `prodcat3_name` | varchar | 三级类目名(真分类类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `prodcat4_id` | bigint | 四级类目id(真分类类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `prodcat4_name` | varchar | 四级类目名(真分类类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `prodcat5_id` | bigint | 五级类目id(真分类类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `prodcat5_name` | varchar | 五级类目名(真分类类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `user_locale_id` | bigint | 语言包id（用户偏好语言） | 直接取数 | kdw_ods.ods_fenshua123_localeinfo_s_d |  |  |
| `user_locale_name` | archer | 语言包名称（用户偏好语言） | 直接取数 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">displaycat_id</span> | varchar | 叶子类目id(展示类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_displaycategory_s_d |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">displaycat_name</span> | varchar | 叶子类目名(展示类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_displaycategory_s_d |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">displaycat1_id</span> | bigint | 一级类目id(展示类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_displaycategory_s_d |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">displaycat1_name</span> | varchar | 一级类目名(展示类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_displaycategory_s_d |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">displaycat2_id</span> | bigint | 二级类目id(展示类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_displaycategory_s_d |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">displaycat2_name</span> | varchar | 二级类目名(展示类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_displaycategory_s_d |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">displaycat3_id</span> | bigint | 三级类目id(展示类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_displaycategory_s_d |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">displaycat3_name</span> | varchar | 三级类目名(展示类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_displaycategory_s_d |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">displaycat4_id</span> | bigint | 四级类目id(展示类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_displaycategory_s_d |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">displaycat4_name</span> | varchar | 四级类目名(展示类目) | 直接取数 | kdw_dw.dim_coohom_cntnt_displaycategory_s_d |  |  |
| `ready` | boolean | 商品是否准备好了，即对应素材是否渲染成功 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `public` | boolean | 该商品是否在公库显示 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `item_type` | bigint | 素材类型，例如：模型、贴图、扣板等 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `item_type_chs` | varchar | 素材类型中文 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `item_id` | bigint | 素材id | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `tag_ids` | varchar | 标签id列表 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `tag_names` | varchar | 标签名称列表 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `brand_id` | bigint | 品牌ID | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `brand_name` | varchar | 品牌名称 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `created` | timestamp | 创建时间 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `lastmodified` | timestamp | 最后修改时间 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `i18n_lastmodified` | timestamp | 国际站最后修改时间 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `translate_type` | bigint | 翻译类型，0：未翻译，1：机翻，2：人工翻译 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `account_id` | bigint |  | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `brandgood_user_id` | bigint | 商品所属的用户id | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `lids` | varchar | 库id列表 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `public_time` | timestamp | 模型公开时间 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `priority` | bigint | 优先级 | 直接取数 | kdw_dw.dim_coohom_cntnt_brandgood_s_d |  |  |
| `is_current_day_new_user` | boolean | 是否当日新用户 | 直接取数 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `is_current_week_new_user` | boolean | 是否当周新用户 | 直接取数 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_effect_country_en` | varchar | Coohom用户有效国家（英文）- 优先取活跃国家，无则取注册国家 | 直接取数 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| `coohom_effect_country_sc` | varchar | Coohom用户有效国家（中文）- 优先取活跃国家，无则取注册国家 | 直接取数 | kdw_dw.dim_coohom_usr_user_extend_s_d |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">target_page_type</span> | varchar | 所在页面 | 直接取数 | 各埋点表中 |  |  |
| <span style="background-color:#00875a;color:#fff;padding:1px 5px;border-radius:3px">library_type</span> | varchar | 所在库 | 直接取数 | 各埋点表中 |  |  |
| `ds` | varchar | 日期，格式YYYYMMDD | 直接取数 |  |  |  |

> [!warning] 批注｜图与表结构用了两个表名
> 流程图的目标写作 `kdw_dw.dws_coohom_cntnt_brandgood_wide_table_i_d`，表结构和查询示例使用 `kdw_dw.dwb_coohom_cntnt_1d_brandgood_wide_table_i_d`。这里保留两者，不能据此认定它们指向同一张物理表。

### 2.3 度量粒度

**主键**：下表按原文保留勾选和空白。

| 度量名称 | brandgood_id | displaycat_id | operation_user_id | design_id | target_page_type | library_type |
| --- | --- | --- | --- | --- | --- | --- |
| 模型曝光次数 | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ |
| 模型点击次数 | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ |
| 模型收藏次数 | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ |
| 场景中的模型收藏次数 | ☑️ |  | ☑️ | ☑️ |  | ☑️ |
| 场景中的模型取消收藏次数 | ☑️ |  | ☑️ | ☑️ |  |  |
| 模型拖拽到场景中次数 | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ |
| 模型编辑次数 | ☑️ |  | ☑️ | ☑️ |  |  |
| 模型展示详情次数 | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ |
| 模型悬停次数 | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ | ☑️ |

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

#### 01 模型曝光次数

![模型曝光次数：原表备注截图](附件/Coohom模型宽表建设/image2025-9-5_17-16-4.png)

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

![模型点击次数：原表备注截图](附件/Coohom模型宽表建设/image2025-9-5_16-22-47.png)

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

![模型收藏次数：原表备注截图](附件/Coohom模型宽表建设/image2025-9-5_16-23-32.png)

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

![场景中的模型收藏次数：原表备注截图](附件/Coohom模型宽表建设/image2025-9-5_16-23-57.png)

```sql
SELECT
    CAST(brandgoodid AS BIGINT) AS `brandgoodid`
    , userid
    , designid
    , NULL AS libraryType
    , COUNT(*)
FROM kdw_log.dwd_log_yuntuscenecollect
WHERE ds = '${bdp.system.bizdate}'
AND brandgoodid IS NOT NULL
AND appid = 31
--20250826 by wodong do 收藏 undo 取消收藏
AND collect = 'do'
AND source = 'selectMenu'
GROUP BY
brandgoodid
, userid
, designid
, source
```

> [!warning] 批注｜场景收藏会不会被计入公库
> 这段 SQL 限定 `source = 'selectMenu'`，同时把 `libraryType` 写成 `NULL`。后面的收藏人数示例还筛选 `library_type = 'public'`；若中间没有补值，这部分记录会被排除。

#### 05 场景中的模型取消收藏次数

![场景中的模型取消收藏次数：原表备注截图](附件/Coohom模型宽表建设/image2025-9-5_16-24-23.png)

```sql
SELECT
    CAST(brandgoodid AS BIGINT) AS `brandgoodid`
    , userid
    , designid
    , NULL AS libraryType
    , COUNT(*)
FROM kdw_log.dwd_log_yuntuscenecollect
WHERE ds = '${bdp.system.bizdate}'
AND brandgoodid IS NOT NULL
AND appid = 31
--20250826 by wodong do 收藏 undo 取消收藏
AND collect = 'undo'
AND source = 'selectMenu'
GROUP BY
brandgoodid
, userid
, designid
, source
```

> [!warning] 批注｜核对截图与动作
> 两张场景截图的英文提示分别是 Remove from Favorites 和 Add to Favorites，提示的是点击后能执行的操作。原图仍放在各自对应的行下，区分实际收藏与取消时以埋点 `collect` 的 `do`、`undo` 为准。

#### 06 模型拖拽到场景中次数

![模型拖拽到场景中次数：原表备注截图](附件/Coohom模型宽表建设/image2025-9-5_16-25-12.png)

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

![模型编辑次数：原表备注截图](附件/Coohom模型宽表建设/image2025-9-5_16-26-0.png)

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

![模型展示详情次数：原表备注截图](附件/Coohom模型宽表建设/image2025-9-5_16-26-49.png)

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

## 3 场景示例

### 近30天公库模型总点击次数

```sql
SELECT
    SUM(metric_value)
FROM kdw_dw.dwb_coohom_cntnt_1d_brandgood_wide_table_i_d
WHERE ds >= DATE_SUB(DATE_FORMAT(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'yyyy-MM-dd'), 30)
AND metric_name IN ('模型点击次数')
--公库
AND library_type = 'public'
```

> [!note] 批注｜检查日期边界
> 示例只有下界，没有截止日。即便只存在截至业务日的数据，从业务日前第 30 天算起且包含当天，也可能覆盖 31 个自然日。还需核对 `ds` 的实际格式与右侧日期表达式能否直接比较。

### 按来源页汇总近30天公库模型点击次数

```sql
SELECT
    metric_name
    , target_page_type
    , SUM(metric_value)
FROM kdw_dw.dwb_coohom_cntnt_1d_brandgood_wide_table_i_d
WHERE ds >= DATE_SUB(DATE_FORMAT(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'yyyy-MM-dd'), 30)
AND metric_name IN ('模型点击次数')
--公库
AND library_type = 'public'
GROUP BY
metric_name
, target_page_type
```

### 取近30天编辑次数Top10的公库模型

```sql
SELECT
    brandgood_id
    , metric_value
FROM (
    SELECT
        brandgood_id
        , SUM(metric_value) AS metric_value
    FROM kdw_dw.dwb_coohom_cntnt_1d_brandgood_wide_table_i_d
    WHERE ds >= DATE_SUB(DATE_FORMAT(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'yyyy-MM-dd'), 30)
    AND metric_name IN ('模型编辑次数')
    GROUP BY brandgood_id
)
ORDER BY metric_value DESC
LIMIT 10
```

> [!warning] 批注｜示例没有筛公库
> 标题写“公库”，SQL 只有日期和编辑度量两个条件。编辑埋点又无法直接区分公库，因此结果不能直接标成公库排名。

### 取近30天公库模型收藏用户数top10的模型

```sql
SELECT
    brandgood_id
    , metric_value
FROM (
    SELECT
        brandgood_id
        , COUNT(DISTINCT operation_user_id) AS metric_value
    FROM kdw_dw.dwb_coohom_cntnt_1d_brandgood_wide_table_i_d
    WHERE ds >= DATE_SUB(DATE_FORMAT(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'yyyy-MM-dd'), 30)
    AND metric_name IN ('模型收藏次数', '场景中的模型收藏次数')
    --公库
    AND library_type = 'public'
    GROUP BY brandgood_id
)
ORDER BY metric_value DESC
LIMIT 10
```

### 根据当周新用户拖拽次数top10的公库模型

```sql
SELECT
    brandgood_id
    , metric_value
FROM (
    SELECT
        brandgood_id
        , SUM(metric_value) AS metric_value
    FROM kdw_dw.dwb_coohom_cntnt_1d_brandgood_wide_table_i_d
    WHERE ds >= TRUNC(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'week')
    AND metric_name IN ('模型拖拽到场景中次数')
    AND is_current_week_new_user = TRUE
    AND library_type = 'public'
    GROUP BY brandgood_id
)
ORDER BY metric_value DESC
LIMIT 10
```

### 按照国家统计展示类目中近30天的公库模型点击次数

```sql
SELECT
    metric_name
    , coohom_effect_country_en
    , coohom_effect_country_sc
    , SUM(metric_value)
FROM kdw_dw.dwb_coohom_cntnt_1d_brandgood_wide_table_i_d
WHERE ds >= DATE_SUB(DATE_FORMAT(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'yyyy-MM-dd'), 30)
AND metric_name IN ('模型点击次数')
--公库
AND library_type = 'public'
AND target_page_type = 'productList'
GROUP BY
metric_name
, coohom_effect_country_en
, coohom_effect_country_sc
```

### 按照标签去统计近30天模型点击次数

```sql
SELECT
    SUM(metric_value)
FROM kdw_dw.dwb_coohom_cntnt_1d_brandgood_wide_table_i_d
WHERE ds >= DATE_SUB(DATE_FORMAT(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'yyyy-MM-dd'), 30)
AND tag_names LIKE '轻奢'
AND metric_name IN ('模型点击次数')
```

> [!note] 批注｜标签匹配的范围
> 示例的 `LIKE` 模式不带通配符。若一条记录存的是多个标签拼接起来的字符串，其中包含“轻奢”也不一定匹配。

### 统计某个模型近一周模型查看详情的UV

```sql
SELECT
    COUNT(DISTINCT operation_user_id)
FROM kdw_dw.dwb_coohom_cntnt_1d_brandgood_wide_table_i_d
WHERE ds >= DATE_SUB(DATE_FORMAT(TO_DATE('${bdp.system.bizdate}', 'yyyyMMdd'), 'yyyy-MM-dd'), 7)
AND brandgood_id = 12345678
AND metric_name IN ('模型展示详情次数')
```

返回[[Coohom宽表建设|宽表建设总览]] · [[Coohom宽表来源表及相关指标|来源表及相关指标]]
