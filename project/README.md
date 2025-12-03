# 企业级智能客服系统

> 基于 LangChain 1.0 + LangGraph 1.0 的企业级智能客服系统

## 项目简介

这是一个功能完整的企业级智能客服系统，使用最新的 LangChain 1.0 和 LangGraph 1.0 API 开发，集成了多项前沿技术和最佳实践。

### 核心特性

- ✅ **LangGraph Checkpointing** - 会话持久化，支持断线重连
- ✅ **官方 Middleware** - 对话自动总结、调用次数限制
- ✅ **RAG 最佳实践** - 使用 FAISS 向量数据库和余弦相似度检索
- ✅ **结构化输出** - 基于 Pydantic 的意图识别
- ✅ **实时通信** - WebSocket 支持实时双向通信
- ✅ **完整业务流程** - 知识库检索、工单管理、人工转接

### 技术栈

- **框架**: LangChain 1.0 + LangGraph 1.0
- **Web 框架**: FastAPI + WebSocket
- **向量数据库**: FAISS
- **Embeddings**: HuggingFace BGE-small-zh-v1.5
- **数据库**: SQLite
- **LLM**: Qwen2.5-7B-Instruct (SiliconFlow)

## 系统架构

```
┌─────────────────────────────────────────┐
│          前端（Web/App）                 │
└─────────────────────────────────────────┘
                  ↓ WebSocket/HTTP
┌─────────────────────────────────────────┐
│      API Gateway（FastAPI）              │
└─────────────────────────────────────────┘
                  ↓
┌─────────────────────────────────────────┐
│     AI Agent（LangChain + Middleware）   │
│  - 意图识别（结构化输出）                 │
│  - 知识库检索（RAG）                     │
│  - 工单管理                              │
│  - 对话总结（Middleware）                │
└─────────────────────────────────────────┘
                  ↓
┌─────────────────────────────────────────┐
│           数据层                         │
│  - FAISS（向量库 + 持久化）              │
│  - SQLite（Checkpointing）              │
│  - SQLite（业务数据）                   │
└─────────────────────────────────────────┘
```

## 快速开始

### 使用 uv（推荐）

```bash
# 1. 安装依赖
uv pip install -r requirements.txt

# 2. 配置环境变量
cp .env.example .env
# 编辑 .env 文件，填入你的 SILICONFLOW_API_KEY

# 3. 启动服务器
uv run python project10_customer_service_system_v2.py

# 4. 在另一个终端启动测试客户端
uv run python project10_customer_service_system_v2.py client
```

### 使用传统 pip

```bash
# 1. 创建虚拟环境（可选）
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate

# 2. 安装依赖
pip install -r requirements.txt

# 3. 配置环境变量
cp .env.example .env
# 编辑 .env 文件

# 4. 启动服务器
python project10_customer_service_system_v2.py

# 5. 启动测试客户端
python project10_customer_service_system_v2.py client
```

### 使用 Docker

```bash
# 1. 构建镜像
docker-compose build

# 2. 启动服务
docker-compose up -d

# 3. 查看日志
docker-compose logs -f
```

## API 文档

服务启动后，访问以下地址：

- **API 交互文档**: http://localhost:8000/docs
- **系统状态**: http://localhost:8000/
- **统计数据**: http://localhost:8000/stats
- **WebSocket**: ws://localhost:8000/ws/{session_id}

## 使用示例

### 场景 1：知识库查询

```
👤 您: 你们的退货政策是什么？

🤖 客服: 根据我们的退货政策：
我们提供7天无理由退货服务。具体规则如下：
1. 商品需保持完好，包装完整
2. 不影响二次销售
3. 附带完整的发票和配件
...
```

### 场景 2：创建工单

```
👤 您: 我的订单一直没有发货，订单号123456

🤖 客服: ✅ 工单已创建成功
工单编号：TK20250125143025
处理状态：待处理
预计响应时间：2小时内
```

### 场景 3：会员咨询

```
👤 您: 我想了解会员等级和权益

🤖 客服: 【会员】会员分为四个等级：
1. 普通会员：注册即可获得
2. 银卡会员：累计消费满1000元
3. 金卡会员：累计消费满5000元
4. 钻石会员：累计消费满10000元
...
```

## 核心功能详解

### 1. LangGraph Checkpointing（会话持久化）

系统使用 LangGraph 的 SqliteSaver 实现会话状态持久化：

```python
# 自动保存每次对话状态
checkpointer = SqliteSaver.from_conn_string("checkpoints.db")

# 断线重连时自动恢复
config = {"configurable": {"thread_id": session_id}}
result = agent.invoke({"messages": messages}, config=config)
```

### 2. 官方 Middleware

系统集成了两个官方 Middleware：

- **SummarizationMiddleware**: 当对话超过 2000 tokens 时自动总结
- **ModelCallLimitMiddleware**: 限制每次会话最多 15 次模型调用

### 3. RAG 最佳实践

- 使用 RecursiveCharacterTextSplitter 智能分块
- BGE-small-zh-v1.5 中文 embeddings
- FAISS 向量数据库 + 余弦相似度检索
- 向量库持久化到磁盘

### 4. 结构化输出（意图识别）

使用 Pydantic 模型实现类型安全的意图识别：

```python
class Intent(BaseModel):
    type: str  # inquiry/complaint/order/refund/other
    confidence: float  # 0-1
    topic: str
    urgency: int  # 1-5

intent = model.with_structured_output(Intent).invoke(prompt)
```

## 数据库结构

系统使用 SQLite 存储业务数据：

- **users**: 用户信息
- **sessions**: 会话记录
- **messages**: 消息历史
- **tickets**: 工单管理
- **satisfaction**: 满意度评价

## 性能优化

1. **向量库缓存**: FAISS 索引持久化到磁盘
2. **连接池**: 数据库连接复用
3. **异步处理**: FastAPI 异步端点
4. **批量操作**: 数据库批量插入

## 扩展建议

### 1. 多语言支持

- 集成语言检测
- 使用多语言 embeddings
- 多语言知识库

### 2. 情感分析

```python
@tool
def analyze_sentiment(text: str) -> str:
    """分析用户情绪"""
    # 使用情感分析模型
    return "positive/negative/neutral"
```

### 3. 推荐系统

- 基于用户历史的协同过滤
- 商品推荐
- 常见问题推荐

## 部署建议

### 生产环境配置

1. **使用 PostgreSQL** 替代 SQLite
2. **Redis 缓存** 提升检索性能
3. **Nginx 反向代理** 负载均衡
4. **监控告警** Prometheus + Grafana

### 安全建议

1. 启用 HTTPS
2. 添加 API 密钥认证
3. 限流和防 DDoS
4. 数据加密存储

## 故障排查

### 常见问题

1. **向量库加载失败**
   - 删除 `faiss_index` 目录重新创建
   - 检查 embeddings 模型是否正确下载

2. **WebSocket 连接断开**
   - 检查网络连接
   - 查看服务器日志

3. **模型调用失败**
   - 验证 API Key 是否正确
   - 检查 API 配额

## 开发团队

本项目基于 LangChain 1.0 官方文档和最佳实践开发。

## 许可证

MIT License

## 相关资源

- [LangChain 官方文档](https://docs.langchain.com)
- [LangGraph 教程](https://docs.langchain.com/oss/python/langgraph)
- [FastAPI 文档](https://fastapi.tiangolo.com)
- [FAISS 文档](https://github.com/facebookresearch/faiss)

## 更新日志

### v2.0.0 (2025-01)

- 升级到 LangChain 1.0
- 集成 LangGraph Checkpointing
- 使用官方 Middleware
- RAG 最佳实践实现
- 完整的 WebSocket 支持
