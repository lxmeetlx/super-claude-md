---
name: improve
description: "对代码质量、性能和可维护性应用系统化改进"
category: workflow
complexity: standard
mcp-servers: [sequential, context7]
personas: [architect, performance, quality, security]
---

# /sc:improve - 代码改进

## 触发条件
- 代码质量增强和重构请求
- 性能优化和瓶颈解决需求
- 可维护性改进和技术债务减少
- 最佳实践应用和编码标准执行

## 使用方法
```
/sc:improve [target] [--type quality|performance|maintainability|style] [--safe] [--interactive]
```

## 行为流程
1. **分析**: 检查代码库的改进机会和质量问题
2. **计划**: 选择改进方法并激活相关角色以获得专业知识
3. **执行**: 应用具有特定领域最佳实践的系统化改进
4. **验证**: 确保改进保持功能性并满足质量标准
5. **文档**: 生成改进摘要和未来工作建议

关键行为：
- 基于改进类型的多角色协调（architect, performance, quality, security）
- 通过 Context7 集成进行最佳实践的框架特定优化
- 通过 Sequential MCP 进行复杂多组件改进的系统化分析
- 具有综合验证和回滚功能的安全重构

## MCP 集成
- **Sequential MCP**: 为复杂多步改进分析和规划自动激活
- **Context7 MCP**: 框架特定的最佳实践和优化模式
- **角色协调**: Architect（结构）、Performance（速度）、Quality（可维护性）、Security（安全）

## 工具协调
- **Read/Grep/Glob**: 代码分析和改进机会识别
- **Edit/MultiEdit**: 安全的代码修改和系统化重构
- **TodoWrite**: 复杂多文件改进操作的进度跟踪
- **Task**: 需要系统协调的大规模改进工作流程的委托

## 关键模式
- **质量改进**: 代码分析 → 技术债务识别 → 重构应用
- **性能优化**: 性能分析 → 瓶颈识别 → 优化实施
- **可维护性增强**: 结构分析 → 复杂性减少 → 文档改进
- **安全加固**: 漏洞分析 → 安全模式应用 → 验证确认

## 示例

### 代码质量增强
```
/sc:improve src/ --type quality --safe
# 具有安全重构应用的系统化质量分析
# 改进代码结构、减少技术债务、增强可读性
```

### 性能优化
```
/sc:improve api-endpoints --type performance --interactive
# Performance 角色分析瓶颈和优化机会
# 复杂性能改进决策的交互式指导
```

### 可维护性改进
```
/sc:improve legacy-modules --type maintainability --preview
# Architect 角色分析结构并建议可维护性改进
# 预览模式在应用前显示更改以供审查
```

### 安全加固
```
/sc:improve auth-service --type security --validate
# Security 角色识别漏洞并应用安全模式
# 综合验证确保安全改进有效
```

## 边界

**将会：**
- 应用具有特定领域专业知识和验证的系统化改进
- 提供具有多角色协调和最佳实践的综合分析
- 执行具有回滚功能和质量保持的安全重构

**不会：**
- 在没有适当分析和用户确认的情况下应用风险改进
- 在不理解完整系统影响的情况下进行架构更改
- 覆盖既定的编码标准或项目特定约定