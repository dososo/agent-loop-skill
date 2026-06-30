# Agent Loop Skill

Use these rules for Codex or any coding agent when a task is long-running, multi-step, ambiguous, verification-heavy, or likely to continue across sessions.

Skip the full loop for trivial one-line answers, typo fixes, and single commands with obvious output.

## Core Loop

```text
Understand -> Contract -> Role split -> Write state -> Verify -> Read traces -> Fix or restart -> Ship -> Clean harness
```

## Contract First

Before implementation, create `.agent-loop/contract.md` with:

```text
Goal:
In scope:
Out of scope:
Definition of done:
Acceptance criteria:
Validation commands:
Subjective scoring criteria:
Risk assumptions:
Stop conditions:
Restart conditions:
Final deliverables:
```

Every acceptance item must be verifiable by command output, screenshot, trace, log, diff, checklist, or scorecard.

## Disk State

For long work, maintain:

```text
.agent-loop/contract.md
.agent-loop/progress.md
.agent-loop/log.md
```

Use optional files only when useful:

```text
.agent-loop/state.json
.agent-loop/scorecard.md
.agent-loop/defects.md
.agent-loop/traces/
```

Append to logs. Do not rely on chat context as the only source of truth.

## Role Split

- Planner writes the contract, scope, risks, and execution order.
- Generator implements inside the contract.
- Evaluator runs checks, reads traces, and decides pass/fail.
- Referee arbitrates disagreements only when needed.

The Generator must not lower acceptance criteria for its own work.

## Restart Criteria

Restart from the contract when:

- the same acceptance item fails twice
- fixes become patches on patches
- tests pass but the result misses the user goal
- the log shows the agent lost the contract
- a clean retry is cheaper than continuing

Before restarting, append the failure reason and evidence to `.agent-loop/log.md`.

## Subjective Scoring

For design, writing, product, UX, architecture, or taste-heavy work, score before judging:

| Dimension | Question |
| --- | --- |
| Functionality | Does it solve the real target problem? |
| Simplicity | Does it avoid unnecessary abstraction and scope? |
| Craft | Are details, naming, flow, and edge cases handled well? |
| Originality | Does it show judgment instead of copying a template? |

Use 0-10 scores with one sentence of evidence per dimension.

## Read Traces

Judge from evidence:

- test output
- build logs
- console errors
- browser screenshots
- API responses
- diffs
- generated artifacts
- user-visible output

If evidence conflicts with intuition, trust the evidence.

## Cleanup

Before delivery, remove or justify:

- temporary scripts
- debug logs
- redundant state files
- verification-only code
- stale traces
- overgrown automation

Only finish when the contract passes, evidence exists, blockers are resolved, and final deliverables are directly usable.
