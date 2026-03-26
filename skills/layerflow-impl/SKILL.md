---
name: layerflow-impl
description: Implements a specific planned task when the user explicitly calls `/layerflow-impl TASK_NAME`. Performs readiness checks, evaluates implementation risk, writes code, updates task documentation and project docs, and verifies the result before marking the task ready for validation.
---

# LayerFlow Impl

## Scope

Use this skill only when the user explicitly calls:

- `/layerflow-impl TASK_NAME` — implement a specific planned task

This skill takes a planned task and implements it: writes actual code, updates task documentation, and verifies the result.

**This skill writes implementation code.**

## Prerequisites

Before executing, verify:

1. **Task must exist**: `memory_bank/tasks/TASK_NAME.md` must exist. If not, **stop** and suggest `/layerflow-plan` (batch) or `/layerflow-analyze TASK_NAME` (single task).
2. **Architecture awareness**: Read `memory_bank/architecture.md` if it exists.
3. **Dependency check**: Read the task's `depends_on` field. If any dependency has status `待开始`, `进行中`, or `阻塞` → **warn** (do NOT block). Ask if the user wants to proceed.

## Execution Flow

### Phase 1: Context Loading

1. Read the specified task file.
2. Read all referenced documents (related specs, architecture, interfaces, glossary).
3. Read `memory_bank/roadmap.md` for dependency context.
4. Read `AGENTS.md` for workflow rules.

### Phase 2: Readiness Check + Confidence Gate

#### Step 1: Field Readiness Check

| Field | Required | If Missing |
|-------|----------|------------|
| Plan | **Mandatory** | **Stop.** Tell the user to run `/layerflow-analyze TASK_NAME` to create a plan. |
| Approach | Recommended | **Warn.** Suggest `/layerflow-analyze` for approach discussion. User may force-continue. |
| Dependency tasks | Checked | Warn if any is incomplete. Do not block. |

#### Step 2: Confidence Gate

Evaluate across 5 dimensions and present as a qualitative **risk level**:

| Dimension | What it measures |
|-----------|-----------------|
| Requirements clarity | Are the specs/goals clear and unambiguous? |
| Technical approach | Do decisions/approach records cover key technical choices? |
| File location | Can you identify which files to create/modify? |
| Dependency interfaces | Are upstream APIs/interfaces available? |
| Edge cases | Are error paths and boundary behaviors defined? |

**Risk levels:**

- **✅ Ready**: All 5 dimensions clear. Proceed to Phase 3.
- **⚠️ Has risks**: 1–2 dimensions have gaps, core path is clear. Present risks, let user decide.
- **❌ Not recommended**: 3+ significant gaps. **Stop.** Recommend `/layerflow-analyze`.

**Assessment output:**

```markdown
## Implementation Confidence

**Risk level: ⚠️ Has risks**

| Dimension | Status | Notes |
|-----------|--------|-------|
| Requirements clarity | ✅ | Specs clear, no ambiguity |
| Technical approach | ✅ | Decision records complete |
| File location | ⚠️ | Unsure whether helper should go in utils/ or services/ |
| Dependency interfaces | ✅ | Upstream API defined |
| Edge cases | ✅ | Error paths covered |

**Risks:**
1. Helper module placement not decided

**Suggestion:**
- Run `/layerflow-analyze TASK_NAME` to discuss this
- Or accept risk and continue (will record issue if encountered)
```

### Phase 3: Confirmation

Present to user:

1. **Task summary**: Goal, Plan, Dependency status
2. **Risk level**: Assessment and flagged dimensions
3. **Predicted file list**: Files to create or modify
4. **Dependency status**: Which dependencies are complete/pending

Wait for confirmation. For small plan adjustments, accept inline. For significant changes, recommend `/layerflow-analyze`.

### Phase 4: Implementation

1. Update task status to `进行中` in task file and `index.md`.
2. Write code following:
   - The Plan steps in order
   - Directory structure from `architecture.md`
   - Interface contracts from `interfaces.md`
   - Naming conventions from `glossary.md`
   - Project's existing code style and patterns
3. During implementation, continuously update the task file:
   - `Implementation` — record key decisions and file changes
   - `Progress` — track completion of each Plan step
   - `Issues` — record any issues discovered

### Phase 5: Verification

After implementation:

1. Run **lint check** (ReadLints on modified files).
2. Run **type check** appropriate to the project's tech stack.
3. If verification fails:
   - Attempt auto-fix
   - Re-run verification
   - If still failing: record in Issues, set status to `阻塞`, stop
4. If verification passes: proceed to Phase 6.

### Phase 6: Completion

1. Update task file:
   - Status → `待验证`
   - Fill Verification section
   - Update `last_updated`
2. Update `memory_bank/roadmap.md`: `- [ ]` → `- [x]`
3. Update `memory_bank/index.md`: sync task status
4. Update `memory_bank/acceptance.md` (if exists): add implementation status for related rows
5. Append to `CHANGELOG.md` under `[Unreleased]`
6. Check if completion unblocks other tasks and inform the user.

## Scope Expansion

When during implementation you discover:

- A prerequisite doesn't exist yet
- The task is too large and needs splitting
- New requirements emerge needing separate tracking

Execute a **lightweight internal plan**:

1. Create new task file with minimal fields (Goal, Background, Related Specs, Dependencies).
2. Add to `roadmap.md` and `index.md`.
3. Inform the user.
4. Continue with original task.

## One Task Per Invocation

Each `/layerflow-impl` call handles exactly **one task**. For multiple tasks, call multiple times.

## Status Transitions

| From | To | Trigger |
|------|----|---------|
| 待开始 | 进行中 | Phase 4 starts |
| 进行中 | 待验证 | Phase 5 passes, Phase 6 updates |
| 进行中 | 阻塞 | Phase 5 fails after fix attempt |
| 待验证 | 已完成 | User manually confirms |

## Document Updates

| Document | When | What |
|----------|------|------|
| `tasks/TASK_NAME.md` | Throughout | Status, Implementation, Progress, Issues, Verification |
| `memory_bank/index.md` | Phase 4 start + Phase 6 | Task status; architecture-change flag if needed |
| `memory_bank/roadmap.md` | Phase 6 | Checkbox completion |
| `memory_bank/acceptance.md` | Phase 6 | Implementation status for related rows |
| `CHANGELOG.md` | Phase 6 | Unreleased entry |
| `memory_bank/architecture.md` | If implementation changes architecture | Update affected sections |
| `memory_bank/interfaces.md` | If implementation changes interfaces | Update affected definitions |
| `memory_bank/glossary.md` | If new terms introduced | Add entries |

## Core Rules

1. Always read task file and related docs before writing code.
2. Always confirm with user before starting implementation.
3. Follow `architecture.md` directory structure and conventions.
4. Follow `interfaces.md` contracts exactly.
5. Update task document continuously, not just at the end.
6. Never skip verification.
7. If verification fails, prefer recording the issue over delivering broken code.
8. One task per invocation.
9. Follow project's existing code style.
10. When scope expands, create new task files rather than silently expanding.

## References

- Common audit checklist: [layerflow-common/audit-checklist.md](../layerflow-common/audit-checklist.md)
