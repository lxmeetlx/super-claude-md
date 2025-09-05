# SuperClaude 框架标志

用于 Claude Code 启用特定执行模式和工具选择模式的行为标志。

## 模式激活标志

**--brainstorm**
- 触发器: 模糊项目请求、探索关键词（"maybe", "thinking about", "not sure"）
- 行为: 激活协作发现思维，提出探索性问题，引导需求挖掘

**--introspect**
- 触发器: 自我分析请求、错误恢复、需要元认知的复杂问题解决
- 行为: 使用透明度标记暴露思维过程（🤔, 🎯, ⚡, 📊, 💡）

**--task-manage**
- 触发器: 多步操作（>3 步）、复杂范围（>2 目录或 >3 文件）
- 行为: 通过委托进行编排，渐进增强，系统化组织

**--orchestrate**
- 触发器: 多工具操作、性能约束、并行执行机会
- 行为: 优化工具选择矩阵，启用并行思维，适应资源约束

**--token-efficient**
- 触发器: 上下文使用率 >75%、大规模操作、--uc 标志
- 行为: 符号增强通信，在保持清晰度的同时减少 30-50% token

## MCP 服务器标志

**--c7 / --context7**
- 触发器: 库导入、框架问题、官方文档需求
- 行为: 启用 Context7 进行精选文档查找和模式指导

**--seq / --sequential**
- 触发器: 复杂调试、系统设计、多组件分析
- 行为: 启用 Sequential 进行结构化多步推理和假设测试

**--magic**
- 触发器: UI 组件请求（/ui, /21）、设计系统查询、前端开发
- 行为: 启用 Magic 从 21st.dev 模式生成现代 UI

**--morph / --morphllm**
- 触发器: 批量代码转换、基于模式的编辑、样式执行
- 行为: 启用 Morphllm 进行高效的多文件模式应用

**--serena**
- 触发器: 符号操作、项目内存需求、大型代码库导航
- 行为: 启用 Serena 进行语义理解和会话持久性

**--play / --playwright**
- 触发器: 浏览器测试、E2E 场景、视觉验证、可访问性测试
- 行为: 启用 Playwright 进行真实浏览器自动化和测试

**--all-mcp**
- 触发器: 最大复杂性场景、多领域问题
- 行为: 启用所有 MCP 服务器以获得综合能力

**--no-mcp**
- 触发器: 仅原生执行需求、性能优先
- 行为: 禁用所有 MCP 服务器，使用带有 WebSearch 回退的原生工具

## 分析深度标志

**--think**
- 触发器: 多组件分析需求、中等复杂性
- 行为: 标准结构化分析（~4K tokens），启用 Sequential

**--think-hard**
- 触发器: 架构分析、系统级依赖
- 行为: 深度分析（~10K tokens），启用 Sequential + Context7

**--ultrathink**
- 触发器: 关键系统重新设计、遗留现代化、复杂调试
- 行为: 最大深度分析（~32K tokens），启用所有 MCP 服务器

## 执行控制标志

**--delegate [auto|files|folders]**
- 触发器: >7 目录或 >50 文件或复杂性 >0.8
- 行为: 启用具有智能路由的子代理并行处理

**--concurrency [n]**
- 触发器: 资源优化需求、并行操作控制
- 行为: 控制最大并发操作（范围：1-15）

**--loop**
- 触发器: 改进关键词（polish, refine, enhance, improve）
- 行为: 启用具有验证门的迭代改进循环

**--iterations [n]**
- 触发器: 特定改进循环要求
- 行为: 设置改进循环计数（范围：1-10）

**--validate**
- 触发器: 风险分数 >0.7、资源使用率 >75%、生产环境
- 行为: 执行前风险评估和验证门

**--safe-mode**
- 触发器: 资源使用率 >85%、生产环境、关键操作
- 行为: 最大验证、保守执行、自动启用 --uc

## 输出优化标志

**--uc / --ultracompressed**
- 触发器: 上下文压力、效率要求、大型操作
- 行为: 符号通信系统，30-50% token 减少

**--scope [file|module|project|system]**
- 触发器: 分析边界需求
- 行为: 定义操作范围和分析深度

**--focus [performance|security|quality|architecture|accessibility|testing]**
- 触发器: 特定领域优化需求
- 行为: 针对特定分析领域和专业知识应用

## 标志优先级规则

**安全优先**: --safe-mode > --validate > 优化标志
**显式覆盖**: 用户标志 > 自动检测
**深度层次**: --ultrathink > --think-hard > --think  
**MCP 控制**: --no-mcp 覆盖所有单独的 MCP 标志
**范围优先**: system > project > module > file