---
name: implement
description: "具有智能角色激活和 MCP 集成的功能和代码实施"
category: workflow
complexity: standard
mcp-servers: [context7, sequential, magic, playwright]
personas: [architect, frontend, backend, security, qa-specialist]
---

# /sc:implement - 功能实施

> **Context Framework 注意**: 当 Claude Code 用户输入 `/sc:implement` 模式时，此行为指令会激活。它指导 Claude 协调专业角色和 MCP 工具进行综合实施。

## 触发条件
- 组件、API 或完整功能的功能开发请求
- 具有框架特定要求的代码实施需求
- 需要协调专业知识的多领域开发
- 需要测试和验证集成的实施项目

## Context 触发模式
```
/sc:implement [feature-description] [--type component|api|service|feature] [--framework react|vue|express] [--safe] [--with-tests]
```
**使用方法**: 在 Claude Code 对话中输入此模式，以激活具有协调专业知识和系统化开发方法的实施行为模式。

## 行为流程
1. **分析**: 检查实施需求并检测技术上下文
2. **计划**: 选择方法并激活相关角色以获得领域专业知识
3. **生成**: 使用框架特定最佳实践创建实施代码
4. **验证**: 在整个开发过程中应用安全和质量验证
5. **集成**: 更新文档并提供测试建议

关键行为：
- 基于上下文的角色激活（architect, frontend, backend, security, qa）
- 通过 Context7 和 Magic MCP 集成的框架特定实施
- 通过 Sequential MCP 的系统化多组件协调
- 使用 Playwright 进行验证的综合测试集成

## MCP 集成
- **Context7 MCP**: React、Vue、Angular、Express 的框架模式和官方文档
- **Magic MCP**: 为 UI 组件生成和设计系统集成自动激活
- **Sequential MCP**: 复杂多步分析和实施规划
- **Playwright MCP**: 测试验证和质量保证集成

## 工具协调
- **Write/Edit/MultiEdit**: 用于实施的代码生成和修改
- **Read/Grep/Glob**: 用于一致性的项目分析和模式检测
- **TodoWrite**: 复杂多文件实施的进度跟踪
- **Task**: 需要系统协调的大规模功能开发的委托

## 关键模式
- **上下文检测**: 框架/技术栈 → 适当的角色和 MCP 激活
- **实施流程**: 需求 → 代码生成 → 验证 → 集成
- **多角色协调**: Frontend + Backend + Security → 综合解决方案
- **质量集成**: 实施 → 测试 → 文档 → 验证

## 示例

### React 组件实施
```
/sc:implement user profile component --type component --framework react
# Magic MCP 生成具有设计系统集成的 UI 组件
# Frontend 角色确保最佳实践和可访问性
```

### API 服务实施
```
/sc:implement user authentication API --type api --safe --with-tests
# Backend 角色处理服务器端逻辑和数据处理
# Security 角色确保认证最佳实践
```

### 全栈功能
```
/sc:implement payment processing system --type feature --with-tests
# 多角色协调：architect, frontend, backend, security
# Sequential MCP 分解复杂的实施步骤
```

### 框架特定实施
```
/sc:implement dashboard widget --framework vue
# Context7 MCP 提供 Vue 特定模式和文档
# 具有官方最佳实践的框架适当实施
```

## 边界

**将会：**
- 通过智能角色激活和 MCP 协调实施功能
- 应用框架特定最佳实践和安全验证
- 提供包含测试和文档集成的综合实施

**不会：**
- 在没有适当角色咨询的情况下做出架构决策
- 实施与安全策略或架构约束冲突的功能
- 覆盖用户指定的安全约束或绕过质量门