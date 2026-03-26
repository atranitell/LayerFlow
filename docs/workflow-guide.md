# Workflow Guide

A step-by-step walkthrough of the complete LayerFlow pipeline.

## Overview

LayerFlow provides seven skills that form a development pipeline. Depending on your project's complexity, you can use all seven or skip the optional phases.

```
init → [spec] → [arch] → plan → analyze → impl → review
        ↑ optional ↑
```

## Phase 1: Initialize (`/layerflow-init`)

**Purpose:** Create the project document skeleton.

**Input:** Your answers to setup questions (project name, tech stack, task types).

**Output:**
- `AGENTS.md` — persistent instructions for AI agents
- `CHANGELOG.md` — version history template
- `memory_bank/index.md` — unified entry point
- `memory_bank/requirements.md` — requirements skeleton
- `memory_bank/architecture.md` — architecture skeleton
- `memory_bank/glossary.md` — domain terms
- `memory_bank/roadmap.md` — task overview

**When to rerun:** Only if you need to reset the project scaffold.

## Phase 2: Specify (`/layerflow-spec`) — Optional

**Purpose:** Decompose a PRD or requirements document into structured specs.

**Input:** Existing PRD, user stories, or requirements in any format.

**Output:**
- `memory_bank/requirements.md` — structured and prioritized requirements
- `memory_bank/specs/*.md` — individual specification files
- `memory_bank/acceptance.md` — acceptance criteria checklist

**Skip when:** Requirements are simple and can go directly into task planning.

## Phase 3: Architect (`/layerflow-arch`) — Optional

**Purpose:** Design system architecture from specifications.

**Input:** `memory_bank/requirements.md` and `memory_bank/specs/*.md`

**Output:**
- `memory_bank/architecture.md` — system design document
- `memory_bank/interfaces.md` — API contracts and data models
- `memory_bank/glossary.md` — enriched with technical terms

**Skip when:** The project is simple enough that architecture emerges naturally during implementation.

## Phase 4: Plan (`/layerflow-plan`)

**Purpose:** Create a batch of tasks with dependencies and priorities.

**Input:** All `memory_bank/` context accumulated so far.

**Output:**
- `memory_bank/roadmap.md` — organized by priority phases
- `memory_bank/tasks/*.md` — individual task files

**Key features:**
- Tasks form a DAG (directed acyclic graph) via `depends_on`
- Each task has frontmatter: `type`, `status`, `priority`, `specs`, `depends_on`
- Supports incremental replanning when scope changes

## Phase 5: Analyze (`/layerflow-analyze TASK_NAME`)

**Purpose:** Deep-dive into a single task before implementation.

**Input:** Task name (e.g., `FEAT-user-login`)

**What it does:**
- Reads existing codebase for context
- Discusses implementation approach
- Supplements the task plan with design decisions
- Records confirmed decisions in `memory_bank/index.md`

**Key rule:** This skill does NOT write implementation code. It only enriches the plan.

**Modes:**
- **Plan supplement** — fill in missing implementation details
- **Design discussion** — compare approaches, evaluate trade-offs
- **Code analysis** — trace call chains, understand data flow
- **Free-form** — quick technical Q&A (optional, transient)

## Phase 6: Implement (`/layerflow-impl TASK_NAME`)

**Purpose:** Write code with built-in quality gates.

**Pipeline:**
1. **Readiness check** — verifies the task has a complete plan
2. **Risk assessment** — identifies potential issues before coding
3. **Implementation** — writes the actual code
4. **Verification** — runs lint, type checks, tests
5. **Status update** — marks the task as done in `roadmap.md` and `acceptance.md`

**Fallback:** If the agent discovers missing context during implementation, it falls back to `/layerflow-analyze` automatically.

## Phase 7: Review (`/layerflow-review`)

**Purpose:** Multi-perspective code review.

**Review roles:**
- **Security reviewer** — checks for vulnerabilities
- **Performance reviewer** — identifies bottlenecks
- **Maintainability reviewer** — evaluates code quality and patterns

**Output:** Findings are written back to:
- Individual task documents (specific issues)
- `memory_bank/index.md` (cross-cutting concerns)

## Feedback Loops

The workflow isn't strictly linear. Built-in feedback loops handle:

| Trigger | From | To | Reason |
|---------|------|----|--------|
| Missing context | `impl` | `analyze` | Need more analysis before coding |
| Scope change | `plan` | `spec` | Requirements changed |
| Needs replanning | `analyze` | `plan` | Multi-task dependencies shifted |
| New dependency | `analyze` | `analyze` | Create prerequisite task |
| Issues found | `review` | `analyze` | Rethink the approach |
| Fix confirmed | `review` | `impl` | Apply the fix directly |
