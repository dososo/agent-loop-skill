# Using Agent Loop Skill With Codex

Agent Loop Skill can be used in Codex in two ways: as a reusable skill or as project-level instructions.

## Install As A Codex Skill

Copy the skill folder into your Codex skills directory:

```bash
mkdir -p ~/.codex/skills
cp -R skills/agent-loop-skill ~/.codex/skills/agent-loop-skill
```

Then invoke it by name:

```text
Use agent-loop-skill for this task. Write the contract first, keep state in .agent-loop, separate Planner/Generator/Evaluator, verify each round with traces, and restart if the same acceptance item fails twice.
```

## Use In One Project

If you only want the workflow in one repository, use `AGENTS.md`:

```bash
curl -o AGENTS.md https://raw.githubusercontent.com/dososo/agent-loop-skill/main/AGENTS.md
```

Codex will read `AGENTS.md` as project guidance when working in that repository.

## When To Use It

Use it for:

- multi-step implementation
- bug fixing with repeated verification
- refactors that must preserve behavior
- long research or writing tasks
- browser-verified web work
- subjective design, copy, or UX review
- tasks that may continue across sessions

Skip it for simple one-line answers, typo fixes, and commands with one obvious result.
