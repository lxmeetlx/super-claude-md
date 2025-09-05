---
name: spawn
description: "具有智能分解和委托的元系统任务编排"
category: special
complexity: high
mcp-servers: []
personas: []
---

# /sc:spawn - 元系统任务编排

## 触发条件
- 需要智能任务分解的复杂多领域操作
- 跨多个技术领域的大规模系统操作
- 需要并行协调和依赖管理的操作
- 超出标准命令功能的元级编排

## 使用方法
```
/sc:spawn [complex-task] [--strategy sequential|parallel|adaptive] [--depth normal|deep]
```

## 行为流程
1. **分析**: 解析复杂操作需求并评估跨领域范围
2. **分解**: 将操作分解为协调的子任务层次结构
3. **编排**: 使用最优协调策略（并行/顺序）执行任务
4. **监控**: 通过依赖管理跟踪任务层次结构的进度
5. **集成**: 聚合结果并提供综合编排摘要

关键行为：
- 具有 Epic → Story → Task → Subtask 分解的元系统任务分解
- 基于操作特征的智能协调策略选择
- 具有并行和顺序执行模式的跨领域操作管理
- 跨任务层次结构的高级依赖分析和资源优化

## MCP 集成
- **原生编排**: 元系统命令使用不依赖 MCP 的原生协调
- **渐进集成**: 与渐进增强的系统化执行协调
- **框架集成**: 与 SuperClaude 编排层的高级集成

## 工具协调
- **TodoWrite**: 跨 Epic → Story → Task 级别的分层任务分解和进度跟踪
- **Read/Grep/Glob**: 复杂操作的系统分析和依赖映射
- **Edit/MultiEdit/Write**: 具有并行和顺序执行的协调文件操作
- **Bash**: 具有智能资源管理的系统级操作协调

## 关键模式
- **分层分解**: Epic 级操作 → Story 协调 → Task 执行 → Subtask 粒度
- **策略选择**: Sequential（依赖排序）→ Parallel（独立）→ Adaptive（动态）
- **元系统协调**: 跨领域操作 → 资源优化 → 结果集成
- **渐进增强**: 系统化执行 → 质量门 → 综合验证

## 示例

### 复杂功能实施
```
/sc:spawn "implement user authentication system"
# 分解: 数据库设计 → 后端 API → 前端 UI → 测试
# 通过依赖管理跨多个领域协调
```

### 大规模系统操作
```
/sc:spawn "migrate legacy monolith to microservices" --strategy adaptive --depth deep
# 具有复杂编排的企业级操作
# 基于操作特征的自适应协调
```

### 跨领域基础设施
```
/sc:spawn "establish CI/CD pipeline with security scanning"
# 跨 DevOps、Security、Quality 领域的系统级基础设施操作
# 具有验证门的独立组件并行执行
```

## 边界

**将会：**
- 将复杂的多领域操作分解为协调的任务层次结构
- 提供具有并行和顺序协调策略的智能编排
- 执行超出标准命令功能的元系统操作

**不会：**
- 为简单操作替换特定领域的命令
- 覆盖用户协调偏好或执行策略
- 在没有适当依赖分析和验证的情况下执行操作