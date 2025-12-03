# 项目结构说明

```
project/
│
├── project10_customer_service_system_v2.py  # 主程序文件
│   ├── 数据模型定义 (Intent, Ticket)
│   ├── 数据库管理 (Database)
│   ├── 知识库管理 (KnowledgeBase)
│   ├── 工具定义 (search_knowledge, create_ticket_tool, transfer_to_human)
│   ├── 智能客服 Agent (CustomerServiceAgent)
│   └── FastAPI 服务 (WebSocket + HTTP API)
│
├── requirements.txt                          # pip 依赖列表
├── pyproject.toml                            # uv 项目配置
├── .env.example                              # 环境变量模板
├── .gitignore                                # Git 忽略规则
│
├── README.md                                 # 项目文档
├── PROJECT_STRUCTURE.md                      # 本文件
│
├── Dockerfile                                # Docker 镜像构建
├── docker-compose.yml                        # Docker Compose 配置
│
├── quick_start.py                            # 快速启动检查脚本
├── start_server.sh                           # Linux/Mac 启动脚本
└── start_server.bat                          # Windows 启动脚本
```

## 运行时生成的文件/目录

```
project/
├── .env                                      # 环境变量配置（需手动创建）
├── customer_service.db                       # 业务数据库（自动创建）
├── checkpoints.db                            # 会话持久化数据库（自动创建）
├── faiss_index/                              # FAISS 向量库（自动创建）
│   ├── index.faiss                           # 向量索引
│   └── index.pkl                             # 元数据
└── data/                                     # 数据目录（可选）
```

## 核心模块说明

### 1. 数据模型 (Models)

- **Intent**: 用户意图识别结构
  - type: 意图类型
  - confidence: 置信度
  - topic: 具体主题
  - urgency: 紧急程度

- **Ticket**: 工单数据结构
  - ticket_id: 工单编号
  - user_id: 用户ID
  - title: 工单标题
  - description: 问题描述
  - status: 处理状态
  - priority: 优先级

### 2. 数据库管理 (Database)

管理 SQLite 数据库，包含以下表：

- **users**: 用户信息
- **sessions**: 会话记录
- **messages**: 消息历史
- **tickets**: 工单管理
- **satisfaction**: 满意度评价

主要方法：
- `init_db()`: 初始化数据库表
- `create_user()`: 创建用户
- `create_session()`: 创建会话
- `save_message()`: 保存消息
- `create_ticket()`: 创建工单
- `get_statistics()`: 获取统计数据

### 3. 知识库管理 (KnowledgeBase)

使用 RAG 最佳实践管理知识库：

- **Embeddings**: BGE-small-zh-v1.5 中文模型
- **文本分割**: RecursiveCharacterTextSplitter
- **向量存储**: FAISS + 余弦相似度
- **持久化**: 支持保存和加载向量索引

主要方法：
- `_create_knowledge_docs()`: 创建知识文档
- `search()`: 检索知识库
- `add_document()`: 动态添加文档

### 4. 工具定义 (Tools)

三个核心工具函数：

- **search_knowledge**: 搜索知识库
- **create_ticket_tool**: 创建工单
- **transfer_to_human**: 转接人工客服

### 5. 智能客服 Agent (CustomerServiceAgent)

集成了以下特性：

- **模型**: Qwen2.5-7B-Instruct (SiliconFlow)
- **Middleware**:
  - SummarizationMiddleware: 对话自动总结
  - ModelCallLimitMiddleware: 调用次数限制
- **Checkpointing**: SqliteSaver 会话持久化
- **工具集成**: 三个核心工具

主要方法：
- `process()`: 处理用户消息并返回回复

### 6. FastAPI 服务

提供以下端点：

**HTTP 端点**:
- `GET /`: 系统状态
- `GET /stats`: 统计数据
- `GET /docs`: API 文档

**WebSocket 端点**:
- `WS /ws/{session_id}`: 实时聊天通信

## 数据流程

```
用户输入
    ↓
WebSocket 接收
    ↓
保存到数据库
    ↓
意图识别（可选）
    ↓
Agent 处理
    ├── 搜索知识库
    ├── 创建工单
    └── 转接人工
    ↓
生成回复
    ↓
保存到数据库
    ↓
WebSocket 发送
    ↓
用户收到回复
```

## 会话持久化流程

```
用户连接
    ↓
生成 session_id
    ↓
创建用户和会话记录
    ↓
LangGraph Checkpointing 自动管理状态
    ├── 每次对话自动保存
    ├── 超过 2000 tokens 自动总结
    └── 断线重连自动恢复
    ↓
会话结束
```

## 配置说明

### 环境变量 (.env)

```bash
# 必需配置
SILICONFLOW_API_KEY=your_api_key_here

# 可选配置（有默认值）
DB_PATH=customer_service.db
CHECKPOINTS_DB=checkpoints.db
FAISS_INDEX_PATH=faiss_index
HOST=0.0.0.0
PORT=8000
```

### 模型配置

在代码中可修改：
- `MODEL_NAME`: 模型名称
- `temperature`: 温度参数（0.3）
- `max_tokens_before_summary`: 总结阈值（2000）
- `messages_to_keep`: 保留消息数（3）
- `run_limit`: 调用次数限制（15）

### 向量检索配置

在代码中可修改：
- `chunk_size`: 分块大小（500）
- `chunk_overlap`: 重叠大小（50）
- `search_k`: 检索数量（2）

## 扩展指南

### 1. 添加新工具

```python
@tool
def your_new_tool(param: str) -> str:
    """工具描述"""
    # 实现逻辑
    return result

# 在 CustomerServiceAgent.__init__ 中添加
self.tools = [
    search_knowledge,
    create_ticket_tool,
    transfer_to_human,
    your_new_tool  # 👈 添加新工具
]
```

### 2. 添加新知识

```python
# 在 KnowledgeBase._create_knowledge_docs 中添加
{
    "content": "新知识内容...",
    "category": "分类"
}

# 或动态添加
kb.add_document("新内容", {"category": "新分类"})
```

### 3. 自定义 Middleware

```python
from langchain.agents.middleware import BaseMiddleware

class CustomMiddleware(BaseMiddleware):
    def pre_invoke(self, inputs):
        # 调用前处理
        return inputs

    def post_invoke(self, outputs):
        # 调用后处理
        return outputs

# 添加到 agent
self.agent = create_agent(
    middleware=[
        self.call_limit_middleware,
        self.summarization_middleware,
        CustomMiddleware()  # 👈 添加自定义 middleware
    ]
)
```

## 性能优化建议

1. **向量库优化**
   - 使用 IVF 索引（大规模数据）
   - 调整 chunk_size 和 chunk_overlap
   - 使用更好的 embeddings 模型

2. **数据库优化**
   - 添加索引
   - 使用连接池
   - 改用 PostgreSQL（生产环境）

3. **缓存优化**
   - 缓存热点查询结果
   - 使用 Redis 缓存
   - CDN 加速静态资源

4. **并发优化**
   - 使用异步 API
   - 增加工作进程数
   - 负载均衡

## 监控和日志

推荐添加：

1. **日志系统**
   - 使用 Python logging
   - 结构化日志（JSON）
   - 日志轮转

2. **监控指标**
   - 响应时间
   - 错误率
   - 用户活跃度
   - 模型调用次数

3. **告警系统**
   - 错误告警
   - 性能告警
   - 容量告警

## 常见问题

### Q1: 向量库加载失败？
A: 删除 `faiss_index` 目录，系统会自动重建。

### Q2: WebSocket 连接断开？
A: 检查网络连接和防火墙设置。

### Q3: API 调用失败？
A: 验证 API Key 是否正确，检查配额。

### Q4: 内存占用过高？
A: 调整 `max_tokens_before_summary` 参数，及时总结对话。

## 安全建议

1. **API Key 保护**
   - 不要提交到 Git
   - 使用环境变量
   - 定期轮转

2. **输入验证**
   - 验证用户输入
   - 防止注入攻击
   - 限制输入长度

3. **访问控制**
   - 添加身份认证
   - 实现权限管理
   - 限流保护

## 部署检查清单

- [ ] 配置环境变量
- [ ] 安装所有依赖
- [ ] 初始化数据库
- [ ] 测试 API 连接
- [ ] 配置反向代理
- [ ] 启用 HTTPS
- [ ] 设置日志系统
- [ ] 配置监控告警
- [ ] 备份策略
- [ ] 灾难恢复计划
