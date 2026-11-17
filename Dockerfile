# ========================================
# RAG-SERVER Dockerfile
# ========================================
# 多阶段构建：构建阶段 + 运行阶段
# 基础镜像：Eclipse Temurin（OpenJDK 官方发行版）

# ========================================
# 阶段 1：构建阶段
# ========================================
FROM eclipse-temurin:17-jdk AS builder

# 安装 Maven
RUN apt-get update && \
    apt-get install -y maven && \
    rm -rf /var/lib/apt/lists/*

# 设置工作目录
WORKDIR /build

# 复制 Maven 配置文件
COPY pom.xml .

# 下载依赖（利用 Docker 缓存）
RUN mvn dependency:go-offline -B || true

# 复制源代码
COPY src ./src

# 构建应用（跳过测试以加快构建）
RUN mvn clean package -DskipTests -B

# ========================================
# 阶段 2：运行阶段
# ========================================
FROM eclipse-temurin:17-jre

# 安装必要工具（使用 apt-get，因为是 Ubuntu 基础）
RUN apt-get update && apt-get install -y curl tzdata && rm -rf /var/lib/apt/lists/*

# 设置时区
ENV TZ=Asia/Shanghai
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

# 创建应用用户（安全实践）
RUN groupadd -r appgroup && useradd -r -g appgroup appuser

# 设置工作目录
WORKDIR /app

# 从构建阶段复制 JAR 文件
COPY --from=builder /build/target/rag-server-*.jar app.jar

# 修改文件所有者
RUN chown -R appuser:appgroup /app

# 切换到非 root 用户
USER appuser

# 暴露端口
EXPOSE 8080

# JVM 参数优化
ENV JAVA_OPTS="-Xms512m -Xmx2g -XX:+UseG1GC -XX:MaxGCPauseMillis=200 -Djava.security.egd=file:/dev/./urandom"

# 健康检查
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
  CMD curl -f http://localhost:8080/actuator/health || exit 1

# 启动应用
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]
