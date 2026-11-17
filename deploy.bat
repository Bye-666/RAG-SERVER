@echo off
REM ========================================
REM RAG-SERVER 部署脚本 (Windows)
REM ========================================

echo =========================================
echo RAG-SERVER 部署脚本
echo =========================================

REM 检查 .env 文件
if not exist .env (
    echo [错误] 未找到 .env 文件
    echo 请复制 .env.example 并填写配置：
    echo   copy .env.example .env
    echo   编辑 .env 文件，填写 DASHSCOPE_API_KEY
    exit /b 1
)

echo [OK] 环境配置检查通过
echo.

REM 停止现有容器
echo [部署] 停止现有容器...
docker-compose down

REM 构建应用镜像
echo.
echo [构建] 构建应用镜像...
docker-compose build app

REM 启动所有服务
echo.
echo [启动] 启动所有服务...
docker-compose up -d

REM 等待服务就绪
echo.
echo [等待] 等待服务启动...
timeout /t 10 /nobreak > nul

REM 检查服务状态
echo.
echo [状态] 服务状态：
docker-compose ps

REM 检查应用健康状态
echo.
echo [健康检查] 检查应用健康状态...
set max_attempts=30
set attempt=0

:health_check_loop
curl -f http://localhost:8080/actuator/health > nul 2>&1
if %errorlevel% equ 0 (
    echo [成功] 应用启动成功！
    goto health_check_done
)

set /a attempt+=1
if %attempt% geq %max_attempts% (
    echo [失败] 应用启动超时，请检查日志：
    echo   docker-compose logs app
    exit /b 1
)

echo 等待应用启动... (%attempt%/%max_attempts%)
timeout /t 2 /nobreak > nul
goto health_check_loop

:health_check_done

REM 显示访问信息
echo.
echo =========================================
echo [完成] 部署成功！
echo =========================================
echo.
echo 访问地址：
echo   - 应用首页：http://localhost:8080
echo   - 健康检查：http://localhost:8080/actuator/health
echo   - API 文档：http://localhost:8080/swagger-ui.html
echo   - Milvus 管理：http://localhost:8000
echo.
echo 查看日志：
echo   docker-compose logs -f app
echo.
echo 停止服务：
echo   docker-compose down
echo.
echo =========================================
