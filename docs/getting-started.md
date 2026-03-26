# Getting Started

This guide walks you through installing LayerFlow and running your first workflow.

## Prerequisites

One of the following:

- [Cursor](https://cursor.com) IDE (any version with Agent Skills support), **or**
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI

That's it — no Node.js, Python, or extra API keys needed.

## Installation

### Option 1: Clone and Install

```bash
git clone https://github.com/layerflow-dev/layerflow.git
cd layerflow
./install.sh /path/to/your/project
```

### Option 2: One-Liner

```bash
curl -sL https://raw.githubusercontent.com/layerflow-dev/layerflow/main/install.sh | bash -s /path/to/your/project
```

### Option 3: Manual Copy

**For Cursor:**
```bash
cp -r skills/layerflow-* /path/to/your/project/.cursor/skills/
cp -r rules/* /path/to/your/project/.cursor/rules/
```

**For Claude Code:**
```bash
cp -r commands/layerflow-*.md /path/to/your/project/.claude/commands/
```

### Platform Flags

The installer auto-detects your platform, but you can force a specific one:

```bash
./install.sh /path/to/project --cursor    # Cursor only
./install.sh /path/to/project --claude    # Claude Code only
./install.sh /path/to/project --both      # Both platforms
```

### What Gets Installed

**Cursor:**
```
your-project/
└── .cursor/
    ├── skills/
    │   ├── layerflow-common/
    │   ├── layerflow-init/
    │   ├── layerflow-spec/
    │   ├── layerflow-arch/
    │   ├── layerflow-plan/
    │   ├── layerflow-analyze/
    │   ├── layerflow-impl/
    │   └── layerflow-review/
    └── rules/
        ├── code-conventions.mdc
        └── commit-conventions.mdc
```

**Claude Code:**
```
your-project/
└── .claude/
    └── commands/
        ├── layerflow-init.md
        ├── layerflow-spec.md
        ├── layerflow-arch.md
        ├── layerflow-plan.md
        ├── layerflow-analyze.md
        ├── layerflow-impl.md
        └── layerflow-review.md
```

## First Run

### 1. Initialize Your Project

Open your project in Cursor or Claude Code and type:

```
/layerflow-init
```

The agent will ask you about:
- Project name and description
- Task type categories (e.g., FEAT/UI/API/INFRA)
- Tech stack
- Whether you have existing requirements

This creates:
- `AGENTS.md` (Cursor) or `CLAUDE.md` (Claude Code) — workflow instructions for all future AI interactions
- `CHANGELOG.md` — version history
- `memory_bank/` — the document hub for your project

### 2. Plan Your Tasks

```
/layerflow-plan
```

The planning skill reads your `memory_bank/` context, asks about priorities, and generates:
- `memory_bank/roadmap.md` — task overview with priority phases
- `memory_bank/tasks/*.md` — individual task files with goals, dependencies, and plans

### 3. Work on a Task

```
/layerflow-analyze FEAT-your-task-name
```

This deep-dives into one task — the agent reads existing code, discusses approach options, and enriches the task plan. No code is written yet.

### 4. Implement

```
/layerflow-impl FEAT-your-task-name
```

The agent checks readiness, assesses risk, writes code, runs verification, and updates the task status.

### 5. Review

```
/layerflow-review
```

Multi-role review covering security, performance, and maintainability. Findings are written back to task documents.

## Next Steps

- Read the [Workflow Guide](workflow-guide.md) for the full pipeline walkthrough
- Check [Skills Reference](skills-reference.md) for detailed documentation on each skill
- See [Customization](customization.md) to adapt LayerFlow to your project's needs
