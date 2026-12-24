# dwd_cntnt_floorplan_distribution_detail_s_d - 代码说明文档

> 文档版本: v1.0
> 创建日期: 2026-01-29
> 最后更新: 2026-01-29
> 维护人: Claude Code <noreply@anthropic.com>

---

## 1. 基本信息

### 1.1 表基本信息

| 项目 | 内容 |
|------|------|
| **表名** | dwd_cntnt_floorplan_distribution_detail_s_d |
| **表类型** | DWD明细表 |
| **数据域** | 内容域 - 户型管理 |
| **更新频率** | T+1（每天） |
| **数据保留周期** | 默认（未指定lifecycle） |
| **负责人** | Claude Code <noreply@anthropic.com> |
| **创建时间** | 2026-01-29 13:48:30 |

### 1.2 功能说明

本表用于支持KA团队按城市、时间、户型类型等维度查询户型库的分布情况，是户型库分布分析的核心明细表。

**核心功能**:
1. 提供户型级别的明细数据，包含户型ID、小区信息、地区信息、面积等完整属性
2. 支持按城市、区域、户型类型、入库时间等多维度灵活筛选
3. 关联地区维度表，提供城市名称和区域名称的可读性输出
4. 包含建筑面积和套内面积两个度量指标，支持面积分析

### 1.3 使用场景

- **场景1**: 区域市场分析 - 了解特定城市的户型库存量和分布
- **场景2**: 标准户型统计 - 评估标准户型在不同区域的覆盖情况
- **场景3**: 入库趋势分析 - 按时间维度分析户型库的增长趋势
- **场景4**: 小区级别明细 - 下钻到小区维度查看户型分布

---

## 2. 需求背景

### 2.1 业务需求

**问题背景**:
KA团队需要查询户型库的现有分布情况，以支持业务决策和区域分析。现有系统缺乏灵活的户型分布查询能力，无法满足按城市、时间、户型类型等多维度筛选的需求。

**业务目标**:
- **短期目标**: 提供灵活的户型分布查询能力，支持按城市、时间、户型类型等维度进行筛选
- **长期目标**: 为户型库的运营优化和市场拓展提供数据支撑

**预期收益**:
- 提升区域市场洞察能力
- 优化户型库运营策略
- 支持KA客户的数据需求

### 2.2 需求文档

| 文档类型 | 文档路径/链接 |
|---------|--------------|
| 需求分析 | doc/research_doc/20260129-户型库分布查询-需求分析.md |
| 指标定义 | 本需求为明细查询表，不涉及指标定义 |

### 2.3 关键查询维度

| 维度 | 字段 | 筛选条件示例 | 说明 |
|------|------|------------|------|
| 城市 | city_id, city_name | city_id = 240（郑州） | 支持按城市筛选 |
| 区域 | region_id, region_name | - | 输出维度，显示小区所属区域 |
| 户型类型 | public_type | public_type = 2（标准户型） | 区分标准户型和非标准户型 |
| 入库时间 | created_time | created_time >= '2023-01-01' | 支持按时间范围筛选 |
| 小区 | community_id, community_name | - | 输出维度，显示小区信息 |

---

## 3. 表结构设计

### 3.1 表结构

| 字段名 | 字段类型 | 是否主键 | 字段说明 |
|-------|---------|---------|---------|
| floorplan_id | bigint | 是 | 户型ID |
| community_id | bigint | 否 | 小区ID |
| community_name | string | 否 | 小区名称 |
| city_id | bigint | 否 | 城市ID（240=郑州） |
| city_name | string | 否 | 城市名称（如"郑州市"） |
| region_id | bigint | 否 | 区域ID（四级地区ID：区、乡、镇、村） |
| region_name | string | 否 | 区域名称 |
| public_type | bigint | 否 | 户型类型（1=非标准户型，2=标准户型） |
| build_area | double | 否 | 建筑面积（平方米） |
| use_area | double | 否 | 套内面积（平方米） |
| floorplan_name | string | 否 | 户型名称 |
| source_type | bigint | 否 | 来源类型 |
| design_type | bigint | 否 | 建筑类型 |
| created_time | timestamp | 否 | 户型创建时间（入库时间） |
| last_modified_time | timestamp | 否 | 户型最后修改时间 |
| etl_time | timestamp | 否 | ETL处理时间 |
| ds | string | 分区 | 分区日期（yyyyMMdd格式） |

### 3.2 主键说明

- **主键**: floorplan_id
- **说明**: 户型ID，每个户型在每个分区只有一条记录

### 3.3 分区字段

| 分区字段 | 分区类型 | 说明 |
|---------|---------|------|
| ds | 按天分区 | 格式为yyyyMMdd，表示数据快照日期 |

### 3.4 存储格式

- **存储格式**: Parquet
- **压缩方式**: Snappy
- **表注释**: 户型库分布查询明细表

---

## 4. 数据血缘

### 4.1 上游依赖

#### 直接依赖表

| 序号 | 表名 | 表类型 | 用途说明 |
|------|------|--------|---------|
| 1 | hive_prod.kdw_ods.ods_floorplanhome_fph_floorplan_s_d | ODS层 | 户型主表，提供户型基本信息（ID、名称、所属小区、创建时间等） |
| 2 | hive_prod.kdw_ods.ods_floorplanhome_fph_floorplan_seo_s_d | ODS层 | 户型SEO属性表，提供户型类型（public_type） |
| 3 | hive_prod.kdw_ods.ods_floorplanhome_fph_floorplan_building_s_d | ODS层 | 户型建筑面积表，提供建筑面积和套内面积 |
| 4 | hive_prod.kdw_ods.ods_floorplanhome_fph_community_s_d | ODS层 | 小区信息表，提供小区名称、城市ID、区域ID |
| 5 | hive_prod.kdw_ods.ods_fenshua123_sysdictarea_s_d | ODS层 | 地区维度表，提供城市名称和区域名称 |

#### 数据来源说明

- 所有表来自户型库（FloorplanHome）业务系统和地区字典系统（Fenshua123）
- 通过StarRocks的hive_prod catalog访问
- 采用按天分区存储（ds字段）
- 更新频率：T+1（天级更新）

### 4.2 下游应用

本表作为DWD明细层，可供以下场景使用：
- BI报表查询（通过Metabase等工具）
- 数据分析（支持按多维度灵活筛选和聚合）
- 数据导出（支持KA团队的数据需求）

---

## 5. 数据处理逻辑

### 5.1 数据处理流程

本表采用CTE（WITH子句）组织数据处理流程，共6个步骤：

#### Step 1: 获取户型主表数据
- **数据源**: ods_floorplanhome_fph_floorplan_s_d
- **处理逻辑**:
  - 过滤已删除的户型（deleted = 0）
  - 提取户型ID、小区ID、户型名称、来源类型、建筑类型、创建时间、修改时间

#### Step 2: 获取户型SEO属性（户型类型）
- **数据源**: ods_floorplanhome_fph_floorplan_seo_s_d
- **处理逻辑**:
  - 提取户型ID（plan_id）和户型类型（public_type）
  - public_type: 1=非标准户型，2=标准户型

#### Step 3: 获取户型建筑面积信息
- **数据源**: ods_floorplanhome_fph_floorplan_building_s_d
- **处理逻辑**:
  - 提取户型ID（plan_id）、建筑面积（build_area）、套内面积（use_area）

#### Step 4: 获取小区信息（城市、区域、名称）
- **数据源**: ods_floorplanhome_fph_community_s_d
- **处理逻辑**:
  - 过滤已删除的小区（deleted = 0）
  - 提取小区ID、小区名称、城市ID、区域ID

#### Step 5: 获取地区维度信息（城市名称和区域名称）
- **数据源**: ods_fenshua123_sysdictarea_s_d
- **处理逻辑**:
  - 提取地区ID（area_id）、地区名称（name）、简称、全称、级别
  - 供后续关联获取城市名称和区域名称

#### Step 6: 关联五表数据，生成最终明细
- **关联逻辑**:
  1. 户型主表 INNER JOIN 户型SEO表（按floorplan_id关联，获取户型类型）
  2. 户型主表 LEFT JOIN 户型建筑面积表（按floorplan_id关联，获取面积信息，允许面积为空）
  3. 户型主表 INNER JOIN 小区表（按community_id关联，获取小区和地区信息）
  4. 小区表 LEFT JOIN 地区维度表（按city_id关联，获取城市名称，允许名称为空）
  5. 小区表 LEFT JOIN 地区维度表（按region_id关联，获取区域名称，允许名称为空）

### 5.2 关键业务规则

**关联策略说明**:
1. 户型SEO属性使用INNER JOIN（所有户型必须有户型类型）
2. 建筑面积使用LEFT JOIN（允许部分户型无面积信息）
3. 地区维度使用LEFT JOIN（允许部分地区ID无对应名称）

**数据过滤规则**:
1. 过滤已删除的户型（deleted = 0）
2. 过滤已删除的小区（deleted = 0）

**分区处理**:
- 使用参数化分区 `ds = '${bizdate}'`
- 支持数据重跑和幂等性

### 5.3 数据流程图

```
ODS层数据源
  │
  ├─→ ods_floorplanhome_fph_floorplan_s_d (户型主表)
  │     ↓
  │     Step 1: 获取户型基本信息
  │
  ├─→ ods_floorplanhome_fph_floorplan_seo_s_d (户型SEO表)
  │     ↓
  │     Step 2: 获取户型类型
  │
  ├─→ ods_floorplanhome_fph_floorplan_building_s_d (户型面积表)
  │     ↓
  │     Step 3: 获取建筑面积和套内面积
  │
  ├─→ ods_floorplanhome_fph_community_s_d (小区表)
  │     ↓
  │     Step 4: 获取小区和地区信息
  │
  └─→ ods_fenshua123_sysdictarea_s_d (地区维度表)
        ↓
        Step 5: 获取地区名称

  所有数据关联汇总
    ↓
  Step 6: 五表关联生成最终明细
    ↓
  dwd_cntnt_floorplan_distribution_detail_s_d (目标表)
```

---

## 6. DQC数据质量检查

### 6.1 DQC表结构

**DQC表名**: `kdw_dw.dqc_0_dwd_cntnt_floorplan_distribution_detail_s_d`

| 字段名 | 字段类型 | 说明 |
|-------|---------|------|
| rule_name | string | 规则名称 |
| result | string | 检查结果 |
| is_blocked | boolean | 是否阻断(true=强规则,false=弱规则) |
| ds | string | 分区日期 |

### 6.2 DQC规则清单

#### 强规则（is_blocked=true，失败时阻断任务）

| 规则编号 | 规则名称 | 规则说明 | 预期结果 |
|---------|---------|---------|---------|
| 规则1 | 表不为空 | 如果表为空，说明数据加工失败，必须阻断 | 记录数 > 0 |
| 规则2 | 主键唯一性检查 | 确保每个户型ID在结果表中只有一条记录 | 重复记录数 = 0 |
| 规则3 | 关键字段非空检查 | 核心维度字段（户型ID、小区ID、城市ID、户型类型）不能为空 | 空值记录数 = 0 |
| 规则4 | 户型类型枚举值检查 | public_type字段值必须为1（非标准户型）或2（标准户型） | 非法枚举值记录数 = 0 |
| 规则5 | 五表关联数据完整性检查 | 确保与上游ODS表关联后数据丢失比例 <= 1% | 数据丢失率 <= 1% |

#### 弱规则（is_blocked=false，失败时仅告警）

| 规则编号 | 规则名称 | 规则说明 | 预期结果 |
|---------|---------|---------|---------|
| 规则6 | 面积字段合理性检查 | 建筑面积和套内面积应该在合理范围内（建议20-500平方米） | 异常比例 < 5% |
| 规则7 | 创建时间合理性检查 | 创建时间应该在合理范围内（不早于2015年，不晚于当前时间） | 异常记录数 = 0 |
| 规则8 | 地区名称覆盖率检查 | 检查城市名称和区域名称的覆盖情况 | 覆盖率 > 95% |
| 规则9 | 表行数波动检查 | 检查当天数据量与前一天相比的波动是否在合理范围内 | 波动比例 <= ±30% |

### 6.3 异常处理机制

**强规则异常处理**:
- 使用 `throw_exception_udf` 函数抛出异常
- 当强规则（is_blocked=true）检查失败时，自动阻断任务执行
- 异常信息格式: `DQC检查失败: {规则名称}, 结果: {检查结果}`

**弱规则告警机制**:
- 弱规则失败时不阻断任务，仅记录到DQC表中
- 支持后续监控和告警

---

## 7. 查询示例

### 7.1 基础查询

```sql
-- 查询最新分区的所有户型分布数据
SELECT *
FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
WHERE ds = '20260129'
LIMIT 100;
```

### 7.2 按城市筛选

```sql
-- 查询郑州市的户型分布情况
SELECT
    city_name,
    region_name,
    community_name,
    floorplan_name,
    public_type,
    build_area,
    use_area,
    created_time
FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
WHERE ds = '20260129'
    AND city_id = 240  -- 郑州
ORDER BY created_time DESC
LIMIT 100;
```

### 7.3 按户型类型筛选

```sql
-- 查询标准户型的分布情况
SELECT
    city_name,
    COUNT(*) AS floorplan_count,
    AVG(build_area) AS avg_build_area,
    AVG(use_area) AS avg_use_area
FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
WHERE ds = '20260129'
    AND public_type = 2  -- 标准户型
GROUP BY city_name
ORDER BY floorplan_count DESC
LIMIT 20;
```

### 7.4 按入库时间筛选

```sql
-- 查询2023年之后入库的户型
SELECT
    city_name,
    region_name,
    community_name,
    floorplan_name,
    build_area,
    created_time
FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
WHERE ds = '20260129'
    AND created_time >= '2023-01-01 00:00:00'
ORDER BY created_time DESC
LIMIT 100;
```

### 7.5 综合查询

```sql
-- 查询郑州市2023年之后入库的标准户型
SELECT
    city_name,
    region_name,
    community_name,
    floorplan_name,
    build_area,
    use_area,
    created_time
FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
WHERE ds = '20260129'
    AND city_id = 240  -- 郑州
    AND public_type = 2  -- 标准户型
    AND created_time >= '2023-01-01 00:00:00'  -- 2023年之后入库
    AND build_area IS NOT NULL  -- 有面积信息
ORDER BY created_time DESC, build_area DESC
LIMIT 100;
```

---

## 8. 数据字典

### 8.1 枚举值说明

#### public_type（户型类型）
| 枚举值 | 含义 | 说明 |
|-------|------|------|
| 1 | 非标准户型 | 非标准户型，不在SEO平台公开展示 |
| 2 | 标准户型 | 标准户型，可在SEO平台公开展示 |

#### city_id（城市ID）
| 示例值 | 城市名称 | 说明 |
|-------|---------|------|
| 240 | 郑州市 | 河南省郑州市 |
| ... | ... | 其他城市（按实际业务系统定义） |

### 8.2 特殊字段说明

#### build_area（建筑面积）
- **单位**: 平方米
- **合理范围**: 建议20-500平方米
- **允许为空**: 是（部分户型可能没有面积信息）

#### use_area（套内面积）
- **单位**: 平方米
- **合理范围**: 建议15-450平方米
- **允许为空**: 是（部分户型可能没有面积信息）

#### created_time（户型创建时间）
- **含义**: 户型首次入库时间
- **合理范围**: 不早于2015年，不晚于当前时间

---

## 9. 使用注意事项

### 9.1 查询性能优化

1. **分区过滤**: 查询时务必带上 `ds` 分区条件，避免全表扫描
2. **索引利用**: 按 `floorplan_id`（主键）查询性能最佳
3. **JOIN优化**: 如需关联其他表，优先使用 `floorplan_id`、`community_id`、`city_id` 作为JOIN键

### 9.2 数据时效性

- **更新频率**: T+1（每天更新）
- **数据延迟**: 最多延迟1天
- **数据一致性**: 与上游ODS表保持一致（T+1）

### 9.3 字段使用建议

1. **城市筛选**: 优先使用 `city_id`（整型，性能更好），`city_name` 仅用于展示
2. **户型类型筛选**: 使用 `public_type`（枚举值：1或2）
3. **面积筛选**: 使用前需判断 `IS NOT NULL`（部分户型无面积信息）
4. **时间筛选**: 使用 `created_time`（timestamp类型），支持范围查询

### 9.4 数据质量监控

- **DQC表**: 定期检查 `dqc_0_dwd_cntnt_floorplan_distribution_detail_s_d` 表
- **强规则**: 失败时任务会自动阻断，需及时处理
- **弱规则**: 失败时仅告警，建议定期review和优化

---

## 10. 版本变更历史

| 版本号 | 修改日期 | 修改人 | 修改内容 | 修改原因 |
|-------|---------|-------|---------|---------|
| v1.0 | 2026-01-29 | Claude Code | 初始版本创建 | 支持KA团队户型库分布查询需求 |

---

## 11. 附录

### 11.1 相关文档

- 需求分析文档: `doc/research_doc/20260129-户型库分布查询-需求分析.md`
- SQL代码文件: `kdw_dw/酷家乐/dwd层/内容域/户型管理/dwd_cntnt_floorplan_distribution_detail_s_d`
- DQC表: `kdw_dw.dqc_0_dwd_cntnt_floorplan_distribution_detail_s_d`

### 11.2 联系方式

- **表负责人**: Claude Code <noreply@anthropic.com>
- **需求提出方**: KA团队
- **技术支持**: 数仓开发团队

---

**文档生成时间**: 2026-01-29
**文档生成工具**: Claude Code - dw-doc-generator skill
