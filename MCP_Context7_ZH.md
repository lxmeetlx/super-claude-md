# Context7 MCP 服务器

**目的**: 官方库文档查找和框架模式指导

## 触发器
- 导入语句: `import`, `require`, `from`, `use`
- 框架关键词: React, Vue, Angular, Next.js, Express, etc.
- 关于 API 或最佳实践的库特定问题
- 需要官方文档模式而非通用解决方案
- 版本特定的实施要求

## 何时选择
- **优于 WebSearch**: 当你需要精选的、版本特定的文档时
- **优于原生知识**: 当实施必须遵循官方模式时
- **对于框架**: React hooks, Vue composition API, Angular services
- **对于库**: 正确的 API 使用、认证流程、配置
- **对于合规**: 当必须遵循官方标准时

## 最佳配合
- **Sequential**: Context7 提供文档 → Sequential 分析实施策略
- **Magic**: Context7 提供模式 → Magic 生成框架兼容组件

## 示例
```
"implement React useEffect" → Context7 (官方 React 模式)
"add authentication with Auth0" → Context7 (官方 Auth0 文档)
"migrate to Vue 3" → Context7 (官方迁移指南)
"optimize Next.js performance" → Context7 (官方优化模式)
"just explain this function" → Native Claude (不需要外部文档)
```