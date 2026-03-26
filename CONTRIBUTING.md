# Contributing to LayerFlow

Thank you for your interest in contributing to LayerFlow! This guide will help you get started.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [How to Contribute](#how-to-contribute)
- [Development Setup](#development-setup)
- [Project Structure](#project-structure)
- [Writing Skills](#writing-skills)
- [Writing Rules](#writing-rules)
- [Pull Request Process](#pull-request-process)
- [Style Guide](#style-guide)

---

## Code of Conduct

Be respectful, constructive, and inclusive. We're building tools to help developers — let's treat each other the way we want our tools to treat us.

---

## How to Contribute

### Reporting Bugs

1. Check [existing issues](https://github.com/layerflow-dev/layerflow/issues) first
2. Use the [bug report template](https://github.com/layerflow-dev/layerflow/issues/new?template=bug_report.md)
3. Include: which skill, what you expected, what happened, Cursor version

### Suggesting Features

1. Open a [feature request](https://github.com/layerflow-dev/layerflow/issues/new?template=feature_request.md)
2. Describe the workflow problem you're solving
3. Explain why existing skills don't cover it

### Improving Documentation

Documentation PRs are always welcome. Fix typos, clarify instructions, add examples — every bit helps.

### Contributing Skills

New skills or improvements to existing ones are the most impactful contributions. See [Writing Skills](#writing-skills) below.

---

## Development Setup

LayerFlow is a collection of Markdown files and a Bash installer — no build step required.

```bash
# 1. Fork and clone
git clone https://github.com/YOUR_USERNAME/layerflow.git
cd layerflow

# 2. Install to a test project
./install.sh /path/to/test/project

# 3. Open the test project in Cursor and try the skills
/layerflow-init
```

### Testing Changes

Since LayerFlow skills are interpreted by Cursor's AI agent at runtime, testing means:

1. Install your modified skills to a test project
2. Run the relevant `/layerflow-*` command in Cursor
3. Verify the output matches your expectations
4. Check that `memory_bank/` files are created/updated correctly

---

## Project Structure

```
layerflow/
├── skills/
│   ├── layerflow-common/    # Shared resources (audit checklist, navigation)
│   ├── layerflow-init/      # Project initialization
│   ├── layerflow-spec/      # Requirements decomposition
│   ├── layerflow-arch/      # Architecture design
│   ├── layerflow-plan/      # Task planning
│   ├── layerflow-analyze/   # Single task analysis
│   ├── layerflow-impl/      # Implementation
│   └── layerflow-review/    # Code review
├── rules/                   # Cursor rule files (.mdc)
├── docs/                    # Extended documentation
└── install.sh               # Installer script
```

---

## Writing Skills

Each skill lives in `skills/layerflow-<name>/` and must contain a `SKILL.md` file.

### SKILL.md Structure

```yaml
---
name: layerflow-<name>
description: One-line description of what this skill does and when it triggers.
---
```

Followed by Markdown sections that instruct the AI agent:

1. **Scope** — When to use this skill
2. **Target Output** — What files/changes this skill produces
3. **Interactive Inputs** — What to ask the user
4. **Required Actions** — Step-by-step instructions for the agent
5. **References** — Links to templates or other skills

### Guidelines

- Be explicit about what the agent should do, not just what the outcome looks like
- Reference `memory_bank/` files by their exact paths
- Include audit checklist items specific to your skill
- Support both Quick and Detailed interaction depths
- Support Chinese filenames and workflow when applicable

---

## Writing Rules

Rules live in `rules/` as `.mdc` files with YAML frontmatter:

```yaml
---
description: What this rule enforces
globs: "**/*.{ts,tsx,js,jsx}"
alwaysApply: false
---
```

Guidelines:

- Keep rules focused on one concern (code style, commit format, etc.)
- Use `globs` to scope rules to relevant file types
- Set `alwaysApply: true` only for universal conventions

---

## Pull Request Process

1. **Fork** the repository
2. **Create a branch** from `main`: `git checkout -b feat/my-improvement`
3. **Make your changes** following the style guide below
4. **Test** by installing to a real Cursor project
5. **Commit** using [Conventional Commits](https://www.conventionalcommits.org/):
   - `feat: add new skill for ...`
   - `fix: correct task template missing field`
   - `docs: update getting-started guide`
   - `chore: update install script path handling`
6. **Open a PR** against `main` with a clear description

### PR Checklist

- [ ] Skill changes include updated audit checklist items
- [ ] New skills have complete `SKILL.md` with all sections
- [ ] Documentation is updated for any user-facing changes
- [ ] `install.sh` handles new files/directories if added
- [ ] Tested with at least one real project in Cursor

---

## Style Guide

### Markdown

- Use ATX headings (`#`, `##`, `###`)
- One sentence per line in paragraph blocks (for clean diffs)
- Use fenced code blocks with language tags
- Tables should be aligned for readability

### File Naming

- Skills: `layerflow-<name>/SKILL.md`
- Templates: lowercase with hyphens, e.g., `task-template.md`
- Rules: lowercase with hyphens, e.g., `code-conventions.mdc`
- Docs: lowercase with hyphens, e.g., `getting-started.md`

### Commit Messages

Follow [Conventional Commits](https://www.conventionalcommits.org/). See `rules/commit-conventions.mdc` for the full specification.

---

## Questions?

Open a [discussion](https://github.com/layerflow-dev/layerflow/discussions) or file an issue. We're happy to help!
