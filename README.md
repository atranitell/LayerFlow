<p align="center">
  <img src="docs/assets/logo-placeholder.svg" alt="LayerFlow" width="120" />
</p>

<h1 align="center">LayerFlow</h1>

<p align="center">
  <strong>Document-driven development workflow for AI-assisted coding.</strong><br/>
  Works with Cursor and Claude Code. Zero runtime. Pure workflow.
</p>

<p align="center">
  <a href="https://github.com/layerflow-dev/layerflow/releases"><img src="https://img.shields.io/github/v/release/layerflow-dev/layerflow?style=flat-square&color=blue" alt="Version" /></a>
  <a href="https://github.com/layerflow-dev/layerflow/blob/main/LICENSE"><img src="https://img.shields.io/github/license/layerflow-dev/layerflow?style=flat-square&color=green" alt="License" /></a>
  <a href="https://github.com/layerflow-dev/layerflow/stargazers"><img src="https://img.shields.io/github/stars/layerflow-dev/layerflow?style=flat-square&color=yellow" alt="Stars" /></a>
  <a href="#"><img src="https://img.shields.io/badge/Cursor-Skills-blueviolet?style=flat-square&logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0id2hpdGUiPjxjaXJjbGUgY3g9IjEyIiBjeT0iMTIiIHI9IjEwIi8+PC9zdmc+" alt="Cursor" /></a>
  <a href="#"><img src="https://img.shields.io/badge/Claude_Code-Commands-E87443?style=flat-square" alt="Claude Code" /></a>
  <a href="#"><img src="https://img.shields.io/badge/Lang-Markdown%20%2B%20Bash-orange?style=flat-square" alt="Language" /></a>
</p>

<p align="center">
  <a href="README.zh-CN.md">🇨🇳 中文文档</a> · <a href="docs/">📖 Documentation</a> · <a href="CHANGELOG.md">📋 Changelog</a> · <a href="CONTRIBUTING.md">🤝 Contributing</a>
</p>

---

## What is LayerFlow?

LayerFlow is a **document-driven development workflow** for AI-assisted coding. It works with both [Cursor](https://cursor.com) (as Agent Skills) and [Claude Code](https://docs.anthropic.com/en/docs/claude-code) (as slash commands). No CLI to install. No runtime to manage. No config files to maintain.

Seven skills form a complete pipeline — from project initialization to code review — with every decision recorded in a shared `memory_bank/` that AI agents read before acting.

```
/layerflow-init  →  /layerflow-plan  →  /layerflow-analyze  →  /layerflow-impl  →  /layerflow-review
                          ↑                                            |
                    /layerflow-spec                              feedback loop
                    /layerflow-arch
```

> **One sentence:** LayerFlow teaches your AI agent *how to think about your project* — not just how to write code.

---

## Why LayerFlow?

| Problem | Without LayerFlow | With LayerFlow |
|---------|-------------------|----------------|
| **Context loss** | AI forgets decisions across sessions | `memory_bank/index.md` carries confirmed decisions forward |
| **Inconsistent output** | Each prompt yields different quality | Structured skills enforce consistent workflow stages |
| **Missing architecture** | Code first, regret later | Optional `spec` and `arch` phases before any code |
| **No traceability** | "Why did we build it this way?" | Every decision has a trail: spec → task → implementation |
| **Review overhead** | Manual review with no context | Multi-role AI review with full project context |
| **Project scale mismatch** | Same process for 100-line scripts and 10K-line apps | Two paths: skip phases for small projects, use all for complex ones |

---

## Quick Start

### Installation

```bash
# Clone and install to your project
git clone https://github.com/layerflow-dev/layerflow.git
cd layerflow
./install.sh /path/to/your/project

# Or one-liner
curl -sL https://raw.githubusercontent.com/layerflow-dev/layerflow/main/install.sh | bash -s /path/to/your/project
```

The installer auto-detects your platform. You can also force a specific one:

```bash
./install.sh /path/to/project --cursor    # Cursor only
./install.sh /path/to/project --claude    # Claude Code only
./install.sh /path/to/project --both      # Both platforms
```

| Platform | What Gets Installed | Where |
|----------|---------------------|-------|
| **Cursor** | Agent Skills + Rules | `.cursor/skills/` + `.cursor/rules/` |
| **Claude Code** | Slash Commands | `.claude/commands/` |

### Your First Workflow

Works the same in both Cursor and Claude Code:

```bash
# 1. Open your project in Cursor or Claude Code
# 2. Initialize LayerFlow
/layerflow-init

# 3. Plan your tasks
/layerflow-plan

# 4. Analyze a specific task
/layerflow-analyze FEAT-user-login

# 5. Implement it
/layerflow-impl FEAT-user-login

# 6. Review the code
/layerflow-review
```

That's it. Every step builds on the documents from the previous one.

---

## The Seven Skills

```mermaid
graph TD
    Init["🏗️ /layerflow-init<br/>Project Setup"] --> Spec
    Spec["📋 /layerflow-spec<br/>Requirements"] --> Arch
    Arch["🏛️ /layerflow-arch<br/>Architecture"] --> Plan
    Plan["🗺️ /layerflow-plan<br/>Task Planning"] --> Analyze
    Analyze["🔍 /layerflow-analyze<br/>Task Analysis"] --> Impl
    Impl["⚡ /layerflow-impl<br/>Implementation"] --> Review
    Review["🔎 /layerflow-review<br/>Code Review"]

    Impl -->|"missing context"| Analyze
    Analyze -->|"needs replanning"| Plan
    Plan -->|"scope changed"| Spec
    Analyze -->|"create dep task"| Analyze
    Review -->|"issues found"| Analyze
    Review -->|"fix confirmed"| Impl

    style Init fill:#4CAF50,stroke:#333,color:#fff
    style Spec stroke-dasharray: 5 5
    style Arch stroke-dasharray: 5 5
    style Plan fill:#2196F3,stroke:#333,color:#fff
    style Analyze fill:#FF9800,stroke:#333,color:#fff
    style Impl fill:#9C27B0,stroke:#333,color:#fff
    style Review fill:#F44336,stroke:#333,color:#fff
```

> **Dashed = optional.** For small projects, jump straight from `init` → `plan`. Use `spec` and `arch` when projects grow complex.

| Skill | Command | What It Does |
|-------|---------|--------------|
| **Init** | `/layerflow-init` | Scaffolds `memory_bank/`, `AGENTS.md`, and project docs. Asks about your project type, tech stack, and task categories. |
| **Spec** | `/layerflow-spec` | Decomposes PRD/requirements into structured `specs/*.md` and `acceptance.md`. *Optional for small projects.* |
| **Arch** | `/layerflow-arch` | Designs `architecture.md`, `interfaces.md`, and `glossary.md` from your specs. *Optional for small projects.* |
| **Plan** | `/layerflow-plan` | Batch-creates task files in `tasks/*.md` with dependency DAG, priorities, and a `roadmap.md`. |
| **Analyze** | `/layerflow-analyze TASK` | Deep-dives into a single task — explores code, discusses approach, supplements the plan. No code written. |
| **Impl** | `/layerflow-impl TASK` | Readiness check → risk assessment → write code → verify → update task status. |
| **Review** | `/layerflow-review` | Multi-role code review (security, performance, maintainability) with findings written back to task docs. |

---

## Two Paths, One Framework

### 🚀 Small Projects

For personal projects, prototypes, or anything with clear requirements:

```
/layerflow-init    →  Set up project docs
/layerflow-plan    →  Plan tasks directly
/layerflow-analyze →  Discuss approach for each task
/layerflow-impl    →  Implement
/layerflow-review  →  Review before merge
```

### 🏗️ Complex Projects

For team projects, ambiguous requirements, or systems that need architectural planning:

```
/layerflow-init    →  Set up project docs
/layerflow-spec    →  Decompose requirements from PRD
/layerflow-arch    →  Design system architecture
/layerflow-plan    →  Derive tasks from specs + architecture
/layerflow-analyze →  Deep-dive into each task
/layerflow-impl    →  Implement with risk assessment
/layerflow-review  →  Multi-role review
```

---

## How It Works

### The Memory Bank

Every LayerFlow project maintains a `memory_bank/` directory — the single source of truth that AI agents read before acting.

```
memory_bank/
├── index.md           # Unified entry point + confirmed decisions
├── requirements.md    # Structured requirements
├── architecture.md    # System design
├── glossary.md        # Domain terminology
├── roadmap.md         # Task overview with priorities
├── interfaces.md      # API contracts (if applicable)
├── acceptance.md      # Acceptance criteria checklist
├── specs/             # Detailed specifications
│   ├── 01_user-auth.md
│   └── 02_data-models.md
└── tasks/             # Individual task plans
    ├── FEAT-user-login.md
    ├── API-payment-webhook.md
    └── UI-dashboard.md
```

### Decision Propagation

Decisions don't get lost between sessions. Here's how they flow:

```
┌─────────────────────────────────────────────────┐
│                  memory_bank/index.md            │
│              Confirmed Decisions Section         │
│                                                  │
│  Each skill APPENDS confirmed conclusions        │
│  Downstream skills READ to skip answered Qs      │
└────────┬────────────────────────┬────────────────┘
         │                        │
    ┌────▼────┐            ┌──────▼──────┐
    │  spec   │            │    arch     │
    │ appends │            │   appends   │
    └────┬────┘            └──────┬──────┘
         │                        │
         └──────────┬─────────────┘
              ┌─────▼─────┐
              │   plan    │
              │   reads   │
              └─────┬─────┘
                    │
              ┌─────▼──────┐
              │  analyze   │
              │reads+writes│
              └─────┬──────┘
                    │
              ┌─────▼─────┐
              │   impl    │
              │   reads   │
              └─────┬─────┘
                    │
              ┌─────▼──────┐
              │  review    │
              │writes back │
              └────────────┘
```

### Interaction Depth

Every skill that asks clarifying questions offers two depth levels:

| Level | Questions | Best For |
|-------|-----------|----------|
| **Quick** | 5–15 | Small projects, clear requirements, time-constrained |
| **Detailed** | 15–30+ | Complex projects, ambiguous requirements, critical systems |

### Shared Audit Checklist

`layerflow-common/audit-checklist.md` defines post-write verification items. Each skill references common items and appends its own, ensuring consistent quality across the entire workflow.

---

## LayerFlow vs Others

| Feature | LayerFlow | GSD | Aider | Raw Prompting |
|---------|-----------|-----|-------|---------------|
| **Runtime** | None (Skills / Commands) | CLI + Pi SDK | CLI + Git | None |
| **Setup** | Copy files, done | `npm install -g` | `pip install` | N/A |
| **Context persistence** | `memory_bank/` docs | `.gsd/` state files | Git history | Manual copy-paste |
| **Workflow structure** | 7 composable skills | State machine + auto mode | Edit/commit loop | Ad-hoc |
| **Architecture phase** | Built-in (optional) | Research + planning | None | None |
| **Decision tracking** | Confirmed decisions in `index.md` | `DECISIONS.md` | None | None |
| **Multi-role review** | Built-in | None | None | None |
| **Project scale** | Adapts (skip phases) | Fixed pipeline | Single file focus | Per-prompt |
| **Language support** | Any (incl. Chinese filenames) | English-centric | Any | Any |
| **Cost** | Free (uses your Cursor sub) | API costs per token | API costs per token | API costs per prompt |

---

## Project Structure

```
layerflow/
├── README.md                          # This file
├── README.zh-CN.md                    # Chinese documentation
├── LICENSE                            # MIT License
├── CONTRIBUTING.md                    # Contribution guidelines
├── CHANGELOG.md                       # Version history
├── install.sh                         # Smart installer (auto-detects platform)
│
├── skills/                            # ── Cursor Agent Skills ──
│   ├── layerflow-common/
│   │   └── audit-checklist.md         # Shared audit items + skill navigation
│   ├── layerflow-init/
│   │   ├── SKILL.md                   # Project initialization skill
│   │   ├── resources/                 # Root-level file templates
│   │   └── templates/                 # memory_bank templates
│   ├── layerflow-spec/                # Requirements decomposition
│   ├── layerflow-arch/                # Architecture design
│   ├── layerflow-plan/                # Batch task planning + templates
│   ├── layerflow-analyze/             # Single task deep-dive
│   ├── layerflow-impl/                # Implementation with verification
│   └── layerflow-review/              # Multi-role code review
│
├── commands/                          # ── Claude Code Slash Commands ──
│   ├── layerflow-init.md              # /layerflow-init
│   ├── layerflow-spec.md              # /layerflow-spec
│   ├── layerflow-arch.md              # /layerflow-arch
│   ├── layerflow-plan.md              # /layerflow-plan
│   ├── layerflow-analyze.md           # /layerflow-analyze TASK
│   ├── layerflow-impl.md              # /layerflow-impl TASK
│   └── layerflow-review.md            # /layerflow-review
│
├── rules/                             # ── Shared Rules ──
│   ├── code-conventions.mdc           # Universal code style rules
│   └── commit-conventions.mdc         # Git commit message conventions
│
├── docs/                              # Extended documentation
└── .github/                           # Issue/PR templates
```

---

## Documentation

| Document | Description |
|----------|-------------|
| [Getting Started](docs/getting-started.md) | Install, first run, basic usage |
| [Workflow Guide](docs/workflow-guide.md) | Step-by-step walkthrough of the full pipeline |
| [Skills Reference](docs/skills-reference.md) | Detailed API for each skill |
| [Memory Bank](docs/memory-bank.md) | How the document architecture works |
| [Customization](docs/customization.md) | Adapting task types, naming, and workflow |
| [FAQ](docs/faq.md) | Common questions and troubleshooting |

---

## Requirements

One of the following:

- [Cursor](https://cursor.com) IDE (any version with Agent Skills support), **or**
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI

That's it. No Node.js, no Python, no extra API keys.

---

## Contributing

We welcome contributions! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

- 🐛 [Report a bug](https://github.com/layerflow-dev/layerflow/issues/new?template=bug_report.md)
- 💡 [Request a feature](https://github.com/layerflow-dev/layerflow/issues/new?template=feature_request.md)
- 📖 [Improve documentation](https://github.com/layerflow-dev/layerflow/pulls)

---

## Star History

<a href="https://star-history.com/#layerflow-dev/layerflow&Date">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=layerflow-dev/layerflow&type=Date&theme=dark" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=layerflow-dev/layerflow&type=Date" />
   <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=layerflow-dev/layerflow&type=Date" />
 </picture>
</a>

---

## License

[MIT](LICENSE) — use it however you want.

---

<p align="center">
  <strong>Stop prompting. Start flowing.</strong><br/>
  <code>./install.sh</code> and type <code>/layerflow-init</code> in Cursor or Claude Code.
</p>
