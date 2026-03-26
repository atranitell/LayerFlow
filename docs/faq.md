# FAQ

Frequently asked questions about LayerFlow.

## General

### What is LayerFlow?

LayerFlow is a document-driven development workflow for AI-assisted coding. It works with both Cursor (as Agent Skills) and Claude Code (as slash commands), guiding AI agents through a structured development pipeline — from project setup to code review.

### How is it different from just prompting the AI?

Without LayerFlow, every new chat session starts from zero. The AI doesn't remember your architecture decisions, coding standards, or project context. LayerFlow's `memory_bank/` persists all of this as structured documents that the AI reads before every interaction.

### Do I need to use all seven skills?

No. The `spec` and `arch` skills are optional. For small projects, `init → plan → analyze → impl → review` is the recommended path. For quick prototypes, even `init → plan → impl` works.

### Does it work with any programming language?

Yes. LayerFlow is language-agnostic. The skills work with any project type — web apps, mobile apps, CLI tools, backends, games, libraries, etc. During init, you specify your tech stack and LayerFlow adapts.

### Does it support Chinese?

Yes, natively. Filenames, workflow, Q&A — everything works in Chinese. Use `FEAT-用户登录.md` for task files and `01_用户认证.md` for specs.

---

## Installation

### How do I install LayerFlow?

```bash
git clone https://github.com/layerflow-dev/layerflow.git
./install.sh /path/to/your/project
```

For Cursor: copy `skills/layerflow-*` to `.cursor/skills/` and `rules/*` to `.cursor/rules/`.
For Claude Code: copy `commands/layerflow-*.md` to `.claude/commands/`.

### Can I install it globally?

LayerFlow is project-scoped by design. Each project gets its own copy of the skills and rules. This ensures skill versions don't drift across projects.

### How do I update?

Pull the latest version and re-run the installer:

```bash
cd layerflow
git pull
./install.sh /path/to/your/project
```

---

## Workflow

### What if requirements change mid-project?

Run `/layerflow-spec` to re-decompose requirements, then `/layerflow-plan` to replan tasks. The feedback loops handle cascading changes automatically.

### Can I use LayerFlow on an existing project?

Yes. Run `/layerflow-init` in your existing project. It creates the document scaffold alongside your existing code without modifying any source files.

### What if the AI makes a mistake during implementation?

Run `/layerflow-review` to catch issues. If the review finds problems, it routes back to `/layerflow-analyze` for rethinking or `/layerflow-impl` for direct fixes.

### How do I handle tasks with dependencies?

The `plan` skill creates tasks with `depends_on` frontmatter, forming a DAG. The `analyze` and `impl` skills respect these dependencies — they'll warn you if a prerequisite isn't done.

---

## Technical

### Where does the memory_bank live?

In your project root: `./memory_bank/`. It should be committed to version control so the whole team benefits from persisted decisions.

### Can multiple people use LayerFlow on the same project?

Yes. Since `memory_bank/` is committed to git, everyone reads the same context. Decisions confirmed by one person are available to everyone.

### Does it work with Cursor's built-in features?

Yes. LayerFlow skills are standard Cursor Agent Skills. They work alongside Cursor's code completion, chat, and other features without conflicts.

### Does it work with Claude Code?

Yes! LayerFlow ships with Claude Code slash commands in the `commands/` directory. Run `./install.sh --claude` to install them. The commands provide the same workflow as the Cursor skills. Claude Code generates `CLAUDE.md` instead of `AGENTS.md` for project instructions.

### Can I use both Cursor and Claude Code on the same project?

Yes. Run `./install.sh --both` to install for both platforms. The `memory_bank/` documents are shared — decisions made in Cursor are visible in Claude Code and vice versa. The only difference is the project instruction file: Cursor uses `AGENTS.md`, Claude Code uses `CLAUDE.md`.

### Can I use it with other AI coding tools?

The `memory_bank/` documents are plain Markdown, so they're readable by any tool. However, the slash command integration is currently only available for Cursor and Claude Code.
