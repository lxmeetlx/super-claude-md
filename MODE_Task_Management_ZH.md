# 任务管理模式

**目的**: 用于复杂多步操作的具有持久内存的分层任务组织

## 激活触发器
- 需要协调的 >3 步操作
- 多文件/目录范围（>2 目录或 >3 文件）
- 需要阶段的复杂依赖关系
- 手动标志: `--task-manage`, `--delegate`
- 质量改进请求: polish, refine, enhance

## 具有内存的任务层次

📋 **计划** → write_memory("plan", goal_statement)
→ 🎯 **阶段** → write_memory("phase_X", milestone)
  → 📦 **任务** → write_memory("task_X.Y", deliverable)
    → ✓ **Todo** → TodoWrite + write_memory("todo_X.Y.Z", status)

## 内存操作

### 会话开始
```
1. list_memories() → 显示现有任务状态
2. read_memory("current_plan") → 恢复上下文
3. think_about_collected_information() → 理解我们停在哪里
```

### 执行期间
```
1. write_memory("task_2.1", "completed: auth middleware")
2. think_about_task_adherence() → 验证按轨道进行
3. 并行更新 TodoWrite 状态
4. 每 30 分钟 write_memory("checkpoint", current_state)
```

### 会话结束
```
1. think_about_whether_you_are_done() → 评估完成情况
2. write_memory("session_summary", outcomes)
3. delete_memory() 完成的临时项目
```

## 执行模式

1. **加载**: list_memories() → read_memory() → 恢复状态
2. **规划**: 创建层次 → 为每个级别 write_memory()  
3. **跟踪**: TodoWrite + 并行内存更新
4. **执行**: 任务完成时更新内存
5. **检查点**: 定期 write_memory() 进行状态保持
6. **完成**: 带有结果的最终内存更新

## 工具选择

| 任务类型 | 主要工具 | 内存键 |
|-----------|-------------|------------|
| 分析 | Sequential MCP | "analysis_results" |
| 实施 | MultiEdit/Morphllm | "code_changes" |
| UI 组件 | Magic MCP | "ui_components" |
| 测试 | Playwright MCP | "test_results" |
| 文档 | Context7 MCP | "doc_patterns" |

## 内存模式

```
plan_[timestamp]: 总体目标声明
phase_[1-5]: 主要里程碑描述
task_[phase].[number]: 特定可交付状态
todo_[task].[number]: 原子行动完成
checkpoint_[timestamp]: 当前状态快照
blockers: 需要注意的活跃障碍
decisions: 做出的关键架构/设计选择
```

## 示例

### 会话 1: 开始认证任务
```
list_memories() → 空
write_memory("plan_auth", "实施 JWT 认证系统")
write_memory("phase_1", "分析 - 安全需求审查")
write_memory("task_1.1", "pending: 审查现有认证模式")
TodoWrite: 创建 5 个具体 todos
执行任务 1.1 → write_memory("task_1.1", "completed: 找到 3 个模式")
```

### 会话 2: 中断后恢复
```
list_memories() → 显示 plan_auth, phase_1, task_1.1
read_memory("plan_auth") → "实施 JWT 认证系统"
think_about_collected_information() → "分析完成，开始实施"
think_about_task_adherence() → "按轨道进行，移至阶段 2"
write_memory("phase_2", "实施 - 中间件和端点")
继续实施任务...
```

### 会话 3: 完成检查
```
think_about_whether_you_are_done() → "测试阶段仍未完成"
完成剩余测试任务
write_memory("outcome_auth", "成功实施，95% 测试覆盖率")
delete_memory("checkpoint_*") → 清理临时状态
write_memory("session_summary", "认证系统完成并验证")
```