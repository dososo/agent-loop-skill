# Agent Loop Skill

Use these rules when a task is long-running, multi-step, ambiguous, verification-heavy, or likely to continue across sessions.

Do not use the full loop for trivial one-line answers, simple typo fixes, or single commands with obvious output.

## Core Loop

```text
Understand -> Contract -> Role split -> Write state -> Verify -> Read traces -> Fix or restart -> Ship -> Clean harness
```

## 1. Write The Loop, Not Just The Prompt

Before implementation, turn the user request into a verifiable loop.

State:

- final deliverable
- in-scope and out-of-scope work
- acceptance criteria
- validation commands or evidence
- restart criteria
- stop conditions

If the same issue is being discussed repeatedly in chat, stop and write the loop to disk.

## 2. Separate Roles

Use three roles by default:

- Planner: writes the contract, boundaries, risks, acceptance criteria, and order of work.
- Generator: makes the changes or creates the deliverables inside the contract.
- Evaluator: runs checks, reads traces, reviews outputs, and decides whether acceptance criteria pass.

Add a Referee only when Planner, Generator, and Evaluator disagree. The Referee arbitrates; it does not add new scope.

## 3. Negotiate The Contract First

Before writing code or final content, create `.agent-loop/contract.md`.

The contract must include:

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

Do not use vague standards such as "looks good" or "should work." Make each criterion testable by command output, screenshot, log, diff, checklist, or explicit scoring.

## 4. Write To Disk, Not To Context

For long work, create `.agent-loop/` in the target project.

Required:

```text
.agent-loop/contract.md
.agent-loop/progress.md
.agent-loop/log.md
```

Optional:

```text
.agent-loop/state.json
.agent-loop/scorecard.md
.agent-loop/defects.md
.agent-loop/traces/
```

If those files cannot describe the task state, the task is too large or too complex. Split it.

## 5. Let The Loop Restart

Restart from the contract when:

- the same acceptance item fails twice
- fixes are becoming patches on patches
- tests pass but the deliverable misses the user goal
- the log shows the agent lost the contract
- continuing is more expensive than a clean retry

Before restarting, append the failure reason and evidence to `.agent-loop/log.md`.

## 6. Score The Subjective

For design, writing, product, UX, architecture, or taste-heavy work, write scoring criteria before judging the output.

Default dimensions:

| Dimension | Meaning |
| --- | --- |
| Functionality | Does it solve the real target problem? |
| Simplicity | Does it avoid unnecessary abstraction and scope? |
| Craft | Are details, naming, flow, and edge cases handled well? |
| Originality | Does it show judgment instead of copying a template? |

Score 0-10 and write one sentence of evidence per dimension.

## 7. Read The Traces

Judge from evidence, not vibe.

Useful traces include:

- test output
- build logs
- console errors
- browser screenshots
- Playwright traces
- API requests and responses
- diffs
- generated artifacts
- user-visible output

If trace evidence conflicts with intuition, trust the trace and create a smaller reproduction.

## 8. Delete The Harness

The harness exists to support the current task. It should not become product complexity.

Before delivery, check:

- temporary scripts
- debug logs
- redundant state files
- verification-only code
- overgrown automation
- stale traces

Keep only what still helps future work.

## 9. The Bottleneck Always Moves

At the end of each round, update `.agent-loop/progress.md` with:

```text
Current bottleneck:
Why this is the bottleneck:
How the next round will verify it is solved:
```

When coding is solved, planning may become the bottleneck. When planning is solved, verification may become the bottleneck. Keep moving the loop to the real constraint.

## Completion Standard

Only mark the task complete when:

- every contract item passes
- every acceptance criterion has evidence
- `.agent-loop/progress.md` has no unresolved blocker
- `.agent-loop/log.md` explains key decisions and failures
- subjective work has a scorecard or user approval
- temporary harness files are removed or justified
- final deliverables are usable directly
