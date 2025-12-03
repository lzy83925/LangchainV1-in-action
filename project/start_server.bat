@echo off
REM Windows 启动脚本

echo ========================================
echo 智能客服系统 - 启动服务器
echo ========================================
echo.

REM 检查环境
python quick_start.py
if %errorlevel% neq 0 (
    echo.
    echo 环境检查失败，请先解决上述问题
    pause
    exit /b 1
)

echo.
echo 正在启动服务器...
echo.

REM 启动服务器
python project10_customer_service_system_v2.py

pause
