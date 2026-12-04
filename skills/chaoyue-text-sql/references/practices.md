# Text-to-SQL：公开资料与取舍

项目代码说明一种实现怎么工作。下列公开资料用来判断哪些做法值得复用，以及什么时候不适用。

| 决策 | 公开依据 | 本规范的取舍 |
| --- | --- | --- |
| 复用已有指标或查询 | [dbt Semantic Layer](https://docs.getdbt.com/docs/use-dbt-semantic-layer/dbt-sl) 集中管理指标和关联；[Databricks Genie](https://docs.databricks.com/aws/en/genie-agents/tune-quality) 支持参数化示例和注册查询函数。 | 固定问法优先复用受控能力。需要组合新维度、筛选或关联，且能约束执行时，再开放 SQL 生成。这是选型建议，不是某家产品规定。 |
| 为开放生成提供业务依据 | [Google Cloud Text-to-SQL 实践](https://cloud.google.com/blog/products/databases/techniques-for-improving-text-to-sql) 讨论相关 schema 检索、业务示例、语义层和方言；[Microsoft Fabric](https://learn.microsoft.com/en-us/fabric/data-science/data-agent-sql-sources) 描述按选定 schema 和示例生成、验证、执行。 | 小范围用明确配置即可。范围扩大后再引入按问题检索，只检索授权范围内的对象。没有证据表明向量检索或微调是每个项目的起点。 |
| 处理歧义 | [Sphinteract](https://www.vldb.org/pvldb/vol18/p1145-zhao.pdf) 研究用针对性追问解决意图歧义。 | 问会改变查询结果的问题。区分“用户能澄清”和“指标或数据不支持”，后者说明缺口。 |
| 独立执行与授权 | [AWS Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-prereq-structured.html) 建议受限角色、只读数据库和沙箱；[OWASP](https://cheatsheetseries.owasp.org/cheatsheets/LLM_Prompt_Injection_Prevention_Cheat_Sheet.html) 要求在工具边界校验权限和参数，并把模型输出视为不可信。 | 授权由服务端和数据源强制执行。把用户文本、检索内容和查询结果当数据，不能凭它们授予更多能力。 |
| 按引擎限制资源 | [PostgreSQL 行级权限](https://www.postgresql.org/docs/current/ddl-rowsecurity.html) 说明高权限角色及表所有者的例外；[PostgreSQL 客户端配置](https://www.postgresql.org/docs/current/runtime-config-client.html) 说明语句超时；[BigQuery 成本控制](https://cloud.google.com/bigquery/docs/best-practices-costs) 提供扫描预估和最大计费字节数。 | 用实际执行身份检查权限，用引擎支持的方式限制执行和资源；不能把连接超时、返回行数和扫描量当成同一件事。 |
| 用结果和行为评测 | [Databricks Genie 评测](https://docs.databricks.com/aws/en/genie-agents/monitor) 建议用真实问题变体及参考结果集，不要求 SQL 字面相同；[BIRD](https://bird-bench.github.io/) 强调脏值、外部知识和效率，[Spider 2.0](https://spider2-sql.github.io/) 则包含企业级多步工作流。两者测的难点不同。 | 先用本领域真实问题和可信结果做回归，再用边界与拒绝案例补齐；外部 benchmark 可作补充，不能代表本项目覆盖。按业务定义决定排序与数值容差，合法空结果也不能一概判错。 |

公开 benchmark 也不能替代领域验收：BIRD 包含 12,751 个问题/SQL 对、95 个数据库，并刻意包含脏值、外部知识和效率约束；Spider 2.0 有 632 个企业工作流，涉及大型 schema 和多步工具使用。它们说明复杂度远超“SQL 能否解析”，但不提供某一组织的指标口径和授权边界。

最初讨论的 [Text-to-SQL 实践文章](https://agentswarms.fyi/blog/text-to-sql-ai-agents-data-analysis) 用来梳理开发流程。文章和平台案例均不替代项目自己的权限验收与业务结果对账。
