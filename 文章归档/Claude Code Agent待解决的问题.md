---
title: "Claude Code Agent待解决的问题"
platform: confluence
page_id: "81411316531"
page_version: 3
tags:
  - ClaudeCode
  - 数仓开发
---

# Claude Code Agent待解决的问题

先不考虑数栈有没有相关api可以调用，先基于目前的开发上线流程看看使用Claude Code开发目前缺乏哪些能力

## 场景1：假设有一块儿新的业务要开发指标

neverland建同步任务 -> 数栈配置stage的sa节点 上线 -> 数栈配置ods、dwd、dwb、dws的spark节点 上线

理论上，我想要的是给Agent一个neverland任务id，直接帮我完成stage层和ods层的开发工作，这里就缺了以下几个能力：

1\. 获取neverland beta环境里自动生成的stage和ods层代码  
<span style="color:rgb(255,0,0)">2. 指定创建SA或者spark节点</span>  
<span style="color:rgb(255,0,0)">3. 配置调度（这里有很多问题，数栈上传到gitlab上的内容没有依赖信息，我如果上线后需要调整依赖怎么看之前的依赖什么样，调整后的依赖什么样）</span>  
<span style="color:rgb(255,0,0)">4. 提交</span>  
<span style="color:rgb(255,0,0)">5. 直接通过spark执行sql而不是通过starrocks（kyuubi？这个没仔细研究过）</span>

另外dwd往后的节点是存在分域的，因此还需要：

<span style="color:rgb(255,0,0)">5. dwd、dwb、dws层提交到数栈的对应分域目录上</span>

理论上，来源需求都应该提kaptain且有在cf上有详细的需求文档，因此还需要：

6\.访问kaptain的能力  
7\.访问cf的能力（这个已经有了，但目前没法搜索，只能贴url给他）

## 场景2：数据同步任务

coreland数据同步工单 -> 创建同步任务，这个是非常模式化的工作，理论上可以全部交给claude code去做，除前面已经提过的能力，还需要以下能力：

8\.通过api从工单中抓取数据源、环境、表名等信息  
9\.通过api在neverland检索相关表  
10\.通过api完成neverland创建任务的表单填写，创建任务

后面就是重复场景一中stage、ods层上线所需要的能力了

## 场景3：tesseract小站数据同步

这个也是一个工单任务，与场景2的不同点在于多了一步metabase上的虚拟表创建，由于元数据同步有大概10分钟左右的延迟，所以虚拟表创建这一步不太好与前面的数据同步整合到一起

**标红的应该优先去做，不然日常工作脱离数栈无从谈起。**
