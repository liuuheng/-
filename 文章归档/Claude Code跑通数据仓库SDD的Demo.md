---
title: "Claude Code跑通数据仓库SDD的Demo"
platform: confluence
page_id: "81396108489"
page_version: 39
tags:
  - 数仓
  - ClaudeCode
  - SDD
---

# Claude Code跑通数据仓库SDD的Demo

## 项目概述

**本项目旨在重塑数据开发工作流**，通过Claude Code的Skills体系和智能Agent编排，将传统数仓开发从手工、分散、低效的作业方式，转变为智能化、规范化、流程化的现代化工作流。

Gitlab仓库：<https://gitlab.qunhequnhe.com/robot-dataops/qunhe-dw/-/tree/master/>

CLAUDE.md：<https://gitlab.qunhequnhe.com/robot-dataops/qunhe-dw/-/blob/master/CLAUDE.md>

### 核心组成部分

1. **Claude Code Skills** - 位于 `.claude/skills/`，包含8个专业技能（3个guide即将弃用）
2. **Claude Code Rules** - 位于 `.claude/rules/`，包含4个rule.md文档，用于对开发流程、命名、建模以及代码风格做出约束
3. **Claude Code Agents** - 位于 `.claude/agents/`，用于编排复杂多步骤工作流
4. **数仓规范文档** - 位于 `dw_standard/`，包含完整的数仓开发规范（HTML格式）
5. **业务知识库** - 位于 `dw_knowledge/`，包含kdw_dw项目的业务领域知识
6. **数仓项目目录** - `kdw_dw/` 存储实际的数据仓库代码，按数据源和分层组织

## 项目架构

### Skills 技能体系

位于 `.claude/skills/`，每个技能都是独立的、可复用的专业模块：

```text
.claude/skills/
├── dw-requirement-research/   # 需求调研和文档生成
├── dw-sql-generator/          # SQL代码生成
├── dw-code-review/            # 代码审查
├── dw-doc-generator/          # 文档生成
├── dw-modeling-guide/         # 建模指导（即将弃用）
├── dw-naming-guide/           # 命名规范（即将弃用） 
├── dw-development-guide/      # 开发流程指导（即将弃用）
└── skill-creator/             # 创建新技能的工具
```

### Agents 代理体系

位于 `.claude/agents/`：

```text
.claude/agents/
└── dw-development-expert.md   # 端到端数仓开发专家代理
```

Agent负责编排多个Skills按顺序执行，实现复杂的多阶段工作流。

> [!note] 批注｜谁负责决定下一步
> Skill 定义某一步怎样做。这里的 `dw-development-expert` 负责按顺序调用各个 Skill，并等用户决定哪些问题要修。目录里已经有 SQL 生成器，不代表它会自动接手审查和发布。

### 数仓项目结构

`kdw_dw/` 采用标准的数仓分层架构：

```text
kdw_dw/
├── Coohom/          # Coohom数据源
│   ├── dim/         # 维度层
│   ├── dwd/         # 明细数据层
│   ├── dwb/         # 数据宽表层
│   ├── dws/         # 汇总数据层
│   └── stable/      # 稳定层
└── 酷家乐/          # 酷家乐数据源
    ├── dim层/
    ├── dwd层/
    ├── dwb层/
    ├── dws层/
    ├── stable层/
    └── derived层/   # 衍生层
```

## MCP服务器集成

项目通过`.claude/settings.local.json`配置了MCP服务器：

### 已启用的MCP服务器

#### metabase - Metabase数据库查询和管理

- `execute_sql_query` - 执行SQL查询
- `get_card_query_results` - 获取保存的查询结果
- 用于需求调研时查询参考数据

#### starrocks - StarRocks数据库操作

- 用于执行数仓SQL操作

#### qunhe-devops-mcp - 群核DevOps工具集成

- `get_confluence_page_body` - 获取Confluence页面内容
- `get_confluence_page_metadata` - 获取页面元数据
- 用于从Confluence提取需求文档

## 项目搭建流程

### 数仓目录

参考<https://gitlab.qunhequnhe.com/exabrain/bigdata/kdw-developer>的脚本，建立了任务推送、建立项目目录和创建符号链接的三个脚本，做数仓目录结构的初始化

```text
重新生成kdw_dw目录结构：
python3 lib/create_kdw_dw_tree.py --根据看板id查metabase上的目录看板，根据目录父子级关系组织目录树，然后在当前项目根目录下创建目录树

批量推送任务到GitLab：
python3 lib/simple_push.py --根据看板id查metabase上的目录任务映射看板检索Coohom和酷家乐两个目录下的所有file_id使用数栈api批量推送到gitlab

创建符号链接：
python3 lib/create_kdw_dw_tree.py --根据看板id查metabase上的目录任务映射看板，根据映射关系将～/qunhe-dw/qunhe-1025/kdw_dw-53下面的任务链接到数仓目录树里
```

> [!note] 批注｜执行前先核对脚本入口
> 建目录和创建符号链接都写成了 `create_kdw_dw_tree.py`，后面的 `--根据…` 是原文说明。示例没有给出两个动作的参数区别，不能把整段当成可直接运行的命令。

仅同步了Coohom和酷家乐两个目录用来供给Claude Code检索补充上下文，这个工具没有做成通用工具，只是我临时使用写的，具体的可以等云之相关工具开发好或者自己参照云之的逻辑去修改

理论上这两个元数据表

`kdw_ods.ods_ide_rdos_project_s_d`

`kdw_ods.ods_ide_rdos_batch_task_s_d`

+starrocks mcp

+数栈官方API文档每个人都可以自己写这些脚本

或者也可以用云之的看板

<https://kmb.qunhequnhe.com/collection/297>

+ metabase mcp 来处理

### SKILL

#### Skill 创建

直接让cc帮我安装了官方的[skill-createor](https://github.com/anthropics/skills/tree/main/skills/skill-creator) ，后续直接调用它帮我生成数仓的skill

接下来使用[【废弃】Dev Design Skill 帮助文档](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=81390810013)安装了devops的mcp服务，使用confluence的相关工具把[07、数仓规范（新）](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=81284595111)的相关文档都下载了下来，然后让cc自己去读相关文档帮我生成了3个知识型skill，用于指导数仓的建模、命名、开发规范。

![读取数仓规范](附件/ClaudeCode数仓SDD/image2026-1-29_11-38-33.png)

使用plan模式分析数仓规范文档，让他来决定整合成几个知识型skill，并调用skill creator来实际执行skill的生成，结果如下：

![规划知识型 Skill](附件/ClaudeCode数仓SDD/image2026-1-26_16-50-27.png)

接下来继续让skill creator帮我创建数据调研、SQL生成和code review的skill，强调多轮AskUserQuestion的工具调用已让用户补全上下文，同时要求它们遵循数据规范Skill中的内容，以dw-requirement-research这个skill为例：

![调研 Skill 的创建过程 1](附件/ClaudeCode数仓SDD/image2026-1-29_11-48-14.png)

![调研 Skill 的创建过程 2](附件/ClaudeCode数仓SDD/image2026-1-29_11-51-27.png)

![调研 Skill 的创建过程 3](附件/ClaudeCode数仓SDD/image2026-1-29_11-51-47.png)

#### Skill 验证

> [!note] 批注｜先看一个 Skill 能交付什么
> 这里单独验证需求调研：业务想查当前合同期的核豆充值与消耗。先看工具追问了哪些口径，再看生成的文档有没有记下答案。后面 SubAgent 验证用的是另一个需求。

输入业务需求

![输入核豆充值消耗需求](附件/ClaudeCode数仓SDD/image2026-1-26_19-43-34.png)

触发skill

![触发调研 Skill](附件/ClaudeCode数仓SDD/image2026-1-26_19-47-14.png)

这里触发了AskUserQuestion工具让用户补充一些信息

![向用户确认需求细节](附件/ClaudeCode数仓SDD/image2026-1-26_19-50-49.png)

最终文档生成，看了下文档，其实有一些瑕疵，这里先不管，后面生成代码之后再要求他修改

![生成调研文档](附件/ClaudeCode数仓SDD/image2026-1-26_20-36-39.png)

### SubAgent

#### SubAgent 创建

接下来要把已经开发好的多个Skill串联起来，直接使用Claude code的Slash命令 /agent

![创建 SubAgent](附件/ClaudeCode数仓SDD/image2026-1-29_11-58-38.png)

> [!note] 批注｜命令名称有出入
> 正文写作 `/agent`，截图中显示 `/agents`。这里保留两处原貌，实际使用时按本机对应版本的命令列表选。

我直接给提示词让Claude帮我生成了dw-development-expert subagent，主要描述了一下串联多个skill的要求，以及在每个执行阶段结束加入用户确认的卡点，具体执行流程如下：

#### Agent编排模式

dw-development-expert agent实现了完整的开发生命周期编排：

```text
需求分析 (/dw-requirement-research)
    ↓
代码生成 (/dw-sql-generator)
    ↓
代码审查 (/dw-code-review) ←─┐
    ↓                       │
用户确认修改范围		    │
    ↓                       │
针对性修改 (/dw-sql-generator)┘
    ↓ （循环直到通过或用户终止）
文档生成 (/dw-doc-generator)
```

关键特性：

- 支持部分修改审查问题（用户可选择只修复部分问题）
- 跟踪已修复和未修复的问题列表
- 超过3次迭代主动建议重新审查需求

> [!note] 批注｜审查不通过时回到哪一步
> 生成器只修改用户同意的项目，然后重新交给审查。未选中的问题需要保留在待处理清单中。超过 3 轮时建议重看需求，并不表示第 4 轮自动通过。

#### SubAgent 验证

> [!note] 批注｜第二个案例换成户型库和帮画取数
> 这次要检查多步衔接。读图时可以对照 [[#结果文件]] 里的四份原件，从需求里的业务词一路查到 SQL 中的字段和检查规则。

请求claude code完成需求

![提交户型库与帮画取数需求](附件/ClaudeCode数仓SDD/image2026-1-29_13-25-57.png)

claude code推荐使用agent或者具体的skill完成需求，我这里高速它使用agent开发

![确认使用 Agent](附件/ClaudeCode数仓SDD/image2026-1-29_13-27-20.png)

![启动多阶段开发](附件/ClaudeCode数仓SDD/image2026-1-29_13-28-2.png)

调用数据调研文档，生成需求分析文档，由于这个需求不涉及指标因此没有生成指标定义文档

![生成需求分析](附件/ClaudeCode数仓SDD/image2026-1-29_13-35-21.png)

![确认面积、地区和交付粒度等问题](附件/ClaudeCode数仓SDD/image2026-1-29_13-48-47.png)

> [!note] 批注｜先决定一行代表什么
> 截图列出面积字段、城市名、区划、明细或汇总、数据量等问题。最终脚本按户型 ID 检查唯一性，说明目标是一行一个户型。若直接把一对多的明细关联进来，同一户型可能出现多次，后续按城市统计就会偏大。

调用SQL生成Skill生成SQL

![开始 SQL 生成](附件/ClaudeCode数仓SDD/image2026-1-29_13-49-53.png)

![生成 SQL 过程](附件/ClaudeCode数仓SDD/image2026-1-29_13-50-38.png)

我给的表里没有字段有城市、区划中文信息，因此让它自己调用工具补充

![检索地区元数据](附件/ClaudeCode数仓SDD/image2026-1-29_13-55-47.png)

它这里调用了starrocks的mcp服务去查元数据，找到了这张表，对地区信息做了补全

![补全地区名称](附件/ClaudeCode数仓SDD/image2026-1-29_13-56-32.png)

> [!note] 批注｜用结果脚本核对城市和区域
> 脚本从 `hive_prod.kdw_ods.ods_fenshua123_sysdictarea_s_d` 取地区信息。小区记录的 `city_id` 与 `region_id` 分别关联两次 `area_id`，一次取城市名，一次取区域名。脚本以城市 ID 240 对应郑州为例。两次地区关联都是 `LEFT JOIN`，没有对应名称时仍保留已进入这一步的户型。

代码生成完成后自动调用code-review skill，发现了3个p0级的问题，这里提示它修复问题

![初次代码审查](附件/ClaudeCode数仓SDD/image2026-1-29_13-57-13.png)

![处理审查问题](附件/ClaudeCode数仓SDD/image2026-1-29_14-17-26.png)

![复查修改结果](附件/ClaudeCode数仓SDD/image2026-1-29_14-18-20.png)

> [!note] 批注｜三个 P0 问题怎样连成一次阻断
> 结果脚本先建 `dqc_0_dwd_cntnt_floorplan_distribution_detail_s_d` 存放检查失败记录。若业务日分区没有数据，“表不为空”规则写入一行，`is_blocked` 为真。最后查询当天失败的强规则并调用 `throw_exception_udf`，才会让任务以失败结束。只记录异常而不执行最后一步，调度仍可能继续。

最后生成代码说明文档

![生成代码说明](附件/ClaudeCode数仓SDD/image2026-1-29_14-20-3.png)

![代码文档交付](附件/ClaudeCode数仓SDD/image2026-1-29_14-20-20.png)

完整开发流程

![开发全流程回顾](附件/ClaudeCode数仓SDD/image2026-1-29_14-19-39.png)

> [!note] 批注｜审查分数与运行结果分开看
> 图中 85 到 95 是审查评分的变化。要确认数据是否正确，还要实际检查目标分区、户型 ID 唯一性和地区名称匹配结果，参见 [[数仓SQL AI自动化测试|数仓 SQL 自动化测试]]。

#### 结果文件

1. 需求原件：[户型库和帮画取数需求.md](附件/ClaudeCode数仓SDD/户型库和帮画取数需求.md)
2. 需求分析：[20260129-户型库分布查询-需求分析.md](附件/ClaudeCode数仓SDD/20260129-户型库分布查询-需求分析.md)
3. Spark SQL 脚本：[dwd_cntnt_floorplan_distribution_detail_s_d.sql](附件/ClaudeCode数仓SDD/dwd_cntnt_floorplan_distribution_detail_s_d.sql)
4. 代码说明：[dwd_cntnt_floorplan_distribution_detail_s_d.md](附件/ClaudeCode数仓SDD/dwd_cntnt_floorplan_distribution_detail_s_d.md)

> [!note] 批注｜四份文件的核对顺序
> 先在需求与分析里确认取数范围，再打开脚本看关联条件和 DQC，最后用代码说明查字段。脚本原附件没有扩展名，归档时只加了 `.sql`，四份文件的内容都未改写。

## 其他

**1.** 从结果上来看dw-doc_generator生成的文档只能说基本符合文档模版，大目录没问题，但在目录层级更深的几层则没有完全按照模板来输出

如果强调文档格式可能需要通过执行脚本来填充模板的形式来实现，比如**数据字典可以通过调用写python脚本查结果表枚举值然后填入文档**

**2.** trae一次只能绑定一个claude code cli，其他vscode系列的ide可能也有类似问题

**3.** 没有办法让claude启动会话的时候直接执行什么，他只能启动的时候自动读取`CLAUDE.md`，执行SessionStart的hook（且hook只能调shell脚本，不能调用claude内部的工具），无法在启动会话后主动输出什么，即使我在`CLAUDE.md`里明确要求启动的时候执行dw-assisatant skill他也没有执行

**4.** subagent执行过程中会出现agent没有走完完整流程就中断的情况，可以通过对话续上

**5.** 使用subagent的时候明显AskUserQuestion工具调用变少了（每个skill用来请求需求细节），只在阶段性任务执行结束后有询问用户

**6.** 除了请求工具权限不会跳出subagent的上下文，所有需要跟人互动的操作都会跳出subagent的上下文进入主会话，然后在获取用户输入后再重新进入subagent的上下文，这么看，是不是不适合用subagent做多阶段的工作

**7.** 再调用工具的过程中出现了两次oom的情况，claude code直接崩溃了，这么看还得限制工具调用的次数，控制内存占用

**8.** 目前试了几个需求的感觉是，日常80%左右的需求，只要给够了上下文他应该可以处理，但如果像鹰眼项目这种代码及其复杂（主要是业务非常混乱，各种不同的兜底逻辑语言上都很难描述清楚）的场景可能可以用于辅助，但不太能保证可以全程托管AI来完成。

**9.** 还缺少很多钩子+脚本（比如本地和数栈上的目录怎么同步修改，包括正向+逆向、本地新建的任务怎么在数栈上落地）

**10.** dw_knowledge这个目录目前还没有很好的对数仓代码做总结，之前直接让claude code总结了两个文档感觉效果都不是很好

> [!note] 批注｜继续查看对应环节
> 原文末尾记录的是这次试用中遇到的问题。交互中断和工具调用见 [[Claude Code Agent待解决的问题]]，知识补充见 [[数仓agent上下文知识增强]]，后续流程改动见 [[数仓agent开发优化方向]]。分步查看：[[数仓sql generator skill|生成代码]] → [[Claude Code提交任务到数栈|提交任务]]。

> [!example]- 页面其他附件（17 个文件）
> 这些文件附在页面上，当前版本的正文没有引用。下列链接单独保留，不替代上文的图示。
>
> - [1 月 26 日 17:43 · 输入当期核豆充值和消耗需求](附件/ClaudeCode数仓SDD/image2026-1-26_17-43-2.png)
> - [1 月 26 日 17:50 · 用户补充合同与统计口径](附件/ClaudeCode数仓SDD/image2026-1-26_17-50-14.png)
> - [1 月 26 日 18:19 · 调研文档中的需求和相关资源](附件/ClaudeCode数仓SDD/image2026-1-26_18-19-22.png)
> - [1 月 26 日 18:29 · 复核合同筛选与消费流水](附件/ClaudeCode数仓SDD/image2026-1-26_18-29-59.png)
> - [1 月 27 日 14:50 · 指定需求分析与指标定义文档](附件/ClaudeCode数仓SDD/image2026-1-27_14-50-12.png)
> - [1 月 27 日 14:51 · 加载 SQL 生成器与参考代码](附件/ClaudeCode数仓SDD/image2026-1-27_14-51-16.png)
> - [1 月 27 日 14:54 · 调整 DQC 检查](附件/ClaudeCode数仓SDD/image2026-1-27_14-54-23.png)
> - [1 月 27 日 15:03 · 核对业务限制并提出修改意见](附件/ClaudeCode数仓SDD/image2026-1-27_15-3-12.png)
> - [1 月 27 日 15:08 · 用充值流水关联消费明细](附件/ClaudeCode数仓SDD/image2026-1-27_15-8-22.png)
> - [1 月 27 日 15:10 · 核对当期消耗并要求同步修改文档](附件/ClaudeCode数仓SDD/image2026-1-27_15-10-34.png)
> - [1 月 27 日 15:12 · 更新需求分析文档](附件/ClaudeCode数仓SDD/image2026-1-27_15-12-22.png)
> - [1 月 27 日 15:16 · 更新指标定义文档](附件/ClaudeCode数仓SDD/image2026-1-27_15-16-57.png)
> - [1 月 27 日 15:59 · 准备创建文档生成 Skill](附件/ClaudeCode数仓SDD/image2026-1-27_15-59-32.png)
> - [1 月 27 日 16:39 · 调整 SQL 文件头模板并调用文档生成器](附件/ClaudeCode数仓SDD/image2026-1-27_16-39-46.png)
> - [1 月 28 日 17:27 · 核豆案例的交付清单与后续建议](附件/ClaudeCode数仓SDD/image2026-1-28_17-27-59.png)
> - [1 月 29 日 11:46 · 调研文档生成后的四个交互选项](附件/ClaudeCode数仓SDD/image2026-1-29_11-46-53.png)
> - [1 月 29 日 12:04 · 选择创建项目级或个人级 Agent](附件/ClaudeCode数仓SDD/image2026-1-29_12-4-26.png)
