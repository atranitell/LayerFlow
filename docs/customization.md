# Customization

LayerFlow adapts to your project. Here's how to customize it.

## Task Types

During `/layerflow-init`, you define task type categories. Common patterns:

### Web Application
```
FEAT / UI / API / INFRA / TEST / DOCS
```

### Mobile App
```
SCREEN / SERVICE / MODEL / UI / INFRA / TEST
```

### Backend Service
```
API / SERVICE / DB / INFRA / AUTH / TEST
```

### CLI Tool
```
CMD / LIB / CONFIG / TEST / DOCS
```

### Game
```
GAMEPLAY / ASSET / UI / AUDIO / NETWORK / TEST
```

You can use any categories that make sense for your project. They become the `TYPE` prefix in task filenames.

## Language and Naming

LayerFlow supports both English and Chinese naming conventions natively.

### English Project
```
specs/01_user-authentication.md
tasks/FEAT-user-login-flow.md
```

### Chinese Project
```
specs/01_用户认证.md
tasks/FEAT-用户登录流程.md
```

The language follows your project's primary language, set during init.

## Interaction Depth

Every clarifying skill offers two modes:

| Mode | Questions | When to Use |
|------|-----------|-------------|
| Quick | 5-15 | Clear requirements, time pressure, small scope |
| Detailed | 15-30+ | Ambiguous requirements, critical systems, new domains |

You can switch between modes at any time during a skill's Q&A phase.

## Workflow Paths

### Minimal Path (3 skills)
```
init → plan → impl
```
Skip analysis and review for quick prototypes or solo work.

### Standard Path (5 skills)
```
init → plan → analyze → impl → review
```
The recommended path for most projects.

### Full Path (7 skills)
```
init → spec → arch → plan → analyze → impl → review
```
For complex projects with formal requirements and architecture needs.

## Modifying Skills

Each skill is a `SKILL.md` file in `.cursor/skills/layerflow-*/`. You can:

1. **Edit SKILL.md** to change agent behavior for your project
2. **Add templates** to `templates/` directories
3. **Modify audit items** in `layerflow-common/audit-checklist.md`

Changes take effect immediately — no rebuild or restart needed.

## Adding Custom Rules

Create `.mdc` files in `.cursor/rules/`:

```yaml
---
description: My custom rule
globs: "**/*.py"
alwaysApply: false
---

Your rule content here.
```

## AGENTS.md Customization

The generated `AGENTS.md` is the persistent instruction set for all AI agents. After init, you can edit it to:

- Add project-specific conventions
- Modify the file read order
- Add custom status values
- Include team-specific guidelines
