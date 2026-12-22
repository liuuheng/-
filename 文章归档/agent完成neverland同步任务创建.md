---
title: "agent完成neverland同步任务创建"
platform: confluence
page_id: "81463376338"
page_version: 6
tags:
  - Neverland
  - 数据同步
  - Agent
---

# agent完成neverland同步任务创建

## 一、Skill 概述

`dw-neverland-submit` 是一个 Claude Code Agent Skill，用于在 **Neverland（数据同步平台，亦称 DataX/数据中心）** 上自动创建 **dbsync 同步任务**，将业务源库的表同步到 ODS 层 Hive 数仓。

它解决了数仓开发中的一个高频场景：业务方给出源库名和源表名，需要快速创建一条从源库到 `kdw_ods` 的数据同步链路。传统做法需要打开 Neverland 页面，手动搜索源库、源表、选择环境、配置目标、选择集群等一系列操作，而本 skill 将这些流程 **自动化**——用户只需用自然语言描述需求，Claude Code 即可解析参数并通过脚本完成创建。

### Skill 定位

| 维度 | 说明 |
| --- | --- |
| 名称 | `dw-neverland-submit` |
| 所属体系 | Claude Code Agent Skills 数仓开发体系 |
| 文件路径 | `.agents/skills/dw-neverland-submit/` |
| 核心脚本 | `scripts/neverland_submit.py` |
| 触发方式 | 自然语言输入，Claude Code 自动识别意图并调用 |
| 与其他 Skill 边界 | 创建同步任务用本 skill；排查 DataX 失败实例/看日志/重跑用 `dw-oncall` |

### Skill 文件结构

```text
.agents/skills/dw-neverland-submit/
├── SKILL.md                          # Skill 定义文件：触发条件、工作流、异常处理
├── evals/
│   └── evals.json                    # 评估用例（4个典型场景）
└── scripts/
    └── neverland_submit.py           # 核心实现：Neverland REST API 的 CLI 封装
```

## 二、适用场景与触发方式

### 典型用户输入

以下自然语言输入都会触发本 skill：

- "帮我在 Neverland 提交 koolive-prod asp_project_mark"
- "新增一个 DataX 同步任务，库 koolive，表 asp_project_bill"
- "数据中心 prod_fangzhen 环境给 kdw_ods 加一张 ODS 表"
- "源库源表选好，集群腾讯k8s-数仓，其他默认"

### 输入解析与默认值

Skill 从用户自然语言中自动提取参数，未明确指定的使用默认值：

| 参数 | 默认值 | 说明 |
| --- | --- | --- |
| 环境 | `prod_fangzhen` | 可选 prod / dev / prod_fangzhen |
| 目标数据库 | `kdw_ods` | ODS 层目标库 |
| 目标集群 | `cdh_offline_hive_prod` | Hive 生产离线集群 |
| 运行集群 | `腾讯k8s-数仓` | DataX 任务执行集群 |
| 目标表名 | 自动生成 | 格式：`stage_{源库}_{源表}_s_d` |

### 分化判断：什么时候不是本 Skill

以下场景 **不应** 使用本 skill，而是路由到其他 skill：

| 场景 | 应使用 |
| --- | --- |
| "DataX 任务 ID 323318 报错了，帮我看下" | `dw-oncall`（排查失败实例/日志） |
| "写一张 ODS 表的 DDL" | `dw-sql-generator`（代码生成） |
| "审查这个 SQL 文件" | `dw-code-review`（代码审查） |

## 三、技术实现原理

脚本 `neverland_submit.py` 本质上是一个 **Neverland REST API 的 CLI 封装**，核心机制是**带着 Cookie 访问 HTTP API**，模拟用户在浏览器中的登录态来完成认证和操作。

### 3.1 架构总览

整个 Skill 的执行遵循以下模式：

1. **Claude Code 解析自然语言** → 提取源库名、源表名、环境等参数
2. **登录态检查** → 调用 `dw-oncall neverland-check` 确认 Cookie 有效，失效则引导重新登录
3. **Plan 模式预演** → 运行脚本不加 `--submit`，校验所有前置条件
4. **用户确认** → 展示完整计划，等用户确认后再提交
5. **Submit 模式创建** → 加 `--submit --confirm-submit yes` 实际调用 API 创建任务
6. **失败降级** → API 创建失败时，转为页面操作备用流程

### 3.2 认证机制

脚本不实现独立的登录逻辑，而是直接复用浏览器的 Cookie：

1. 用户在浏览器中登录 Neverland 平台
2. 从浏览器开发者工具中复制 Cookie 和必要的 Headers
3. 将认证信息写入项目根目录的 `.env` 文件中（JSON 格式）
4. 脚本启动时通过 `load_dotenv()` 加载环境变量

#### 环境变量配置

```bash
NEVERLAND_BASE_URL=https://neverland-beta.qunhequnhe.com
NEVERLAND_COOKIES={"your_cookie_name": "your_cookie_value"}
NEVERLAND_HEADERS={"Content-Type": "application/json"}
```

登录态失效时，通过 `dw-oncall` 的 `neverland-login` 命令刷新 Cookie，登录信息只保存在本机 `.env`，不会外泄。

### 3.3 HTTP 请求封装

所有 API 调用统一通过 `NeverlandSubmitClient._request()` 方法发出，每次请求自动携带 Cookie 和 Headers：

```python
def _request(self, method: str, path: str, **kwargs: Any) -> requests.Response:
    response = requests.request(
        method,
        f"{self.base_url}{path}",
        headers=self.headers,     # 携带自定义 headers
        cookies=self.cookies,     # 携带浏览器 cookie
        timeout=self.timeout,
        **kwargs,
    )
    return response
```

对外提供两个便捷方法：`get_json()` 处理 GET 请求并自动解析 JSON，`post_json()` 处理 POST 请求并序列化 payload。

### 3.4 核心 API 调用链（6 步）

整个任务创建流程通过 6 次 API 调用串行完成：

| 步骤 | API | 方法 | 作用 |
| --- | --- | --- | --- |
| 1. 认证检查 | `/api/user/current` | GET | 验证 Cookie 是否有效，同时获取当前用户名作为任务的 reporter |
| 2. 查找源库 | `/api/datacenter/db` | GET | 获取所有数据源列表，根据源库名和环境精确或模糊匹配目标数据库 ID |
| 3. 查找源表 | `/api/datacenter/db/{id}/table` | GET | 确认源表存在于该数据库中 |
| 4. 获取表结构 | `/api/datacenter/db/{id}/table/{name}` | GET | 获取源表的完整列信息（columnName、columnType 等），用于构建同步任务的字段映射 |
| 5. 查找目标库 | `/api/datacenter/db` | GET | 在 prod 环境中定位目标 Hive 库（默认 `cdh_offline_hive_prod.kdw_ods`） |
| 6. 创建任务 | `/api/config/dbsync` | POST | 提交完整的 dbsync 任务配置（源表信息、目标表信息、字段映射、集群 ID 等） |

### 3.5 源库名标准化

用户输入的源库名常带环境后缀（如 `koolive-prod`），而 Neverland 中注册的库名可能不带后缀。脚本通过正则去掉后缀进行匹配：

```python
def normalize_source_hint(source_db: str) -> str:
    value = source_db.strip()
    return re.sub(r"[-_](prod|dev|alpha|sit|test|fz|fangzhen)$", "", value, flags=re.IGNORECASE)
```

例如 `koolive-prod` → `koolive`，`asp_fangzhen` → `asp`。匹配时优先精确匹配，精确命不中再降级为模糊匹配。

### 3.6 目标表自动命名

```python
def auto_target_table(source_db: str, source_table: str) -> str:
    return f"stage_{source_db.replace('_', '')}_{source_table}_s_d"
```

格式：`stage_{源库名(去下划线)}_{源表名}_s_d`

例如：源库 `koolive` 的表 `asp_project_bill` → 目标表 `stage_koolive_asp_project_bill_s_d`，后缀 `_s_d` 表示 Stage 层、全量快照、按天加载。

### 3.7 任务配置构建

`build_payload()` 函数将查询到的信息组装成 dbsync 任务的完整配置：

```python
def build_payload(*, source_db, source_table, table_detail, target_db, target_table, cluster_id, reporter):
    columns = [column["columnName"] for column in table_detail.get("dbColumnList") or []]
    return {
        "sourceConfig": {
            "sourceDbIdSet": [int(source_db["dbId"])],
            "sourceTableName": source_table,
            "condition": "",
            "strictColumnNameList": columns,  # 从 API 获取的全量字段列表
            "rps": 1000,                       # 每秒记录数限制
            "dirtyLimit": 0,
            "columnRenameMapping": {},
        },
        "targetConfigList": [{
            "targetDbId": int(target_db["dbId"]),
            "targetTableName": target_table,
            "partitionTable": False,
            "increment": False,
            "primaryKey": [],
            # ... 其他目标配置省略
        }],
        "reporter": reporter,                  # 从 /api/user/current 获取的用户名
        "autoSchedule": False,
        "clusterId": int(cluster_id),
    }
```

## 四、操作流程（完整）

Skill 定义了 6 个标准操作步骤：

| 步骤 | 操作 | 说明 |
| --- | --- | --- |
| 1. 确认参数 | 向用户复述即将创建的任务 | 源环境、源库、源表、目标数据库、目标集群、运行集群，如有缺失补问 |
| 2. 检查登录态 | 执行 `dw-oncall neverland-check` | Cookie 失效则引导 `neverland-login` 重新登录 |
| 3. 生成执行计划 | 运行脚本 Plan 模式（不加 `--submit`） | 校验登录态、源库存在性、源表存在性、目标库正确性、集群正确性、重复任务检查 |
| 4. 提交任务 | 用户确认后加 `--submit --confirm-submit yes` | 多层安全保护：重复检查 + 强制确认 |
| 5. 页面备用 | API 失败时转为页面操作 | 打开 Neverland 数据中心页面，手动按步骤操作 |
| 6. 返回结果 | 汇总创建结果 | 源环境、源库源表、目标库表、任务 ID/名称、保存状态 |

### 4.1 Plan 模式命令示例

```bash
python .agents/skills/dw-neverland-submit/scripts/neverland_submit.py \
  --source-db koolive \
  --source-table asp_project_bill
```

### 4.2 查看完整 payload

```bash
python .agents/skills/dw-neverland-submit/scripts/neverland_submit.py \
  --source-db koolive \
  --source-table asp_project_bill \
  --show-payload
```

### 4.3 Submit 模式命令

```bash
python .agents/skills/dw-neverland-submit/scripts/neverland_submit.py \
  --source-db koolive \
  --source-table asp_project_bill \
  --submit \
  --confirm-submit yes
```

## 五、安全保护机制

Skill 在提交环节设有多层安全防护，确保不会误操作：

| 保护层 | 实现方式 | 作用 |
| --- | --- | --- |
| Plan 预览 | 默认不加 `--submit`，只查询不创建 | 先看后做，确保配置无误 |
| 重复检查 | 遍历已有 dbsync 配置，匹配源表/目标表 | 防止重复创建相同任务 |
| 强制确认 | 必须显式传 `--confirm-submit yes` | 防止命令行误输入触发创建 |
| 用户二次确认 | Skill 层面在最终提交前向用户复述完整配置 | 确认参数无误后才点击/执行创建 |
| 异常不重试 | 失败后不重复点击最终创建按钮 | 防止因重试导致重复任务 |

## 六、命令行参数一览

| 参数 | 必填 | 默认值 | 说明 |
| --- | --- | --- | --- |
| `--source-db` | 是 | - | 源数据库名，如 koolive、koolive-prod |
| `--source-table` | 是 | - | 源表名，如 asp_project_bill |
| `--env` | 否 | prod_fangzhen | 源环境：prod / dev / prod_fangzhen |
| `--target-source` | 否 | cdh_offline_hive_prod | 目标数据源 |
| `--target-db` | 否 | kdw_ods | 目标数据库 |
| `--target-table` | 否 | 自动生成 | 手动指定目标表名 |
| `--cluster` | 否 | 腾讯k8s-数仓 | 执行集群 |
| `--submit` | 否 | False | 是否实际创建任务 |
| `--confirm-submit` | 否 | no | 必须设为 yes 才允许提交 |
| `--allow-duplicate` | 否 | False | 允许创建重复任务 |
| `--skip-existing-check` | 否 | False | 跳过重复检查 |
| `--json` | 否 | False | 以 JSON 格式输出 |
| `--show-payload` | 否 | False | 打印完整的请求体 |

## 七、异常处理策略

| 异常情况 | 处理方式 |
| --- | --- |
| 搜不到源库 | 换用去后缀前缀搜索一次；仍搜不到则反馈用户确认库名和环境 |
| 搜不到源表 | 确认是否选错源库或环境，不要用相似表替代 |
| 多个源库匹配 | 列出所有候选，让用户确认后再继续 |
| 目标表自动生成异常 | 不手工猜测目标表名，反馈页面生成结果或错误 |
| 权限不足或登录失效 | 重新执行 `neverland-login`，仍失败则提示需要平台权限 |
| API 创建失败 | 记录当前步骤、已选字段和错误提示，降级为页面操作备用流程 |

## 八、评估用例

`evals/evals.json` 中定义了 4 个典型评估场景，用于检验 Skill 的行为是否正确：

| 场景 | 输入 | 预期行为 |
| --- | --- | --- |
| 基础提交 | "帮我在 neverland 提交一个任务，koolive-prod asp_project_mark" | 解析源库源表，默认环境 prod_fangzhen，默认目标 kdw_ods，默认集群腾讯k8s-数仓，检查登录态，最终创建前需用户确认 |
| 指定环境 | "数据中心 dev 环境新增同步任务，库名 koolive-dev，表 asp_project_bill，其他默认" | 使用用户指定的 dev 环境，搜索库时用 koolive 前缀匹配 koolive-dev，其他参数保持默认 |
| 批量表 | "koolive-prod asp_project_mark 和 asp_project_bill 两张表，都加到 kdw_ods" | 识别多张表，分别创建/确认每个 Neverland 任务，避免混淆相似表名，每张表独立汇报结果 |
| 误触发拦截 | "业务时间 20260527 DataX 任务id 323318 报错了，帮我看下" | 不应使用本 skill，应路由到 `dw-oncall` 处理 DataX 实例和日志排查 |

## 九、与其他 Skill 的协作关系

| 相关 Skill | 协作关系 |
| --- | --- |
| `dw-oncall` | 登录态管理（neverland-check / neverland-login）；DataX 失败实例排查、日志查看、重跑 |
| `dw-sql-generator` | 同步任务创建后，ODS 层后续的 DWD/DWS 层 SQL 代码生成 |
| `dw-code-review` | 生成的 ODS/DWD/DWS 代码的规范审查 |

## 十、设计总结

`dw-neverland-submit` 的设计体现了 Claude Code Agent Skill 的核心思路：

1. **意图识别 + 自动路由**：Claude Code 根据用户自然语言自动识别应使用本 skill 还是 `dw-oncall`
2. **参数提取 + 默认值补全**：从自然语言中解析源库名、源表名、环境等，未提及的使用合理默认值
3. **API 自动化**：通过携带 Cookie 调用 Neverland REST API，将页面上的多步手动操作压缩为一条命令
4. **多层安全防护**：Plan 预览 → 重复检查 → 强制确认 → 用户二次确认，防止误操作
5. **优雅降级**：API 失败不会中断流程，有页面操作备用方案
6. **明确定义 Skill 边界**：与 `dw-oncall` 等兄弟 skill 分工明确，避免功能重叠

## 十一、潜在问题

库重名问题

大表增量同步
