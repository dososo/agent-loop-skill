# Using Agent Loop Skill With Cursor

This repository includes a Cursor project rule at:

```text
.cursor/rules/agent-loop-skill.mdc
```

When this repository is opened in Cursor, the rule is available automatically.

## Copy To Another Project

From the target project:

```bash
mkdir -p .cursor/rules
curl -o .cursor/rules/agent-loop-skill.mdc https://raw.githubusercontent.com/dososo/agent-loop-skill/main/.cursor/rules/agent-loop-skill.mdc
```

## When To Use It

Use it for tasks that need:

- planning before implementation
- repeated implementation and verification rounds
- browser, test, log, or screenshot evidence
- multi-agent role separation
- subjective scoring
- recovery after failed attempts
- cross-session continuity

Skip it for simple answers, one-line edits, or tasks with a single obvious command.

## Suggested Cursor Prompt

```text
Use the Agent Loop rule for this task. Write .agent-loop/contract.md first, keep progress and logs on disk, separate Planner/Generator/Evaluator, verify each round with traces, and restart if one acceptance item fails twice.
```

## Relationship To CLAUDE.md

`CLAUDE.md` is a general project instruction file. The Cursor rule is the Cursor-native version of the same behavior. Keep both if your project is used by multiple coding agents.
