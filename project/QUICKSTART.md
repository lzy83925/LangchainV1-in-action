# 快速开始指南

## 5 分钟快速体验

### 步骤 1: 安装依赖

使用 uv（推荐）：
```bash
uv pip install -r requirements.txt
```

或使用 pip：
```bash
pip install -r requirements.txt
```

### 步骤 2: 配置环境变量

```bash
# 复制环境变量模板
cp .env.example .env

# 编辑 .env 文件，填入你的 API Key
# SILICONFLOW_API_KEY=your_api_key_here
```

获取 SiliconFlow API Key: https://siliconflow.cn

### 步骤 3: 运行环境检查

```bash
python quick_start.py
```

如果所有检查通过，继续下一步。

### 步骤 4: 启动服务器

**方式 1: 使用启动脚本（推荐）**

Windows:
```bash
start_server.bat
```

Linux/Mac:
```bash
./start_server.sh
```

**方式 2: 直接运行**

```bash
python project10_customer_service_system_v2.py
```

使用 uv:
```bash
uv run python project10_customer_service_system_v2.py
```

### 步骤 5: 测试客户端

在另一个终端运行：

```bash
python project10_customer_service_system_v2.py client
```

## 测试对话示例

启动客户端后，尝试以下对话：

### 示例 1: 查询退货政策
```
👤 您: 你们的退货政策是什么？
```

### 示例 2: 查询会员权益
```
👤 您: 我想了解会员等级和权益
```

### 示例 3: 查询配送信息
```
👤 您: 配送需要多久？
```

### 示例 4: 创建工单
```
👤 您: 我的订单一直没发货，订单号 123456
```

### 示例 5: 查询积分规则
```
👤 您: 积分怎么获得和使用？
```

## 访问 API 文档

服务启动后，浏览器访问：

- 交互式 API 文档: http://localhost:8000/docs
- 系统状态: http://localhost:8000/
- 统计数据: http://localhost:8000/stats

## 使用 Docker（可选）

### 启动服务

```bash
# 构建并启动
docker-compose up -d

# 查看日志
docker-compose logs -f

# 停止服务
docker-compose down
```

### 访问服务

- API: http://localhost:8000
- WebSocket: ws://localhost:8000/ws/{session_id}

## 核心功能测试

### 1. 知识库检索

测试系统能否从知识库中检索正确信息：

```
测试问题：
- "退货需要什么条件？"
- "怎么申请发票？"
- "支持哪些支付方式？"
- "会员有什么权益？"
```

### 2. 工单创建

测试系统能否创建工单：

```
测试问题：
- "我的订单还没发货，订单号 123456"
- "商品有质量问题，需要退换货"
- "我要投诉客服态度不好"
```

### 3. 会话持久化

测试断线重连功能：

1. 开始对话
2. 记住 session_id
3. 关闭客户端
4. 使用相同 session_id 重新连接
5. 验证对话历史是否恢复

### 4. 对话总结

发送大量消息，触发自动总结：

```
发送 10+ 条消息，观察系统是否自动总结对话
```

## 性能测试

### 响应时间测试

```bash
# 使用 curl 测试 HTTP 端点
curl -X GET http://localhost:8000/stats

# 使用 wscat 测试 WebSocket（需安装）
npm install -g wscat
wscat -c ws://localhost:8000/ws/test_session
```

### 并发测试

使用 Apache Bench 或类似工具：

```bash
ab -n 100 -c 10 http://localhost:8000/
```

## 常见问题排查

### 问题 1: 依赖安装失败

**解决方案：**
```bash
# 清理缓存
pip cache purge

# 升级 pip
pip install --upgrade pip

# 重新安装
pip install -r requirements.txt
```

### 问题 2: 向量库加载失败

**解决方案：**
```bash
# 删除向量库目录
rm -rf faiss_index/

# 重新启动服务（会自动重建）
python project10_customer_service_system_v2.py
```

### 问题 3: API Key 无效

**检查：**
1. .env 文件是否存在
2. SILICONFLOW_API_KEY 是否正确
3. API Key 是否有配额

### 问题 4: WebSocket 连接失败

**检查：**
1. 服务器是否正常运行
2. 端口 8000 是否被占用
3. 防火墙是否阻止连接

## 开发调试

### 启用调试模式

在代码中修改：

```python
# 在 uvicorn.run 添加 debug 参数
uvicorn.run(app, host="0.0.0.0", port=8000, debug=True)
```

### 查看日志

```python
# 添加日志配置
import logging
logging.basicConfig(level=logging.DEBUG)
```

### 测试单个功能

```python
# 测试知识库
from project10_customer_service_system_v2 import KnowledgeBase

kb = KnowledgeBase()
results = kb.search("退货政策")
print(results)
```

## 生产部署检查清单

在部署到生产环境前，确保完成以下检查：

- [ ] 所有依赖已安装
- [ ] 环境变量已配置
- [ ] API Key 有效且有充足配额
- [ ] 数据库已初始化
- [ ] 向量库已构建
- [ ] 启用 HTTPS
- [ ] 配置反向代理（Nginx）
- [ ] 设置日志系统
- [ ] 配置监控告警
- [ ] 实施备份策略
- [ ] 性能测试通过
- [ ] 安全审计完成

## 下一步

1. **自定义知识库**: 在 `KnowledgeBase._create_knowledge_docs()` 中添加您的知识
2. **添加新工具**: 创建新的 `@tool` 函数扩展功能
3. **调整参数**: 优化模型参数、检索配置等
4. **集成前端**: 开发 Web 或移动应用前端
5. **生产部署**: 使用 Docker + Nginx 部署到生产环境

## 获取帮助

- 查看 README.md 了解详细文档
- 查看 PROJECT_STRUCTURE.md 了解项目结构
- 查看教程文档 第10课-综合实战智能客服系统.md

## 示例项目结构

成功启动后，您的项目结构应该是：

```
project/
├── project10_customer_service_system_v2.py  ✅ 主程序
├── .env                                      ✅ 配置文件
├── customer_service.db                       ✅ 业务数据库（自动生成）
├── checkpoints.db                            ✅ 会话数据库（自动生成）
└── faiss_index/                              ✅ 向量库（自动生成）
    ├── index.faiss
    └── index.pkl
```

祝您使用愉快！🚀
