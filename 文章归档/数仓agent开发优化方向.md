---
title: "数仓agent开发优化方向"
platform: confluence
page_id: "81452811810"
page_version: 2
tags:
  - 数仓
  - Agent
---

# 数仓agent开发优化方向

## 1. 数仓优化方向

大数据基础设施正在从“人使用的湖仓、调度、查询平台”，升级成“Agent 能理解、能调用、能追溯、能治理”的数据基础设施。

对当前数仓工作的启发是：优化重点不只是“SQL 写得更快”，而是把需求、知识、元数据、SQL、血缘、测试、Review、发布审计沉淀成 Agent 可消费的工程系统。

## 2. 当前仓库已有基础

`kdw` 仓库已经具备 Agent-Ready 的雏形：

- `AGENTS.md` 沉淀了仓库规则、数仓分层、DQC、测试和提交流程。
- `.agents/skills/` 已有需求分析、SQL 生成、SQL 迭代、Code Review、血缘、数据排查、DTStack、Git 提交等技能。
- `knowledge/` 已有 ToB/ToC 摊销技术文档、排查 SOP、经营指标参考资料。
- `script/test_sql_starrocks.py`、`script/format_sql.py`、tree/link 脚本可以作为 Agent 工具调用。
- `qunhe-1025/` 保存 DTStack 原始任务文件，镜像目录通过软链接组织成本地项目树。
- `.claude/settings.json` 中存在 SessionStart hook，设计上会尝试运行目录树重建脚本。

这些基础说明：当前仓库缺的不是零散能力，而是统一索引、稳定工作流、可检索知识库和质量门禁。

## 3. 最值得优化的方向

### 3.1 建设数仓 Agent 知识库

#### 沉淀结构化的知识

把 `knowledge/`、`AGENTS.md`、`.agents/skills/`、历史 SQL、Code Review、排查报告、Dev Design 做结构化索引。

重点不是简单向量化全文，而是保留这些元数据：

- 表名。
- 字段。
- 业务域。
- 分层。
- 主键。
- DQC。
- 上游。
- 下游。
- 任务路径。
- DTStack 任务 id。
- 相关文档。
- owner。
- 权威定义。
- 敏感等级。
- 相关策略。

目标是让 Agent 能回答：

- 业务口径是什么。
- 历史为什么这么做。
- 类似问题如何排查。
- 某张表和哪些文档、SQL、排查报告相关。

#### 沉淀每个指标定义

- metric_name：指标名。
- business_definition：业务定义。
- grain：统计粒度。
- time_field：时间字段。
- amount_field：金额字段。
- primary_table：权威来源表。
- upstream_tables：核心上游。
- dimensions：可分析维度。
- filters：标准过滤条件。
- owner：业务负责人。
- review_docs：相关需求、设计、Review、排查报告。

#### 沉淀高配可复用的模板（语义化缓存）

对那些历史验证过、结构稳定、命中信心高的问题，不要每次都让 AI 从零生成。把它们变成结构化模板或语义缓存，命中后直接复用；只有不确定的问题才走完整 AI 推理链路。
比如历史上有个正确问题：

> 查询 2026 年 4 月某客户的 ToB 摊销收入

对应结构可以沉淀成：

```yaml
template_id: tob_customer_revenue_by_month
intent: query_metric
metric: tob_amortized_revenue
dimensions:
  - customer_id
  - accounting_month
filters:
  - customer_id: "{customer_id}"
  - accounting_month: "{month}"
sql_template: |
  SELECT
      customer_id
      , accounting_month
      , SUM(amortized_amount) AS amortized_revenue
  FROM dm_tob_amortization_revenue_m
  WHERE customer_id = '{customer_id}'
  AND accounting_month = '{month}'
  GROUP BY
  customer_id
  , accounting_month
```

下次用户问：

> 看下客户 A 4 月摊销收入是多少

系统识别它和这个模板高度相似，就不需要从零推理，只要填参数：

```yaml
customer_id: A
month: 2026-04
```

这就是“用结构化记忆补充即时推理”。

### 3.2 统一表级元数据目录

把 `tree_info.json`、`qunhe-1025/` 原始任务、镜像软链、SQL 文件头、StarRocks 表结构、血缘结果汇总成一个本地 catalog。

这样 Agent 回答“这张表是干什么的、上游是谁、能不能改、改了影响谁”时，不必每次重新搜索和猜测。

当前已有 `tree_info.json`，但它主要是 DTStack 目录树：

- 数据来源：Metabase 远端 catalog。
- 内容：目录路径到 node id 的映射。
- 用途：创建本地目录、创建软链接。
- 不解析 SQL，不包含字段、DQC、lifecycle、上游表、金额类型风险。

因此需要补充一个 SQL 任务语义 catalog：

- 表名。
- DTStack task id。
- 原始任务文件路径。
- 分层和业务域。
- 字段数。
- `lifecycle` 。
- DQC 是否存在。
- 是否有 `select *`。
- 金额/ACV/ARR 字段是否使用 `double` / `float`。
- 简单上游表列表。

这样 Agent 在回答或改 SQL 前，可以先判断这张表是不是权威口径、谁负责、是否允许自动生成修改。

### 3.3 把现有 skills 编排成标准 Workflow

建议固化几个高频流水线。

新需求：

```text
需求分析 -> Dev Design -> SQL 生成 -> Review -> 测试 -> Git 提交
```

SQL 修改：

```text
读取原任务 -> 定位改动点 -> 精确修改 -> Review -> StarRocks 验证 -> 提交
```

数据排查：

```text
确认问题 -> DM/DWB/ODS 链路下钻 -> SQL 逻辑判断 -> 输出标准原因
```

血缘分析：

```text
SQL 解析 -> 表级/字段级血缘 -> 影响范围 -> 风险说明
```

这正对应 PDF 里“Agentic Platform + Skills + Workflow”的思路。

当前仓库已有可编排的 skill：

- `dw-requirement-research`
- `dw-dev-design-generator`
- `dw-sql-generator`
- `sql-iteration`
- `dw-code-review`
- `sql-ai-test`
- `dw-sql-lineage`
- `dw-data-debugger`
- `tob-amortization-rootcause`
- `dw-git-commit`

### 3.4 引入 Agent 操作审计和权限分级

PDF 里强调治理安全，这是数仓生产任务尤其重要。建议明确：

- 只读探查：StarRocks `select/show/with`。
- 可生成但不可发布：SQL、DQC、Review 文档。
- 需人工确认：DTStack 发布、Git push、生产 DDL/DML。
- 全量记录：执行 SQL、修改文件、发布任务、异常结果。

这部分可以先不做平台，只在 Workflow 输出中强制记录：

- 本次读取了哪些 catalog/知识库文件。
- 执行了哪些 StarRocks 查询。
- 修改了哪些 SQL 文件。
- 是否触发质量门禁。
- 是否人工确认发布。

企业数据还需要“管得住、审得清”。因此权限不能只停留在“这个人能不能查这张表”，还要判断“这个 Agent 意图能不能执行”。

建议增加意图分类：

- explain_table：解释表。
- find_lineage：查血缘。
- generate_sql：生成 SQL。
- validate_metric：验证指标。
- debug_data_issue：排查数据问题。
- modify_sql：修改 SQL。
- publish_task：发布任务。
- run_dml：执行 DML。

不同意图对应不同权限：

| 意图 | 默认权限 | 说明 |
| --- | --- | --- |
| explain_table | 允许 | 只读解释 |
| find_lineage | 允许 | 只读分析 |
| generate_sql | 允许 | 生成草稿 |
| validate_metric | 允许 | 只读验证 |
| debug_data_issue | 允许 | 只读排查 |
| modify_sql | 需确认 | 修改文件 |
| publish_task | 需人工确认 | DTStack 发布 |
| run_dml | 禁止自动执行 | 生产 DML 高风险 |

每次 Agent 执行复杂任务时，建议记录：

- request_id。
- 用户原始问题。
- 识别出的意图。
- 读取过的知识库 chunk。
- 读取过的 catalog entry。
- 执行过的 StarRocks SQL。
- 修改过的文件。
- 触发的质量门禁。
- 是否需要人工确认。
- 最终输出和残余风险。

### 3.4 用 Coding Agent 反过来优化 DataAgent

让 Coding Agent 分析 Agent 日志、Bug、用户反馈，然后优化提示词、技能、元信息、知识加工。

这和我们很适合。比如每次排查失败后，不只是修这一次，而是沉淀：

- 哪个表选错了
- 哪个字段解释错了
- 哪个枚举没识别
- 哪个排查步骤漏了
- 哪条 DQC 应该新增
- 哪个 skill 规则要加强

## 原始文件

[查看未调整排版的 Markdown 原文](附件/数仓agent开发优化方向/原始Markdown.txt)
