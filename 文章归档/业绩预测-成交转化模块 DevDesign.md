---
title: "< 业绩预测-成交转化模块 >dev_design"
platform: confluence
page_id: "81162544844"
page_version: 27
tags:
  - 数仓
  - 业绩预测
  - 成交转化
  - DevDesign
---

# 业绩预测-成交转化模块 DevDesign

> [!note] 批注｜一笔回款能同时出现在几个指标里？
> 假设某客户上月底没有符合条件的商机，本月有 2 次符合条件的拜访、1 次沟通，另有 1 笔新签回款。按同一统计层级看，拜访客户数是 1，拜访次数是 2。这个客户还可以同时计入「拜访且回款」和「沟通且回款」。要看当月共有多少客户回款，直接看 [[#当月回款]]，不能把不同渠道的回款客户数相加。

[[#一、User Story]] · [[#二、总线矩阵]] · [[#三、模型设计]] · [[#四、稳定性相关]] · [[#五、风险相关]] · [[#六、预计耗时]] · [[#七、会议记录]]

## 一、User Story

有userstory的，按以下格式填，没userstory的，要先写了然后填这里

| User Story |
| --- |
| [本次需求：](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=80899180688)[1.业绩预测-成交转化模块](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=81151725551) |

userstory写：

1. 用户希望从数仓里获取什么指标，获取这些指标的时候，考虑通过哪些维度上卷、筛选
2. 用户认为这个指标具有什么价值（不能简单写老板要之类的话，需要描述清楚老板为什么要；能对齐需求方文档的，贴文档链接，并且写明对齐的是其中哪一条的价值）
3. 用户认为数仓目前有什么支持不到位的地方（是表没同步过来，还是标签没做好，还是粒度太细了）

## 二、总线矩阵

1. 矩阵名，写业务过程，优先考虑对齐已有业务过程，而非擅自增加业务过程；可以提出新加业务过程，也是在评审后，增加进《业务过程目录》里
2. 矩阵的行，写粒度和选取的事实。粒度一般是沿用核心ods表的粒度，以此而言一般一个事实也只在数仓有一个“明细层的表”。轻易不要做任何上卷，就维持ods的粒度，有例外的话，补充此例外案例进《例外实践》里，给后世做参照
3. 矩阵的列，写维度。冷僻字段不算维度（那啥叫冷僻呢？本业务过程里其它事实没讨论的，算业务过程内冷僻；所有业务过程里都罕见讨论的，算全局冷僻）。标识清楚是常用维度还是冷僻维度，常用维度务必保证维度一致性

总线矩阵的图例见：[维度和事实的界限](https://cf.qunhequnhe.com/pages/viewpage.action?pageId=80867346165)

**业务过程**：各渠道线索输出后，从领取到丢库 or 成交之间的一系列过程的数据收集和指标统计

**公共维度**

| 业务过程 | 客户 | 客户负责人 | 客户负责人部门 | 创建时间（create_time） | 地理位置（国家、省份、城市、街道） | 订单 | 商品 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 拜访客户 | √ | √ | √ | √ | √ |  |  |
| 与客户沟通 | √ | √ | √ | √ | √ |  |  |
| xdr线索输送转化 |  |  |  |  |  |  |  |
| 订单成交 | √ | √ | √ | √ | √ | √ | √ |

> [!note]- 批注｜怎样看矩阵里的空格
> 勾选表示原文把该维度列在这个业务过程下。`xdr线索输送转化` 这一行没有勾选，不能据此断定线索无法关联客户。下面列出各行对应的来源表，原表最右侧另有一列未命名的空白格。

### 拜访客户

- `ods_mongofxiaokedata_advancedoutrecordobjdata_s_d`（拜访明细）
- `dwd_mrkt_fxk_account_info_s_d`(纷享销客中每日全量客户数据)
- `dwb_mrkt_fxk_user_s_d`(纷享销客-员工表)
- `dwd_mrkt_newopportunity_salesstage_s_d`(商机阶段变更表)

### 与客户沟通

- `dwd_mrkt_fxk_account_info_s_d`(fxxk中每日全量客户数据，维表)
- `ods_mongofxiaokedata_salesrecordobjdata_s_d`（沟通明细）
- `dwd_mrkt_fxk_user_department_s_d`（纷享销客用户及归属部门组织架构表）
- `dim_dimension_chs`(枚举取值维表)

### xdr线索输送转化

- `dwd_mrkt_fxk_user_department_s_d`（纷享销客用户及归属部门组织架构表）
- `dwb_mrkt_kuboss_leads_presales_process_s_d`
    - `kdw_log.dwd_log_kuboss_leads_event_action`（埋点表，取相关字段）
- `dwd_mrkt_fxk_account_info_s_d`(fxxk中每日全量客户数据，维表)
- `dwd_mrkt_kuboss_user_leads_s_d`(kuboss线索基础表)

### 订单成交

- `dwb_trd_new_pay_bills_s_d`

b端

- `dwd_trd_pay_bills_s_d`（新签回款信息表）

c端：

- `dwd_trd_toc_salesorder_info_s_d`（C端专业会员订单明细）
- `dwd_mrkt_fxk_user_department_s_d`（纷享销客用户及归属部门组织架构表）

## 三、模型设计

### 1、知识文档

写devdesign之前，就应该把知识文档里的线上数据源、ER图、业务说明这几部分写清楚。因为没研究清楚这块的业务知识，就搞不清楚如何设计模型

每次的数据建模的开发/迭代，一定是会引起知识文档的变动的，所以一定会更新知识文档

devdesign写完后，需要在知识文档里的“devdesign历史”里填上此devdesign链接

（知识文档怎么写，不在这里讨论）

### 2、模型设计

#### 2.1、关系图

仿ER关系图，画清楚表、连接字段、1N关系

![ER图-业绩预测成交转化](附件/业绩预测-成交转化模块/ER图-业绩预测成交转化.png)

[打开可编辑的 ER 图（draw.io，第 2 版）](附件/业绩预测-成交转化模块/ER图-业绩预测成交转化.drawio)

> [!note]- 批注｜从图里的明细追到回款
> 图左上是拜访，左中是沟通，左下是线索。`wq_id`、`sales_record_id` 和 `leads_id` 分别标识这三类记录；右侧新签订单用 `order_no` 标识订单，各路数据通过客户标识 `fxk_id` 关联。商机表用来区分客户上月底是否有商机。
>
> 图中输出框写的是 `dws_····`，并把两类客户的指标合写成了不带前缀的字段名。下方模型表写的是 `dm` 层，另列 `sales_name`，并用 `no_opportunity_` 和 `opportunity_` 区分多数指标。图和字段表的详略不同，下面按原字段表逐行保留。

#### 2.2、模型表

每个表都分为表级别和字段级别

表级别：生命周期，层名，域名，i/s/a/z，刷新周期，表名

字段级别：（用表格的形式，可以不贴ddl，但不能只贴ddl）

| 表名 | 中文名 | 层名 | 域名 | i/s/a/z | 刷新周期 | 生命周期（天） | 取值方式（埋点表/上游表） |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `dm_sa_81151725551_mrkt_fxk_predict_cnt_s_d` |  | dm | 线索域 | s | 1天/次 | 3650 | 见ER图 / 下文字段中来源表 |

**字段级别**：`dm_sa_81151725551_mrkt_fxk_predict_cnt_s_d`

[[#统计月份与组织层级]] · [[#拜访客户与次数]] · [[#沟通客户与次数]] · [[#SQL 客户数]] · [[#当月拜访且当月回款]] · [[#当月沟通且当月回款]] · [[#当月输出且当月回款]] · [[#当月回款]]

> [!note] 批注｜字段表的读法
> 前 8 个字段描述月份、汇总层级、部门和销售，其余 33 个字段是统计指标。原表把共用的「来源表」跨行合并，这里把每组的来源、筛选条件和关联方式放在该组字段旁。指标行的「取值方式」原列为空，公式来自「备注」。金额的单位是分，字段名中的 `amont` 沿用原拼写。

##### 统计月份与组织层级

| 字段名 | 字段类型 | 中文名 | 取值方式 | 来源表 | 备注 |
| --- | --- | --- | --- | --- | --- |
| `stat_month` | STRING | 时间统计粒度（月） | 当前时间所在月 |  | `SUBSTRING(ds, 1, 6)` |
| `stat_level` | STRING | 统计粒度 | 根据统计维度自定义取值，区分统计粒度 |  | 取分组最小级别，分组示例见下文 |
| `level1_name` | STRING | 一级部门 | 直接取值 | 见下方两张负责人表 | 见负责人关联条件 |
| `level2_name` | STRING | 二级部门 | 直接取值 | 见下方两张负责人表 | 见负责人关联条件 |
| `level3_name` | STRING | 三级部门 | 直接取值 | 见下方两张负责人表 | 见负责人关联条件 |
| `level4_name` | STRING | 四级部门 | 直接取值 | 见下方两张负责人表 | 见负责人关联条件 |
| `level5_name` | STRING | 五级部门 | 直接取值 | 见下方两张负责人表 | 见负责人关联条件 |
| `sales_name` | STRING | 销售名字（花名） | 直接取值 | 见下方两张负责人表 | 见负责人关联条件 |

**`stat_level`：取分组最小级别**

- 如按照1级部门分组，`stat_level='1'`
- 按照1级部门、2级部门分组，`stat_level='2'`
- 按照1级部门、2级部门、3级部门分组，`stat_level='3'`
- 按照1级部门、2级部门、3级部门、4级部门，`stat_level='4'`
- 按照1级部门、2级部门、3级部门、4级部门、5级部门，`stat_level=‘5’`
- 按照1级部门、2级部门、3级部门、4级部门、5级部门，销售名字，`stat_level=‘sales’’`

> [!note]- 批注｜不要对不同汇总层级求和
> 同一笔回款可能既计入一级部门，也计入所属二级部门和销售个人。比较二级部门时，先限定 `stat_level = '2'`。最后两条示例中的弯引号及多出的引号来自原文；若写成 SQL 字符串，应使用成对的半角单引号，如 `'5'`、`'sales'`。

**来源表**：`dwb_mrkt_fxk_user_s_d`、`dwd_mrkt_fxk_user_department_s_d`

**负责人关联条件（原文折叠内容）**

通过创建时间和负责人名称 2个条件关联，

**调整dwb_mrkt_fxk_advancedoutrecord_s_d，新增23年以前的拜访人部门信息**

```sql
-- 拜访当日负责人信息
LEFT JOIN (
    SELECT
        *
    FROM kdw_dw.dwb_mrkt_fxk_user_s_d
    WHERE ds >= '20230101'
    AND is_new_application = TRUE
) AS usr_ehr_ldap
ON wq.`owner` = usr_ehr_ldap.open_user_id
AND CASE WHEN DATE_FORMAT(wq.checkins_time, 'yyyyMMdd') >= '20230101' THEN DATE_FORMAT(wq.checkins_time, 'yyyyMMdd') ELSE '20230101' END = usr_ehr_ldap.ds
```

```sql
-- 跟进记录负责人当日信息 --无需处理
LEFT JOIN (
    SELECT DISTINCT
        open_user_id
        , ldap AS `owner_ldap`
        , user_name AS `sales_record_owner_fxk_name`
        , level1_name_oa AS `owner_level1_name_oa`
        , level2_name_oa AS `owner_level2_name_oa`
        , level3_name_oa AS `owner_level3_name_oa`
        , level4_name_oa AS `owner_level4_name_oa`
        , level5_name_oa AS `owner_level5_name_oa`
        , org_charge
        , ds
    FROM kdw_dw.dwd_mrkt_fxk_user_department_s_d
    WHERE ds <= '${ds}'
) AS fxk_owner
ON tmp.`owner` = fxk_owner.open_user_id
AND CASE WHEN TO_CHAR(tmp.created_time, 'yyyymmdd') >= '20200921' THEN TO_CHAR(tmp.created_time, 'yyyymmdd') ELSE '20200921' END = fxk_owner.ds
```

> [!note]- 批注｜负责人按哪一天匹配
> 文字写的是「创建时间和负责人名称」，两段 SQL 实际都用 `owner` 对 `open_user_id`，再匹配分区。拜访用签到日，早于 2023-01-01 的记录取 2023-01-01 的快照；沟通用创建日，早于 2020-09-21 的记录取 2020-09-21 的快照。更早的记录因此不能直接当成当日部门。
>
> 第二段使用 `${ds}`，后面的业务筛选使用 `${bdp.system.bizdate}`。文中未说明两者是否始终取同一天。

##### 拜访客户与次数

**来源表**：`dwb_mrkt_fxk_advancedoutrecord_s_d` **LEFT JOIN** `dwb_mrkt_fxk_newopportunity_s_d`

> [!example]+ 原文｜拜访客户与次数的筛选条件与关联方式
> 判断客户上月底是否有商机逻辑
>
> ```sql
> CASE WHEN sales_status_chs = '进行中' THEN TRUE ELSE FALSE END AS is_opportunity
> ```
>
> `dwb_mrkt_fxk_advancedoutrecord_s_d`
>
> 根据指标定义筛选数据
>
> ```sql
> WHERE ds = '${bdp.system.bizdate}'
> AND checkins_time IS NOT NULL
> AND check_out_time IS NOT NULL
> AND check_type_name NOT LIKE '%协访%'
> AND staff_visit_type NOT IN ('主管拜访', '主管协访')
> AND FORMAT_DATETIME(checkins_time, 'yyyyMM') = SUBSTRING(ds, 1, 6)
> ```
>
> **LEFT JOIN** `dwb_mrkt_fxk_newopportunity_s_d`
>
> 根据指标定义筛选数据
>
> ```sql
> WHERE ds = DATE_FORMAT(LAST_DAY(ADD_MONTHS(CURRENT_DATE, -1)), 'yyyyMMdd')
> AND sales_status_chs = '进行中'
> AND life_status_chs <> '作废'
> AND opp_name NOT LIKE '%测试%'
> AND DATE_FORMAT(stg_changed_time, 'yyyyMM') >= '20230715'
> ```
>
> (关联条件) `fxk_id = fxk_id`

| 字段名 | 字段类型 | 中文名 | 备注（计算表达式） |
| --- | --- | --- | --- |
| `no_opportunity_visited_customer_cnt` | BIGINT | 上月底无商机客户在本月拜访客户数(不含协访) | `COUNT(DISTINCT CASE WHEN is_opportunity = FALSE THEN fxk_id END)` |
| `opportunity_visited_customer_cnt` | BIGINT | 上月底有商机客户在本月拜访客户数(不含协访) | `COUNT(DISTINCT CASE WHEN is_opportunity = TRUE THEN fxk_id END)` |
| `no_opportunity_visit_num` | BIGINT | 上月底无商机客户在本月拜访次数(不含协访) | `COUNT(CASE WHEN is_opportunity = FALSE THEN wq_id END)` |
| `opportunity_visit_num` | BIGINT | 上月底有商机客户在本月拜访次数(不含协访) | `COUNT(CASE WHEN is_opportunity = TRUE THEN wq_id END)` |
| `no_opportunity_effective_visited_customer_cnt` | BIGINT | 上月底无商机客户在本月有效拜访客户数(不含协访) | `COUNT(DISTINCT CASE WHEN is_effective_visit = TRUE AND is_opportunity = FALSE THEN fxk_id END)` |
| `opportunity_effective_visited_customer_cnt` | BIGINT | 上月底有商机客户在本月有效拜访客户数(不含协访) | `COUNT(DISTINCT CASE WHEN is_effective_visit = TRUE AND is_opportunity = TRUE THEN fxk_id END)` |
| `no_opportunity_effective_visit_num` | BIGINT | 上月底无商机客户在本月有效拜访次数(不含协访) | `COUNT(CASE WHEN is_effective_visit = TRUE AND is_opportunity = FALSE THEN wq_id END)` |
| `opportunity_effective_visit_num` | BIGINT | 上月底有商机客户在本月有效拜访次数(不含协访) | `COUNT(DISTINCT CASE WHEN is_effective_visit = TRUE AND is_opportunity = TRUE THEN wq_id END)` |

> [!note]- 批注｜左关联未匹配时怎样算「无商机」
> 假设开头的客户在商机侧没有符合条件的记录。若先做左关联，再对右表的 `sales_status_chs` 执行原文的 `CASE`，空值会走 `ELSE FALSE`，客户会计入无商机组。若先在右表算好标记再左关联，未匹配行的标记是 `NULL`，既不等于 `TRUE`，也不等于 `FALSE`。片段没有展示执行顺序，核对实际任务时要看标记在哪一步生成。

> [!note]- 批注｜怎样认定一次有效拜访
> 图中的 `is_effective_visit` 有三个备选条件，满足一个就标记为有效。图上部分文字被框宽截断，以下按可编辑图里的字段内容展开：
>
> ```sql
> CASE
>     WHEN content_text IN ('直销外勤拜访', '直销商空外勤拜访', '客户拜访', '外勤签到', 'Fieldwork Sign-in', '会销展会沙龙签到', '会销、沙龙签到', '会销展会沙龙')
>     OR DATEDIFF(TO_DATE(stg_changed_date, 'yyyy-MM-dd'), TO_DATE(checkins_time, 'yyyy-MM-dd')) <= 2
>     OR is_effective_checkout = '有效'
>     THEN TRUE
>     ELSE FALSE
> END AS is_effective_visit
> ```
>
> 图里关联商机阶段变更时还要求变更时间不早于签到时间。若单独使用上面的日期差条件，负数也会满足「不超过 2 天」。

> [!warning] 原文疑点｜商机快照和计次逻辑
> 原文 6 组商机条件都把 `yyyyMM` 格式的年月与 8 位的 `20230715` 比较。若要按日或按月截断，边界并不相同，需先确认口径。快照日期由 `CURRENT_DATE` 推算，跨月补跑时还要核对它与业务日期是否属于同一个月。
>
> 有商机的有效拜访客户数一行把 `TRUE THEN` 连写成了 `truethen`，上表仅拆开关键字。有商机的有效拜访次数用了 `DISTINCT wq_id`，无商机的对应次数没去重。如果同一条拜访关联到多条商机，两个口径对重复行的处理不同。

##### 沟通客户与次数

> [!quote]- 原文已划除｜沟通记录的历史取数说明
> - ~~`dwb_mrkt_fxk_salesrecord_info_s_d`~~
>     - ~~`dwd_mrkt_fxk_user_department_s_d`~~
>         - ~~`dim_ehr_organization_s_d`~~
>             - ~~`dwb_usr_ehr_ldap_user_s_d`~~
> - ~~沐慈给了个表~~
> - ~~`dwb_usr_ehr_ldap_user_s_d`~~
>     - ~~`dwb_usr_ehr_user_s_d`~~
>     - ~~`dwd_usr_ehr_employees_udtf_s_d`~~
>         - ~~`ods_apiehr_employees_s_d`~~
> - ~~已验证：可用org_charge字段作为表示负责人是不是mgr，且在dwb表中别名为owner_org_charge~~

**来源表**：`dwb_mrkt_fxk_salesrecord_info_s_d` **LEFT JOIN** `dwb_mrkt_fxk_newopportunity_s_d`

> [!example]- 原文｜沟通客户与次数的筛选条件与关联方式
> 判断客户上月底是否有商机逻辑
>
> ```sql
> CASE WHEN sales_status_chs = '进行中' THEN TRUE ELSE FALSE END AS is_opportunity
> ```
>
> `dwb_mrkt_fxk_salesrecord_info_s_d`
>
> 根据指标定义筛选数据
>
> ```sql
> WHERE ds = '${bdp.system.bizdate}'
> AND communication_type_chs <> '无效建联'
> AND owner_org_charge != '是'
> AND FORMAT_DATETIME(checkins_time, 'yyyyMM') = SUBSTRING(ds, 1, 6)
> ```
>
> **LEFT JOIN** `dwb_mrkt_fxk_newopportunity_s_d`
>
> 根据指标定义筛选数据
>
> ```sql
> WHERE ds = DATE_FORMAT(LAST_DAY(ADD_MONTHS(CURRENT_DATE, -1)), 'yyyyMMdd')
> AND sales_status_chs = '进行中'
> AND life_status_chs <> '作废'
> AND opp_name NOT LIKE '%测试%'
> AND DATE_FORMAT(stg_changed_time, 'yyyyMM') >= '20230715'
> ```
>
> (关联条件) `fxk_id = fxk_id`

| 字段名 | 字段类型 | 中文名 | 备注（计算表达式） |
| --- | --- | --- | --- |
| `no_opportunity_record_customer_cnt` | BIGINT | 上月底无商机客户在本月沟通客户数 | `COUNT(DISTINCT CASE WHEN is_opportunity = FALSE THEN fxk_id END)` |
| `opportunity_record_customer_cnt` | BIGINT | 上月底有商机客户在本月沟通客户数 | `COUNT(DISTINCT CASE WHEN is_opportunity = TRUE THEN fxk_id END)` |
| `no_opportunity_record_num` | BIGINT | 上月底无商机客户在本月沟通次数 | `COUNT(CASE WHEN is_opportunity = FALSE THEN sales_record_id END)` |
| `opportunity_record_num` | BIGINT | 上月底有商机客户在本月沟通次数 | `COUNT(CASE WHEN is_opportunity = TRUE THEN sales_record_id END)` |

> [!warning]- 原文疑点｜沟通发生在哪个月
> 沟通和「沟通且回款」都按 `checkins_time` 判断月份。前面的负责人关联却取 `tmp.created_time`，图中的沟通明细写的是 `create_time`。先核对沟通表的实际字段和业务含义，不能把签到时间直接当成沟通时间。原文划掉了主管标识的说明，但筛选中仍保留 `owner_org_charge != '是'`。

##### SQL 客户数

**来源表**：`kdw_dw.dwb_mrkt_kuboss_leads_process_deal_extend_s_d`

```sql
WHERE ds = '${bdp.system.bizdate}'
AND is_sql = TRUE
AND FORMAT_DATETIME(sql_created_time, 'yyyyMM') = SUBSTRING(ds, 1, 6)
```

| 字段名 | 字段类型 | 中文名 | 备注（计算表达式） |
| --- | --- | --- | --- |
| `sql_customer_cnt` | BIGINT | SQL客户数 | `COUNT(DISTINCT fxk_id)` |

> [!note]- 批注｜哪些线索算 SQL 客户
> ER 图中 `leadsCustomerType` 的 1、2、3、4、5 分别对应「SQL商机20%」「SQL商机0%」「直销潜客」「电销潜客」「SQL商机20%-个人抬头」，仅 1、2、5 标记 `is_sql = TRUE`。同一客户在同一个统计组里有多条符合条件的线索，也只计 1 个客户。
>
> 图里线索临时表写 `sql_create_time`，上游埋点换算及字段表的筛选则写 `sql_created_time`，两种拼写都保留。

##### 当月拜访且当月回款

**来源表**：`kdw_finance.dwb_trd_newsign_order_s_d` **INNER JOIN** `dwb_mrkt_fxk_advancedoutrecord_s_d` **LEFT JOIN** `dwb_mrkt_fxk_newopportunity_s_d`

> [!example]- 原文｜当月拜访且当月回款的筛选条件与关联方式
> `kdw_finance.dwb_trd_newsign_order_s_d`
>
> ```sql
> WHERE ds = '${bdp.system.bizdate}'
> AND FORMAT_DATETIME(firstpay_time, 'yyyyMM') = SUBSTRING(ds, 1, 6)
> ```
>
> **INNER JOIN** `dwb_mrkt_fxk_advancedoutrecord_s_d`
>
> 根据指标定义筛选数据
>
> ```sql
> WHERE ds = '${bdp.system.bizdate}'
> AND checkins_time IS NOT NULL
> AND check_out_time IS NOT NULL
> AND check_type_name NOT LIKE '%协访%'
> AND staff_visit_type NOT IN ('主管拜访', '主管协访')
> AND FORMAT_DATETIME(checkins_time, 'yyyyMM') = SUBSTRING(ds, 1, 6)
> ```
>
> (关联条件) `fxk_id = fxk_id`
>
> **LEFT JOIN** `dwb_mrkt_fxk_newopportunity_s_d`
>
> 根据指标定义筛选数据
>
> ```sql
> WHERE ds = DATE_FORMAT(LAST_DAY(ADD_MONTHS(CURRENT_DATE, -1)), 'yyyyMMdd')
> AND sales_status_chs = '进行中'
> AND life_status_chs <> '作废'
> AND opp_name NOT LIKE '%测试%'
> AND DATE_FORMAT(stg_changed_time, 'yyyyMM') >= '20230715'
> ```
>
> (关联条件) `fxk_id = fxk_id`

| 字段名 | 字段类型 | 中文名 | 备注（计算表达式） |
| --- | --- | --- | --- |
| `no_opportunity_visited_and_pay_monthly_customer_cnt` | BIGINT | 上月底无商机客户且当月拜访当月回款客户数 | `COUNT(DISTINCT CASE WHEN is_opportunity = FALSE THEN fxk_id END)` |
| `opportunity_visited_and_pay_monthly_customer_cnt` | BIGINT | 上月底有商机客户且当月拜访当月回款客户数 | `COUNT(DISTINCT CASE WHEN is_opportunity = TRUE THEN fxk_id END)` |
| `no_opportunity_visited_and_pay_monthly_amont` | DOUBLE | 上月底无商机客户且当月拜访当月回款金额 | `SUM(CASE WHEN is_opportunity = FALSE THEN total_pay_amount END)`（单位：分） |
| `opportunity_visited_and_pay_monthly_amont` | DOUBLE | 上月底有商机客户且当月拜访当月回款金额 | `SUM(CASE WHEN is_opportunity = TRUE THEN total_pay_amount END)`（单位：分） |
| `no_opportunity_effective_visited_and_pay_monthly_customer_cnt` | BIGINT | 上月底无商机客户且当月有效拜访当月回款客户数 | `COUNT(DISTINCT CASE WHEN is_effective_visit = TRUE AND is_opportunity = FALSE THEN fxk_id END)` |
| `opportunity_effective_visited_and_pay_monthly_customer_cnt` | BIGINT | 上月底有商机客户且当月有效拜访当月回款客户数 | **原文缺值**：`COUNT(DISTINCT CASE WHEN is_effective_visit = TRUE AND is_opportunity = THEN fxk_id END)` |
| `no_opportunity_effective_visited_and_pay_monthly_amont` | DOUBLE | 上月底无商机客户且当月有效拜访当月回款金额 | `SUM(CASE WHEN is_effective_visit = TRUE AND is_opportunity = FALSE THEN total_pay_amount END)`（单位：分） |
| `opportunity_effective_visited_and_pay_monthly_amont` | DOUBLE | 上月底有商机客户且当月有效拜访当月回款金额 | `SUM(CASE WHEN is_effective_visit = TRUE AND is_opportunity = TRUE THEN total_pay_amount END)`（单位：分） |

> [!warning] 原文缺值｜有商机且有效拜访的回款客户数
> `opportunity_effective_visited_and_pay_monthly_customer_cnt` 的原式在 `is_opportunity =` 后直接接了 `THEN`，不能直接执行。按中文名和相邻金额公式推测缺的是 `TRUE`，但原文没有给出，表中未代填。

> [!note] 批注｜为什么客户数对了，回款金额却可能翻倍
> 沿用开头的客户。假设唯一一笔回款是 10,000 分，客户没有匹配的商机记录，左关联后标记为无商机。如果直接按 `fxk_id` 把这笔回款与两条拜访明细关联，结果就有两行。去重后仍是 1 个客户，但直接求和会得到 20,000 分。核对时可先看同一 `order_no` 在关联前后各出现多少次，再确认每笔回款应归给谁。原文没给出完整聚合 SQL，不能据此断定线上已经重复计算。

##### 当月沟通且当月回款

**来源表**：`kdw_finance.dwb_trd_newsign_order_s_d` **INNER JOIN** `dwb_mrkt_fxk_salesrecord_info_s_d` **LEFT JOIN** `dwb_mrkt_fxk_newopportunity_s_d`

> [!example]- 原文｜当月沟通且当月回款的筛选条件与关联方式
> `kdw_finance.dwb_trd_newsign_order_s_d`
>
> ```sql
> WHERE ds = '${bdp.system.bizdate}'
> AND FORMAT_DATETIME(firstpay_time, 'yyyyMM') = SUBSTRING(ds, 1, 6)
> ```
>
> **INNER JOIN** `dwb_mrkt_fxk_salesrecord_info_s_d`
>
> ```sql
> WHERE ds = '${bdp.system.bizdate}'
> AND communication_type_chs <> '无效建联'
> AND owner_org_charge != '是'
> AND FORMAT_DATETIME(checkins_time, 'yyyyMM') = SUBSTRING(ds, 1, 6)
> ```
>
> (关联条件) `fxk_id = fxk_id`
>
> **LEFT JOIN** `dwb_mrkt_fxk_newopportunity_s_d`
>
> ```sql
> WHERE ds = DATE_FORMAT(LAST_DAY(ADD_MONTHS(CURRENT_DATE, -1)), 'yyyyMMdd')
> AND sales_status_chs = '进行中'
> AND life_status_chs <> '作废'
> AND opp_name NOT LIKE '%测试%'
> AND DATE_FORMAT(stg_changed_time, 'yyyyMM') >= '20230715'
> ```
>
> (关联条件) `fxk_id = fxk_id`

| 字段名 | 字段类型 | 中文名 | 备注（计算表达式） |
| --- | --- | --- | --- |
| `no_opportunity_record_and_pay_monthly_customer_cnt` | BIGINT | 上月底无商机客户且当月沟通当月回款客户数 | `COUNT(DISTINCT CASE WHEN is_opportunity = FALSE THEN fxk_id END)` |
| `opportunity_record_and_pay_monthly_customer_cnt` | BIGINT | 上月底有商机客户且当月沟通当月回款客户数 | `COUNT(DISTINCT CASE WHEN is_opportunity = TRUE THEN fxk_id END)` |
| `no_opportunity_record_and_pay_monthly_amont` | DOUBLE | 上月底无商机客户且当月沟通当月回款金额 | `SUM(CASE WHEN is_opportunity = FALSE THEN total_pay_amount END)`（单位：分） |
| `opportunity_record_and_pay_monthly_amont` | DOUBLE | 上月底有商机客户且当月沟通当月回款金额 | `SUM(CASE WHEN is_opportunity = TRUE THEN total_pay_amount END)`（单位：分） |

> [!note]- 批注｜同月发生不等于先沟通后回款
> 这里分别把首次回款时间和沟通侧的时间限制在同一统计月，再按客户关联。原条件没有比较两者的先后。例如 5 日回款、20 日沟通，也可能同时满足这两组筛选。

##### 当月输出且当月回款

**来源表**：`kdw_finance.dwb_trd_newsign_order_s_d` **INNER JOIN** `kdw_dw.dwb_mrkt_kuboss_leads_process_deal_extend_s_d` **LEFT JOIN** `dwb_mrkt_fxk_newopportunity_s_d`

> [!example]- 原文｜当月输出且当月回款的筛选条件与关联方式
> `kdw_finance.dwb_trd_newsign_order_s_d`
>
> ```sql
> WHERE ds = '${bdp.system.bizdate}'
> AND FORMAT_DATETIME(firstpay_time, 'yyyyMM') = SUBSTRING(ds, 1, 6)
> ```
>
> **INNER JOIN** `kdw_dw.dwb_mrkt_kuboss_leads_process_deal_extend_s_d`
>
> ```sql
> WHERE ds = '${bdp.system.bizdate}'
> AND is_sql = TRUE
> AND FORMAT_DATETIME(sql_created_time, 'yyyyMM') = SUBSTRING(ds, 1, 6)
> ```
>
> (关联条件) `fxk_id = fxk_id`
>
> **LEFT JOIN** `dwb_mrkt_fxk_newopportunity_s_d`
>
> ```sql
> WHERE ds = DATE_FORMAT(LAST_DAY(ADD_MONTHS(CURRENT_DATE, -1)), 'yyyyMMdd')
> AND sales_status_chs = '进行中'
> AND life_status_chs <> '作废'
> AND opp_name NOT LIKE '%测试%'
> AND DATE_FORMAT(stg_changed_time, 'yyyyMM') >= '20230715'
> ```
>
> (关联条件) `fxk_id = fxk_id`

| 字段名 | 字段类型 | 中文名 | 备注（计算表达式） |
| --- | --- | --- | --- |
| `no_opportunity_output_and_pay_monthly_customer_cnt` | BIGINT | 上月底无商机客户且当月输出当月回款客户数 | `COUNT(DISTINCT CASE WHEN is_opportunity = FALSE THEN fxk_id END)` |
| `opportunity_output_and_pay_monthly_customer_cnt` | BIGINT | 上月底有商机客户且当月输出当月回款客户数 | `COUNT(DISTINCT CASE WHEN is_opportunity = TRUE THEN fxk_id END)` |
| `no_opportunity_output_and_pay_monthly_amont` | DOUBLE | 上月底无商机客户且输出当月回款金额 | `SUM(CASE WHEN is_opportunity = FALSE THEN total_pay_amount END)`（单位：分） |
| `opportunity_output_and_pay_monthly_amont` | DOUBLE | 上月底有商机客户且输出当月回款金额 | `SUM(CASE WHEN is_opportunity = TRUE THEN total_pay_amount END)`（单位：分） |

> [!note]- 批注｜这里的「输出」取哪类线索
> 关联的是标记为 `is_sql = TRUE`、且在本月产生的线索。这里按客户匹配本月回款，没有要求某一条线索和某一笔订单一一对应。

##### 当月回款

**来源表**：`dwb_trd_newsign_order_s_d` **LEFT JOIN** `dwb_mrkt_fxk_newopportunity_s_d`

> [!example]- 原文｜当月回款的筛选条件与关联方式
> `dwb_trd_newsign_order_s_d`
>
> ```sql
> WHERE ds = '${bdp.system.bizdate}'
> AND FORMAT_DATETIME(firstpay_time, 'yyyyMM') = SUBSTRING(ds, 1, 6)
> ```
>
> **LEFT JOIN** `dwb_mrkt_fxk_newopportunity_s_d`
>
> ```sql
> WHERE ds = DATE_FORMAT(LAST_DAY(ADD_MONTHS(CURRENT_DATE, -1)), 'yyyyMMdd')
> AND sales_status_chs = '进行中'
> AND life_status_chs <> '作废'
> AND opp_name NOT LIKE '%测试%'
> AND DATE_FORMAT(stg_changed_time, 'yyyyMM') >= '20230715'
> ```
>
> (关联条件) `fxk_id = fxk_id`

| 字段名 | 字段类型 | 中文名 | 备注（计算表达式） |
| --- | --- | --- | --- |
| `no_opportunity_pay_monthly_customer_cnt` | BIGINT | 上月底无商机客户且当月回款客户数 | `COUNT(DISTINCT CASE WHEN is_opportunity = FALSE THEN fxk_id END)` |
| `opportunity_pay_monthly_customer_cnt` | BIGINT | 上月底有商机客户且当月回款客户数 | `COUNT(DISTINCT CASE WHEN is_opportunity = TRUE THEN fxk_id END)` |
| `no_opportunity_pay_monthly_amont` | DOUBLE | 上月底无商机客户且当月当月回款金额 | `SUM(CASE WHEN is_opportunity = FALSE THEN total_pay_amount END)`（单位：分） |
| `opportunity_pay_monthly_amont` | DOUBLE | 上月底有商机客户且当月当月回款金额 | `SUM(CASE WHEN is_opportunity = TRUE THEN total_pay_amount END)`（单位：分） |

> [!note]- 批注｜不限定触达方式的回款
> 本组只把新签订单与商机表左关联，不要求客户当月有拜访、沟通或线索输出。月份按 `firstpay_time` 判断，金额取 `total_pay_amount`；不能直接解释为所有订单在该月实际到账的流水总额。原文这里的订单表没有写库名，前面三组写的是 `kdw_finance`。

#### 模型设计基本约定

| 模型设计基本约定： |
| --- |
| 1.尽可能贴近ods，不要层层叠叠 |
| 2.以参照完整性为原则，不要删减行 （比如有的的确可以令deleted=0来删，如果遇到例外的，需要删减行的，在devdesign提出来，并且事后写进《例外实践》里） |
| 3.以保留事实所有属性为原则，不要删减数据源表字段（例外的如果是具体案例，那遵《例外实践》那套；但如果是规则，比如为了计算和存储的优化考虑而删减字段的，也在devdesign提出来，并且写进《例外实践》里） |
| 4.务必简单处理，不要搞复杂了。复杂的先考虑去要求数据源先做简单 |
| （那什么叫复杂？这里不展开，以后判定为复杂的就写进《复杂案例优化实践》里） |
| （如果简单到用户拿个埋点就能上卷了，那devdesign写什么？也就这里的2可以略写甚至不写，但是其它地方还是要写的） |

### 3、调度设计

写清楚：出错重试、调度周期、起调时间、资源组、上游依赖、自依赖；运行参数、环境参数

- 出错重试 :重试次数3次，每次间隔5min
- 调度周期: t+1
- 起调时间: 每日凌晨5点
- 资源组:kdw_dw
- 上游依赖:
- 运行参数: `${bdp.system.bizdate}`

环境参数:

| key | value |
| --- | --- |
| `driver.cores` | `1` |
| `driver.memory` | `4g` |
| `spark.executor.instances` | `10` |
| `executor.cores` | `5` |
| `executor.memory` | `10g` |
| `spark.sql.shuffle.partitions` | `200` |

> [!note]- 批注｜依赖还需要在哪里查
> 上游依赖一栏为空，自依赖也没有填具体配置。模型图说明了数据来自哪些表，实际开跑前要等哪些节点完成，还需查调度配置。

## 四、稳定性相关

### 1.dqc

配套的dqc，按dqc流程，写在节点里

| 层级 | 表 | dqc规则 | 备注 |
| --- | --- | --- | --- |
|  | `dm_sa_81151725551_mrkt_fxk_predict_cnt_s_d` | 1.表不为空<br>2.所有统计字段值>=0 |  |

> [!note]- 批注｜两个检查都通过，金额也可能有误
> 前面例子中的 20,000 分既非负也非空，这两条 DQC 规则发现不了重复回款。可以另按统计层级、客户和订单核对关联前后的金额与行数；这是补充检查建议，不是原文已配置的规则。

### 2.新建/变更模型时的影响/迁移/兼容

考虑模型变更后，对下游的影响，需要借助血缘工具。还有新建/变更模型后吸收其他的下游时的迁移和兼容

### 3.作为重保上游、SLA签署范围里的额外稳定性措施

略，现在没有

## 五、风险相关

### 1.因业务不完善容易引发统计定义出错的

比如交易，骚操作多，因此统计定义非常的复杂，那么数仓要不要去整合成一个度量字段，以屏蔽这种复杂性，给别人上卷行方便，然后之后别人就盯着数仓喷就行了？我们一方面推动数据源降低这种复杂性，一方面需要跟需求方讲清楚复杂定义带来的风险，还能期望需求方一起推动数据源降低复杂性

### 2.因数据源准确性不高而引发结果不准的

### 3.因同步过程固有丢失率而引发数据缺失的

### 4.因同步时间非完美零点而引发的数据缺失的

现有的两个场景：财务，财务做酷币要求精确0点，因此每月1号让DBA做mysql的0点快照，然后同步此快照；国际站，国际站的分区切分，并不一定——且很有可能不——按东八的0点到24点

### 5.因数栈集群资源不足、计算量巨大、上游基线晚而引发的按时未完成

### 6.其它的，想到了或者实践中遇到了的，追加在这个模板里

（以上风险，评估后，写devdesign之前，需要先和需求方沟通，然后在这里标清楚，哪些和需求方协商一致了，哪些还没讲通但是需要讲通的。风险没讲通，也是风险）

## 六、预计耗时

| 任务 | 责任人 | 预估时间 |
| --- | --- | --- |

## 七、会议记录

1.主要记录评审会议中，出现的争论点以及相关议题，总结具体结论，并落地后续行动方案（Action Item），确定相应负责人及时间，以做存档，方便后续追踪。

| 议题 | 反馈人 | 结论 | Action Item | 责任人 |
| --- | --- | --- | --- | --- |

> [!note]- 批注｜原表填写状态
> 「预计耗时」和「会议记录」都只有表头，没有任务、工期、负责人或评审结论。
