# RAG-SERVER 部署指南

## 📋 部署前准备

### 1. 系统要求

- **操作系统**: Linux / macOS / Windows 10+
- **Docker**: 20.10+
- **Docker Compose**: 2.0+
- **硬件要求**:
  - CPU: 4 核心+
  - 内存: 8GB+（推荐 16GB）
  - 磁盘: 20GB+ 可用空间

### 2. 获取 API Key

1. 访问 [阿里云百炼平台](https://bailian.console.aliyun.com/)
2. 注册/登录账号
3. 创建 API Key
4. 复制 API Key（格式：`sk-xxxxx...`）

---

## 🚀 快速部署

### 方式一：一键部署（推荐）

#### Linux/macOS

```bash
# 1. 克隆仓库
git clone https://github.com/your-repo/RAG-SERVER.git
cd RAG-SERVER

# 2. 配置环境变量
cp .env.example .env
nano .env  # 编辑文件，填写 DASHSCOPE_API_KEY

# 3. 执行部署脚本
chmod +x deploy.sh
./deploy.sh
```

#### Windows

```powershell
# 1. 克隆仓库
git clone https://github.com/your-repo/RAG-SERVER.git
cd RAG-SERVER

# 2. 配置环境变量
copy .env.example .env
notepad .env  # 编辑文件，填写 DASHSCOPE_API_KEY

# 3. 执行部署脚本
deploy.bat
```

### 方式二：手动部署

```bash
# 1. 启动基础服务
docker-compose up -d mysql redis milvus

# 2. 等待服务就绪（约 30 秒）
docker-compose ps

# 3. 构建并启动应用
docker-compose build app
docker-compose up -d app

# 4. 查看日志
docker-compose logs -f app
```

---

## 🔧 配置说明

### 环境变量（.env）

```bash
# DashScope API Key（必需）
DASHSCOPE_API_KEY=sk-your-api-key-here

# 数据库配置（可选，使用默认值）
MYSQL_HOST=localhost
MYSQL_PORT=3306
MYSQL_USER=raguser
MYSQL_PASSWORD=ragpassword

# Redis 配置（可选）
REDIS_HOST=localhost
REDIS_PORT=6379

# Milvus 配置（可选）
MILVUS_URI=http://localhost:19530
```

### 应用配置

应用配置文件位于 `src/main/resources/`：

- `application.yaml` - 通用配置
- `application-prod.yaml` - 生产环境配置
- `application-dev.yaml` - 开发环境配置

通过环境变量 `SPRING_PROFILES_ACTIVE` 切换配置文件。

---

## 📊 验证部署

### 1. 检查服务状态

```bash
docker-compose ps
```

所有服务应显示 `Up` 和 `healthy` 状态。

### 2. 访问健康检查

```bash
curl http://localhost:8080/actuator/health
```

返回 `{"status":"UP"}` 表示应用正常。

### 3. 访问管理界面

- **应用首页**: http://localhost:8080
- **API 文档**: http://localhost:8080/swagger-ui.html
- **Milvus 管理**: http://localhost:8000

### 4. 测试 API

```bash
# 查询测试
curl -X POST http://localhost:8080/api/rag/query \
  -H "Content-Type: application/json" \
  -d '{"question":"你好","topK":5}'
```

---

## 📝 常用命令

### 服务管理

```bash
# 查看所有服务状态
docker-compose ps

# 查看应用日志
docker-compose logs -f app

# 查看所有服务日志
docker-compose logs -f

# 重启应用
docker-compose restart app

# 停止所有服务
docker-compose down

# 停止并删除数据
docker-compose down -v
```

### 数据库管理

```bash
# 连接 MySQL
docker-compose exec mysql mysql -uraguser -pragpassword rag_server

# 查看表结构
docker-compose exec mysql mysql -uraguser -pragpassword rag_server -e "SHOW TABLES;"

# 备份数据库
docker-compose exec mysql mysqldump -uraguser -pragpassword rag_server > backup.sql

# 恢复数据库
cat backup.sql | docker-compose exec -T mysql mysql -uraguser -pragpassword rag_server
```

### 应用管理

```bash
# 查看应用 JVM 信息
curl http://localhost:8080/actuator/metrics/jvm.memory.used

# 查看应用线程信息
curl http://localhost:8080/actuator/threaddump

# 查看应用配置
curl http://localhost:8080/actuator/env
```

---

## 🐛 故障排查

### 问题 1: 应用启动失败

**症状**: 容器启动后立即退出

**排查步骤**:

```bash
# 查看应用日志
docker-compose logs app

# 检查配置
docker-compose exec app env | grep DASHSCOPE

# 检查基础服务
docker-compose ps
```

**常见原因**:
- API Key 未配置或无效
- MySQL/Redis/Milvus 未启动
- 端口被占用

### 问题 2: 数据库连接失败

**症状**: 日志显示 `Cannot connect to MySQL`

**解决方案**:

```bash
# 检查 MySQL 状态
docker-compose ps mysql

# 重启 MySQL
docker-compose restart mysql

# 检查 MySQL 日志
docker-compose logs mysql
```

### 问题 3: Milvus 连接失败

**症状**: 日志显示 `Milvus connection failed`

**解决方案**:

```bash
# 检查 Milvus 状态
docker-compose ps milvus

# 重启 Milvus 及其依赖
docker-compose restart etcd minio milvus

# 等待服务就绪
sleep 30
docker-compose restart app
```

### 问题 4: 端口冲突

**症状**: `Bind for 0.0.0.0:8080 failed: port is already allocated`

**解决方案**:

```bash
# 查看端口占用
netstat -tulnp | grep 8080  # Linux
lsof -i :8080              # macOS
netstat -ano | findstr :8080  # Windows

# 修改端口（编辑 docker-compose.yml）
ports:
  - "8081:8080"  # 改为其他端口
```

---

## 🔐 生产环境建议

### 1. 安全配置

- 修改默认密码（MySQL、Redis、MinIO）
- 使用环境变量管理敏感信息
- 启用 HTTPS（使用 Nginx 反向代理）
- 配置防火墙规则

### 2. 性能优化

```yaml
# docker-compose.yml 中的应用服务
environment:
  JAVA_OPTS: >-
    -Xms2g -Xmx4g
    -XX:+UseG1GC
    -XX:MaxGCPauseMillis=200
    -XX:+HeapDumpOnOutOfMemoryError
    -XX:HeapDumpPath=/app/logs
```

### 3. 监控告警

- 配置 Prometheus 收集指标（端口 9091）
- 使用 Grafana 可视化监控
- 配置日志聚合（ELK/Loki）

### 4. 备份策略

```bash
# 定时备份脚本
#!/bin/bash
DATE=$(date +%Y%m%d_%H%M%S)

# 备份 MySQL
docker-compose exec mysql mysqldump -uraguser -pragpassword rag_server > backup_mysql_$DATE.sql

# 备份 Milvus（数据目录）
tar -czf backup_milvus_$DATE.tar.gz data/milvus/

# 保留最近 7 天的备份
find . -name "backup_*" -mtime +7 -delete
```

---

## 📈 扩展部署

### 水平扩展

```yaml
# docker-compose.yml
services:
  app:
    # 使用副本
    deploy:
      replicas: 3
    # 配置负载均衡
```

### 使用外部服务

```yaml
# 使用云服务替代容器
environment:
  MYSQL_HOST: your-rds-endpoint.com
  REDIS_HOST: your-redis-cache.com
  MILVUS_URI: http://your-milvus-cluster:19530
```

---

## 📞 获取帮助

- **文档**: [README.md](../README.md)
- **开发进度**: [PROGRESS.md](../PROGRESS.md)
- **技术规格**: [DEV_SPEC.md](../DEV_SPEC.md)
- **问题反馈**: GitHub Issues

---

## 📄 许可证

MIT License - 查看 [LICENSE](../LICENSE) 文件
