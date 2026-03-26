# Skills Reference

Complete API reference for all LayerFlow skills.

## Skill Index

| Skill | Command | Scope | Output |
|-------|---------|-------|--------|
| [init](#layerflow-init) | `/layerflow-init` | Project | `AGENTS.md`, `memory_bank/` scaffold |
| [spec](#layerflow-spec) | `/layerflow-spec` | Project | `requirements.md`, `specs/*.md`, `acceptance.md` |
| [arch](#layerflow-arch) | `/layerflow-arch` | Project | `architecture.md`, `interfaces.md`, `glossary.md` |
| [plan](#layerflow-plan) | `/layerflow-plan` | Project | `roadmap.md`, `tasks/*.md` |
| [analyze](#layerflow-analyze) | `/layerflow-analyze TASK` | Single task | Enriched task plan, decisions |
| [impl](#layerflow-impl) | `/layerflow-impl TASK` | Single task | Code + updated task status |
| [review](#layerflow-review) | `/layerflow-review` | Task/Project | Review findings in task docs |

---

## layerflow-init

**Trigger:** `/layerflow-init`

**Purpose:** Initializes a new project with the LayerFlow document scaffold.

**Interactive inputs:**
1. Project name
2. Brief description
3. Task type categories (e.g., FEAT/UI/API/INFRA)
4. Tech stack (languages, frameworks)
5. Whether a PRD exists
6. Whether to include `interfaces.md`
7. Current milestone

**Creates:**
```
AGENTS.md
CHANGELOG.md
memory_bank/
  index.md
  requirements.md
  architecture.md
  glossary.md
  roadmap.md
  specs/           (empty directory)
  tasks/           (empty directory)
  interfaces.md    (conditional)
  acceptance.md    (conditional)
```

**Notes:**
- Supports any project type (web, mobile, CLI, backend, game, library)
- Chinese filenames supported when project language is Chinese
- Template markers are replaced with actual content during generation

---

## layerflow-spec

**Trigger:** `/layerflow-spec`

**Purpose:** Decomposes a PRD or requirements document into structured specifications.

**Input:** PRD, user stories, or any requirements in any format.

**Output:**
- `memory_bank/requirements.md` — structured, prioritized requirements
- `memory_bank/specs/*.md` — individual spec files (e.g., `01_user-auth.md`)
- `memory_bank/acceptance.md` — consolidated acceptance checklist

**Interaction depth:**
- Quick: 5-15 clarifying questions
- Detailed: 15-30+ clarifying questions

**Audit items:**
- No raw PRD dump in `requirements.md`
- Specs, requirements, and acceptance agree on key rules
- Confirmed decisions written to `index.md`

---

## layerflow-arch

**Trigger:** `/layerflow-arch`

**Purpose:** Designs system architecture from specifications.

**Reads:** `requirements.md`, `specs/*.md`

**Output:**
- `memory_bank/architecture.md` — system design with Mermaid diagrams
- `memory_bank/interfaces.md` — API contracts, data models
- `memory_bank/glossary.md` — enriched domain terminology

**Audit items:**
- All Mermaid diagrams syntactically valid
- Architecture, interfaces, glossary consistent with each other
- Confirmed decisions written to `index.md`

---

## layerflow-plan

**Trigger:** `/layerflow-plan`

**Purpose:** Batch task creation with dependency management.

**Reads:** All `memory_bank/` context

**Output:**
- `memory_bank/roadmap.md` — tasks organized by priority phase
- `memory_bank/tasks/*.md` — task files with frontmatter

**Task frontmatter:**
```yaml
---
type: FEAT
status: todo
priority: P0
specs: [01_user-auth]
depends_on: [FEAT-setup-database]
---
```

**Task naming:** `TYPE-descriptive-title.md` (e.g., `FEAT-user-login.md`, `API-支付回调.md`)

**Audit items:**
- Dependency chain forms valid DAG (no cycles)
- All tasks trace to at least one spec or architecture component
- No orphan or phantom tasks

---

## layerflow-analyze

**Trigger:** `/layerflow-analyze TASK_NAME`

**Purpose:** Deep-dive analysis of a single task. Does NOT write implementation code.

**Modes:**
| Mode | Purpose |
|------|---------|
| Plan supplement | Fill in missing implementation details |
| Design discussion | Compare approaches, evaluate trade-offs |
| Code analysis | Trace call chains, data flow, issues |
| Free-form | Quick technical Q&A (transient) |

**Output:** Enriched task plan, confirmed decisions in `index.md`

**Fallback triggers:**
- Creates missing dependency tasks
- Triggers replan if multi-task dependencies shift

---

## layerflow-impl

**Trigger:** `/layerflow-impl TASK_NAME`

**Purpose:** Implementation with built-in quality gates.

**Pipeline:**
1. Readiness check (plan complete?)
2. Risk assessment
3. Code implementation
4. Verification (lint, types, tests)
5. Status update (`roadmap.md`, `acceptance.md`, `CHANGELOG.md`)

**Fallback:** Falls back to `analyze` if missing context is discovered.

**Audit items:**
- All modified files pass lint and type checks
- Task document updated with implementation details
- Roadmap checkbox updated
- CHANGELOG entry added

---

## layerflow-review

**Trigger:** `/layerflow-review`

**Purpose:** Multi-role code review.

**Review perspectives:**
- Security (vulnerabilities, input validation)
- Performance (bottlenecks, N+1 queries, memory)
- Maintainability (naming, structure, patterns)

**Output:** Findings written to task docs and `index.md`

**Feedback paths:**
- Issues found → routes to `analyze` for rethinking
- Fix confirmed → routes to `impl` for direct fix

---

## Shared Resources

### layerflow-common

**Path:** `skills/layerflow-common/`

Contains:
- **Skill Navigation Table** — state-based routing to the right skill
- **Audit Checklist** — common + skill-specific post-write verification items
