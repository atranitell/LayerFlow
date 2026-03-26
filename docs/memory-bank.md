# Memory Bank Architecture

The Memory Bank is LayerFlow's core innovation — a structured document directory that serves as the single source of truth for AI agents working on your project.

## Why a Memory Bank?

AI coding assistants lose context between sessions. You explain your architecture, make a decision, close the chat — next time, the agent starts from scratch.

The Memory Bank solves this by persisting decisions, requirements, and plans as structured documents that agents read before every interaction.

## Structure

```
memory_bank/
├── index.md           # Entry point — read first, always
├── requirements.md    # What the project should do
├── architecture.md    # How it's built
├── glossary.md        # Domain language
├── roadmap.md         # What's planned, what's done
├── interfaces.md      # API contracts (optional)
├── acceptance.md      # Success criteria (optional)
├── specs/             # Detailed specifications
│   ├── 01_user-auth.md
│   └── 02_data-models.md
└── tasks/             # Individual task plans
    ├── FEAT-user-login.md
    └── API-payment-webhook.md
```

## File Purposes

### index.md

The unified entry point. Every agent reads this first. Contains:

- **Document Index** — map of all files and their purposes
- **Confirmed Decisions** — append-only section where skills record key conclusions
- **Task Index** — quick-reference table of all tasks and their statuses

The Confirmed Decisions section is the key mechanism for cross-session memory. Each skill appends its conclusions here, and downstream skills read them to avoid re-asking settled questions.

### requirements.md

Structured requirements derived from PRDs, user stories, or discussions. Created by `/layerflow-init` (skeleton) or `/layerflow-spec` (full decomposition).

### architecture.md

System design document with:
- High-level component diagram
- Technology choices and rationale
- Data flow descriptions
- Mermaid diagrams for visual clarity

Created by `/layerflow-init` (skeleton) or `/layerflow-arch` (full design).

### glossary.md

Domain-specific terminology. Ensures consistent language across all documents and agent interactions.

### roadmap.md

Task overview organized by priority phases:
- P0: Critical path
- P1: Important
- P2: Nice to have

Each task is a checkbox item linking to its task file.

### interfaces.md (optional)

API contracts, data models, and protocol definitions. Generated when the project involves multi-component communication.

### acceptance.md (optional)

Consolidated acceptance criteria checklist. Each row maps a feature to its verification criteria and current status.

### specs/*.md

Individual specification files for complex requirements. Named with numeric prefix for ordering:
- `01_user-auth.md`
- `02_data-models.md`

### tasks/*.md

Individual task plans with YAML frontmatter:

```yaml
---
type: FEAT
status: todo
priority: P0
specs: [01_user-auth]
depends_on: [FEAT-setup-database]
---
```

## Decision Propagation

The most important pattern in LayerFlow:

```
spec confirms → index.md records → arch reads → plan reads → analyze reads → impl reads
```

Each skill:
1. **Reads** `index.md` before asking questions
2. **Skips** questions that are already answered
3. **Appends** new confirmed decisions after its Q&A round

This prevents the "same question every time" problem and ensures decisions compound across sessions.

## Read Order

When an agent starts working, it reads Memory Bank files in this order:

1. `index.md` — orientation and confirmed decisions
2. `roadmap.md` — what's planned and what's done
3. Relevant `tasks/*.md` — the specific task being worked on
4. `architecture.md` — system context
5. `requirements.md` / `specs/*.md` — requirements context
6. `glossary.md` — terminology
7. `interfaces.md` — API contracts (if applicable)

This order is encoded in the generated `AGENTS.md` file.

## Naming Conventions

### Specs

Descriptive filenames with numeric ordering:
- English: `01_user-authentication.md`
- Chinese: `01_用户认证.md`

### Tasks

`TYPE-descriptive-title.md`:
- English: `FEAT-user-login-flow.md`, `API-payment-webhook.md`
- Chinese: `FEAT-用户登录流程.md`, `API-支付回调接口.md`

Task types are project-defined during `/layerflow-init` (e.g., FEAT, UI, API, INFRA, TEST).
