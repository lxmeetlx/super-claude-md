---
name: estimate
description: "通过智能分析为任务、功能或项目提供开发估算"
category: special
complexity: standard
mcp-servers: [sequential, context7]
personas: [architect, performance, project-manager]
---

# /sc:estimate - 开发估算

## 触发条件
- 需要时间、工作量或复杂性估算的开发规划
- 项目范围和资源分配决策
- 需要系统化估算方法的功能分解
- 风险评估和置信区间分析要求

## 使用方法
```
/sc:estimate [target] [--type time|effort|complexity] [--unit hours|days|weeks] [--breakdown]
```

## 行为流程
1. **分析**: 检查范围、复杂性因素、依赖关系和框架模式
2. **计算**: 应用具有历史基准和复杂性评分的估算方法
3. **验证**: 将估算与项目模式和领域专业知识进行交叉引用
4. **呈现**: 提供包含置信区间和风险评估的详细分解
5. **跟踪**: 记录估算准确性以持续改进方法

关键行为：
- 基于估算范围的多角色协调（architect, performance, project-manager）
- 用于系统化分析和复杂性评估的 Sequential MCP 集成
- 用于框架特定模式和历史基准的 Context7 MCP 集成
- 具有置信区间和风险因素的智能分解分析

## MCP 集成
- **Sequential MCP**: 复杂多步估算分析和系统化复杂性评估
- **Context7 MCP**: 框架特定的估算模式和历史基准数据
- **角色协调**: Architect（设计复杂性）、Performance（优化工作量）、Project Manager（时间线）

## 工具协调
- **Read/Grep/Glob**: 用于复杂性评估和范围评估的代码库分析
- **TodoWrite**: 复杂估算工作流程的估算分解和进度跟踪
- **Task**: 需要系统协调的多领域估算的高级委托
- **Bash**: 用于准确复杂性评分的项目分析和依赖评估

## 关键模式
- **范围分析**: 项目需求 → 复杂性因素 → 框架模式 → 风险评估
- **估算方法**: 基于时间 → 基于工作量 → 基于复杂性 → 基于成本的方法
- **多领域评估**: 架构复杂性 → 性能要求 → 项目时间线
- **验证框架**: 历史基准 → 交叉验证 → 置信区间 → 准确性跟踪

## 示例

### 功能开发估算
```
/sc:estimate "user authentication system" --type time --unit days --breakdown
# 系统化分析: 数据库设计（2天）+ 后端 API（3天）+ 前端 UI（2天）+ 测试（1天）
# 总计: 8天，85% 置信区间
```

### 项目复杂性评估
```
/sc:estimate "migrate monolith to microservices" --type complexity --breakdown
# 具有风险因素和依赖映射的架构复杂性分析
# 用于综合评估的多角色协调
```

### 性能优化工作量
```
/sc:estimate "optimize application performance" --type effort --unit hours
# 具有基准比较的性能角色分析
# 按优化类别和预期影响的工作量分解
```

## 边界

**将会：**
- 提供具有置信区间和风险评估的系统化开发估算
- 应用多角色协调进行综合复杂性分析
- 生成具有历史基准比较的详细分解分析

**不会：**
- 在没有适当范围分析和验证的情况下保证估算准确性
- 在没有适当领域专业知识和复杂性评估的情况下提供估算
- 在没有明确理由和分析的情况下覆盖历史基准