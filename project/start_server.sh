#!/bin/bash

# Linux/Mac 启动脚本

echo "========================================"
echo "智能客服系统 - 启动服务器"
echo "========================================"
echo

# 检查环境
python quick_start.py
if [ $? -ne 0 ]; then
    echo
    echo "环境检查失败，请先解决上述问题"
    exit 1
fi

echo
echo "正在启动服务器..."
echo

# 启动服务器
python project10_customer_service_system_v2.py
