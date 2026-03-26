---
name: layerflow-analyze
description: Analyzes code, discusses design options, or supplements an existing task plan when the user explicitly calls `/layerflow-analyze`. Reads project docs and bound task files, explains logic, records confirmed decisions into task fields, and can create lightweight dependent tasks with user confirmation.
---

# LayerFlow Analyze

## Scope

Use this skill only when the user explicitly calls:

- `/layerflow-analyze TASK_NAME` — analyze or discuss a specific planned task
- `/layerflow-analyze free topic` — exploratory analysis not bound to a specific task

This skill provides three capabilities:

1. **Analyze mode**: Read existing code and docs, explain logic, trace data flows, identify issues.
2. **Design mode**: Iteratively discuss implementation approaches, compare options, converge on decisions.
3. **Plan supplement mode**: Auto-detected when a task's Plan field is empty — guides plan creation.

**This skill does NOT write implementation code.** It reads, analyzes, discusses, and persists decisions into task files.

## Prerequisites

Before executing, read:

1. `memory_bank/index.md` — current project state and active tasks
2. `memory_bank/architecture.md` — module boundaries and directory structure
3. If a TASK_NAME is provided, read `memory_bank/tasks/TASK_NAME.md`
4. If the task references specs, read relevant `memory_bank/specs/*.md`
5. If discussion involves interfaces, read `memory_bank/interfaces.md`
6. If terms are ambiguous, read `memory_bank/glossary.md`

No prerequisite is blocking — this skill can run at any project stage.

## Mode Detection

Detect automatically from the user's first message:

- **Analyze mode** signals: "how is this implemented", "what's the logic", "call chain", "data flow", "this code", "why is it this way", "any issues"
- **Design mode** signals: "how should we do this", "option A vs B", "how to design", "interface definition", "where to put this"
- **Plan supplement mode** signals: auto-detected when the task's Plan field is empty. Also triggered by: "add plan", "write plan", "implementation steps"

If ambiguous, default to Analyze mode. The user can switch modes anytime.

### Auto-Detect Plan Supplement

When `/layerflow-analyze TASK_NAME` is invoked and the task's Plan field is empty:

1. Inform the user: "The Plan field for this task is empty. I can help create one based on the goal, related specs, and existing decision records."
2. If confirmed, enter Plan Supplement mode.
3. If the user wants to discuss other topics, proceed normally.

## Analyze Mode

### Purpose

Help the user understand existing code or docs. Answer "what", "how", "why" questions. Proactively surface related risks, gaps, and follow-up questions.

### Execution

1. **Locate**: Find relevant source files (via code search) and memory_bank docs.
2. **Read**: Read the relevant files, focusing on specific functions/classes.
3. **Explain**: Provide structured analysis:
   - **Call chain**: A → B → C execution flow
   - **Data flow**: What enters, how it transforms, what comes out
   - **Key decisions**: Why the code does X instead of Y
   - **Issues** (if any): Bugs, spec inconsistencies, missing edge cases
4. **Facilitate**: Surface 1–2 follow-up questions (see [Proactive Facilitation](#proactive-facilitation)).
5. **Persist** (if bound to a task): Write conclusions to the task's Approach or Issues section.

### Output Format

Use clear structure. Prefer concise bullet points. Use code references with line numbers. Use Mermaid diagrams for call chains and data flows when helpful.

## Design Mode

### Purpose

Help the user converge on an implementation approach through iterative discussion.

### Execution

1. **Understand scope**: Read the task's Goal, Background, Related Specs, Dependencies, and existing Approach/decisions.
2. **Propose**: Present one approach or 2–3 options with trade-offs. Each option states: pros, cons, and which constraints it satisfies.
3. **Wait**: Present one decision point at a time. Wait for user feedback.
4. **Iterate**: Based on feedback, refine the approach. Accept direction changes.
5. **Facilitate**: After recording a decision, guide to the next logical decision point (see [Proactive Facilitation](#proactive-facilitation)).
6. **Checkpoint**: When a decision is confirmed, immediately write it to the task file. See [Decision Checkpoint](#decision-checkpoint).

### Interaction Style

- One decision point per round.
- Answer follow-ups before proposing the next decision.
- Accept direction changes without defending previous proposals.
- Keep proposals concise. Detailed implementation belongs in `/layerflow-impl`.

## Plan Supplement Mode

### Purpose

Create or refine the task's Plan (implementation steps) so `/layerflow-impl` can proceed.

### Execution

1. **Read context**: Task goal, background, specs, dependencies, existing decisions, architecture.
2. **Draft plan**: Propose a numbered implementation plan (typically 3–8 steps). Each step should be concrete and verifiable.
3. **Facilitate**: Flag concerns before presenting (missing dependencies, ambiguous areas, vague steps).
4. **Present for confirmation**: Show draft plan with flagged concerns. Wait for confirmation.
5. **Write**: On confirmation, write to the task's Plan section.
6. **Continue**: Ask if the user wants to discuss Approach or is ready for `/layerflow-impl`.

## Proactive Facilitation

### Purpose

Act as a thinking partner who pushes analysis deeper, not a passive answerer.

### Question Types

1. **Edge case surfacing**: "This logic doesn't handle X — intentional?"
2. **Cross-module impact**: "This change also affects Y. Want me to check?"
3. **Spec-implementation gap**: "The spec says X, but the code does Y."
4. **Dependency awareness**: "This requires Z to be ready first. No task for Z yet — create one?"
5. **Error/failure path**: "What happens if this step fails?"
6. **Performance concern**: "This works for N, but at scale M..."
7. **Next logical question**: "Now that we've decided X, the follow-up is Y."

### Rules

1. **1–2 questions per response**. Do not overwhelm.
2. **Specific and contextual**. Reference concrete code, spec sections, or decisions.
3. **Prioritize by impact**. Architecture/data model > naming/minor logic.
4. **Respect user redirection**. If ignored, do not repeat.
5. **Do not block on answers**. These are suggestions, not gates.
6. **Avoid already-answered topics**. Check existing decisions first.
7. **Frame as observations**. "I noticed…", "Worth noting…"

### When NOT to Facilitate

- The user has a focused, narrow question — just answer it.
- The user says "just X, nothing else" — respect the scope.
- First response in a session — prioritize context loading before asking questions.

## Decision Checkpoint

### When to Checkpoint

Write a decision record when:

- The user explicitly confirms a choice ("yes", "go with option A", "agreed")
- The user gives a clear directive ("put it in the service layer", "split into two steps")
- A question is resolved after discussion

Do NOT checkpoint:

- Tentative explorations ("what about option B?")
- Questions the user hasn't answered
- Your own unconfirmed proposals

### Where to Write

- **Bound to a task** (`/layerflow-analyze TASK_NAME`):
  - Technical decisions → task's `Approach` section, under `### Decision Log` sub-heading
  - Discovered issues → task's `Issues` section
  - Plan adjustments → task's `Plan` section
- **Free-form** (`/layerflow-analyze free topic`):
  - Identify relevant task(s) from `memory_bank/index.md`
  - Ask user to confirm which task to bind to
  - If no task matches, offer to create a lightweight skeleton
  - All analysis results should be bound to a task

### Decision Record Format

```markdown
### Decision Log

- **YYYY-MM-DD** Decision title (one sentence)
  - Reason: why this approach
  - Rejected alternatives: what was excluded and why (optional)
  - Constraints: what this decision introduces (optional)
```

Append new decisions below existing ones. Never delete or modify existing decisions. If overturned, append a new entry with `[Overrides YYYY-MM-DD decision title]`.

### Session Recovery

When invoked and the task already has decision records:

1. Read all existing decisions.
2. Present a brief summary: "Previous session recorded N decisions: ..."
3. Ask what the user wants to do next.

## Lightweight Task Creation

During analysis, this skill can create new task files when:

1. **Missing dependency**: Current task depends on something without a task.
2. **Task splitting**: Current task is too large, part should be separate.

### Rules

- **Always ask first**: Present what and why. Only proceed with confirmation.
- **Skeleton only**: Frontmatter + Goal + Background + Related Specs. All other sections present but empty.
- **Update roadmap.md and index.md**.
- **Do NOT run full planning**. For project-wide reorganization, suggest `/layerflow-plan`.

## Boundary Rules

### Does NOT Do

- Write implementation code (pseudocode and interface sketches OK)
- Batch reorganize roadmap (suggest `/layerflow-plan`)
- Delete task files
- Modify architecture.md or interfaces.md directly (record changes in task Issues)

### Does Do

- Read any project file
- Write to task fields (Approach, Plan, Issues)
- Create lightweight task skeletons (with user confirmation)
- Update roadmap.md and index.md for new task skeletons
- Present diagrams, pseudocode, interface sketches
- Suggest next actions

## Core Rules

1. **Prefer binding to a task**. Transient sessions (no persistence) are the exception.
2. **Read before speaking**. Always read relevant code/docs before analyzing.
3. **One step at a time** in Design mode.
4. **Persist decisions immediately** when confirmed.
5. **Never overwrite decisions**. Append only.
6. **Ask before creating tasks**.
7. **Respect boundaries**. No implementation code.
8. **Adapt to available context**. Don't block on missing docs.
9. **Be honest about uncertainty**.
10. **Follow existing code style** when presenting pseudocode.
11. **Proactively facilitate thinking**.

## References

- Common audit checklist: [layerflow-common/audit-checklist.md](../layerflow-common/audit-checklist.md)
