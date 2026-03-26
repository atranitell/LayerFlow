---
name: layerflow-init
description: Initializes a new project with the LayerFlow document-driven workflow when the user explicitly calls `/layerflow-init`. Creates root files from `resources/`, creates `memory_bank` from `templates/`, uses `index.md` as the unified entry, and writes long-term workflow rules into `AGENTS.md`. Supports any project type (web, mobile, desktop, backend, CLI, library, game).
---

# LayerFlow Init

## Scope

Use this skill only for new projects or first-time project setup.

Assume the user explicitly calls:

- `/layerflow-init`

## Target Output

After running this skill, the project should have:

```text
AGENTS.md
CHANGELOG.md
memory_bank/
  index.md
  architecture.md
  requirements.md
  glossary.md
  roadmap.md
  specs/
  tasks/
```

Additional files generated based on user answers:

- `memory_bank/interfaces.md` — if the project involves APIs, protocols, or multi-service communication
- `memory_bank/acceptance.md` — if the user wants structured acceptance criteria

## No Hardcoded Project Types

LayerFlow does not assume a project type. Instead, during init, collect information about the project and adapt the document structure accordingly. The same core skeleton works for web apps, mobile apps, CLI tools, libraries, backend services, games, or any other software.

## Interactive Inputs

When `/layerflow-init` is called, collect the minimum missing information with `AskQuestion`.

Recommended questions:

1. **Project name** — used in AGENTS.md and index.md headers
2. **Brief project description** — one sentence about what the project does
3. **Task type categories** — what kinds of work does this project involve? (e.g., FEAT/UI/API/INFRA/TEST, or SCREEN/SERVICE/MODEL, or whatever fits the project). Suggest reasonable defaults based on the project description, but let the user customize.
4. **Tech stack** — languages, frameworks, key libraries (used to generate relevant rules guidance in AGENTS.md)
5. **Does a requirements document already exist?** — if yes, suggest running `/layerflow-spec` after init; if no, scaffold `requirements.md` with placeholders
6. **Do you want `interfaces.md`?** — for projects with APIs, protocols, or multi-component communication
7. **Current milestone or phase** — used in roadmap.md header

Keep questions concise. If the user provides sparse answers, use sensible defaults and note them.

## Required Actions

When this skill is used, do all of the following automatically:

1. Copy every file under `resources/` to the project root.
2. Create the `memory_bank/` structure from the files under `templates/`.
3. When first materializing a template-derived file, delete explanatory template notes and replace marker values such as `source: template` with actual project content.
4. If the user provided project-specific answers, replace placeholders during generation.
5. Register user-defined task types in `AGENTS.md`.
6. Ensure the generated `AGENTS.md` is authoritative enough that future work can follow it without calling `/layerflow-init` again.

## Template Sources

- Root-level files to copy: `resources/`
- `memory_bank` templates to create: `templates/memory_bank/`

Do not summarize the templates in prose only. Materialize them into real project files.

## Naming Rules

### Specs

Use descriptive filenames with numeric order:

- `01_user-authentication.md`
- `02_data-models.md`
- `03_api-endpoints.md`
- `04_ui-flows.md`

The naming language follows the project's primary language. Chinese project names use Chinese filenames:

- `01_用户认证.md`
- `02_数据模型.md`

### Tasks

Use `TYPE_PREFIX-descriptive-title.md`:

- `FEAT-user-login-flow.md`
- `API-payment-webhook.md`
- `UI-dashboard-redesign.md`
- `INFRA-ci-pipeline.md`

For Chinese projects:

- `FEAT-用户登录流程.md`
- `API-支付回调接口.md`

Do not add numeric IDs unless the user explicitly wants them.

## AGENTS Requirements

The generated `AGENTS.md` must teach future agents:

- The read order for memory_bank files
- The task lifecycle (status transitions)
- The spec/task update workflow
- The meaning of task and issue status enums
- What to do when requirements change
- How to record reviewer findings
- That template-derived files must have template markers removed once they contain real content
- How to keep `CHANGELOG.md` in sync
- The registered task type categories and their meanings
- Which LayerFlow skills to use and when (reference the navigation table)

## Conditional Files

### interfaces.md

Generate `memory_bank/interfaces.md` only if the project involves:
- REST/GraphQL/gRPC APIs
- Multi-service or client-server communication
- Protocol definitions or message formats
- Shared data contracts between components

Otherwise, skip this file.

### acceptance.md

Generate `memory_bank/acceptance.md` as a generic checklist format:

```markdown
# Acceptance Criteria

## Feature Checklist

| # | Feature | Page/Screen | Interaction | State/Rules | Status |
|---|---------|-------------|-------------|-------------|--------|

## Notes

Items outside current scope listed here for future reference.
```

The columns are generic and adapt to any project type. No asset production checklist unless the project specifically needs one (e.g., games, multimedia apps).

## References

- For concrete file templates, read the files under `templates/`
