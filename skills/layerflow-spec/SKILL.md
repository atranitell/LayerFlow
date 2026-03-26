---
name: layerflow-spec
description: Analyzes a product requirement document and writes structured product docs into `memory_bank` when the user explicitly calls `/layerflow-spec`. Supports markdown, text PDFs, and images. Rewrites the source into `requirements.md`, splits confirmed modules into `specs/*.md`, optionally creates handoff `tasks/*.md`, generates `acceptance.md`, and removes stale template markers.
---

# LayerFlow Spec

## Scope

Use this skill only when the user explicitly calls:

- `/layerflow-spec`

This is an **optional** skill. Small projects with clear requirements can skip this and go directly to `/layerflow-plan`. Use this skill when:

- A formal PRD or requirements document exists and needs structured decomposition
- Requirements are complex, ambiguous, or span multiple modules
- The team needs a shared source of truth for requirements

## Supported Inputs

- Markdown
- Text-based PDF
- Images
- User's verbal description (transcribed during Q&A)

If the source references external materials or diagrams that are unavailable, pause and ask the user to provide them or confirm skipping.

## First Question

The first round must ask the user to choose decomposition depth:

- **Quick**: ~5–15 clarifying questions total
- **Detailed**: ~15–30+ clarifying questions total

Write the chosen depth into `memory_bank/index.md`.

## Required Outputs

This skill must write directly to project files. Do not stop at analysis-only output.

Required target files:

- `memory_bank/index.md`
- `memory_bank/requirements.md`

Optional target files (created when applicable):

- `memory_bank/acceptance.md` — structured acceptance checklist
- `AGENTS.md` — when workflow rules are missing or stale
- `memory_bank/specs/*.md` — for sufficiently confirmed modules
- `memory_bank/tasks/*.md` — product-handoff task skeletons
- existing `memory_bank/architecture.md` — minimal cleanup only
- existing `memory_bank/interfaces.md` — minimal cleanup only
- existing `memory_bank/glossary.md` — add product-derivable terms

Only create task files for modules sufficiently confirmed and ready for handoff.

### Task Handoff Format

Frontmatter (required):

- `title`
- `type` (one of the AGENTS.md task types)
- `status: 待开始`
- `priority` (preliminary, may be adjusted by layerflow-plan)
- `specs` (related spec files)
- `depends_on: []`
- `last_updated`

Body sections (keep only these):

- `Goal` (目标)
- `Background` (背景)
- `Related Specs` (关联 spec)
- `Open Questions` (待确认)

## Core Rules

1. Read existing docs first, then rewrite or update in place.
2. Before decomposition, confirm the implementation boundary with the user. A requirements document may contain items out of scope for the current iteration.
3. Update `AGENTS.md` only when workflow rules are missing, stale, or conflicting.
4. `requirements.md` is the structured rewrite of the original requirement source within the confirmed boundary.
5. Keep the rewrite faithful to the source; prefer restructuring over invention.
6. Distinguish clearly between: source facts, structured rewrite, supplementary notes, blocking questions, pending confirmations.
7. Split `specs/*.md` by functional modules or feature areas.
8. Create a spec only when the module boundary and main flow are clear enough.
9. Do not place pending questions in `index.md`.
10. `acceptance.md` uses the generic checklist format:

```markdown
# Acceptance Criteria

## Feature Checklist

| # | Feature | Page/Screen | Interaction | State/Rules | Status |
|---|---------|-------------|-------------|-------------|--------|

## Notes
```

11. When a template-derived file becomes a real project document, remove template markers.
12. `requirements.md` stays the single structured source of truth. Do not paste full raw PRD back into the file.
13. If unresolved items affect core behavior, implementation boundary, or architecture, treat them as blocking.
14. If `architecture.md`, `interfaces.md`, `glossary.md`, or `roadmap.md` already exist, perform **minimal cleanup only**: remove stale template markers, add product-derivable facts. Do not write technical architecture decisions — those belong to `/layerflow-arch`.
15. After writing, run a self-audit covering the common items from [layerflow-common/audit-checklist.md](../layerflow-common/audit-checklist.md) plus spec-specific items.
16. The chosen depth controls question volume, not writing verbosity. Keep asking until the target question range is covered or remaining unknowns are no longer useful.
17. After completing Q&A rounds, write a summary of key confirmed decisions to `memory_bank/index.md` under the `Confirmed Decisions` section with a `layerflow-spec` heading.

## Question Handling

Before continuing decomposition, classify ambiguities into:

- **Blocking** — cannot proceed without this answer
- **Non-blocking** — can proceed with a reasonable assumption

Ask blocking questions first, in batches. If the user cannot answer, record them in `requirements.md` and continue with non-blocked modules.

Implementation boundary questions are always blocking.

## References

- Common audit checklist: [layerflow-common/audit-checklist.md](../layerflow-common/audit-checklist.md)
