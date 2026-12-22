---
title: "数栈SQL任务优化Agent"
platform: confluence
page_id: "81347226974"
page_version: 10
tags:
  - 数仓
  - Spark
  - SQL优化
  - Agent
---

# 数栈SQL任务优化Agent

agent 链接：[SQL优化助手 - Dify](https://agent-sit.qunhequnhe.com/explore/installed/8693eae6-de22-4587-93a0-1f7bcb19fbd2)

## 一、使用方式：

参数框中输入任务的applicaition_id，聊天框中刷入要优化的SQL语句即可

![SQL 优化助手的任务参数和对话框](附件/数栈SQL任务优化Agent/image2025-11-27_17-13-27.png)

因为有多个agent 运行时间会久一点，大概几分钟

## 二、构建过程

SQL任务优化，既然要优化，那就说明任务有问题，需要先诊断，而诊断就需要先获取任务的执行信息，在agent之前，数仓工程师一般会去spark的webUI界面去查看任务的执行信息，比如执行计划、每个stage的运行时长、输入输出的数据量等信息，根据信息去判断SQL存在的问题，然后进行优化。所以要搭一个SQL任务优化的agent，这些信息必须要输入给大模型。

然后就是让大模型根据输入的任务信息进行sql优化，但是当前的模型能力不足以根据提供的信息自动去分析任务存在的问题，还需要通过prompt、上下文等去引导大模型去分析

最后利用大模型的编程能力生成优化后的SQL代码

### 如何让大模型获取任务信息：

### 方式一：让大模型模拟人工操作，去spark web UI上去看

这里用了谷歌的 MCP server ，让大模型直接操作浏览器，并查看展示的信息

![通过浏览器 MCP 查看 Spark Web UI](附件/数栈SQL任务优化Agent/image2025-11-21_13-58-9.png)

问题：实在太慢了，而且获取的信息也不完整

### 方式二： 通过解析 spark eventlog 文件获取执行信息

数栈的eventlog任务日志文件存储在 HDFS上： /user/spark/applicationHistory，可以通过hadoop命令直接读取，但是日志文件内容太多了，很容易就超过大模型的输入token上限，送给大模型之前要先解析、裁剪，解析可以通过**[spark-history-server](https://github.com/KubedAI/spark-history-server)**提供的REST API获取解析后信息（API参数 ：[https://spark.apache.org/docs/latest/monitoring.html](https://spark.apache.org/docs/latest/monitoring.html)），裁剪主要是针对 task数量比较多的，只保留每个stage的Top 10 task。

获取的spark执行信息（json格式）

![裁剪后的 Spark 任务执行信息（JSON）](附件/数栈SQL任务优化Agent/image2025-11-21_17-56-55.png)

## 三、存在问题及解决

1、大模型在解决数据倾斜问题上缺乏思考能力，一遇到倾斜就加盐去盐，实际上很多倾斜并非是倾斜key导致，比如 dm_settle_period_end_arr_detail 只有广播join，纯粹是数据量大（4000万），并行度不够（2个task处理），导致单个task运行时间过久。

2、大模型在解决问题时更倾向于使用自身模型的能力去解决，而非借鉴知识库中提供的解决方案，比如 对多count distinct导致的数据膨胀问题，

大模型一开始给的解决方案如下：每个count distinct独立计算，最后union在一起，实际上相当于是手动实现数据膨胀了。。

![各维度分别计算再合并的初始方案](附件/数栈SQL任务优化Agent/image2025-11-26_15-13-1.png)

解决办法：把解决方案直接写进prompt里：聚合操作优化点分析：识别是否存在多个Count Distinct操作导致的Expand算子数据膨胀问题（解决方案：改变聚合计算方式，核心思想：不要在一个GROUP BY中计算所有维度组合，而是先按最细粒度聚合，再在应用层或后续SQL中组合。）

![提示词调整后的聚合方案](附件/数栈SQL任务优化Agent/image2025-11-26_15-15-47.png)

这样就合理了。

### 数据倾斜的定位：

为了减少大模型的幻觉因素，倾斜的判断由脚本进行判断，判断的条件如下：单stage运行时长大于2分钟，且stage内最长task/中位数task>5倍，且stage内最长task运行时长大于2分钟，输出该stage和运行时长top5的task。

测试，以数据大群公告挂的  **dw_flw_wt_custom_new_order_s_d 这个任务为例：**

![数据倾斜告警示例](附件/数栈SQL任务优化Agent/image2025-11-27_14-47-6.png)

大模型给的分析结果：

![SQL 优化助手的倾斜分析结果](附件/数栈SQL任务优化Agent/image2025-11-27_14-48-58.png)

探查一下表 ods_coc_order_info_s_d的数据： join key——org_id 确实分布不均匀

![订单信息表中 org_id 的数据分布](附件/数栈SQL任务优化Agent/image2025-11-27_14-51-12.png)

从结果看，对于简单的任务，大模型可以根据倾斜的stage和task准确的定位倾斜的SQL片段。

## 附件归档（正文未引用）

- [image2025-11-21_18-0-42.png](附件/数栈SQL任务优化Agent/image2025-11-21_18-0-42.png)
- [image2025-11-21_18-1-20.png](附件/数栈SQL任务优化Agent/image2025-11-21_18-1-20.png)
- [image2025-11-21_18-2-7.png](附件/数栈SQL任务优化Agent/image2025-11-21_18-2-7.png)
