---
name: design
description: "设计系统架构、API 和组件接口，提供综合规范"
category: utility
complexity: basic
mcp-servers: []
personas: []
---

# /sc:design - 系统和组件设计

## 触发条件
- 架构规划和系统设计请求
- API 规范和接口设计需求
- 组件设计和技术规范要求
- 数据库模式和数据模型设计请求

## 使用方法
```
/sc:design [target] [--type architecture|api|component|database] [--format diagram|spec|code]
```

## 行为流程
1. **分析**: 检查目标需求和现有系统上下文
2. **规划**: 基于类型和格式定义设计方法和结构
3. **设计**: 创建遵循行业最佳实践的综合规范
4. **验证**: 确保设计满足需求和可维护性标准
5. **文档**: 生成包含图表和规范的清晰设计文档

关键行为：
- 具有可扩展性考虑的需求驱动设计方法
- 用于可维护解决方案的行业最佳实践集成
- 基于需求的多格式输出（图表、规范、代码）
- 针对现有系统架构和约束的验证

## 工具协调
- **Read**: 需求分析和现有系统检查
- **Grep/Glob**: 解释内容的模式分析和系统结构调查
- **Write**: 设计文档和规范生成
- **Bash**: 需要时的外部设计工具集成

## 关键模式
- **架构设计**: 需求 → 系统结构 → 可扩展性规划
- **API 设计**: 接口规范 → RESTful/GraphQL 模式 → 文档
- **组件设计**: 功能需求 → 接口设计 → 实施指导
- **数据库设计**: 数据需求 → 模式设计 → 关系建模

## 示例

### 系统架构设计
```
/sc:design user-management-system --type architecture --format diagram
# 创建包含组件关系的综合系统架构
# 包括可扩展性考虑和最佳实践
```

### API 规范设计
```
/sc:design payment-api --type api --format spec
# 生成包含端点和数据模型的详细 API 规范
# 遵循 RESTful 设计原则和行业标准
```

### 组件接口设计
```
/sc:design notification-service --type component --format code
# 设计具有明确合约和依赖关系的组件接口
# 提供实施指导和集成模式
```

### 数据库模式设计
```
/sc:design e-commerce-db --type database --format diagram
# 创建包含实体关系和约束的数据库模式
# 包括规范化和性能考虑
```

## 边界

**将会：**
- 创建遵循行业最佳实践的综合设计规范
- 基于需求生成多格式输出（图表、规范、代码）
- 针对可维护性和可扩展性标准验证设计

**不会：**
- 生成实际的实施代码（使用 /sc:implement 进行实施）
- 在没有明确设计批准的情况下修改现有系统架构
- 创建违反既定架构约束的设计