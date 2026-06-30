# Agent Loop Skill

[English](./README.md) | 简体中文

一个面向长程 AI Agent 工作的 Skill：合约、落盘状态、角色分离、验证 trace、重启条件、主观评分和交付前清理。

灵感来自 Andrej Karpathy 关于长程 Agent 的公开笔记，这个包把 loop 思路整理成 Codex、Claude Code、Cursor 和其他编码 Agent 都能直接使用的工作流。

这个仓库把同一套工作流打包成 Codex/OpenAI Skill、`AGENTS.md` 项目级指令、Claude Code 插件、`CLAUDE.md` 项目级指令和 Cursor 项目规则。

## 它解决什么问题

长任务失败，常常不是模型完全不会，而是执行 harness 太弱。一个强模型仍然需要 loop：

- 实现前先写合约
- 分离 Planner、Generator、Evaluator
- 状态写入磁盘，而不是只留在上下文里
- 用测试、日志、diff、截图或 trace 做证据
- 方向明显错误时允许重启
- 对设计、文案、体验等主观任务写评分标准
- 交付前清理临时脚手架

目标不是写更长的提示词，而是建立一个更短、更清楚、能失败恢复的循环。

## 仓库内容

```text
agent-loop-skill/
├── README.md
├── README.zh.md
├── AGENTS.md
├── CODEX.md
├── CLAUDE.md
├── CURSOR.md
├── EXAMPLES.md
├── .claude-plugin/
│   ├── marketplace.json
│   └── plugin.json
├── .cursor/rules/
│   └── agent-loop-skill.mdc
├── skills/agent-loop-skill/
│   ├── SKILL.md
│   └── agents/openai.yaml
├── templates/
│   ├── contract.md
│   ├── progress.md
│   ├── log.md
│   ├── scorecard.md
│   └── state.json
├── scripts/
│   └── init-agent-loop.sh
└── docs/
    └── source-note.md
```

## 安装

### 方式 A：Codex / OpenAI Skill

复制 skill 目录到本地 Codex skills 目录：

```bash
mkdir -p ~/.codex/skills
cp -R skills/agent-loop-skill ~/.codex/skills/agent-loop-skill
```

如果只想在单个项目里使用，也可以直接使用 `AGENTS.md`：

```bash
curl -o AGENTS.md https://raw.githubusercontent.com/dososo/agent-loop-skill/main/AGENTS.md
```

Codex 专用说明见 [CODEX.md](./CODEX.md)。

### 方式 B：Claude Code 插件

在 Claude Code 中执行：

```text
/plugin marketplace add dososo/agent-loop-skill
/plugin install agent-loop-skill@agent-loop-skill
```

### 方式 C：作为项目级 CLAUDE.md

新项目：

```bash
curl -o CLAUDE.md https://raw.githubusercontent.com/dososo/agent-loop-skill/main/CLAUDE.md
```

已有项目追加：

```bash
printf "\n" >> CLAUDE.md
curl https://raw.githubusercontent.com/dososo/agent-loop-skill/main/CLAUDE.md >> CLAUDE.md
```

### 方式 D：作为 Cursor 规则

复制 Cursor 规则：

```bash
mkdir -p .cursor/rules
curl -o .cursor/rules/agent-loop-skill.mdc https://raw.githubusercontent.com/dososo/agent-loop-skill/main/.cursor/rules/agent-loop-skill.mdc
```

更多说明见 [CURSOR.md](./CURSOR.md)。

## 初始化一个 loop

在目标项目内执行：

```bash
bash scripts/init-agent-loop.sh
```

它会创建：

```text
.agent-loop/contract.md
.agent-loop/progress.md
.agent-loop/log.md
.agent-loop/scorecard.md
.agent-loop/state.json
.agent-loop/traces/
```

核心文件只有三个：`contract.md`、`progress.md`、`log.md`。其他文件是辅助，不要把状态管理变复杂。

## 核心规则

1. 写 loop，不要只写 prompt。
2. 分离 Planner、Generator、Evaluator。
3. 先谈合约，再生成。
4. 状态写到磁盘，不要只写到上下文。
5. 当前路径明显更差时，让 loop 重启。
6. 主观质量也要写评分标准。
7. 判断前先读 trace。
8. 脚手架变成负担时要删除或退役。
9. 每一轮都找出下一个瓶颈。

## 触发语示例

```text
Use the agent-loop-skill for this project. Write the contract first, store state in .agent-loop, separate Planner/Generator/Evaluator, verify each round with traces, and restart if the same acceptance item fails twice.
```

也可以中文说：

```text
用 agent-loop-skill 跑这个项目。先写 contract，状态写到 .agent-loop，分离 Planner/Generator/Evaluator，每轮用 trace 验证，同一验收项失败两轮就重启。
```

## 适合场景

- 多步骤编码任务
- 修 bug 到测试通过
- 重构并保持行为不变
- 带验收标准的产品原型
- 长程调研或写作
- 需要浏览器验证的 Web 工作
- 批量生成
- 设计、文案、体验等主观审查
- 可能跨会话继续的任务

## 不适合场景

- 单句问答
- 简单翻译
- 拼写修复
- 单个明确命令
- 不需要证据和恢复机制的小任务

## 来源说明

这是一个独立实现，灵感来自 Andrej Karpathy 关于长程 Agent 的公开笔记。见 [docs/source-note.md](./docs/source-note.md)。

## 许可

MIT
