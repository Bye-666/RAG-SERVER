# RAG-SERVER

**基于 Spring Boot 3.4 和 Spring AI 1.0.0 的企业级 RAG（检索增强生成）原型实现**

[![Java](https://img.shields.io/badge/Java-17+-orange.svg)](https://www.oracle.com/java/)
[![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.4.1-brightgreen.svg)](https://spring.io/projects/spring-boot)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

> 💼 **项目背景**：这是一个用于求职展示的 RAG 基础原型，演示了如何使用 vibe coding（Claude Code）快速构建生产级 AI 应用。
> 
> 本项目基于我 4 年实际开发经验，结合 Java 后端能力、AIGC 大模型应用经验和容器运维实践，通过 Claude Code 进行协作开发，实现了从 0 到 1 的完整 RAG 系统。
>
> 🔄 **为什么用 Java 重写**：简历中的 RAG 原型最初使用 Python（LangChain + FastAPI）实现，本项目用 Java 重新实现有以下考虑：
> - **展示 Java 后端能力**：Spring Boot 生态、依赖注入、事务管理等企业级开发经验
> - **技术栈多样性**：证明可以在不同技术栈间切换，理解底层原理而非框架绑定
> - **生产环境适配**：Java 在企业级应用中的成熟度和运维体系更完善
> - **Spring AI 实践**：探索 Spring 官方 AI 框架，对比 LangChain 的设计差异
>
> 📦 **代码仓库**：https://github.com/Bye-666/RAG-SERVER.git

---

## 🤖 Vibe Coding 开发实践

本项目是 **vibe coding（人机协作编程）** 的实际应用案例，展示了如何使用 Claude Code 快速构建复杂的 AI 应用。

### 什么是 Vibe Coding？

Vibe Coding 是一种新型的编程范式，通过 AI 助手（如 Claude Code）与开发者的深度协作，实现：
- 🚀 **快速原型验证**：从想法到可运行代码，小时级交付
- 🏗️ **架构设计协作**：AI 辅助进行技术选型和架构决策
- 📝 **文档自动生成**：代码、注释、文档三位一体
- 🧪 **测试驱动开发**：自动生成单元测试和集成测试
- 🔄 **持续迭代优化**：快速响应需求变化和技术调整

### 本项目的 Vibe Coding 实践

**开发模式**：采用 **Agent Teams** 模式，模拟 3 人协作团队
- 🎯 **TaskArchitect**（架构师）：负责需求分析、架构设计、任务分解
- 💻 **BackendDev**（后端开发）：实现业务逻辑、编写测试代码
- 🔍 **CodeReviewer**（代码审查）：代码质量检查、性能优化建议

**开发周期**：通过 53 个结构化任务，分 10 个阶段完成（详见 [PROGRESS.md](PROGRESS.md)）

**协作方式**：
1. 通过 `CLAUDE.md` 和 `.claude/team-config.md` 定义团队规则
2. 使用 `PROGRESS.md` 追踪开发进度和技术决策
3. 通过自然语言对话进行需求澄清和代码生成
4. AI 自动生成代码、测试、文档，人类进行验证和调整

<details>
<summary><b>📋 点击查看：如何启动团队协作模式</b></summary>

在新的 Claude Code 会话中复制粘贴以下内容：

```
启动 RAG-SERVER 开发团队：
- 阅读 .claude/team-config.md 了解团队规则
- 阅读 .claude/agents/task-architect.md 了解你的职责
- 阅读 PROGRESS.md 了解当前进度
- 以 TaskArchitect 身份开始工作
```

**相关配置文件**：
- `.claude/team-config.md` - 团队协作规则和流程
- `.claude/agents/` - 各角色职责定义
- `PROGRESS.md` - 开发进度看板
- `CLAUDE.md` - Claude Code 工作指南

</details>

---

## ✨ 核心特性

- 🚀 **企业级架构**：基于 Spring Boot 生态，依赖注入、配置管理开箱即用
- 🎯 **混合检索**：Dense 向量（语义） + Sparse BM25（关键词） + RRF 融合
- 🔌 **MCP 协议集成**：提供 4 个标准化 MCP Tools（查询、摄取、管理），与 Claude Desktop/CLI 无缝对接
- 📊 **完整可观测**：Actuator 监控 + Dashboard 管理界面
- 🧩 **灵活扩展**：模型层抽象，便于切换 LLM/Embedding 提供商
- 📄 **智能文档处理**：PDF 解析、递归切分、元数据增强
- 💾 **高效向量存储**：Milvus 2.5+ 支持，自动创建索引和 Schema

## 项目状态

✅ **生产就绪**

所有核心功能已实现并通过测试验证，代码已完成部署前优化，可用于生产环境部署。

**项目亮点**：
- ✅ **完整的 RAG 实现**：混合检索（Dense + Sparse）+ 文档摄取 + 元数据管理
- ✅ **MCP 协议集成**：4 个标准化工具，可与 Claude Desktop/CLI 无缝对接
- ✅ **生产级代码质量**：单元测试 + 集成测试，覆盖核心流程
- ✅ **容器化部署**：Docker Compose 一键启动所有依赖服务
- ✅ **完善的文档**：架构设计、开发指南、故障排查全覆盖

**技术价值展示**：
1. **Spring Boot 生态实践**：依赖注入、配置管理、AOP、事务管理
2. **Spring AI 抽象层应用**：统一的 LLM/Embedding 接口，便于切换提供商
3. **Milvus 混合检索**：直接使用 SDK 实现 Dense + Sparse 双路检索
4. **文档处理 Pipeline**：PDF 解析、递归切分、元数据增强、批量向量化
5. **MCP 协议集成**：Function Calling 机制实现工具注册和调用
6. **容器化部署**：Milvus、MySQL、Redis 等服务的编排和配置

**最新更新（2026-11-17）**：
- ✅ 修复所有编译错误和警告
- ✅ 数据库结构优化（删除冗余表和字段）
- ✅ 代码清理（删除临时文件和未完成功能）
- ✅ 部署前质量审计通过
- ✅ 更新文档，突出求职展示定位

### 开发进度

- ✅ **阶段 A**: Spring Boot 工程初始化
- ✅ **阶段 B**: DashScope 集成（Chat + Embedding）
- ✅ **阶段 C**: Milvus 混合检索集成
- ✅ **阶段 D**: 文档摄取 Pipeline
- ✅ **阶段 E**: RAG 检索与生成
- ✅ **阶段 F**: MCP 协议集成（4 个 Tools + 异常处理 + 集成测试）
- ✅ **阶段 G**: 元数据管理（摄取历史 + 查询历史 + 图片索引）
- ✅ **阶段 H**: Dashboard（管理界面 + 统计展示）
- ✅ **阶段 I**: 评估优化（指标计算 + 性能监控）
- ✅ **阶段 J**: 端到端验收（核心功能验证通过）
- ✅ **部署优化**: 代码清理 + 数据库优化（2026-11-17）

查看详细任务：[DEV_SPEC.md](DEV_SPEC.md)

## 🛠 技术栈

| 类别 | 技术 | 版本 | 用途 |
|-----|------|------|------|
| **框架** | Spring Boot | 3.4.1 | 服务框架、依赖注入、配置管理 |
| **AI 抽象** | Spring AI | 1.0.0 | ChatClient/EmbeddingClient + MCP Server |
| **MCP 协议** | Spring AI MCP Server | 1.0.0 | stdio 模式 MCP 工具提供 |
| **LLM** | 阿里云 DashScope | qwen3.7-flash | 对话生成、文本理解 |
| **Embedding** | DashScope Embedding | qwen3.7-text-embedding | 文本向量化（1024 维） |
| **向量库** | Milvus | 2.5.3 | 混合检索（Dense + Sparse） |
| **数据库** | MySQL | 8.0 | 元数据存储、摄取历史 |
| **缓存** | Redis | 7.2 | Embedding 结果缓存 |
| **文档处理** | Apache PDFBox | 3.0.8 | PDF 解析、图片提取 |
| **测试** | Testcontainers | 1.19.3 | 集成测试（Milvus 容器） |

## 🚀 快速开始

### ⚡ 3 分钟快速体验

```bash
# 1. 克隆项目
git clone https://github.com/Bye-666/RAG-SERVER.git
cd RAG-SERVER

# 2. 配置 API Key
export DASHSCOPE_API_KEY="sk-your-api-key-here"  # Linux/Mac
# Windows PowerShell: $env:DASHSCOPE_API_KEY="sk-your-api-key-here"

# 3. 一键启动（Docker + 应用）
docker-compose up -d && mvn spring-boot:run

# 4. 验证服务（等待约 30 秒后访问）
curl http://localhost:8080/actuator/health
```

**访问地址**：
- 应用健康检查：http://localhost:8080/actuator/health
- Milvus 管理界面：http://localhost:8000
- API 文档：http://localhost:8080/swagger-ui.html

---

<details>
<summary><b>📖 展开查看：详细安装步骤</b></summary>

### 前置要求

- **JDK 17+**（推荐使用 Eclipse Temurin 或 Oracle JDK）
- **Maven 3.8+**
- **Docker & Docker Compose**（用于运行 Milvus、MySQL、Redis 等服务）
- **DashScope API Key**（从[阿里云百炼平台](https://bailian.console.aliyun.com/)获取）

### 详细步骤

#### 1. 克隆仓库

```bash
git clone https://github.com/Bye-666/RAG-SERVER.git
cd RAG-SERVER
```

#### 2. 配置环境变量

```bash
# Linux/Mac
export DASHSCOPE_API_KEY="sk-your-api-key-here"

# Windows (PowerShell)
$env:DASHSCOPE_API_KEY="sk-your-api-key-here"

# Windows (CMD)
set DASHSCOPE_API_KEY=sk-your-api-key-here
```

#### 3. 启动基础设施服务

```bash
# 启动所有服务（Milvus、MySQL、Redis 及其依赖）
docker-compose up -d

# 等待服务启动完成（约 1-2 分钟）
docker-compose ps
# 应该看到所有容器状态为 Up/healthy
```

服务包括：
- **Milvus 2.5.3**（向量数据库）
- **MySQL 8.0**（关系型数据库）
- **Redis 7.2**（缓存）
- **Etcd**（Milvus 元数据）
- **MinIO**（Milvus 对象存储）
- **Attu**（Milvus 可视化管理）

#### 4. 编译并运行应用

```bash
# 编译项目
mvn clean compile

# 运行应用（开发环境）
mvn spring-boot:run

# 或使用生产配置
mvn spring-boot:run -Dspring-boot.run.profiles=prod
```

#### 5. 验证服务

应用启动后访问以下端点：

**应用端点**：
- **健康检查**：http://localhost:8080/actuator/health
- **应用信息**：http://localhost:8080/actuator/info
- **性能指标**：http://localhost:8080/actuator/metrics
- **API 文档**：http://localhost:8080/swagger-ui.html

**可视化管理界面**：
- **Milvus Attu**（向量数据库管理）：http://localhost:8000
  - 服务器地址：`milvus`
  - 端口：`19530`
  - 无需用户名密码，直接连接即可查看 Collection、数据统计
  
- **MinIO Console**（对象存储管理）：http://localhost:9001
  - 用户名：`minioadmin`
  - 密码：`minioadmin`

**数据库连接**：
- **MySQL**：
  ```bash
  # 通过 Docker 连接
  docker-compose exec mysql mysql -uraguser -pragpassword rag_server
  
  # 或使用客户端工具连接
  # Host: localhost
  # Port: 3306
  # User: raguser
  # Password: ragpassword
  # Database: rag_server
  ```

- **Redis**：
  ```bash
  # 通过 Docker 连接
  docker-compose exec redis redis-cli
  
  # 查看缓存键
  docker-compose exec redis redis-cli KEYS "rag:*"
  
  # 或使用 Redis Desktop Manager 等客户端
  # Host: localhost
  # Port: 6379
  # 无密码
  ```

</details>

## 📁 项目结构

```
RAG-SERVER/
├── src/main/java/com/ragserver/
│   ├── RagServerApplication.java           # 应用主类
│   ├── ai/dashscope/                       # DashScope 客户端实现
│   │   ├── DashScopeChatClient.java        # Chat 客户端（限流+重试）
│   │   ├── DashScopeEmbeddingClient.java   # Embedding 客户端
│   │   └── DashScopeVisionClient.java      # Vision 客户端
│   ├── config/                             # 配置类
│   ├── controller/                         # REST 控制器
│   ├── mcp/                                # MCP 协议集成
│   │   ├── RagMcpTools.java                # 4 个 MCP Tools 定义
│   │   └── exception/                      # MCP 异常处理
│   ├── service/                            # 业务服务层
│   │   ├── RagService.java                 # RAG 核心服务
│   │   ├── IngestionService.java           # 文档摄取服务
│   │   └── DocumentService.java            # 文档管理服务
│   ├── retrieval/                          # 检索层（纯 Java 实现）
│   │   ├── HybridRetriever.java            # 混合检索协调器
│   │   ├── milvus/MilvusHybridStore.java   # Milvus 存储（直接 SDK）
│   │   ├── BM25Encoder.java                # BM25 稀疏向量编码
│   │   └── RerankerService.java            # 重排序服务
│   ├── ingestion/                          # 摄取层
│   │   ├── IngestionPipeline.java          # 摄取流程编排
│   │   ├── loader/PdfLoader.java           # PDF 加载器
│   │   ├── splitter/RecursiveSplitter.java # 递归切分器
│   │   └── transformer/                    # 转换器（精炼、增强）
│   ├── entity/                             # JPA 实体
│   └── repository/                         # 数据访问层
├── src/main/resources/
│   ├── application.yaml                    # 通用配置
│   ├── application-dev.yaml                # 开发环境配置
│   ├── application-prod.yaml               # 生产环境配置
│   ├── prompts/                            # Prompt 模板
│   └── static/                             # 前端资源
│       ├── index.html                      # Dashboard 主页
│       ├── css/style.css                   # 样式文件
│       └── js/app.js                       # 前端逻辑
├── src/test/                               # 测试代码
│   └── java/com/ragserver/mcp/
│       └── RagMcpToolsIntegrationTest.java # MCP 集成测试（25 个测试）
├── config/                                 # Docker 配置文件
│   ├── mysql/                              # MySQL 配置和初始化脚本
│   ├── redis/                              # Redis 配置
│   └── milvus/                             # Milvus 配置
├── data/                                   # 运行时数据（gitignore）
│   ├── documents/                          # 文档存储
│   ├── images/                             # 图片存储
│   └── milvus/                             # Milvus 数据
├── docker-compose.yml                      # Docker 编排配置
├── pom.xml                                 # Maven 依赖管理
├── .env.example                            # 环境变量示例
├── CLAUDE.md                               # Claude Code 工作指南
├── DEV_SPEC.md                             # 开发规范（53 个任务）
├── PROGRESS.md                             # 开发进度和技术决策
└── README.md                               # 本文件
```

## 📖 使用指南

### 文档摄取

```bash
# 通过 REST API 上传文档
curl -X POST http://localhost:8080/api/ingest \
  -F "file=@/path/to/document.pdf" \
  -F "collection=my_knowledge_base"
```

### RAG 查询

```bash
# 查询知识库
curl -X POST http://localhost:8080/api/query \
  -H "Content-Type: application/json" \
  -d '{
    "query": "如何配置 Milvus？",
    "collection": "my_knowledge_base",
    "topK": 5,
    "enableRerank": false
  }'
```

### 文档管理

```bash
# 列出所有文档
curl http://localhost:8080/api/documents

# 删除指定文档
curl -X DELETE http://localhost:8080/api/documents/{documentId}

# 查看统计信息
curl http://localhost:8080/api/stats/overview
```

### MCP 工具调用

RAG-SERVER 提供 4 个 MCP Tools，可通过 Claude Desktop 或 Claude Code CLI 调用：

#### ragQuery - 查询知识库

```json
{
  "tool": "ragQuery",
  "arguments": {
    "question": "什么是混合检索？",
    "topK": 5,
    "enableRerank": false
  }
}
```

**返回**：生成的答案 + 性能统计（检索/LLM 耗时）

#### ragIngest - 上传文档

```json
{
  "tool": "ragIngest",
  "arguments": {
    "filePath": "/path/to/document.pdf",
    "collectionName": "my_knowledge_base"
  }
}
```

**返回**：上传结果、处理的 Chunk 数量、耗时

#### ragListDocs - 列出文档

```json
{
  "tool": "ragListDocs",
  "arguments": {
    "status": "SUCCESS"
  }
}
```

**返回**：文档列表（ID、文件名、状态、Chunk 数量、处理时间）

#### ragDeleteDoc - 删除文档

```json
{
  "tool": "ragDeleteDoc",
  "arguments": {
    "idOrPath": "abc123"
  }
}
```

**返回**：删除结果

**注意**：MCP Tools 通过 stdio 协议通信，需要配置 MCP 客户端（如 Claude Desktop）连接到 RAG-SERVER。详细配置见 [CLAUDE.md](CLAUDE.md) 的 MCP 集成章节。

## 🔧 开发指南

### 运行测试

```bash
# 运行所有测试
mvn test

# 运行单个测试类
mvn test -Dtest=HybridRetrieverTest

# 跳过测试构建
mvn clean package -DskipTests

# 生成测试覆盖率报告
mvn clean test jacoco:report
# 报告位置: target/site/jacoco/index.html
```

### 代码风格

- 使用 **构造器注入**（避免 `@Autowired` 字段注入）
- Service 层方法添加 `@Transactional` 注解
- 使用 Lombok 注解（`@Data`, `@Slf4j`, `@RequiredArgsConstructor`）
- 遵循 Spring Boot 命名约定

### 配置管理

配置文件优先级：`application-{profile}.yaml` > `application.yaml`

关键配置项：
- `spring.ai.dashscope.*`：DashScope API 配置
- `milvus.*`：Milvus 连接配置
- `rag.chunking.*`：文档切分策略
- `rag.retrieval.*`：检索参数（top-k、Rerank 开关）

### 添加新功能

1. 在对应的 Service/Component 层添加实现
2. 编写单元测试（Mock 外部依赖）
3. 必要时添加集成测试（使用 Testcontainers）
4. 更新相关文档

## 🏗 架构设计

### 核心设计原则

1. **Spring AI 使用边界**：
   - ✅ 使用 `ChatClient` 和 `EmbeddingClient`（统一抽象）
   - ❌ 不使用 `VectorStore`（无法支持混合检索）
   - ❌ 不使用 `DocumentReader`（PDFBox 更灵活）

2. **混合检索流程**：
   ```
   Query → Dense 检索 (语义) ║ Sparse 检索 (BM25)
                              ↓
                          RRF 融合
                              ↓
                      可选 Rerank (LLM)
                              ↓
                           结果返回
   ```

3. **文档摄取 Pipeline**：
   ```
   PDF → PdfLoader → RecursiveSplitter → ChunkRefiner 
       → MetadataEnricher → BatchEmbedding → MilvusHybridStore
   ```

详细架构设计见 [DEV_SPEC.md](DEV_SPEC.md) 第 2-3 章节。

## 🐛 故障排查

### Maven 依赖下载失败

**问题**：Spring AI 或 MCP SDK 依赖无法下载

**解决方案**：
```bash
# 方案 1: 配置 Maven 使用代理
# 编辑 ~/.m2/settings.xml，添加 Spring Milestones 仓库

# 方案 2: 使用 VPN 访问国外镜像源
```

### Milvus 连接失败

**问题**：应用启动时提示无法连接 Milvus

**解决方案**：
```bash
# 1. 检查 Milvus 是否已启动
docker-compose ps

# 2. 查看 Milvus 日志
docker-compose logs milvus

# 3. 重启 Milvus
docker-compose restart milvus

# 4. 检查端口是否被占用
netstat -an | grep 19530
```

### Embedding 性能慢

**问题**：文档摄取或查询速度慢

**解决方案**：
1. 检查批量处理是否启用（`batch_size=16`）
2. 确认 Redis 缓存已启用（`spring.cache.type=redis`）
3. 调整 QPS 限流参数：`spring.ai.dashscope.qps`
4. 使用更快的 Embedding 模型

### MySQL 连接失败

**问题**：应用启动时提示无法连接 MySQL

**解决方案**：
```bash
# 1. 检查 MySQL 是否已启动
docker-compose ps mysql

# 2. 查看 MySQL 日志
docker-compose logs mysql

# 3. 重启 MySQL
docker-compose restart mysql

# 4. 验证数据库已创建
docker-compose exec mysql mysql -uraguser -pragpassword -e "SHOW DATABASES;"
```

## 📚 文档资源

- [CLAUDE.md](CLAUDE.md) - Claude Code 工作指南（如何使用 vibe coding 开发本项目）
- [DEV_SPEC.md](DEV_SPEC.md) - 完整的 53 个开发任务和架构设计
- [PROGRESS.md](PROGRESS.md) - 开发进度追踪和技术决策记录
- [docs/TECH_NOTES.md](docs/TECH_NOTES.md) - 技术难点和解决方案记录
- [API 文档](docs/API.md) - REST API 接口文档（待完善）
- [部署指南](docs/DEPLOYMENT.md) - 生产环境部署说明（待完善）

**推荐阅读顺序**（了解 vibe coding 开发过程）：
1. `README.md`（本文件）- 项目概览
2. `PROGRESS.md` - 查看完整的开发历程和决策记录
3. `DEV_SPEC.md` - 理解架构设计和任务分解
4. `CLAUDE.md` - 学习如何用 Claude Code 协作开发

## 🤝 贡献指南

本项目主要用于个人求职展示，但欢迎任何形式的交流和建议！

如果你对本项目感兴趣，可以：
- 🌟 给项目一个 Star
- 🐛 提交 Issue 反馈问题或建议
- 💡 Fork 项目进行自己的实践和改进
- 📧 联系我交流 vibe coding 开发经验

**如需贡献代码，请遵循以下流程**：

1. Fork 本仓库
2. 创建特性分支（`git checkout -b feature/AmazingFeature`）
3. 提交更改（`git commit -m 'feat: 添加某个特性'`）
4. 推送到分支（`git push origin feature/AmazingFeature`）
5. 创建 Pull Request

### 提交信息规范

- `feat`: 新功能
- `fix`: 问题修复
- `refactor`: 代码重构
- `docs`: 文档更新
- `test`: 测试相关
- `chore`: 构建/工具链更新

## 📄 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件

## 📮 联系方式

**开发者**：Bye-666  
**项目仓库**：https://github.com/Bye-666/RAG-SERVER.git  
**问题反馈**：[GitHub Issues](https://github.com/Bye-666/RAG-SERVER/issues)

**关于作者**：
- 💼 **4 年实际开发经验**，熟悉 Java 和 Python 技术栈
- 🤖 **AIGC 大模型应用经验**，擅长 RAG、Agent、Prompt Engineering
- 🐳 **容器化运维经验**，熟悉 Docker、K8s、微服务架构
- 🚀 **Vibe Coding 实践者**，使用 Claude Code 快速验证和实现技术方案

如果你对本项目或 vibe coding 开发模式感兴趣，欢迎交流探讨！

---

**版本**: 1.0.0  
**最后更新**: 2025-01-19  
**开发方式**: Vibe Coding（Claude Code 协作开发）

**⭐ 如果这个项目对你有帮助，请给一个 Star！**