-- name dwd_cntnt_floorplan_distribution_detail_s_d
-- type Spark SQL
-- author Claude Code <noreply@anthropic.com>
-- create time 2026-01-29 13:48:30
-- desc 户型库分布查询明细表，用于支持KA团队按城市、时间、户型类型等维度查询户型库的分布情况

-- 需求文档:
--   需求分析: doc/research_doc/20260129-户型库分布查询-需求分析.md

-- 业务场景:
--   1. 区域市场分析 - 了解特定城市的户型库存量和分布
--   2. 标准户型统计 - 评估标准户型在不同区域的覆盖情况
--   3. 入库趋势分析 - 按时间维度分析户型库的增长趋势
--   4. 小区级别明细 - 下钻到小区维度查看户型分布

-- 修改历史
-- 初始版本

-- ===========================================
-- 建表语句
-- ===========================================
CREATE TABLE IF NOT EXISTS kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
(
    -- 主键
    `floorplan_id` bigint COMMENT '户型ID',

    -- 核心维度
    `community_id` bigint COMMENT '小区ID',
    `community_name` string COMMENT '小区名称',
    `city_id` bigint COMMENT '城市ID（240=郑州）',
    `city_name` string COMMENT '城市名称（如"郑州市"）',
    `region_id` bigint COMMENT '区域ID（四级地区ID：区、乡、镇、村）',
    `region_name` string COMMENT '区域名称',

    -- 户型属性
    `public_type` bigint COMMENT '户型类型（1=非标准户型，2=标准户型）',
    `build_area` double COMMENT '建筑面积（平方米）',
    `use_area` double COMMENT '套内面积（平方米）',
    `floorplan_name` string COMMENT '户型名称',
    `source_type` bigint COMMENT '来源类型',
    `design_type` bigint COMMENT '建筑类型',

    -- 时间字段
    `created_time` timestamp COMMENT '户型创建时间（入库时间）',
    `last_modified_time` timestamp COMMENT '户型最后修改时间',

    -- 元数据字段
    `etl_time` timestamp COMMENT 'ETL处理时间'
)
COMMENT '户型库分布查询明细表'
PARTITIONED BY (`ds` string COMMENT '分区日期（yyyyMMdd格式）')
STORED AS PARQUET
TBLPROPERTIES (
    'parquet.compression' = 'snappy'
);

-- ===========================================
-- 数据处理逻辑
-- ===========================================
INSERT OVERWRITE TABLE kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
PARTITION (ds = '${bizdate}')

WITH
-- Step 1: 获取户型主表数据
floorplan_base AS (
    SELECT
        id AS floorplan_id,
        community_id,
        name AS floorplan_name,
        source_type,
        design_type,
        created AS created_time,
        lastmodified AS last_modified_time
    FROM hive_prod.kdw_ods.ods_floorplanhome_fph_floorplan_s_d
    WHERE ds = '${bizdate}'
        AND deleted = 0  -- 过滤已删除的户型
),

-- Step 2: 获取户型SEO属性（户型类型）
floorplan_seo AS (
    SELECT
        plan_id AS floorplan_id,
        public_type  -- 1=非标准户型，2=标准户型
    FROM hive_prod.kdw_ods.ods_floorplanhome_fph_floorplan_seo_s_d
    WHERE ds = '${bizdate}'
),

-- Step 3: 获取户型建筑面积信息
floorplan_building AS (
    SELECT
        plan_id AS floorplan_id,
        build_area,  -- 建筑面积（平方米）
        use_area     -- 套内面积（平方米）
    FROM hive_prod.kdw_ods.ods_floorplanhome_fph_floorplan_building_s_d
    WHERE ds = '${bizdate}'
),

-- Step 4: 获取小区信息（城市、区域、名称）
community_info AS (
    SELECT
        id AS community_id,
        name AS community_name,
        city_id,     -- 城市ID（如240=郑州）
        region_id    -- 区域ID（四级地区ID）
    FROM hive_prod.kdw_ods.ods_floorplanhome_fph_community_s_d
    WHERE ds = '${bizdate}'
        AND deleted = 0  -- 过滤已删除的小区
),

-- Step 5: 获取地区维度信息（城市名称和区域名称）
area_dim AS (
    SELECT
        area_id,
        name AS area_name,         -- 地区名称（如"郑州市"）
        shortname AS area_shortname,  -- 简称（如"郑州"）
        fullname AS area_fullname,    -- 全称（如"河南 郑州"）
        level AS area_level,          -- 地区级别
        parent_area_id
    FROM hive_prod.kdw_ods.ods_fenshua123_sysdictarea_s_d
    WHERE ds = '${bizdate}'
),

-- Step 6: 关联五表数据，生成最终明细
final_result AS (
    SELECT
        -- 主键
        f.floorplan_id,

        -- 核心维度
        f.community_id,
        c.community_name,
        c.city_id,
        city_dim.area_name AS city_name,          -- 城市名称（如"郑州市"）
        c.region_id,
        region_dim.area_name AS region_name,      -- 区域名称

        -- 户型属性
        s.public_type,
        b.build_area,
        b.use_area,
        f.floorplan_name,
        f.source_type,
        f.design_type,

        -- 时间字段
        f.created_time,
        f.last_modified_time,

        -- 元数据字段
        CURRENT_TIMESTAMP() AS etl_time

    FROM floorplan_base f
    -- 关联户型SEO属性表（获取户型类型）
    INNER JOIN floorplan_seo s
        ON f.floorplan_id = s.floorplan_id
    -- 关联户型建筑面积表（获取面积信息）
    LEFT JOIN floorplan_building b
        ON f.floorplan_id = b.floorplan_id
        -- 注意: 使用LEFT JOIN，因为部分户型可能没有面积信息
    -- 关联小区信息表（获取城市、区域、名称）
    INNER JOIN community_info c
        ON f.community_id = c.community_id
    -- 关联地区维度表（获取城市名称）
    LEFT JOIN area_dim city_dim
        ON c.city_id = city_dim.area_id
        -- 注意: 使用LEFT JOIN，因为可能存在地区ID没有对应名称的情况
    -- 关联地区维度表（获取区域名称）
    LEFT JOIN area_dim region_dim
        ON c.region_id = region_dim.area_id
)

-- 最终输出
SELECT * FROM final_result;


-- ===========================================
-- DQC数据质量检查
-- ===========================================

-- 创建DQC表
CREATE TABLE IF NOT EXISTS kdw_dw.dqc_0_dwd_cntnt_floorplan_distribution_detail_s_d (
    rule_name string COMMENT '规则名称',
    result string COMMENT '检查结果',
    is_blocked boolean COMMENT '是否阻断(true=强规则,false=弱规则)'
)
COMMENT 'DQC质量检查表 - 户型库分布查询明细表'
PARTITIONED BY (ds string COMMENT '分区日期（yyyyMMdd格式）')
STORED AS PARQUET;

-- 插入所有DQC规则
INSERT OVERWRITE TABLE kdw_dw.dqc_0_dwd_cntnt_floorplan_distribution_detail_s_d
PARTITION (ds = '${bizdate}')

WITH
-- 规则1: 表不为空(强规则)
-- 说明: 如果表为空，说明数据加工失败，必须阻断
rule_table_not_empty AS (
    SELECT
        '表不为空' AS rule_name,
        CAST(COUNT(*) AS string) AS result,
        true AS is_blocked
    FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
    WHERE ds = '${bizdate}'
    HAVING COUNT(*) = 0
),

-- 规则2: 主键唯一性检查(强规则)
-- 说明: 确保每个户型ID在结果表中只有一条记录
-- 预期结果: duplicate_count = 0
rule_pk_unique AS (
    SELECT
        '主键唯一性检查' AS rule_name,
        CAST(COUNT(*) - COUNT(DISTINCT floorplan_id) AS string) AS result,
        true AS is_blocked
    FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
    WHERE ds = '${bizdate}'
    HAVING COUNT(*) - COUNT(DISTINCT floorplan_id) > 0
),

-- 规则3: 关键字段非空检查(强规则)
-- 说明: 核心维度字段（户型ID、小区ID、城市ID、户型类型）不能为空
-- 预期结果: null_count = 0
rule_key_fields_not_null AS (
    SELECT
        '关键字段非空检查' AS rule_name,
        CONCAT(
            'floorplan_id_null:', CAST(SUM(CASE WHEN floorplan_id IS NULL THEN 1 ELSE 0 END) AS string),
            ', community_id_null:', CAST(SUM(CASE WHEN community_id IS NULL THEN 1 ELSE 0 END) AS string),
            ', city_id_null:', CAST(SUM(CASE WHEN city_id IS NULL THEN 1 ELSE 0 END) AS string),
            ', public_type_null:', CAST(SUM(CASE WHEN public_type IS NULL THEN 1 ELSE 0 END) AS string)
        ) AS result,
        true AS is_blocked
    FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
    WHERE ds = '${bizdate}'
    HAVING SUM(CASE WHEN floorplan_id IS NULL THEN 1 ELSE 0 END) > 0
        OR SUM(CASE WHEN community_id IS NULL THEN 1 ELSE 0 END) > 0
        OR SUM(CASE WHEN city_id IS NULL THEN 1 ELSE 0 END) > 0
        OR SUM(CASE WHEN public_type IS NULL THEN 1 ELSE 0 END) > 0
),

-- 规则4: 户型类型枚举值合法性检查(强规则)
-- 说明: public_type字段值必须为1（非标准户型）或2（标准户型）
-- 预期结果: invalid_count = 0
rule_public_type_valid AS (
    SELECT
        '户型类型枚举值检查' AS rule_name,
        CAST(COUNT(*) AS string) AS result,
        true AS is_blocked
    FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
    WHERE ds = '${bizdate}'
        AND public_type NOT IN (1, 2)
    HAVING COUNT(*) > 0
),

-- 规则5: 五表关联数据完整性检查(强规则)
-- 说明: 确保与上游ODS表关联后数据丢失比例 <= 1%
-- 预期结果: diff_percentage <= 1
rule_data_integrity AS (
    SELECT
        '五表关联数据完整性检查' AS rule_name,
        CONCAT(
            'ods_total:', CAST(o.ods_total AS string),
            ', dwd_total:', CAST(d.dwd_total AS string),
            ', diff:', CAST(o.ods_total - d.dwd_total AS string),
            ', diff_pct:', CAST(ROUND((o.ods_total - d.dwd_total) * 100.0 / o.ods_total, 2) AS string), '%'
        ) AS result,
        true AS is_blocked
    FROM (
        SELECT COUNT(*) AS ods_total
        FROM hive_prod.kdw_ods.ods_floorplanhome_fph_floorplan_s_d
        WHERE ds = '${bizdate}'
            AND deleted = 0
    ) o
    CROSS JOIN (
        SELECT COUNT(*) AS dwd_total
        FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
        WHERE ds = '${bizdate}'
    ) d
    WHERE (o.ods_total - d.dwd_total) * 100.0 / o.ods_total > 1
),

-- 规则6: 面积字段合理性检查(弱规则)
-- 说明: 建筑面积和套内面积应该在合理范围内（建议20-500平方米）
-- 预期结果: 异常比例 < 5%
rule_area_reasonable AS (
    SELECT
        '面积字段合理性检查' AS rule_name,
        CONCAT(
            'build_area_abnormal:', CAST(SUM(CASE WHEN build_area IS NOT NULL AND (build_area < 20 OR build_area > 500) THEN 1 ELSE 0 END) AS string),
            ', total:', CAST(COUNT(*) AS string),
            ', abnormal_pct:', CAST(ROUND(SUM(CASE WHEN build_area IS NOT NULL AND (build_area < 20 OR build_area > 500) THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS string), '%'
        ) AS result,
        false AS is_blocked
    FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
    WHERE ds = '${bizdate}'
        AND build_area IS NOT NULL
    HAVING ROUND(SUM(CASE WHEN build_area IS NOT NULL AND (build_area < 20 OR build_area > 500) THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) >= 5
),

-- 规则7: 创建时间合理性检查(弱规则)
-- 说明: 创建时间应该在合理范围内（不早于2015年，不晚于当前时间）
-- 预期结果: invalid_count = 0
rule_created_time_valid AS (
    SELECT
        '创建时间合理性检查' AS rule_name,
        CONCAT(
            'invalid_count:', CAST(SUM(CASE WHEN created_time < '2015-01-01 00:00:00' OR created_time > CURRENT_TIMESTAMP() THEN 1 ELSE 0 END) AS string),
            ', min_time:', CAST(MIN(created_time) AS string),
            ', max_time:', CAST(MAX(created_time) AS string)
        ) AS result,
        false AS is_blocked
    FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
    WHERE ds = '${bizdate}'
    HAVING SUM(CASE WHEN created_time < '2015-01-01 00:00:00' OR created_time > CURRENT_TIMESTAMP() THEN 1 ELSE 0 END) > 0
),

-- 规则8: 地区名称覆盖率检查(弱规则)
-- 说明: 检查城市名称和区域名称的覆盖情况
-- 预期结果: 覆盖率 > 95%
rule_area_name_coverage AS (
    SELECT
        '地区名称覆盖率检查' AS rule_name,
        CONCAT(
            'city_name_coverage:', CAST(ROUND(SUM(CASE WHEN city_name IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS string), '%',
            ', region_name_coverage:', CAST(ROUND(SUM(CASE WHEN region_name IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS string), '%'
        ) AS result,
        false AS is_blocked
    FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
    WHERE ds = '${bizdate}'
    HAVING ROUND(SUM(CASE WHEN city_name IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) < 95
        OR ROUND(SUM(CASE WHEN region_name IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) < 95
),

-- 规则9: 表行数波动检查(弱规则)
-- 说明: 检查当天数据量与前一天相比的波动是否在合理范围内（±30%）
-- 预期结果: 波动比例在±30%以内
rule_row_count_fluctuation AS (
    SELECT
        '表行数波动检查' AS rule_name,
        CONCAT(
            'yesterday:', CAST(y.yesterday_total AS string),
            ', today:', CAST(t.today_total AS string),
            ', diff:', CAST(t.today_total - y.yesterday_total AS string),
            ', diff_pct:', CAST(ROUND((t.today_total - y.yesterday_total) * 100.0 / y.yesterday_total, 2) AS string), '%'
        ) AS result,
        false AS is_blocked
    FROM (
        SELECT COUNT(*) AS yesterday_total
        FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
        WHERE ds = DATE_FORMAT(DATE_SUB(TO_DATE('${bizdate}', 'yyyyMMdd'), 1), 'yyyyMMdd')
    ) y
    CROSS JOIN (
        SELECT COUNT(*) AS today_total
        FROM kdw_dw.dwd_cntnt_floorplan_distribution_detail_s_d
        WHERE ds = '${bizdate}'
    ) t
    WHERE ABS((t.today_total - y.yesterday_total) * 100.0 / y.yesterday_total) > 30
),

-- 合并所有规则
all_rules AS (
    SELECT * FROM rule_table_not_empty
    UNION ALL
    SELECT * FROM rule_pk_unique
    UNION ALL
    SELECT * FROM rule_key_fields_not_null
    UNION ALL
    SELECT * FROM rule_public_type_valid
    UNION ALL
    SELECT * FROM rule_data_integrity
    UNION ALL
    SELECT * FROM rule_area_reasonable
    UNION ALL
    SELECT * FROM rule_created_time_valid
    UNION ALL
    SELECT * FROM rule_area_name_coverage
    UNION ALL
    SELECT * FROM rule_row_count_fluctuation
)

SELECT * FROM all_rules;

-- ===========================================
-- 强规则异常处理
-- ===========================================
-- 说明: 当强规则（is_blocked=true）检查失败时，抛出异常阻断任务
SELECT throw_exception_udf(
    CONCAT('DQC检查失败: ', rule_name, ', 结果: ', result)
)
FROM kdw_dw.dqc_0_dwd_cntnt_floorplan_distribution_detail_s_d
WHERE ds = '${bizdate}'
  AND is_blocked = true
LIMIT 1;

