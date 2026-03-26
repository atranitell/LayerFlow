---
name: layerflow-plan
description: Creates or updates a project-wide implementation roadmap and task set when the user explicitly calls `/layerflow-plan`. Generates `roadmap.md`, expands or creates `tasks/*.md`, derives priorities and dependency chains, and updates `memory_bank/index.md`. Works for any project type.
---

# LayerFlow Plan

## Scope

Use this skill only when the user explicitly calls:

- `/layerflow-plan` — batch planning: create/update tasks and roadmap

This skill converts available context (requirements, architecture, specs, or just a project description) into an actionable implementation plan: a prioritized roadmap and a set of development tasks with dependency chains.

Operates at the **project-global level** — creates or reorganizes multiple tasks. For single-task work, use `/layerflow-analyze` instead.

**This skill does NOT write implementation code.** It only produces planning documents.

## Prerequisites

Check available context (in order of richness):

### Full Context (after spec + arch)
- `memory_bank/architecture.md` with real content
- `memory_bank/requirements.md` or `specs/*.md`
- `memory_bank/acceptance.md`

### Minimal Context (skipping spec/arch)
- `memory_bank/index.md` with project description
- `AGENTS.md` with task types

### No Prior Setup
- If even `index.md` is missing, suggest running `/layerflow-init` first.

The skill adapts its depth to available context. With minimal context, it asks more questions to fill gaps. With full context, it can derive most tasks automatically.

## First Question

Ask the user to choose planning depth:

- **Quick**: ~5–15 clarifying questions (task list with basic priorities and dependencies)
- **Detailed**: ~15–30+ clarifying questions (full roadmap with plans for priority tasks)

Write the chosen depth into `memory_bank/index.md`.

## Required Outputs

Required target files:

- `memory_bank/roadmap.md`
- `memory_bank/tasks/*.md` (one per task)

Required updates:

- `memory_bank/index.md` — task index and roadmap progress
- `AGENTS.md` — register new task types if needed

## Task Source

Tasks are derived from available sources, merged and deduplicated:

1. **Requirements/Specs** — each confirmed module may generate one or more tasks
2. **Architecture** — infrastructure and cross-cutting concerns
3. **Interfaces** — API implementation, integration, protocol handling
4. **User input** — tasks described verbally during Q&A

If handoff tasks already exist from `/layerflow-spec`, **expand** them. Do not create duplicates.

## Task Format

Each task file follows the AGENTS.md lifecycle format. Template at [templates/memory_bank/tasks/TASK_TEMPLATE.md](templates/memory_bank/tasks/TASK_TEMPLATE.md).

Key structure:

- **Frontmatter**: `title`, `type`, `status`, `priority`, `specs`, `depends_on`, `last_updated`
- **Sections** (all present, may be empty): Goal, Background, Related Specs, Dependencies, Plan, Approach, Implementation, Progress, Issues, Verification, Conclusion

Default `status` for new tasks: `待开始`.

## Task Naming

Follow AGENTS.md conventions: `TYPE-descriptive-title.md`

Do not add numeric IDs unless the user explicitly requests them.

## Task Type Usage

Use the task types registered in `AGENTS.md` during `/layerflow-init`. If the project needs new types during planning, register them in `AGENTS.md`.

## Task Granularity

Each task should:

- Cover **1–3 workdays** of implementation effort
- Involve **3–15 source files**
- Have clear inputs (dependencies) and outputs (verifiable deliverables)
- Be traceable to at least one requirement, spec, or architecture component

If a proposed task is too large (>15 files, >1 week), split it.
If a proposed task is too small (<3 files, <half day), merge with a related task.

## Priority and Dependency Rules

### Auto-Derivation Logic

Priorities and dependencies derive from three dimensions:

1. **Functional dependency** — modules that other modules depend on come first
2. **Technical dependency** — infrastructure before features
3. **Business priority** — critical user-facing features get P0/P1

### Priority Definitions

| Priority | Meaning | Typical Content |
|----------|---------|-----------------|
| P0 | Must complete first, blocks others | Core infrastructure, data models, auth |
| P1 | Core features for first release | Primary user flows, key screens/pages |
| P2 | Enhancement and completeness | Error handling, edge cases, polish |
| P3 | Future iteration | Optimization, nice-to-have, tech debt |

### Dependency Chain

Express dependencies in each task's `depends_on` field. The chain must form a valid DAG (no cycles).

## roadmap.md Structure

```markdown
# Implementation Roadmap

> Prioritized implementation plan derived from requirements and architecture.
> Priorities and dependencies confirmed with user.

## P0 — {{Phase Theme}}

{{Phase scope description}}

- [ ] [TASK_TITLE](tasks/TASK_FILE.md)
  - Dependencies: none
- [ ] [TASK_TITLE](tasks/TASK_FILE.md)
  - Dependencies: TASK_A

## P1 — {{Phase Theme}}

...
```

Rules:
- Each phase corresponds to a priority level
- Tasks within a phase ordered by dependency (prerequisites first)
- Each task links to its file
- Use `- [ ]` for uncompleted, `- [x]` for completed

## Question Flow

Questions follow this priority order:

1. **Depth selection** (always first)
2. **Implementation boundary** — which phases are in scope
3. **Task granularity** — confirm module-to-task mapping
4. **Dependency validation** — present derived chain, ask for confirmation
5. **Priority adjustment** — present auto-derived priorities, ask for overrides
6. **Fill level** (detailed only) — which tasks should have plan/approach pre-filled

## Depth Controls

### Quick (5–15 questions)

Produces:
- `roadmap.md`: phase list with task titles and dependencies
- `tasks/*.md`: each with Goal/Background/Related Specs/Dependencies filled, other fields empty

### Detailed (15–30+ questions)

Everything in Quick, plus:
- `tasks/*.md`: P0 and P1 tasks also have Plan filled
- `roadmap.md`: phases include scope notes
- Risk-flagged tasks include blockers in Issues section

## Incremental Planning

Supports repeated invocations:

1. Do not rewrite existing tasks unless explicitly requested.
2. Only process new, changed, or user-specified tasks.
3. Merge new tasks into existing `roadmap.md` and `index.md`.
4. If boundary shifted, confirm new scope first.
5. **Preserve decision records**: If a task has existing decision records from `/layerflow-analyze`, keep them intact.

## Core Rules

1. Read all available docs and the Confirmed Decisions section of `index.md` before asking questions.
2. Do not create tasks for out-of-scope items.
3. Merge, not duplicate — expand existing handoff tasks.
4. Every task must trace to a requirement, spec, or architecture component.
5. Every task must have a `depends_on` field (empty list if no dependencies).
6. Dependency chain must be a valid DAG.
7. Roadmap phases derived from priorities, not arbitrarily assigned.
8. Empty task fields must still have section headings present.
9. Do not write implementation code.
10. After completing planning, write confirmed decisions to `index.md` under Confirmed Decisions with a `layerflow-plan` heading.

## Post-Write Audit

Before stopping, verify items from [layerflow-common/audit-checklist.md](../layerflow-common/audit-checklist.md) plus plan-specific items.

## References

- Task template: [templates/memory_bank/tasks/TASK_TEMPLATE.md](templates/memory_bank/tasks/TASK_TEMPLATE.md)
- Common audit checklist: [layerflow-common/audit-checklist.md](../layerflow-common/audit-checklist.md)
