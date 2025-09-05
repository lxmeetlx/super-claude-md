---
name: select-tool
description: "基于复杂性评分和操作分析的智能 MCP 工具选择"
category: special
complexity: high
mcp-servers: [serena, morphllm]
personas: []
---

# /sc:select-tool - 智能 MCP 工具选择

## 触发条件
- 需要在 Serena 和 Morphllm 之间进行最优 MCP 工具选择的操作
- 需要复杂性分析和能力匹配的元系统决策
- 需要性能与准确性权衡的工具路由决策
- 受益于智能工具能力评估的操作

## 使用方法
```
/sc:select-tool [operation] [--analyze] [--explain]
```

## 行为流程
1. **解析**: 分析操作类型、范围、文件数量和复杂性指标
2. **评分**: 跨各种操作因素应用多维复杂性评分
3. **匹配**: 将操作需求与 Serena 和 Morphllm 能力进行比较
4. **选择**: 基于评分矩阵和性能要求选择最优工具
5. **验证**: 验证选择准确性并提供置信度指标

关键行为：
- 基于文件数量、操作类型、语言和框架要求的复杂性评分
- 评估速度与准确性权衡以进行最优选择的性能评估
- 具有直接映射和基于阈值的路由规则的决策逻辑矩阵
- Serena（语义操作）与 Morphllm（模式操作）的工具能力匹配

## MCP 集成
- **Serena MCP**: 语义操作、LSP 功能、符号导航和项目上下文的最佳选择
- **Morphllm MCP**: 基于模式的编辑、批量转换和速度关键操作的最佳选择
- **决策矩阵**: 基于复杂性评分和操作特征的智能路由

## 工具协调
- **get_current_config**: 用于工具能力评估的系统配置分析
- **execute_sketched_edit**: 用于选择准确性的操作测试和验证
- **Read/Grep**: 操作上下文分析和复杂性因素识别
- **集成**: refactor、edit、implement 和 improve 命令使用的自动选择逻辑

## 关键模式
- **直接映射**: 符号操作 → Serena，模式编辑 → Morphllm，内存操作 → Serena
- **复杂性阈值**: 分数 >0.6 → Serena，分数 <0.4 → Morphllm，0.4-0.6 → 基于功能
- **性能权衡**: 速度要求 → Morphllm，准确性要求 → Serena
- **回退策略**: Serena → Morphllm → 原生工具降级链

## 示例

### 复杂重构操作
```
/sc:select-tool "rename function across 10 files" --analyze
# 分析: 高复杂性（多文件、符号操作）
# 选择: Serena MCP（LSP 能力、语义理解）
```

### 基于模式的批量编辑
```
/sc:select-tool "update console.log to logger.info across project" --explain
# 分析: 基于模式的转换，速度优先
# 选择: Morphllm MCP（模式匹配、批量操作）
```

### 内存管理操作
```
/sc:select-tool "save project context and discoveries"
# 直接映射: 内存操作 → Serena MCP
# 理由: 项目上下文和跨会话持久性
```

## 边界

**将会：**
- 分析操作并在 Serena 和 Morphllm 之间提供最优工具选择
- 基于文件数量、操作类型和要求应用复杂性评分
- 提供 <100ms 决策时间，选择准确性 >95%

**不会：**
- 当用户有明确偏好时覆盖显式工具规范
- 在没有适当复杂性分析和能力匹配的情况下选择工具
- 为了便利或速度而妥协性能要求