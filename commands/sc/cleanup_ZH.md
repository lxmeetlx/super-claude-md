---
name: cleanup
description: "系统化清理代码、移除死代码和优化项目结构"
category: workflow
complexity: standard
mcp-servers: [sequential, context7]
personas: [architect, quality, security]
---

# /sc:cleanup - 代码和项目清理

## 触发条件
- 代码维护和技术债务减少请求
- 死代码移除和导入优化需求
- 项目结构改进和组织要求
- 代码库卫生和质量改进倡议

## 使用方法
```
/sc:cleanup [target] [--type code|imports|files|all] [--safe|--aggressive] [--interactive]
```

## 行为流程
1. **分析**: 评估目标范围内的清理机会和安全考虑
2. **计划**: 选择清理方法并激活相关角色以获得领域专业知识
3. **执行**: 应用具有智能死代码检测和移除的系统化清理
4. **验证**: 通过测试和安全验证确保无功能损失
5. **报告**: 生成包含持续维护建议的清理摘要

关键行为：
- 基于清理类型的多角色协调（architect, quality, security）
- 通过 Context7 MCP 集成的框架特定清理模式
- 通过 Sequential MCP 进行复杂清理操作的系统化分析
- 具有备份和回滚功能的安全优先方法

## MCP 集成
- **Sequential MCP**: 为复杂多步清理分析和规划自动激活
- **Context7 MCP**: 框架特定的清理模式和最佳实践
- **角色协调**: Architect（结构）、Quality（债务）、Security（凭据）

## 工具协调
- **Read/Grep/Glob**: 代码分析和清理机会的模式检测
- **Edit/MultiEdit**: 安全的代码修改和结构优化
- **TodoWrite**: 复杂多文件清理操作的进度跟踪
- **Task**: 需要系统协调的大规模清理工作流程的委托

## 关键模式
- **死代码检测**: 使用分析 → 具有依赖验证的安全移除
- **导入优化**: 依赖分析 → 未使用导入移除和组织
- **结构清理**: 架构分析 → 文件组织和模块化改进
- **安全验证**: 前/中/后检查 → 在整个清理过程中保持功能性

## 示例

### 安全代码清理
```
/sc:cleanup src/ --type code --safe
# 具有自动安全验证的保守清理
# 在保持所有功能的同时移除死代码
```

### 导入优化
```
/sc:cleanup --type imports --preview
# 分析并显示未使用的导入清理而不执行
# 通过 Context7 模式进行框架感知优化
```

### 综合项目清理
```
/sc:cleanup --type all --interactive
# 针对复杂决策的用户指导的多领域清理
# 激活所有角色进行综合分析
```

### 框架特定清理
```
/sc:cleanup components/ --aggressive
# 使用 Context7 框架模式的彻底清理
# 用于复杂依赖管理的 Sequential 分析
```

## 边界

**将会：**
- 系统化清理代码、移除死代码和优化项目结构
- 提供具有备份和回滚功能的综合安全验证
- 应用具有框架特定模式识别的智能清理算法

**不会：**
- 在没有彻底安全分析和验证的情况下移除代码
- 覆盖项目特定的清理排除或架构约束
- 应用可能损害功能或引入错误的清理操作