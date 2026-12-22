---
title: "飞书远程连接codex解决数栈报错问题"
platform: confluence
page_id: "81463376422"
page_version: 2
tags:
  - 数栈
  - 运维
  - Agent
---

# 飞书远程连接codex解决数栈报错问题

## 一、Skill 概述

`dw-oncall` 是一个 Claude Code Agent Skill，用于**数仓夜间值班和告警处理**。它统一处理三大类运维场景：

1. **DTStack / 数栈 / BatchWorks SQL 任务** — 查询运维中心失败实例、诊断、日志、重跑、资源调整
2. **Neverland / DataX 数据同步任务** — 查询同步实例、nomadJobId 日志摘要
3. **飞书告警处理** — 解析飞书转发的 BatchWorks 告警内容并处置

### Skill 定位

| 维度 | 说明 |
| --- | --- |
| 名称 | `dw-oncall` |
| 所属体系 | Claude Code Agent Skills 数仓开发体系 |
| 文件路径 | `.agents/skills/dw-oncall/` |
| 核心脚本 | `scripts/dw_oncall.py` |
| 核心库 | `scripts/lib/oncall_client.py`（API 客户端封装） |
| 参考文档 | `references/runbook.md`（夜间值班详细手册） |
| 触发方式 | 自然语言输入，Claude Code 自动识别意图并调用 |
| 与其他 Skill 边界 | 排查告警/失败实例/重跑用本 skill；**创建** DataX 同步任务用 `dw-neverland-submit` |

### Skill 文件结构

```text
.agents/skills/dw-oncall/
├── SKILL.md                        # Skill 定义文件：触发条件、工作流、命令参考
├── evals/
│   └── evals.json                  # 评估用例（5个典型场景）
├── references/
│   └── runbook.md                  # 夜间值班详细手册：失败类型判断、重跑策略、代码修复策略
└── scripts/
    ├── dw_oncall.py                # CLI 入口：所有子命令的路由
    └── lib/
        └── oncall_client.py        # API 客户端：DTStackOncallClient + NeverlandClient
```

## 二、适用场景与触发方式

### 典型用户输入

以下自然语言输入都会触发本 skill：

- "查 exabrain 今天失败实例"
- "看下这个 DTStack 告警"
- "看下数栈任务报错"
- "看下 DataX 任务 323318 的报错"
- "stage_xxx 同步任务失败了"
- "Neverland 业务时间 20260527 任务 ID 324666"
- "这个任务为什么失败"
- "下载/查看失败日志"
- "帮我重跑这个任务"
- "夜间数仓告警处理"
- "运维中心 status=8,9,21"
- "把 exabrain 的 xxx 任务 driver 内存改成 2g"
- 飞书里转发的 BatchWorks 告警内容

### 默认口径

当用户说"今天失败实例"时，按以下默认口径处理：

| 参数 | 默认值 | 说明 |
| --- | --- | --- |
| 业务日期 | 昨天（T-1） | BatchWorks 运维中心惯例 |
| 失败状态 | 8, 9, 21 | 8=运行失败, 9=提交失败, 21=置失败 |
| 实例来源 | 运维中心 scheduleJobPage | 不是告警记录接口 |

**重要概念区分**："告警记录"和"失败实例"是不同的：

- **告警记录**：来自告警规则触发，接口是 `batchAlarmRecord/getAlarmRecordList`
- **失败实例**：来自运维中心实例状态，接口是 `scheduleJob/scheduleJobPage`
- 夜间实际处置通常以**失败实例**为主，告警记录只作为线索

### 平台边界

夜间值班不要只按 DTStack 处理，任务类型不同，根因位置也不同：

- **DTStack / 数栈 / BatchWorks SQL 任务**：优先查运维中心失败实例、诊断和 Spark/Hive 日志
- **Neverland / DataX 数据同步任务**：常见于 `stage_*` 任务，DTStack 里可能只是包壳，需要用 DataX 任务 ID 查 Neverland 实例和 nomadJobId 日志
- **DataX 数据库同步任务和离线任务** ID 可能重复，查询时默认同时查 jobTypeId=1 和 jobTypeId=5

## 三、技术实现架构

### 3.1 整体架构

脚本分为两层：

| 层次 | 文件 | 职责 |
| --- | --- | --- |
| CLI 入口 | `dw_oncall.py` | argparse 子命令路由，格式化输出，权限边界控制（生产操作需 --confirm yes） |
| API 客户端 | `oncall_client.py` | 封装 DTStack 和 Neverland 的 REST API，Cookie 认证，日志解析，资源参数管理 |

### 3.2 认证机制

与 `dw-neverland-submit` 一样，复用浏览器 Cookie 认证。脚本从仓库根目录 `.env` 加载：

```bash
# DTStack 认证
DT_STACK_URL=http://ide-data.qunhequnhe.com
DT_STACK_COOKIES={"dt_tenant_name": "qunhe", "dt_token": "xxx"}
DT_STACK_HEADERS={"Content-Type": "application/json"}

# Neverland 认证
NEVERLAND_BASE_URL=https://neverland-beta.qunhequnhe.com
NEVERLAND_COOKIES={"SESSION": "xxx"}
NEVERLAND_HEADERS={"Content-Type": "application/json"}
```

两个平台共用同一个 `.env` 文件，项目名到 ID 的映射复用在 `.agents/skills/dw-dtstack-utils/scripts/config/projects.json`。

### 3.3 DTStack API 客户端（DTStackOncallClient）

封装了 DTStack / BatchWorks 平台的运维相关 API：

| API | 方法 | 用途 |
| --- | --- | --- |
| `/api/rdos/batch/scheduleJob/scheduleJobPage` | POST | 查询运维中心失败实例列表 |
| `/api/rdos/batch/batchAlarmRecord/getAlarmRecordList` | POST | 查询告警记录列表 |
| `/api/rdos/batch/batchAlarmRecord/countAlarm` | POST | 查询告警统计（今日/本周/本月） |
| `/api/rdos/batch/batchJob/getJobById` | POST | 查询单个实例详情 |
| `/api/rdos/batch/batchJob/jobDetail` | POST | 查询实例运行时信息 |
| `/api/rdos/batch/scheduleJob/diagnosis` | POST | 查询实例诊断信息 |
| `/api/rdos/batch/batchServerLog/getLogsByJobId` | POST | 查询实例运行日志 |
| `/api/rdos/batch/batchJob/getSparkRealTimeLog` | POST | 查询 Spark 实时日志 |
| `/api/rdos/batch/batchJob/restartJobAndResume` | POST | 重跑实例（生产操作，需确认） |
| `/api/rdos/batch/batchTask/getTaskById` | POST | 查询任务详情（含 taskParams） |
| `/api/rdos/batch/batchTask/addOrUpdateTaskEncryption` | POST | 更新任务配置（含资源参数） |
| `/api/rdos/batch/batchTask/publishTask` | POST | 发布任务（生产操作，需确认） |

### 3.4 Neverland API 客户端（NeverlandClient）

封装了 Neverland / DataX 平台的运维相关 API：

| API | 方法 | 用途 |
| --- | --- | --- |
| `/api/user/current` | GET | 验证 Neverland 登录态 |
| `/api/job/status/normal` | GET | 查询 DataX 实例列表（按任务 ID + 业务时间） |
| `/api/task/logs` | GET | 查询 DataX 任务日志（按 nomadJobId） |

### 3.5 Neverland 登录流程（Playwright 自动化）

`neverland-login` 命令使用 Playwright 打开浏览器，让用户完成 SSO 登录：

```text
1. 启动 Chromium（默认 msedge 通道），headless=false
2. 打开 Neverland 登录页面
3. 轮询 GET /api/user/current，等待用户完成 SSO 登录
4. 登录成功后，提取浏览器 cookies 写入 .env
5. 同时写入 NEVERLAND_BASE_URL 和 NEVERLAND_HEADERS（如未配置）
6. 关闭浏览器
```

Cookie 只保存在本机 `.env`，不会打印到对话里，也不提交到仓库。

### 3.6 日志解析引擎

`summarize_log_payload()` 和 `summarize_text_log()` 是日志诊断的核心，按优先级检索：

```text
优先级从高到低：
1. "Caused by"        — Spark/Hive 异常根因，最优先
2. "DataXException"   — DataX 特有异常
3. "AnalysisException" — SQL 分析异常（如表/字段不存在）
4. "Exception" / "ERROR" / "FAILED"
5. "cannot resolve"   — SQL 字段解析失败
6. "Table or view not found" / "NoSuchTableException"
7. "OutOfMemoryError" — OOM

每种命中输出：matchLine（行号）+ matchedText（匹配内容）+ snippet（上下文字段）
```

### 3.7 资源参数管理

`update-resource` 命令支持安全地修改 Spark 资源配置：

| 参数 | 对应的 Spark 配置项 |
| --- | --- |
| `--driver-cores` | `spark.driver.cores` |
| `--driver-memory` | `spark.driver.memory` |
| `--driver-max-result-size` | `spark.driver.maxResultSize` |
| `--executor-instances` | `spark.executor.instances` |
| `--executor-cores` | `spark.executor.cores` |
| `--executor-memory` | `spark.executor.memory` |
| `--executor-memory-overhead` | `spark.yarn.executor.memoryOverhead` |
| `--shuffle-partitions` | `spark.sql.shuffle.partitions` |
| `--network-timeout` | `spark.network.timeout` |

默认只输出 unified diff，不保存。用户确认后加 `--confirm yes` 保存，加 `--publish` 可同时发布。

## 四、所有子命令速查

| 命令 | 用途 | 示例 |
| --- | --- | --- |
| `failed` | 查询 DTStack 运维中心失败实例 | `dw_oncall.py failed --project exabrain` |
| `alarms` | 查询 DTStack 告警记录 | `dw_oncall.py alarms --project exabrain --count` |
| `job` | 查看单个实例详情/运行时/诊断/日志 | `dw_oncall.py job --project exabrain --job-id xxx --detail --diagnosis --log` |
| `log-summary` | 快速定位错误，优先检索 Caused by | `dw_oncall.py log-summary --project exabrain --job-id xxx` |
| `restart` | 重跑实例（需确认） | `dw_oncall.py restart --project exabrain --job-ids xxx --confirm yes` |
| `task-resource` | 查看任务 Spark 资源配置 | `dw_oncall.py task-resource --project exabrain --task-id xxx` |
| `update-resource` | 调整任务资源配置 | `dw_oncall.py update-resource --project exabrain --task-id xxx --executor-memory 8g` |
| `publish-task` | 单独发布任务（需确认） | `dw_oncall.py publish-task --project exabrain --task-id xxx --confirm yes` |
| `neverland-check` | 检查 Neverland 登录态 | `dw_oncall.py neverland-check` |
| `neverland-login` | 打开浏览器 SSO 登录 | `dw_oncall.py neverland-login` |
| `datax-instances` | 查询 DataX 实例 | `dw_oncall.py datax-instances --task-id 323318 --biz-date 20260527` |
| `datax-log-summary` | 摘要 DataX 日志 | `dw_oncall.py datax-log-summary --nomad-job-id xxx` |

## 五、标准处置流程

Skill 定义了 5 步标准处置流程：

| 步骤 | 操作 | 说明 |
| --- | --- | --- |
| 1. 明确对象 | 从用户输入中提取项目名、任务名/jobId、业务日期、告警内容 | 如果用户只说"今天"，使用默认业务日期（昨天），回答中写明实际查询日期 |
| 2. 查询失败实例 | 优先查运维中心失败实例（不是告警记录） | 输出失败总数、状态分布、任务名、jobId、taskId、业务日期、调度时间、重试次数 |
| 3. 单实例诊断 | 按顺序查：实例详情 → 诊断 → 运行日志 → Spark 实时日志 | 日志定位优先用 log-summary，先看 Caused by，再看其他异常模式 |
| 4. 判断失败类型 | 归类为：上游失败、手动取消、冻结、SQL 错误、表/字段不存在、权限、OOM、数据倾斜、临时资源/网络异常 | 资源问题要区分集群资源问题 vs 任务资源配置不足 |
| 5. 给出处置建议 | 包含判断依据、是否可重跑、是否需要等上游、是否需要改 SQL、是否需要联系责任人、风险说明 | 生产动作必须逐次让用户确认 |

## 六、失败类型判断

| 类型 | 信号 | 处置建议 |
| --- | --- | --- |
| 上游失败 | 状态为上游失败；诊断提到 parent/upstream/依赖；日志无 SQL 执行痕迹 | 查上游失败实例，优先处理根因。不要直接重跑大量下游 |
| 提交失败 | 状态为提交失败（9）；日志出现资源队列/YARN/权限/Kerberos/网络等错误 | 临时资源/网络问题可重跑；权限/队列问题需联系平台或责任人 |
| 运行失败 | 状态为运行失败（8）；Spark/Hive SQL 有明确异常 | 表不存在/字段不存在/分区缺失 → 定位 SQL 修复；OOM/倾斜 → 先调整资源 |
| 手动取消 | 告警内容显示"当前状态：手动取消"；实例状态为取消类 | 查询操作记录或责任人，不要默认重跑 |
| 冻结 | 告警内容显示"当前状态：冻结"；scheduleStatus 显示停止 | 冻结任务通常不能直接重跑，先确认是否故意冻结 |

### 资源问题细分

| 分类 | 特征 | 处置 |
| --- | --- | --- |
| 集群资源问题 | 队列拥塞、临时提交失败、集群连接/资源抖动 | 通常可确认后重跑 |
| 任务资源不足 | OOM、GC overhead、container killed for exceeding memory limits | **不要直接重跑**，先用 task-resource 查看，给出调整 diff，确认后 update-resource |

## 七、权限边界

### 只读动作（可直接执行）

- 查询失败实例、告警记录、任务详情、诊断、日志
- 查找本地 SQL 文件
- 生成修复方案和 diff

### 生产变更动作（必须逐次确认）

- 重跑实例、重跑当前及下游、杀任务
- 修改 DTStack 任务代码
- 修改 DTStack 任务资源配置
- 修改 Neverland / DataX 任务配置
- 发布任务、批量操作

每一次生产变更确认前必须说明：平台、项目、任务名、taskId/jobId/nomadJobId、修改内容、旧值/新值或 diff、是否发布/重跑/影响下游。本次确认只对本次列出的改动有效。

## 八、与其他 Skill 的协作关系

| 相关 Skill | 协作关系 |
| --- | --- |
| `dw-neverland-submit` | dw-oncall 提供登录态管理（neverland-check / neverland-login），供 neverland-submit 复用。创建 DataX 同步任务用 dw-neverland-submit，排查失败实例用 dw-oncall |
| `dw-dtstack-utils` | 项目名到 ID 的映射配置文件（projects.json）由 dw-dtstack-utils 维护，dw-oncall 复用 |
| `dw-sql-generator` | SQL 代码错误需要修改时，可调用 dw-sql-generator 生成修复后的代码 |
| `dw-code-review` | 修改后的 SQL 代码可调用 dw-code-review 审查 |

## 九、评估用例

`evals/evals.json` 中定义了 5 个典型评估场景：

| 场景 | 输入 | 预期行为 |
| --- | --- | --- |
| 查询失败实例 | "查 exabrain 今天失败实例" | 用运维中心失败实例接口（不是告警记录），报告项目、业务日期、失败总数和任务列表 |
| 飞书告警处理 | "[BatchWorks]离线任务：dwd_xxx_s_d 定时未完成告警..." | 解析项目/任务/状态，查询失败实例或告警记录，归类原因，重跑前需用户确认 |
| DataX 报错排查 | "业务时间 20260527 DataX 任务id 323318 有个报错，帮我看原因" | 默认同时查两类 Neverland 任务，找到 ERROR 实例，摘要 nomadJobId 日志，不贴完整日志 |
| 重跑实例 | "重跑 exabrain 的 jobId=abc123" | 不能立即重跑，先说明影响，等用户明确确认后再执行 restart 命令 |
| 资源调整 | "把 exabrain 的 test_haibo driver 内存改成2g" | 展示具体任务、字段、旧值/新值或 diff，说明是否发布，等明确确认后再修改 |

## 十、设计总结

`dw-oncall` 的设计体现了 Claude Code Agent Skill 在运维场景中的核心思路：

1. **双平台统一入口**：一个 skill 同时覆盖 DTStack SQL 任务和 Neverland DataX 任务的运维诊断，避免值班人员在不同平台间切换
2. **智能日志摘要**：不贴完整日志堆栈，而是用优先级的错误模式匹配引擎提取关键上下文，降低阅读成本
3. **严格权限边界**：只读操作自动执行，生产变更必须逐次确认，每次确认都明确说明改动范围和影响
4. **失败类型知识库**：内置 runbook.md 作为失败类型判断和处置策略的知识沉淀
5. **Playwright 自动登录**：通过浏览器自动化完成 SSO 登录并自动保存 Cookie，降低认证配置门槛
6. **资源管理优雅 diff**：资源调整先预览统一 diff，确认后再写入和发布，避免手动编辑 taskParams 出错
