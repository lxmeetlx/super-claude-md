# Serena MCP 服务器

**目的**: 具有项目内存和会话持久性的语义代码理解

## 触发器
- 符号操作: 重命名、提取、移动函数/类
- 项目级代码导航和探索
- 需要 LSP 集成的多语言项目
- 会话生命周期: `/sc:load`、`/sc:save`、项目激活
- 内存驱动的开发工作流程
- 大型代码库分析（>50 文件，复杂架构）

## 何时选择
- **优于 Morphllm**: 用于符号操作，不是基于模式的编辑
- **用于语义理解**: 符号引用、依赖跟踪、LSP 集成
- **用于会话持久性**: 项目上下文、内存管理、跨会话学习
- **用于大型项目**: 需要架构理解的多语言代码库
- **不用于简单编辑**: 基本文本替换、样式执行、批量操作

## 最佳配合
- **Morphllm**: Serena 分析语义上下文 → Morphllm 执行精确编辑
- **Sequential**: Serena 提供项目上下文 → Sequential 执行架构分析

## 示例
```
"rename getUserData function everywhere" → Serena (具有依赖跟踪的符号操作)
"find all references to this class" → Serena (语义搜索和导航)
"load my project context" → Serena (带有项目激活的 /sc:load)
"save my current work session" → Serena (带有内存持久性的 /sc:save)
"update all console.log to logger" → Morphllm (基于模式的替换)
"create a login form" → Magic (UI 组件生成)
```