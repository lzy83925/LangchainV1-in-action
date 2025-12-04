# LangChain 1.0 实战教程

> 从入门到实战的 LangChain 1.0 完整学习项目

## 📚 项目简介

这是一个完整的 LangChain 1.0 学习项目，包含从基础入门到企业级应用的全套教程和实战案例。所有代码基于 **LangChain 1.0** 和 **LangGraph 1.0** 最新 API 开发。B站上有完整的视频教学，地址如下：[LangchainV1.0实战-开篇_哔哩哔哩_bilibili](https://www.bilibili.com/video/BV1oVUDBxEBY/)

## 🎯 适合人群

- 想要学习 LangChain 1.0 的初学者
- 需要升级到 LangChain 1.0 的开发者
- 希望构建企业级 AI 应用的工程师
- 对 LLM 应用开发感兴趣的学习者

## 📖 教程目录

### 基础篇

#### [01 - LangChain 1.0 入门与环境搭建](./01LangChain%201.0%20入门与环境搭建.ipynb)
- ✅ LangChain 1.0 安装与配置
- ✅ 模型初始化（`init_chat_model`）
- ✅ 多轮对话实现
- ✅ 流式输出
- ✅ Agent 基础使用
- ✅ 实战：智能翻译助手

#### [02 - Models 和 Prompts 深入](./02LangChain%201.0%20Models%20和%20Prompts%20深入（v1.0%20新%20API）.ipynb)
- ✅ v1.0 模型 API 详解
- ✅ Prompt Template 最佳实践
- ✅ Few-shot Learning
- ✅ Chat Message Types
- ✅ 输出解析器
- ✅ 实战：智能文本分类系统

#### [03 - Tools 和 Agents](./03%20Langchain%201.0%20Tools%20和%20Agents.ipynb)
- ✅ 自定义工具开发
- ✅ Agent 类型与选择
- ✅ ReAct Agent 实现
- ✅ 工具调用链
- ✅ 错误处理机制
- ✅ 实战：多功能助手

### 进阶篇

#### [04 - 记忆和状态管理](./04LangChain%201.0%20记忆和状态管理.ipynb)
- ✅ ConversationBufferMemory
- ✅ ConversationSummaryMemory
- ✅ 持久化存储
- ✅ 会话管理
- ✅ 实战：智能对话系统

#### [05 - RAG（检索增强生成）](./05LangChain%201.0-RAG.ipynb)
- ✅ 文档加载与处理
- ✅ 文本分块策略
- ✅ Embeddings 向量化
- ✅ 向量数据库（FAISS/Chroma）
- ✅ 检索策略优化
- ✅ 实战：智能文档问答系统

#### [06 - Agent 高级特性](./06LangChain%201.0-Agent高级特性.ipynb)
- ✅ 多 Agent 协作
- ✅ 工具组合使用
- ✅ 自定义 Agent Executor
- ✅ 错误恢复机制
- ✅ 性能优化
- ✅ 实战：复杂任务处理系统

### 高级篇

#### [07 - LangGraph 入门](./07LangChain%201.0-LangGraph入门.ipynb)
- ✅ LangGraph 核心概念
- ✅ 状态图设计
- ✅ 节点与边
- ✅ 条件路由
- ✅ 循环控制
- ✅ Checkpointing
- ✅ 实战：工作流引擎

#### [08 - 生产级部署](./08LangChain%201.0-生产级部署.ipynb)
- ✅ 部署架构设计
- ✅ API 服务封装
- ✅ 性能优化
- ✅ 监控与日志
- ✅ 错误处理
- ✅ 安全性考虑

### 🚀 企业级实战项目

#### [智能客服系统](./project/)
一个功能完整的企业级智能客服系统，集成了所有核心技术栈：

**核心特性**
- ✅ **LangGraph Checkpointing** - 会话持久化，支持断线重连
- ✅ **官方 Middleware** - 对话自动总结、调用次数限制
- ✅ **RAG 最佳实践** - FAISS 向量数据库 + 智能检索
- ✅ **结构化输出** - 基于 Pydantic 的意图识别
- ✅ **实时通信** - WebSocket 双向通信
- ✅ **完整业务流程** - 知识库、工单、人工转接

**技术栈**
- LangChain 1.0 + LangGraph 1.0
- FastAPI + WebSocket
- FAISS 向量数据库
- SQLite 持久化
- HuggingFace Embeddings

**快速开始**
```bash
cd project
cp .env.example .env
# 编辑 .env 填入 API Key
pip install -r requirements.txt
python project10_customer_service_system_v2.py
```

详细文档请查看 [项目 README](./project/README.md)

## 🛠️ 技术栈

### 核心框架
- **LangChain**: 1.0+
- **LangGraph**: 1.0+
- **LangSmith**: 最新版

### LLM 服务商
- **SiliconFlow** (硅基流动) - 国内访问友好
  - Qwen 系列模型
  - DeepSeek 系列模型
- **OpenAI** - 兼容接口
- **其他国产模型** - 百度文心、智谱 GLM 等

### 向量数据库
- FAISS - Meta 开源
- Chroma - 轻量级选择

### Web 框架
- FastAPI - 高性能异步
- WebSocket - 实时通信

## 📦 环境准备

### 1. Python 环境
```bash
# 推荐使用 Python 3.10+
python --version

# 创建虚拟环境（可选）
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
```

### 2. 安装依赖
```bash
# 安装 LangChain 1.0
pip install -U langchain langchain-openai

# 安装完整依赖（用于实战项目）
pip install -r project/requirements.txt
```

### 3. API Key 配置

获取硅基流动 API Key：
1. 访问 [硅基流动官网](https://siliconflow.cn)
2. 注册并获取 API Key
3. 配置环境变量：

```bash
# Linux/Mac
export SILICONFLOW_API_KEY="your-api-key"

# Windows
set SILICONFLOW_API_KEY=your-api-key
```

或创建 `.env` 文件：
```
SILICONFLOW_API_KEY=your-api-key
```

## 🎓 学习路径

### 🔰 初级路径（1-2周）
1. 完成 01-03 课程（入门、Models、Agents）
2. 理解核心概念和 API 使用
3. 完成每章节的实战练习

### 🔥 中级路径（2-3周）
1. 完成 04-06 课程（记忆、RAG、高级 Agent）
2. 深入理解 RAG 和状态管理
3. 尝试优化和改进示例代码

### 🚀 高级路径（3-4周）
1. 完成 07-08 课程（LangGraph、生产部署）
2. 学习企业级实战项目
3. 部署自己的 AI 应用

## 💡 核心概念

### LangChain 1.0 重要变更

#### 1. 模型初始化
```python
# ❌ v0.x 旧方式
from langchain.chat_models import ChatOpenAI
model = ChatOpenAI(...)

# ✅ v1.0 新方式
from langchain.chat_models import init_chat_model
model = init_chat_model(
    "Qwen/Qwen2.5-7B-Instruct",
    model_provider="openai",
    base_url="https://api.siliconflow.cn/v1",
    api_key=API_KEY
)
```

#### 2. Agent 创建
```python
# ❌ v0.x 旧方式
from langchain.agents import initialize_agent
agent = initialize_agent(...)

# ✅ v1.0 新方式
from langchain.agents import create_agent
agent = create_agent(
    model=model,
    tools=tools,
    system_prompt="你是一个助手"
)
```

#### 3. 消息类型
```python
from langchain_core.messages import (
    HumanMessage,      # 用户消息
    AIMessage,         # AI 回复
    SystemMessage,     # 系统提示
    ToolMessage        # 工具调用结果
)
```

## 📊 项目结构

```
LangchainV1-in-action/
├── 01LangChain 1.0 入门与环境搭建.ipynb
├── 02LangChain 1.0 Models 和 Prompts 深入.ipynb
├── 03 Langchain 1.0 Tools 和 Agents.ipynb
├── 04LangChain 1.0 记忆和状态管理.ipynb
├── 05LangChain 1.0-RAG.ipynb
├── 06LangChain 1.0-Agent高级特性.ipynb
├── 07LangChain 1.0-LangGraph入门.ipynb
├── 08LangChain 1.0-生产级部署.ipynb
├── project/                          # 企业级实战项目
│   ├── README.md                     # 项目详细文档
│   ├── requirements.txt              # 项目依赖
│   ├── project10_customer_service_system_v2.py  # 主程序
│   ├── quick_start.py                # 快速开始
│   ├── Dockerfile                    # Docker 部署
│   ├── docker-compose.yml
│   ├── .env.example                  # 环境变量模板
│   └── ...
└── README.md                         # 本文件
```

## 🎯 实战练习建议

### 练习 1：个人知识库助手
- 使用 RAG 技术
- 上传个人文档
- 实现智能问答

### 练习 2：多功能 AI 助手
- 集成多个工具（天气、搜索、计算器）
- 实现 ReAct 模式
- 添加记忆功能

### 练习 3：企业智能客服
- 基于 project 示例
- 定制化知识库
- 添加业务逻辑

## 🔧 常见问题

### 1. 网络连接问题
如果无法访问 HuggingFace，使用国内镜像：
```python
os.environ["HF_ENDPOINT"] = "https://hf-mirror.com"
```

### 2. 模型调用失败
- 检查 API Key 是否正确
- 确认账户余额充足
- 查看 API 配额限制

### 3. 依赖安装问题
```bash
# 使用清华镜像源
pip install -i https://pypi.tuna.tsinghua.edu.cn/simple -r requirements.txt
```

## 📚 参考资源

### 官方文档
- [LangChain 官方文档](https://docs.langchain.com)
- [LangGraph 文档](https://docs.langchain.com/oss/python/langgraph)
- [LangSmith 文档](https://docs.smith.langchain.com)

### 社区资源
- [LangChain GitHub](https://github.com/langchain-ai/langchain)
- [LangChain 中文社区](https://langchain.com.cn)
- [硅基流动文档](https://docs.siliconflow.cn)

### 推荐阅读
- 《Building LLM Apps》
- 《Patterns for Building LLM-based Systems & Products》
- LangChain 官方博客

## 🤝 贡献指南

欢迎提交 Issue 和 Pull Request！

### 贡献内容
- 修复错误和优化代码
- 补充文档和注释
- 添加新的实战案例
- 分享学习心得

## 📄 许可证

MIT License

## 🙏 致谢

感谢以下开源项目：
- LangChain 团队
- SiliconFlow（硅基流动）
- HuggingFace
- FastAPI

## 📞 联系方式

如有问题或建议，欢迎通过以下方式联系：
- 提交 GitHub Issue
- 邮件讨论
- 社区交流

---

⭐ 如果这个项目对你有帮助，欢迎 Star！

💬 有任何问题，欢迎提 Issue 讨论！

🚀 祝学习愉快，早日构建出自己的 AI 应用！
