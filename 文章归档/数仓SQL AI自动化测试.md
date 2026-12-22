---
title: "数仓SQL AI自动化测试"
platform: confluence
page_id: "81411318994"
page_version: 1
tags:
  - 数仓
  - SQL
  - 自动化测试
---

# SQL AI 自动化测试流程指南

## 目录

- [[#1. 概述]]
- [[#2. 测试流程图]]
- [[#3. 详细步骤说明]]
- [[#4. 完整案例：需求2测试]]
- [[#5. 使用指南]]
- [[#6. 最佳实践]]
- [[#7. 常见问题]]

---

## 1. 概述

### 1.1 什么是 SQL AI 自动化测试？

SQL AI 自动化测试是一个基于 AI 的 SQL 验证框架，能够在**不依赖人工事先写出预期结果**的前提下，通过 AI + 自动执行，判断生成的 SQL 是否满足需求。

### 1.2 核心思想

```
需求 + 被测 SQL → AI 分析 → 自动化验证 → 测试报告
```

**关键特点**：
- **无需人工预期**：不需要预先写好每一行的预期值
- **多维度验证**：约束校验 + 语义判定 + 单元测试
- **自动化执行**：一键执行全流程测试
- **真实数据验证**：基于生产环境数据验证

### 1.3 适用场景

| 场景 | 适用性 | 说明 |
|------|--------|------|
| 数仓开发 | 高 | Hive/Spark SQL 开发和测试 |
| 数据分析 | 高 | 复杂查询逻辑验证 |
| BI 报表 | 中 | 报表 SQL 验证 |
| 数据迁移 | 中 | 迁移逻辑正确性验证 |

---

## 2. 测试流程图

### 2.1 整体流程

```
输入: 需求 + SQL文件
    ↓
步骤0: 预处理SQL
    ↓
步骤1: 执行SQL
    ↓
执行成功? → 否 → 失败, 查看错误日志
    ↓ 是
步骤2: 约束校验
    ↓
约束通过? → 否 → 失败, 查看约束报告
    ↓ 是
步骤3: AI语义判定
    ↓
语义正确? → 否 → 失败, 查看语义报告
    ↓ 是
步骤4: 单元测试
    ↓
单元测试通过? → 否 → 失败, 查看单元测试报告
    ↓ 是
全部通过, 生成测试报告
```

### 2.2 三层验证体系

```
+---------------------------------------------------+
|            SQL AI 自动化测试框架                    |
+---------------------------------------------------+
|                                                    |
|  +----------------------------------------------+  |
|  |  第1层: 数据质量验证（约束校验）                |  |
|  |  - 主键唯一性   - 非空约束   - 数值范围         |  |
|  |  - 汇总一致性   - 引用完整性                    |  |
|  +----------------------------------------------+  |
|                      ↓                            |
|  +----------------------------------------------+  |
|  |  第2层: 业务逻辑验证（AI语义判定）               |  |
|  |  - 抽样数据验证   - 上游溯源   - 口径比对        |  |
|  |  - 业务规则检查   - 边界条件验证                 |  |
|  +----------------------------------------------+  |
|                      ↓                            |
|  +----------------------------------------------+  |
|  |  第3层: 逻辑正确性验证（小数据单元测试）          |  |
|  |  - 构造测试数据   - 执行测试   - 结果对比         |  |
|  |  - 边界条件覆盖   - 异常场景测试                  |  |
|  +----------------------------------------------+  |
|                                                    |
+---------------------------------------------------+
```

---

## 3. 详细步骤说明

### 步骤0：预处理 SQL

**目的**：将生产 SQL 转换为可测试的格式

**处理内容**：
- 替换日期变量：`${bdp.system.bizdate}` → `20260225`
- 移除 lifecycle 语法：`LIFECYCLE 3650` → 删除
- 转换为测试模式：表名添加 `tmp_ai_test_` 前缀

**命令**：
```bash
python .claude/skills/sql-ai-test/scripts/sql_preprocessor.py \
  --sql-file "test/需求2/xxx.sql" \
  --save
```

**输出**：
- 预处理后的 SQL 文件：`output/processed_sql/xxx_processed.sql`
- 处理报告：JSON 格式，包含修改详情

---

### 步骤1：执行 SQL

**目的**：执行预处理后的 SQL，获取结果数据

**命令**：
```bash
python .claude/skills/sql-ai-test/scripts/test_sql.py \
  --sql-file "output/processed_sql/xxx_processed.sql" \
  --app-name "test-req2"
```

**检查项**：
- 执行状态：成功/失败
- 数据量：是否有数据写入
- 执行时间：性能是否合理

**输出**：
- 执行结果：JSON/CSV 格式
- 数据统计：行数、列数、预览数据
- 错误日志：如果执行失败

---

### 步骤2：约束校验

**目的**：从需求中提取可检验的约束条件，验证数据质量

**约束类型**：

| 约束类型 | 说明 | 校验方式 |
|---------|------|----------|
| **NOT_NULL** | 关键字段非空 | `COUNT(*) WHERE col IS NULL = 0` |
| **UNIQUE** | 主键唯一 | `COUNT(*) = COUNT(DISTINCT key)` |
| **RANGE** | 数值在合理范围 | `MIN(col) >= 0 AND MAX(col) <= limit` |
| **AGGREGATE** | 汇总一致性 | `SUM(sub_cols) = total_col` |
| **REFERENCE** | 引用完整性 | `外键值在维度表中存在` |

**示例验证 SQL**：
```sql
-- 综合验证 SQL
SELECT
    '1.主键唯一性' AS check_name
    , CASE WHEN COUNT(*) = COUNT(DISTINCT org_id) THEN 'PASS' ELSE 'FAIL' END AS result
    , COUNT(*) - COUNT(DISTINCT org_id) AS duplicate_count
FROM tmp_ai_test_dws_itm_h2p_tob_hedou_recharge_consume_by_org_s_d
WHERE ds = '20260225'

UNION ALL

SELECT
    '2.当期字段非空'
    , CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END
    , COUNT(*)
FROM tmp_ai_test_dws_itm_h2p_tob_hedou_recharge_consume_by_org_s_d
WHERE ds = '20260225'
AND (
    balance_recharge_sum_h2p_current_contract IS NULL
    OR balance_consume_sum_h2p_current_contract IS NULL
);
```

**执行命令**：
```bash
python .claude/skills/sql-ai-test/scripts/test_sql.py \
  --sql "验证SQL语句" \
  --app-name "constraint-check"
```

---

### 步骤3：AI 语义判定

**目的**：通过抽样数据验证 SQL 是否符合业务需求

**流程**：

```
1. 抽取样本数据（前N行或指定条件）
    ↓
2. 根据样本键值溯源到上游表
   • 聚合数据：按聚合维度查明细
   • 关联数据：按关联键查每张表
    ↓
3. AI 判定
   输入：需求 + SQL逻辑 + 样本数据 + 上游数据
   输出：是否符合需求 + 理由说明
```

**示例**：

对于商家 `org_id=2375990` 的数据：
1. 查询该商家的当期充值、消耗数据
2. 溯源到充值明细表，验证当期充值是否正确
3. 溯源到消耗明细表，验证当期消耗是否正确
4. AI 判断：数据是否符合"当期"的定义

**命令**：
```bash
# 查询样本数据
python .claude/skills/sql-ai-test/scripts/test_sql.py \
  --sql "SELECT * FROM tmp_table WHERE org_id='xxx' LIMIT 10"

# 查询上游数据
python .claude/skills/sql-ai-test/scripts/test_sql_starrocks.py \
  --sql "SELECT * FROM hive_prod.kdw_dw.upstream_table WHERE org_id='xxx'"
```

---

### 步骤4：小数据单元测试

**目的**：通过构造小规模测试数据，验证 SQL 逻辑的正确性

**流程**：

```
1. 探查上游数据结构
   使用 StarRocks 快速查询真实数据格式
    ↓
2. 构造测试数据（CTE 方式）
   • 模仿真实数据格式
   • 覆盖正常场景
   • 覆盖边界条件（0值、NULL值）
   • 数据量小（5-20行）
    ↓
3. 执行测试 SQL
   将测试数据与被测 SQL 结合执行
    ↓
4. 对比实际与预期
   逐行对比结果值
```

**示例测试数据**：
```sql
-- 构造测试数据
WITH test_data AS (
    SELECT
        1001 AS org_id
        , 5000.0 AS balance
        , TIMESTAMP '2025-03-15 14:00:00' AS created
    UNION ALL
    SELECT
        1002 AS org_id
        , 3000.0 AS balance
        , TIMESTAMP '2025-07-10 15:30:00' AS created
)
-- 执行被测逻辑
SELECT
    org_id
    , SUM(balance) AS total
FROM test_data
GROUP BY org_id;
```

**执行命令**：
```bash
python .claude/skills/sql-ai-test/scripts/test_sql.py \
  --sql-file "test/需求2/unit_test.sql" \
  --app-name "unit-test"
```

---

## 4. 完整案例：需求2测试

### 4.1 需求背景

**业务需求**：电商核豆客户粒度统计表新增**当期（当前合同期内）**核豆累计充值、消耗量

**新增字段**：
- `balance_recharge_sum_h2p_current_contract` - 当期核豆充值总量
- `balance_consume_sum_h2p_current_contract` - 当期核豆消耗总量
- `balance_consume_sum_h2p_picture_current_contract` - 图片当期核豆消耗
- `balance_consume_sum_h2p_video_current_contract` - 视频当期核豆消耗

**关键逻辑**：
- 历史累计：不区分订单，统计从首次合作以来的所有数据
- 当期数据：基于最新主合同的签约时间范围统计

---

### 4.2 测试执行过程

#### 步骤0：预处理

```bash
$ python .claude/skills/sql-ai-test/scripts/sql_preprocessor.py \
  --sql-file "test/需求2/dws_itm_h2p_tob_hedou_recharge_consume_by_org_s_d.sql" \
  --save

[成功] 预处理成功
• 替换了 17 个日期变量 ${bdp.system.bizdate} → 20260225
• 移除了 lifecycle 语法
• 转换为测试模式
• 保存到: output/processed_sql/xxx_processed.sql
```

#### 步骤1：执行 SQL

```bash
$ python .claude/skills/sql-ai-test/scripts/test_sql.py \
  --sql-file "output/processed_sql/xxx_processed.sql" \
  --app-name "test-req2-hedou"

[成功] 执行成功
• 耗时: 0.405 秒
• 数据量: 40,535 条记录
• Application ID: application_1749642958042_5125888
```

#### 步骤2：约束校验

```bash
$ python .claude/skills/sql-ai-test/scripts/test_sql.py \
  --sql "综合验证SQL" \
  --app-name "constraint-check"

[结果] 约束校验结果
+------------------+------+---------+
| 检查项           | 结果 | 异常数  |
+------------------+------+---------+
| 1.主键唯一性     | PASS | 0       |
| 2.当期字段非空   | PASS | 0       |
| 3.当期充值消耗非负 | PASS | 0     |
| 4.图片+视频<=总消耗 | PASS | 0     |
+------------------+------+---------+
```

#### 步骤3：AI 语义判定

```bash
# 查询样本数据
$ python .claude/skills/sql-ai-test/scripts/test_sql.py \
  --sql "SELECT * FROM tmp_table ORDER BY current_recharge DESC LIMIT 5"

[结果] 语义判定结果
样本 org_id=2375990:
• 当期充值: 4.37亿
• 当期消耗: 3,780
• 图片消耗: 1,380
• 视频消耗: 2,400
• 合同时间: 2025-03-26

[判定] 符合需求
• 当期充值基于合同时间范围正确计算
• 图片+视频消耗分类统计正确
```

#### 步骤4：小数据单元测试

```bash
$ python .claude/skills/sql-ai-test/scripts/test_sql.py \
  --sql-file "test/需求2/unit_test_simple.sql" \
  --app-name "unit-test-req2"

[结果] 单元测试结果
+--------+-------------+-------------+------+
| org_id | 预期当期充值 | 实际当期充值 | 结果 |
+--------+-------------+-------------+------+
| 1001   | 5,000       | 5,000.0     | 通过 |
| 1002   | 3,000       | 3,000.0     | 通过 |
| 1003   | 2,000       | 2,000.0     | 通过 |
+--------+-------------+-------------+------+

[成功] 全部通过
```

---

### 4.3 测试结果汇总

```
+--------------------------------------------------+
|           SQL AI 自动化测试报告                   |
+--------------------------------------------------+
| 需求编号: 需求2                                  |
| 测试时间: 2026-02-26                             |
| 测试状态: [通过] 全部通过                        |
+--------------------------------------------------+
|                                                  |
| [通过] 步骤0: 预处理 SQL - 通过                  |
| [通过] 步骤1: 执行 SQL - 通过 (40,535条记录)      |
| [通过] 步骤2: 约束校验 - 通过 (4/4项)            |
| [通过] 步骤3: AI语义判定 - 通过                  |
| [通过] 步骤4: 小数据单元测试 - 通过 (3/3场景)    |
|                                                  |
+--------------------------------------------------+
| 结论: 可以发布上线！                              |
+--------------------------------------------------+
```

---

## 5. 使用指南

### 5.1 快速开始

#### 安装依赖

```bash
cd .claude/skills/sql-ai-test/scripts
pip install -r requirements.txt
```

#### 配置文件

编辑 `config.yaml`：
```yaml
ssh:
  host: your-server
  username: your-username
  password: your-password

spark_config:
  yarn_queue: root.your_queue
  executor_memory: 10g
```

#### 基本使用

```bash
# 1. 预处理 SQL
python .claude/skills/sql-ai-test/scripts/sql_preprocessor.py \
  --sql-file "your_sql.sql" \
  --save

# 2. 执行 SQL
python .claude/skills/sql-ai-test/scripts/test_sql.py \
  --sql-file "output/processed_sql/your_sql_processed.sql" \
  --app-name "your-test-name"

# 3. 验证数据质量
python .claude/skills/sql-ai-test/scripts/test_sql.py \
  --sql "SELECT COUNT(*) FROM tmp_table WHERE ds='20260225'"
```

---

### 5.2 命令参数说明

#### sql_preprocessor.py

| 参数 | 说明 | 示例 |
|------|------|------|
| `--sql-file` | SQL 文件路径 | `--sql-file test.sql` |
| `--save` | 保存预处理结果 | `--save` |

#### test_sql.py

| 参数 | 说明 | 示例 |
|------|------|------|
| `--sql` | 直接执行 SQL 语句 | `--sql "SELECT * FROM table"` |
| `--sql-file` | SQL 文件路径 | `--sql-file test.sql` |
| `--app-name` | Spark 应用名称 | `--app-name "my-test"` |
| `--config` | 配置文件路径 | `--config config.yaml` |

---

### 5.3 输出文件说明

执行测试后，会在以下目录生成文件：

```
output/
├── processed_sql/          # 预处理后的 SQL
│   └── xxx_processed.sql
├── results/                # 执行结果
│   ├── result_20260226_224735.json
│   ├── result_20260226_224735.csv
│   └── result_20260226_224735_summary.json
└── logs/                   # 错误日志
    └── sql_error_20260226_224926.log
```

---

## 6. 最佳实践

### 6.1 约束设计原则

1. **从需求出发**：约束条件应直接来源于业务需求
2. **可检验性**：约束必须能通过 SQL 语句验证
3. **完整性**：覆盖数据质量、业务逻辑、性能等维度

**示例**：
```sql
-- 好的约束：直接来源于需求
-- 需求：当期充值应该 >= 0
SELECT
    COUNT(*)
FROM result
WHERE current_recharge < 0;
-- 期望：0

-- 不好的约束：与需求无关
SELECT
    COUNT(*)
FROM result
WHERE org_id % 2 = 0;
```

---

### 6.2 单元测试设计原则

1. **数据真实性**：测试数据应模仿真实数据格式
2. **场景覆盖**：覆盖正常场景、边界条件、异常场景
3. **数据量控制**：保持在 5-20 行，便于人工验证
4. **CTE 优先**：使用 CTE 而非 INSERT，避免污染数据库

**示例**：
```sql
-- 好的测试数据：覆盖多种场景
WITH test_data AS (
    -- 正常场景
    SELECT
        1001 AS org_id
        , 5000.0 AS balance
        , '2025-03-15' AS date
    UNION ALL
    -- 边界条件：0值
    SELECT
        1002 AS org_id
        , 0.0 AS balance
        , '2025-07-10' AS date
    UNION ALL
    -- 边界条件：NULL值
    SELECT
        1003 AS org_id
        , CAST(NULL AS DOUBLE) AS balance
        , '2025-10-05' AS date
)
SELECT
    *
FROM test_data;

-- 不好的测试数据：随意造数
WITH test_data AS (
    SELECT
        1 AS org_id
        , 999999999.0 AS balance
        , '2099-01-01' AS date
)
SELECT
    *
FROM test_data;
```

---

### 6.3 语义判定技巧

1. **选择代表性样本**：选择数据量适中、有代表性的记录
2. **溯源完整链路**：从结果追溯到所有相关上游表
3. **明确判定标准**：基于需求文档制定清晰的判定标准
4. **记录判定理由**：详细记录 AI 的判定过程和理由

**示例**：
```
样本选择：
• org_id=2375990 (充值4.37亿，消耗3780) - 高充值低消耗
• org_id=1831787 (充值5600万，消耗940万) - 均衡型
• org_id=485295 (充值5500万，消耗0) - 充值后未消耗

溯源链路：
结果表 → 充值明细表 → 合同表 → 商家表

判定标准：
• 当期充值的开始时间 >= 合同开始时间
• 当期充值的结束时间 <= 合同结束时间
• 当期消耗 <= 当期充值 + 期初余额
```

---

### 6.4 性能优化建议

1. **分区过滤**：始终加上分区条件，避免全表扫描
2. **LIMIT 采样**：探索性查询使用 LIMIT 限制结果数量
3. **索引利用**：优先使用索引字段作为过滤条件
4. **并行执行**：多个独立的验证 SQL 可以并行执行

**示例**：
```sql
-- 好的 SQL：有分区过滤
SELECT
    COUNT(*)
FROM tmp_table
WHERE ds = '20260225'
AND org_id = 12345;

-- 不好的 SQL：全表扫描
SELECT
    COUNT(*)
FROM tmp_table
WHERE org_id = 12345;
```

---

## 7. 常见问题

### Q1: 预处理失败怎么办？

**问题**：SQL 预处理时报错

**解决方案**：
1. 检查 SQL 文件编码是否为 UTF-8
2. 检查 SQL 语法是否正确
3. 查看预处理日志，定位错误行

```bash
# 查看预处理日志
cat output/logs/sql_error_*.log
```

---

### Q2: SQL 执行超时怎么办？

**问题**：SQL 执行时间过长，导致超时

**解决方案**：
1. 增加超时时间配置
2. 优化 SQL，添加分区过滤
3. 使用 LIMIT 限制结果数量

```yaml
# config.yaml
ssh:
  command_timeout: 600  # 增加到 10 分钟
```

---

### Q3: 如何验证复杂 SQL？

**问题**：SQL 逻辑复杂，包含多层 CTE 和 JOIN

**解决方案**：
1. **拆分验证**：将复杂 SQL 拆分为多个子查询分别验证
2. **逐层验证**：从最内层 CTE 开始，逐层向外验证
3. **对比验证**：与原有逻辑或期望结果对比

```sql
-- 拆分验证示例
-- 步骤1：验证最内层 CTE
WITH cte1 AS (
    SELECT
        org_id
        , SUM(balance) AS total
    FROM dwd_itm_hedou_account_flow_income_detail_s_d
    GROUP BY org_id
)
SELECT
    *
FROM cte1
LIMIT 10;

-- 步骤2：验证中间层 CTE
-- ...
```

---

### Q4: 约束校验失败如何分析？

**问题**：约束校验返回失败，如何定位问题

**解决方案**：
1. 查看具体是哪个约束失败
2. 查询失败的数据样本
3. 分析失败原因（数据问题 / SQL 问题 / 需求理解问题）

```sql
-- 查询失败的数据样本
SELECT
    org_id
    , current_recharge
    , current_consume
FROM tmp_table
-- 违反约束的条件
WHERE current_recharge < 0
LIMIT 10;

-- 分析原因
-- 可能原因1：上游数据有问题
-- 可能原因2：SQL 逻辑有问题
-- 可能原因3：约束条件不合理
```

---

### Q5: 单元测试数据如何设计？

**问题**：不知道如何设计单元测试数据

**解决方案**：
1. **探查真实数据**：先查看上游表的真实数据格式
2. **简化场景**：基于真实数据简化出测试场景
3. **覆盖边界**：包含 0、NULL、负数等边界情况

```bash
# 步骤1：探查真实数据
python .claude/skills/sql-ai-test/scripts/test_sql_starrocks.py \
  --sql "SELECT * FROM hive_prod.kdw_dw.xxx_table LIMIT 5"

# 步骤2：基于真实数据设计测试场景
# 步骤3：编写测试 SQL
```

---

## 附录

### A. 测试检查清单

使用本框架进行 SQL 测试时，请按以下清单逐项检查：

#### 数据质量检查
- [ ] 主键唯一性
- [ ] 关键字段非空
- [ ] 数值范围合理
- [ ] 枚举值正确
- [ ] 引用完整性

#### 业务逻辑检查
- [ ] 符合需求文档描述
- [ ] 业务规则正确实现
- [ ] 边界条件处理正确
- [ ] 异常情况有合理处理

#### 性能检查
- [ ] 执行时间在可接受范围
- [ ] 资源使用合理
- [ ] 没有全表扫描
- [ ] 分区过滤正确

---

### B. 测试报告模板

```markdown
# SQL 测试报告

## 基本信息
- 需求编号: xxx
- 测试时间: YYYY-MM-DD
- 测试人员: xxx
- 测试环境: 生产/测试

## 测试结果
- 总体状态: 通过 / 失败
- 执行时间: X 秒
- 数据量: X 条

## 详细结果
### 步骤0：预处理
- 状态: 通过 / 失败
- 说明: xxx

### 步骤1：执行 SQL
- 状态: 通过 / 失败
- 数据量: xxx
- 执行时间: xxx

### 步骤2：约束校验
- 状态: 通过 / 失败
- 通过率: X/X

### 步骤3：语义判定
- 状态: 通过 / 失败
- 判定理由: xxx

### 步骤4：单元测试
- 状态: 通过 / 失败
- 通过率: X/X

## 结论
- 建议: 通过 / 不通过
- 说明: xxx

## 附件
- 测试 SQL: xxx
- 执行结果: xxx
- 错误日志: xxx
```

---

### C. 联系与反馈

如有问题或建议，请通过以下方式联系：

- 邮箱: xxx@company.com
- 文档: https://docs.company.com/sql-ai-test
- 问题反馈: https://github.com/company/sql-ai-test/issues

---

**文档版本**: v1.0.0
**最后更新**: 2026-02-26
**维护者**: Claude AI

## 原始文件

[查看未调整排版的 Markdown 原文](附件/数仓SQL%20AI自动化测试/原始Markdown.txt)
