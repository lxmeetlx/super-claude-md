# SuperClaude Framework Configuration

这是一个 **Claude Code** 全局配置文件示例项目，包含了完整的 SuperClaude 框架配置文件集合。

## 文件命名说明

### _CLAUDE.md → CLAUDE.md
- **实际使用**: 此文件应命名为 `CLAUDE.md` 并放置在 `~/.claude/` 目录中
- **当前命名**: 为避免影响当前项目运行，使用 `_CLAUDE.md` 作为别名
- **用途**: Claude Code 的主要配置入口文件，自动导入所有 SuperClaude 框架组件

## 项目结构

```
super-claude-md/
├── _CLAUDE.md                    # 主配置文件 (实际应为 CLAUDE.md)
├── .superclaude-metadata.json    # 框架元数据
├── settings.json                 # 基础设置
├── settings.local.json           # 本地设置覆盖
│
├── 核心框架配置/
│   ├── FLAGS.md                 # 行为标志和触发器
│   ├── FLAGS_ZH.md              # 中文版行为标志
│   ├── PRINCIPLES.md            # 软件工程原则
│   ├── PRINCIPLES_ZH.md         # 中文版工程原则
│   ├── RULES.md                 # 行为规则集
│   └── RULES_ZH.md              # 中文版行为规则
│
├── 行为模式配置/
│   ├── MODE_Brainstorming.md    # 头脑风暴模式
│   ├── MODE_Brainstorming_ZH.md # 中文版
│   ├── MODE_Introspection.md    # 内省分析模式
│   ├── MODE_Introspection_ZH.md # 中文版
│   ├── MODE_Orchestration.md    # 编排优化模式
│   ├── MODE_Orchestration_ZH.md # 中文版
│   ├── MODE_Task_Management.md  # 任务管理模式
│   ├── MODE_Task_Management_ZH.md # 中文版
│   ├── MODE_Token_Efficiency.md # 令牌效率模式
│   └── MODE_Token_Efficiency_ZH.md # 中文版
│
├── MCP服务器配置/
│   ├── MCP_Context7.md          # Context7 文档服务
│   ├── MCP_Context7_ZH.md       # 中文版
│   ├── MCP_Playwright.md        # 浏览器自动化
│   ├── MCP_Playwright_ZH.md     # 中文版
│   ├── MCP_Sequential.md        # 序列推理引擎
│   ├── MCP_Sequential_ZH.md     # 中文版
│   ├── MCP_Serena.md            # 语义代码理解
│   └── MCP_Serena_ZH.md         # 中文版
│
├── 专业代理/
│   ├── backend-architect.md     # 后端架构师
│   ├── backend-architect_ZH.md  # 中文版
│   ├── devops-architect.md      # DevOps 架构师
│   ├── devops-architect_ZH.md   # 中文版
│   ├── frontend-architect.md    # 前端架构师
│   ├── frontend-architect_ZH.md # 中文版
│   ├── learning-guide.md        # 学习指导
│   ├── learning-guide_ZH.md     # 中文版
│   ├── performance-engineer.md  # 性能工程师
│   ├── performance-engineer_ZH.md # 中文版
│   ├── python-expert.md         # Python 专家
│   ├── python-expert_ZH.md      # 中文版
│   ├── quality-engineer.md      # 质量工程师
│   ├── quality-engineer_ZH.md   # 中文版
│   ├── refactoring-expert.md    # 重构专家
│   ├── refactoring-expert_ZH.md # 中文版
│   ├── requirements-analyst.md  # 需求分析师
│   ├── requirements-analyst_ZH.md # 中文版
│   ├── root-cause-analyst.md    # 根因分析师
│   ├── root-cause-analyst_ZH.md # 中文版
│   ├── security-engineer.md     # 安全工程师
│   ├── security-engineer_ZH.md  # 中文版
│   ├── socratic-mentor.md       # 苏格拉底导师
│   ├── socratic-mentor_ZH.md    # 中文版
│   ├── system-architect.md      # 系统架构师
│   ├── system-architect_ZH.md   # 中文版
│   ├── technical-writer.md      # 技术写作
│   └── technical-writer_ZH.md   # 中文版
│
├── commands/sc/                 # SuperClaude 自定义命令
│   ├── analyze.md               # 代码分析命令
│   ├── brainstorm.md            # 头脑风暴命令
│   ├── build.md                 # 构建系统命令
│   ├── cleanup.md               # 清理优化命令
│   ├── design.md                # 系统设计命令
│   ├── document.md              # 文档生成命令
│   ├── estimate.md              # 工作量评估命令
│   ├── explain.md               # 代码解释命令
│   ├── git.md                   # Git 工作流命令
│   ├── implement.md             # 实现开发命令
│   ├── improve.md               # 代码改进命令
│   ├── index.md                 # 命令索引
│   ├── load.md                  # 项目加载命令
│   ├── reflect.md               # 反思分析命令
│   ├── save.md                  # 项目保存命令
│   ├── select-tool.md           # 工具选择命令
│   ├── spawn.md                 # 代理生成命令
│   ├── task.md                  # 任务管理命令
│   ├── test.md                  # 测试执行命令
│   ├── troubleshoot.md          # 故障排除命令
│   ├── workflow.md              # 工作流程命令
│   └── *_ZH.md                  # 对应中文版本
│
├── plugins/                     # 扩展插件
├── projects/                    # 项目模板
├── shell-snapshots/             # Shell 快照
├── statsig/                     # 统计配置
└── todos/                       # 任务模板
```