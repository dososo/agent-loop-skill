# Examples

## Codex Project

```text
Use agent-loop-skill in Codex for this project. Create .agent-loop/contract.md first, track progress and logs on disk, separate Planner/Generator/Evaluator, verify each round with traces, and restart if one acceptance item fails twice.
```

## Coding Task

```text
Use agent-loop-skill to fix the failing checkout tests. First write .agent-loop/contract.md with the failing commands and acceptance criteria. Then separate Planner, Generator, and Evaluator. Save every test output in .agent-loop/traces and keep looping until the contract passes.
```

## Product Prototype

```text
Use agent-loop-skill to build this dashboard prototype. The contract must define the target user, core workflow, non-goals, visual acceptance criteria, browser verification, and screenshots required for final review.
```

## Research Task

```text
Use agent-loop-skill for this research task. Write a contract with source quality requirements, evidence format, stop conditions, and trace files. Do not finalize until every claim has a cited source or is explicitly marked as uncertain.
```

## Writing Task

```text
Use agent-loop-skill to draft this guide. Create a scorecard for usefulness, clarity, specificity, and originality. Run at least one evaluation round against the scorecard before final delivery.
```

## Debugging Task

```text
Use agent-loop-skill to debug this issue. The Evaluator must read logs before proposing fixes. If the same hypothesis fails twice, write the failure to the log and restart from the contract.
```

## Minimal Chinese Trigger

```text
用 agent-loop-skill 跑这个任务。先写 contract，状态写到 .agent-loop，Planner/Generator/Evaluator 分离，每轮读取 trace 验证，同一验收项失败两轮就重启。
```
