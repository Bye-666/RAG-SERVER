#!/bin/bash

# ========================================
# RAG-SERVER 部署脚本
# ========================================

set -e

echo "========================================="
echo "RAG-SERVER 部署脚本"
echo "========================================="

# 检查 .env 文件
if [ ! -f .env ]; then
    echo "❌ 错误：未找到 .env 文件"
    echo "请复制 .env.example 并填写配置："
    echo "  cp .env.example .env"
    echo "  编辑 .env 文件，填写 DASHSCOPE_API_KEY"
    exit 1
fi

# 检查 API Key
source .env
if [ -z "$DASHSCOPE_API_KEY" ] || [ "$DASHSCOPE_API_KEY" = "sk-your-api-key-here" ]; then
    echo "❌ 错误：DASHSCOPE_API_KEY 未配置"
    echo "请在 .env 文件中设置有效的 API Key"
    exit 1
fi

echo "✅ 环境配置检查通过"
echo ""

# 停止现有容器
echo "📦 停止现有容器..."
docker-compose down

# 构建应用镜像
echo ""
echo "🔨 构建应用镜像..."
docker-compose build app

# 启动所有服务
echo ""
echo "🚀 启动所有服务..."
docker-compose up -d

# 等待服务就绪
echo ""
echo "⏳ 等待服务启动..."
sleep 10

# 检查服务状态
echo ""
echo "📊 服务状态："
docker-compose ps

# 检查应用健康状态
echo ""
echo "🏥 检查应用健康状态..."
max_attempts=30
attempt=0

while [ $attempt -lt $max_attempts ]; do
    if curl -f http://localhost:8080/actuator/health > /dev/null 2>&1; then
        echo "✅ 应用启动成功！"
        break
    fi
    attempt=$((attempt + 1))
    echo "等待应用启动... ($attempt/$max_attempts)"
    sleep 2
done

if [ $attempt -eq $max_attempts ]; then
    echo "❌ 应用启动超时，请检查日志："
    echo "  docker-compose logs app"
    exit 1
fi

# 显示访问信息
echo ""
echo "========================================="
echo "🎉 部署成功！"
echo "========================================="
echo ""
echo "访问地址："
echo "  - 应用首页：http://localhost:8080"
echo "  - 健康检查：http://localhost:8080/actuator/health"
echo "  - API 文档：http://localhost:8080/swagger-ui.html"
echo "  - Milvus 管理：http://localhost:8000"
echo ""
echo "查看日志："
echo "  docker-compose logs -f app"
echo ""
echo "停止服务："
echo "  docker-compose down"
echo ""
echo "========================================="
