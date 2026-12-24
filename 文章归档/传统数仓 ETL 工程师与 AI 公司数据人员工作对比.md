---
title: "传统数仓 ETL 工程师与 AI 公司数据人员工作对比"
platform: confluence
page_id: "81508753613"
page_version: 1
tags:
  - 数仓
  - 数据工程
  - RAG
---

# 传统数仓 ETL 工程师与 AI 公司数据人员工作对比

## 核心思想变化

传统 ETL 工程师核心目标：<strong>保证数据可以稳定进入数仓，支撑业务分析</strong>。 AI 公司的数据人员核心目标：<strong>保障数据支撑模型、检索、智能体可靠运行，同时能够持续验证效果、证明系统运行良好</strong>。

## 工作维度对比表

| 维度 | 传统 ETL / 数仓工程 | AI 公司数据工作 |
| --- | --- | --- |
| 主要产物 | 明细层、汇总层、宽表、业务指标口径 | 训练 / 微调数据集、RAG 知识库、评测集、特征 & 行为数据、用户反馈闭环数据 |
| 典型目标 | 准时产出、数据正确、控制计算成本 | 模型输出准确、内容安全、链路可追溯、可迭代优化，同时管控成本与调用延迟 |
| 数据形态 | 订单、用户、日志等<strong>结构化数据为主</strong> | 文档、图片、音视频、多轮对话、Agent 工具调用轨迹 + 结构化业务数据；强调数据集版本可复现 |

> <strong>直观举例</strong> 传统 ETL：将商品、库存、价格原始数据加工，产出经营分析看板所用数据表。 AI 场景数据工作：除业务结构化数据外，还需要处理商品说明书、FAQ、业务规则文档；完成文档切片、去重、打标签、权限管控、版本管理，搭建 RAG 可检索知识库；同时收集用户提问、模型输出结果，标注回答正误、资料引用错误，产出评测数据集，形成模型迭代反馈闭环。

> [!note]- 批注｜同一个库存问题，怎样查出错误出在哪一步
> 假设看板上的库存是 8 件，问答却回答“已售罄”。先看两边是否查询同一商品、仓库和时间点；再看检索命中了哪个版本的规则，最后检查模型有没有按正确的库存字段作答。这样能区分数据过期、检索错误和回答错误。

## AI 公司内部数据相关岗位分工

大模型企业的数据工作已经做专业化拆分，这部分属于模型迭代的<strong>核心工作，并非边缘辅助工作</strong>，从头部企业招聘 JD 可以看到明确细分方向：

1. <strong>Human Data（人工数据集工程师）</strong>：处理人类标注、人类生成原始训练数据
2. <strong>RL Data（强化学习数据集工程师）</strong>：构建 RLHF 偏好排序数据集，服务奖励模型训练
3. <strong>Model Evaluations（模型评测工程师）</strong>：构建评测集，完成模型效果跑分、效果验证
4. <strong>Safeguards Data（安全风控数据工程师）</strong>：安全围栏数据集建设，负责有害内容识别、对齐风控（参考 Anthropic 岗位：Safeguards Data Engineer）
5. <strong>产品数据 / 增长分析</strong>：分析 AI 产品用户行为，统计任务成功率、Token 成本、用户留存，输出产品实验、模型优化的分析结论。

> [!note]- 批注｜岗位举例和实际分工要分开
> 文末岗位链接是原文举例。这里记录的是文章写作时的岗位描述，不代表招聘页面仍然有效，也不表示每家公司都按这几类岗位分工。

## 传统 ETL 能力的价值与能力升级方向

> 传统数仓 ETL 基本功依然具备极高价值：SQL、数据建模、任务调度、数据质量、数据治理、成本优化、系统稳定性，这些能力不会被 AI 替代，只是服务对象发生扩展。

### 需要补充的新增能力

1. 非结构化、多模态数据处理
2. 理解大模型、RAG、Agent 常见故障与失败模式
3. 数据集版本管理、评测体系建设
4. 高频反馈闭环建设（区别于传统日批报表模式）

### 数仓 / ETL 背景人员的最优升级路径

不需要直接上手训练大模型，优先补齐如下领域：

- RAG 全链路数据管道开发
- 非结构化数据加工处理
- LLM 场景下的数据质量与评测体系
- 向量检索、知识库权限过滤
- 大模型应用观测、效果评估

> [!note]- 批注｜把一次错误变成可复测的样本
> 保存用户原问、当时的商品与仓库、库存快照、命中文档版本和期望答案。更换规则或检索策略后，用同一组输入复测。相关实例见 [[《Agent评测白皮书》业务实践篇：美团闪购商家知识库的评测闭环与演进]]。

> 佐证：OpenAI Data Infrastructure 岗位招聘，依旧重点考察支撑研究、产品业务的底层数据基建能力，充分说明数据工程底层基本功依旧是核心。

### 参考链接

1. Anthropic 招聘主页：[https://www.anthropic.com/careers/jobs](https://link.wtturl.cn/?target=https%3A%2F%2Fwww.anthropic.com%2Fcareers%2Fjobs&scene=im&aid=497858&lang=zh)
2. Anthropic Safeguards Data Engineer 岗位：[https://job-boards.greenhouse.io/anthropic/jobs/5247446008](https://link.wtturl.cn/?target=https%3A%2F%2Fjob-boards.greenhouse.io%2Fanthropic%2Fjobs%2F5247446008&scene=im&aid=497858&lang=zh)
3. OpenAI Data Infrastructure 岗位：[https://openai.com/careers/software-engineer-data-infrastructure-san-francisco/](https://link.wtturl.cn/?target=https%3A%2F%2Fopenai.com%2Fcareers%2Fsoftware-engineer-data-infrastructure-san-francisco%2F&scene=im&aid=497858&lang=zh)
