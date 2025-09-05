# Playwright MCP 服务器

**目的**: 具有真实浏览器交互的浏览器自动化和 E2E 测试

## 触发器
- 浏览器测试和 E2E 测试场景
- 视觉测试、截图或 UI 验证请求
- 表单提交和用户交互测试
- 跨浏览器兼容性验证
- 需要真实浏览器渲染的性能测试
- 具有自动化 WCAG 合规性的可访问性测试

## 何时选择
- **用于真实浏览器交互**: 当你需要实际渲染，而非仅仅代码时
- **优于单元测试**: 用于集成测试、用户旅程、视觉验证
- **用于 E2E 场景**: 登录流程、表单提交、多页面工作流
- **用于视觉测试**: 截图比较、响应式设计验证
- **不用于代码分析**: 静态代码审查、语法检查、逻辑验证

## 最佳配合
- **Sequential**: Sequential 规划测试策略 → Playwright 执行浏览器自动化
- **Magic**: Magic 创建 UI 组件 → Playwright 验证可访问性和行为

## 示例
```
"test the login flow" → Playwright (浏览器自动化)
"check if form validation works" → Playwright (真实用户交互)
"take screenshots of responsive design" → Playwright (视觉测试)
"validate accessibility compliance" → Playwright (自动化 WCAG 测试)
"review this function's logic" → Native Claude (静态分析)
"explain the authentication code" → Native Claude (代码审查)
```