---
name: layerflow-review
description: Performs multi-role code review when the user explicitly calls `/layerflow-review`. Reviews tasks, diffs, or the entire project with configurable reviewer roles. Writes findings back to task files and `index.md`.
---

# LayerFlow Review

## Scope

Use this skill only when the user explicitly calls:

- `/layerflow-review` — review the project or recent changes
- `/layerflow-review TASK_NAME` — review a specific task's implementation
- `/layerflow-review staged` — review staged changes
- `/layerflow-review branch_diff` — review current branch diff against base

## Review Targets

| Target | How to invoke | What it reviews |
|--------|---------------|-----------------|
| Full project | `/layerflow-review` | All code and key docs |
| Specific task | `/layerflow-review TASK_NAME` | Files changed by that task |
| Working tree | `/layerflow-review working_tree` | Unstaged changes |
| Staged | `/layerflow-review staged` | Staged changes |
| Branch diff | `/layerflow-review branch_diff` | Current branch vs base branch |
| Commit range | `/layerflow-review commit_range HASH1..HASH2` | Specific commit range |

## Multi-Role Review

The review is conducted by multiple virtual reviewer roles. Each role focuses on a specific aspect.

### Default Roles

| Role | Focus Area |
|------|------------|
| **Architect** | Module boundaries, layering violations, dependency direction, scalability |
| **Security** | Input validation, auth checks, secrets exposure, injection risks |
| **Quality** | Code style, naming, duplication, complexity, test coverage |
| **Performance** | Algorithmic complexity, memory usage, N+1 queries, caching opportunities |
| **Correctness** | Logic bugs, edge cases, spec compliance, error handling |

### Role Selection

By default, all roles participate. The user can narrow the review:

- `/layerflow-review TASK_NAME --roles architect,security` — only architect and security review
- `/layerflow-review --roles quality` — quality review only

If the project has `memory_bank/interfaces.md`, add an **API** reviewer role that checks:
- Contract compliance
- Backward compatibility
- Error response consistency
- Documentation accuracy

## Execution Flow

### Phase 1: Context Loading

1. Read `memory_bank/index.md` for project state.
2. Read `memory_bank/architecture.md` for structural context.
3. Read `AGENTS.md` for conventions.
4. Identify the review target (files to review).
5. If reviewing a task, read the task file for implementation context.

### Phase 2: Review

For each active reviewer role:

1. **Scan**: Read the target files.
2. **Analyze**: Apply the role's focus area lens.
3. **Classify findings**: Each finding gets a severity:
   - 🔴 **Critical** — Must fix before merge. Security vulnerabilities, data loss risks, logic errors.
   - 🟡 **Warning** — Should fix. Code quality issues, minor bugs, missing edge cases.
   - 🔵 **Suggestion** — Nice to have. Style improvements, refactoring opportunities, documentation.

### Phase 3: Report

Present findings grouped by role, then by severity:

```markdown
## Review Report

### 🏛 Architect

🔴 **Module boundary violation in auth/handler.go**
- The handler directly imports the database package, bypassing the service layer.
- Suggestion: Route through `service.AuthService` instead.

🟡 **Missing error propagation in payment flow**
- `processPayment()` swallows the error from `validateCard()`.
- The caller has no way to distinguish validation failure from success.

### 🔒 Security

🔴 **SQL injection risk in search endpoint**
- User input is concatenated directly into the query string at line 45.
- Use parameterized queries instead.

### ... (other roles)

## Summary

| Severity | Count |
|----------|-------|
| 🔴 Critical | 2 |
| 🟡 Warning | 3 |
| 🔵 Suggestion | 5 |
```

### Phase 4: Write-back

After presenting the report:

1. **Task findings**: Write findings to the corresponding task's `Issues` section. Group by role.
2. **Index update**: If critical or structural issues found, add a flag to `memory_bank/index.md`.
3. **Status update**: If the task was `待验证` and critical issues found, recommend changing status back to `进行中`.

### Phase 5: Follow-up

After the report:

1. Ask the user which findings to address.
2. For confirmed fixes, suggest running `/layerflow-analyze TASK_NAME` to discuss approach, then `/layerflow-impl TASK_NAME` to implement.
3. For dismissed findings, record the dismissal reason in the task's Issues section.

## State Closure

When a task is re-reviewed after fixes:

1. Check existing findings in the task's Issues section.
2. Update resolved findings status (e.g., `[已修复]`, `[已确认不需要修复]`).
3. Do not re-report already-resolved issues.
4. Add new findings if any.

## Review Depth

The review automatically adjusts depth based on the target:

- **Single task / staged / working tree**: Focused review, all roles, moderate depth.
- **Branch diff**: Broader review, all roles, focus on cross-file implications.
- **Full project**: High-level scan per role, deep dive on flagged areas.

## Core Rules

1. Always read architecture and conventions before reviewing code.
2. Findings must reference specific files and line numbers.
3. Each finding must include a concrete suggestion, not just a complaint.
4. Respect existing decision records — if a finding conflicts with a recorded decision, note the conflict but do not override.
5. Do not rewrite code during review. That belongs to `/layerflow-impl`.
6. Write findings back to task files and index for persistence.
7. Do not repeat findings that were already reported and resolved.
8. Keep the report actionable — prioritize findings by impact.
9. If no issues found, say so clearly and congratulate the developer.
10. For full project reviews, focus on architectural health and cross-cutting concerns rather than line-by-line nitpicking.

## References

- Common audit checklist: [layerflow-common/audit-checklist.md](../layerflow-common/audit-checklist.md)
