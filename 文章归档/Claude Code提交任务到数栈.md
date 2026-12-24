---
title: "Claude Code提交任务到数栈"
platform: confluence
page_id: "81427305516"
page_version: 6
tags:
  - 数仓
  - ClaudeCode
  - 数栈
---

# Claude Code 提交任务到数栈

本文说明如何通过项目内的 `dw-dtstack-utils` Skill，让 Claude Code 在遵循数仓研发规范和人工确认机制的前提下，完成 DT Stack 任务的创建、更新、发布及 SQL 执行。该方案的目标不是简单调用数栈 API，而是将本地 SQL、任务目录、调度配置、依赖关系和平台任务组织成一套可追踪、可复用的 Agent 工作流。

> [!info] 原文｜能力边界
> **能力边界**：`dw-dtstack-utils` 负责操作已有 SQL 和 DT Stack 任务，不负责生成 SQL。需要生成或修改数仓 SQL 时，应先使用 `dw-sql-generator`，完成代码和审查后再进入本流程。

> [!note] 批注｜先判断要操作哪一层
> 业务库还没有同步到 ODS 时，先看 [[agent完成neverland同步任务创建|源表同步]]。要编写加工逻辑时看 [[数仓sql generator skill|SQL 生成]]。下文处理的是已有 SQL 怎样落到数栈任务里。

## 一、为什么要建设这套能力

传统数仓开发需要在本地代码、数栈页面和查询工具之间反复切换。即使 Claude Code 已经可以生成 SQL，如果不能识别数栈目录、维护调度依赖、提交任务并验证执行结果，仍然只能停留在代码辅助阶段。

`dw-dtstack-utils` 将 Claude Code 与 DT Stack 的关键节点连接起来，使 Agent 可以围绕一个 SQL 文件完成：

- 判断任务是新增还是修改；
- 解析并确认任务目录，必要时自动创建目录；
- 创建任务或读取已有任务信息；
- 提取 SQL 依赖并映射为数栈任务依赖；
- 保留并更新调度周期、运行参数和任务变量；
- 将本地 SQL 更新到 DT Stack；
- 在人工确认后发布任务；
- 执行 SQL 并返回结构化结果。

## 二、整体设计

| 层次 | 组成 | 职责 |
| --- | --- | --- |
| Agent 入口 | `dw-dtstack-utils/SKILL.md` | 定义任务创建、更新、发布和 SQL 执行的标准工作流及人工确认卡点。 |
| 核心客户端 | `scripts/lib/dtstack_client.py` | 封装 DT Stack API，提供任务、目录、依赖、发布和 SQL 执行能力。 |
| 项目配置 | `scripts/config/projects.json` | 维护项目名称与项目 ID 的映射，避免在流程中硬编码判断。 |
| 调度模板 | `scripts/config/task_schedule_example.json` | 约束调度周期、依赖、任务变量和 Spark 参数的配置结构。 |
| 本地研发资产 | `doc/sql/{table_name}.sql` 与 `doc/sql/{table_name}.json` | 分别保存任务代码和调度配置，作为本地可审查、可版本管理的事实来源。 |
| 平台同步目录 | `qunhe-1025/{project}-{project_id}/{table_name}-{task_id}/` | 用于识别已有 DT Stack 任务及其任务 ID。 |

### 核心原则

1. **代码与调度配置分离**：SQL 保存为 `{table_name}.sql`，调度配置保存为 `{table_name}.json`。
2. **配置保真**：修改已有任务时，优先读取平台当前配置，仅覆盖本地 JSON 中明确维护的字段，避免误改调度周期、变量和资源参数。
3. **语义识别依赖**：由 Agent 理解 SQL 语义并提取上游表，不使用正则表达式机械解析；临时表和 DQC 表不纳入调度依赖。
4. **关键动作人工确认**：任务目录、依赖列表、发布任务名称和发布备注均设置确认卡点。
5. **发布默认不跳过检查**：`ignore_check=False`，避免绕过平台校验。

> [!info] 附件补充｜新增数栈任务的 API 调用流程
> 原页面的独立附件，正文未内嵌。图里从生成代码到提交任务依次调用 `addOrUpdateTask`、`addOrUpdateTaskEncryption` 和 `publishTask`。下文的发布步骤需要单独确认。

![新增数栈任务的 API 调用流程](附件/ClaudeCode提交任务到数栈/新增数栈任务的api调用流程.png)

[打开可编辑图稿：新增数栈任务的api调用流程](附件/ClaudeCode提交任务到数栈/新增数栈任务的api调用流程.drawio)

## 三、环境与文件约定

### 1. 环境变量

| 变量 | 说明 |
| --- | --- |
| `DT_STACK_URL` | DT Stack API 地址。 |
| `DT_STACK_COOKIES` | 认证 Cookie 的 JSON 字符串，包含租户和个人 `dt_token`。不得提交到 Git。 |
| `DT_STACK_PROJECT_ID` | 默认项目 ID。 |
| `DT_STACK_PROJECT_NAME` | 默认项目名称。 |
| `DT_STACK_SCAN_DIR` | 用于识别已有任务的数栈同步目录。 |

### 2. SQL 文件

文件位置统一为 `doc/sql/{table_name}.sql`。新增和修改任务使用相同命名方式。新增任务还需在 SQL 中声明数栈目录：

```sql
-- catalog: Coohom/dws层/用户域

INSERT OVERWRITE TABLE dws_usr_example_s_d
SELECT
    ...;
```

> [!note] 批注｜示例只展示目录声明
> `-- catalog:` 给出新增任务应放的位置，`...` 是投影字段占位符。要执行时需要实际的加工逻辑，不能把这个片段直接提交运行。

### 3. 调度配置文件

文件位置统一为 `doc/sql/{table_name}.json`，包含以下字段：

- `scheduleConf`：调度周期及重试配置；
- `cron`：Cron 表达式；
- `dependencyTasks`：上游任务 ID 和名称；
- `taskVariables`：业务日期等系统变量；
- `taskParams`：Spark 资源及运行参数。

## 四、SQL 文件创建或更新任务的完整流程

### Step 1：判断新增还是修改

Agent 从 SQL 文件名提取表名，并在数栈同步目录中查找 `{table_name}-{task_id}`：

- 找到匹配任务：提取任务 ID，进入修改流程；
- 未找到匹配任务：进入新增流程。

> [!note] 批注｜本地没找到，不一定是新任务
> 如果刚换过同步目录或长时间未同步，平台上可能已经存在同名任务。先确认项目和目录，再核对平台任务 ID，避免因为本地目录缺失重复创建。

### Step 2：建立任务和初始调度配置

**新增任务**：

1. 解析 SQL 文件中的 `-- catalog` 注释；
2. 向用户展示并确认目录；
3. 调用 `ensure_sql_catalogue()`，复用已有目录或逐级创建缺失目录；
4. 调用 `add_task()` 创建离线 SQL 任务；
5. 获取任务详情，并生成本地初始 JSON 配置。

**修改任务**：

1. 根据任务 ID 获取平台当前目录并同步到 SQL 文件；
2. 读取任务当前的 `scheduleConf`、`cron`、`taskParams` 和 `taskVariables`；
3. 生成或更新本地 JSON 配置，避免覆盖已有调度信息。

### Step 3：语义提取并确认依赖

1. Agent 直接理解 SQL，提取真正参与加工的上游表；
2. 过滤 `tmp_` 临时表和 `dqc_` 质量检查表；
3. 根据表名前缀或显式库名判断所属项目：`ods`、`stage` 默认映射到 `kdw_ods`，`dw` 默认映射到 `kdw_dw`；
4. 通过 `get_task_id_by_name()` 将表名映射为任务 ID；
5. 向用户展示完整依赖列表，确认后仅更新 JSON 的 `dependencyTasks` 字段。

### Step 4：确认并更新任务

确认 SQL 和 JSON 后，调用：

```python
result = client.update_task(
    task_id=task_id,
    sql_dir="doc/sql"
)
print(result)
```

`update_task()` 会读取任务当前的 `nodePid`、版本、Owner和锁信息，将本地 SQL 编码后提交，并以本地 JSON 中的配置为显式覆盖项。若 JSON 未提供某项配置，则保留平台当前值。

> [!note] 批注｜只改依赖时如何保住原调度
> 假设平台原本每天凌晨两点跑，这次只加一张上游表。确认 `dependencyTasks` 的变化后，对照平台现值检查 `cron` 和资源参数。没有提供某个键和显式传入空值不同，不能假设空字符串或空数组一定会保留旧值。

## 五、发布已有任务

发布是独立的高风险动作，不与更新任务自动合并，必须遵循以下顺序：

1. 用户明确提供任务名称；
2. Agent 再次展示任务名称并获得确认；
3. 根据项目和任务名称查询任务 ID；
4. 确认发布备注，默认值为“发布任务”；
5. 使用 `ignore_check=False` 发布，并返回平台结果。

```python
task_list = client.get_task_id_by_name(
    task_name="dws_usr_example_s_d",
    project_id=client.get_project_id_by_name("kdw_dw")
)
task_id = task_list[0]["id"]

result = client.publish_task(
    task_id=task_id,
    ignore_check=False,
    publish_desc="发布任务"
)
```

> [!note] 批注｜取第一项前确认唯一匹配
> `task_list[0]` 假定返回列表非空，且第一项就是目标。零条要停止核查；多条要按项目、目录和任务 ID 消除歧义。更新保存成功也不代表用户已经同意发布。

## 六、执行 SQL 并获取结果

Skill 也支持使用数栈执行本地 SQL，并将结果以结构化数据返回：

1. 读取用户指定的 SQL 文件；
2. 从文件名提取表名；
3. 根据表名前缀确定项目，并查询对应任务 ID；
4. 调用 `execute_sql_and_get_result()` 提交 SQL、轮询状态并获取数据；
5. 返回执行状态、列名、数据行数和结果数据。

```python
result = client.execute_sql_and_get_result(
    sql=sql_content,
    task_id=task_id,
    timeout=120
)

print(result["status"])
print(result["columns"])
print(result["row_count"])
print(result["data"])
```

状态码 `5` 表示成功，状态码 `8` 表示 SQL 语法错误；执行超时或平台返回异常时，客户端会抛出明确错误。

> [!note] 批注｜区分执行状态和数据结果
> 按本文客户端约定，状态码 5 表示 SQL 执行成功。目标分区是否有数据、主键是否重复仍需另外检查。任务出错时可对照 [[飞书远程连接codex解决数栈报错问题|数栈报错排查实例]]。

## 七、核心客户端示例

```python
import sys
sys.path.append(".agents/skills/dw-dtstack-utils/scripts")

from lib.dtstack_client import DTStackClient

client = DTStackClient()

# 获取项目 ID
project_id = client.get_project_id_by_name("kdw_dw")

# 确保 SQL 声明的目录存在
node_id = client.ensure_sql_catalogue("doc/sql/dws_usr_example_s_d.sql")

# 创建离线 SQL 任务
created = client.add_task(
    name="dws_usr_example_s_d",
    task_type=0,
    node_pid=node_id,
    compute_type=1,
    project_id=project_id
)
task_id = created["data"]["id"]

# 使用本地 SQL 和 JSON 更新任务
client.update_task(task_id=task_id, sql_dir="doc/sql", project_id=project_id)
```

## 八、安全与使用边界

> [!warning] 原文｜安全与使用边界
> - `DT_STACK_COOKIES` 包含个人认证信息，只能存放在本地环境变量或被忽略的 `.env` 中，不得写入代码、文档或提交到 Git。
> - 创建目录、创建任务、更新任务和发布任务均会修改 DT Stack 状态；执行前必须确认目标项目、目录、任务名称和任务 ID。
> - 发布任务默认不得跳过平台检查。
> - 更新已有任务时必须先读取平台当前配置，不能凭空生成完整配置覆盖原任务。
> - 依赖关系由 Agent 语义提取后必须经人工确认，避免漏配或误配调度依赖。
> - 项目映射以 `projects.json` 为准；当前常用项目包括 `kdw_dw`、`kdw_ods`、`exabrain` 及财务摊销相关项目。

## 九、当前效果与后续方向

通过该 Skill，Claude Code 已经具备从本地 SQL 到数栈任务落地的关键能力，开发人员可以在 Agent 环境中完成目录识别、任务创建或更新、依赖维护、发布及 SQL 验证，减少在多个页面之间反复切换。

后续可继续完善任务锁冲突处理、跨项目依赖识别、执行结果质量校验、失败回滚提示以及任务发布后的调度状态检查，使研发链路从“可操作”进一步演进为“可验证、可追踪”。
