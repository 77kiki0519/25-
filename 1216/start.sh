#!/bin/bash

echo "=================================="
echo "AI驱动线上课程系统启动脚本"
echo "=================================="
echo ""

# 检查Java版本
echo "检查Java版本..."
java_version=$(java -version 2>&1 | head -1 | cut -d'"' -f2 | sed '/^1\./s///' | cut -d'.' -f1)
if [ "$java_version" -lt 17 ]; then
    echo "❌ 错误：需要Java 17或更高版本，当前版本为$java_version"
    exit 1
fi
echo "✅ Java版本检查通过（Java $java_version）"

# 检查Node.js版本
echo "检查Node.js版本..."
node_version=$(node -v 2>&1 | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$node_version" -lt 16 ]; then
    echo "❌ 错误：需要Node.js 16或更高版本，当前版本为$node_version"
    exit 1
fi
echo "✅ Node.js版本检查通过（Node.js $node_version）"

echo ""
echo "=================================="
echo "启动后端服务..."
echo "=================================="

# 启动后端服务
cd backend
./mvnw spring-boot:run > ../backend.log 2>&1 &
BACKEND_PID=$!

# 等待后端服务启动
echo "等待后端服务启动（约30秒）..."
sleep 5

# 检查后端服务状态
echo "检查后端服务状态..."
curl -s http://localhost:8085/api/auth/login > /dev/null
if [ $? -eq 0 ]; then
    echo "✅ 后端服务已成功启动（http://localhost:8085/api）"
else
    echo "❌ 后端服务启动失败，查看日志：cat backend.log"
    exit 1
fi

# 切换到前端目录
cd ../frontend

echo ""
echo "=================================="
echo "启动前端服务..."
echo "=================================="

# 安装依赖（如果node_modules不存在）
if [ ! -d "node_modules" ]; then
    echo "安装前端依赖..."
    npm install
fi

# 启动前端服务
npm run dev -- --host > ../frontend.log 2>&1 &
FRONTEND_PID=$!

# 等待前端服务启动
echo "等待前端服务启动（约10秒）..."
sleep 5

# 检查前端服务状态
echo "检查前端服务状态..."
curl -s http://localhost:3000 > /dev/null
if [ $? -eq 0 ]; then
    echo "✅ 前端服务已成功启动（http://localhost:3000）"
else
    echo "❌ 前端服务启动失败，查看日志：cat frontend.log"
    exit 1
fi

echo ""
echo "=================================="
echo "🎉 所有服务启动成功！"
echo "=================================="
echo "前端地址：http://localhost:3000"
echo "网络地址：http://$(ipconfig getifaddr en0):3000"
echo "后端地址：http://localhost:8085/api"
echo ""
echo "使用以下命令停止服务："
echo "kill $BACKEND_PID $FRONTEND_PID"
echo ""
