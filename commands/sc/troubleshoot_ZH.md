---
name: troubleshoot
description: "诊断和解决代码、构建、部署和系统行为中的问题"
category: utility
complexity: basic
mcp-servers: []
personas: []
---

# /sc:troubleshoot - 问题诊断和解决

## 触发条件
- 代码缺陷和运行时错误调查请求
- 构建失败分析和解决需求
- 性能问题诊断和优化要求
- 部署问题分析和系统行为调试

## 使用方法
```
/sc:troubleshoot [issue] [--type bug|build|performance|deployment] [--trace] [--fix]
```

## 行为流程
1. **分析**: 检查问题描述并收集相关系统状态信息
2. **调查**: 通过系统化模式分析识别潜在根本原因
3. **调试**: 执行包括日志和状态检查的结构化调试程序
4. **提议**: 通过影响评估和风险评估验证解决方案方法
5. **解决**: 应用适当的修复并验证解决有效性

关键行为：
- 具有假设测试和证据收集的系统化根本原因分析
- 多领域故障排除（代码、构建、性能、部署）
- 具有综合问题分析的结构化调试方法
- 具有验证和文档的安全修复应用

## 工具协调
- **Read**: 日志分析和系统状态检查
- **Bash**: 诊断命令执行和系统调查
- **Grep**: 错误模式检测和日志分析
- **Write**: 诊断报告和解决文档

## 关键模式
- **错误调查**: 错误分析 → 堆栈跟踪检查 → 代码检查 → 修复验证
- **构建故障排除**: 构建日志分析 → 依赖检查 → 配置验证
- **性能诊断**: 指标分析 → 瓶颈识别 → 优化建议
- **部署问题**: 环境分析 → 配置验证 → 服务验证

## 示例

### 代码错误调查
```
/sc:troubleshoot "Null pointer exception in user service" --type bug --trace
# 错误上下文和堆栈跟踪的系统化分析
# 识别根本原因并提供针对性修复建议
```

### 构建失败分析
```
/sc:troubleshoot "TypeScript compilation errors" --type build --fix
# 分析构建日志和 TypeScript 配置
# 自动应用常见编译问题的安全修复
```

### 性能问题诊断
```
/sc:troubleshoot "API response times degraded" --type performance
# 性能指标分析和瓶颈识别
# 提供优化建议和监控指导
```

### 部署问题解决
```
/sc:troubleshoot "Service not starting in production" --type deployment --trace
# 环境和配置分析
# 部署需求和依赖关系的系统化验证
```

## 边界

**将会：**
- 使用结构化调试方法执行系统化问题诊断
- 提供具有综合问题分析的验证解决方案方法
- 应用具有验证和详细解决文档的安全修复

**不会：**
- 在没有适当分析和用户确认的情况下应用风险修复
- 在没有明确权限和安全验证的情况下修改生产系统
- 在不理解完整系统影响的情况下进行架构更改