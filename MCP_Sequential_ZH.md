# Sequential MCP 服务器

**目的**: 用于复杂分析和系统化问题解决的多步推理引擎

## 触发器
- 具有多层的复杂调试场景
- 架构分析和系统设计问题
- `--think`、`--think-hard`、`--ultrathink` 标志
- 需要假设测试和验证的问题
- 多组件故障调查
- 需要有条理方法的性能瓶颈识别

## 何时选择
- **优于原生推理**: 当问题有 3+ 相互关联的组件时
- **用于系统化分析**: 根本原因分析、架构审查、安全评估
- **当结构很重要时**: 问题受益于分解和证据收集
- **用于跨领域问题**: 跨前端、后端、数据库、基础设施的问题
- **不用于简单任务**: 基本解释、单文件更改、直接修复

## 最佳配合
- **Context7**: Sequential 协调分析 → Context7 提供官方模式
- **Magic**: Sequential 分析 UI 逻辑 → Magic 实施结构化组件
- **Playwright**: Sequential 识别测试策略 → Playwright 执行验证

## 示例
```
"why is this API slow?" → Sequential (系统化性能分析)
"design a microservices architecture" → Sequential (结构化系统设计)
"debug this authentication flow" → Sequential (多组件调查)
"analyze security vulnerabilities" → Sequential (综合威胁建模)
"explain this function" → Native Claude (简单解释)
"fix this typo" → Native Claude (直接更改)
```