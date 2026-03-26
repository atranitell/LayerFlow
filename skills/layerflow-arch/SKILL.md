---
name: layerflow-arch
description: Designs the technical architecture based on product specs when the user explicitly calls `/layerflow-arch`. Produces `architecture.md`, `interfaces.md`, and `glossary.md`. Supports any project type — web, mobile, desktop, backend, CLI, library, game.
---

# LayerFlow Arch

## Scope

Use this skill only when the user explicitly calls:

- `/layerflow-arch`

This is an **optional** skill. Small projects can skip this and go directly to `/layerflow-plan`. Use this skill when:

- The project has multiple modules or layers that need clear boundaries
- Technical decisions need to be documented before implementation
- Multiple developers (or AI agents) will work on different parts concurrently
- The project involves complex integrations, APIs, or data flows

## Prerequisites

Before executing, check:

- `memory_bank/requirements.md` should exist with real content (not just template). If missing, suggest running `/layerflow-spec` first or ask the user to describe requirements verbally.
- `memory_bank/index.md` — read the Confirmed Decisions section to skip already-answered questions.

No prerequisite is hard-blocking. This skill adapts to available context.

## First Question

Ask the user to choose architecture depth:

- **Quick**: ~5–15 clarifying questions (high-level architecture, key decisions only)
- **Detailed**: ~15–30+ clarifying questions (full architecture blueprint, interfaces, constraints)

Write the chosen depth into `memory_bank/index.md`.

## Required Outputs

| Output | Description |
|--------|-------------|
| `memory_bank/architecture.md` | System layers, module boundaries, directory structure, key constraints, technology decisions |
| `memory_bank/glossary.md` | Domain terminology update |

## Conditional Outputs

| Output | When |
|--------|------|
| `memory_bank/interfaces.md` | Project involves APIs, protocols, multi-service communication, or shared data contracts |

## Architecture Sections

### Quick Depth

- System Overview (one paragraph + high-level diagram)
- Directory Structure (proposed project layout)
- Module Boundaries (main modules and responsibilities)
- Key Constraints (performance, compatibility, etc.)
- Technology Decisions (major tech choices with rationale)

### Detailed Depth (all of Quick, plus)

- Data Flow Diagrams (how data moves between modules)
- State Management Strategy
- Error Handling Strategy
- Security Considerations
- Scalability Plan
- Deployment Architecture
- Testing Strategy Overview

## interfaces.md Sections

When generated, `interfaces.md` should cover:

- **API Contracts** — REST endpoints, GraphQL schema, gRPC services, or other API definitions
- **Data Models** — shared data structures, database schema outlines
- **Event/Message Definitions** — for event-driven or message-based architectures
- **Integration Points** — third-party services, external APIs

For each interface, include:
- Purpose and owner module
- Request/response format (with examples)
- Error cases
- Versioning approach (if applicable)

## Core Rules

1. Read `memory_bank/index.md` Confirmed Decisions section first. Skip questions already answered by `/layerflow-spec`.
2. Architecture must be grounded in the confirmed requirements. Do not invent features.
3. Propose architecture based on the project's tech stack (from AGENTS.md or init answers).
4. Use Mermaid diagrams for visual architecture representation. All diagrams must be syntactically valid.
5. Directory structure proposals must be practical and match the tech stack conventions.
6. Do not write implementation code. Pseudocode and interface sketches are OK.
7. For Quick depth, focus on decisions that would be costly to change later.
8. For Detailed depth, cover all sections but keep each section focused — no padding.
9. Update `memory_bank/glossary.md` with new domain-specific terms.
10. After writing, run a self-audit covering common items from [layerflow-common/audit-checklist.md](../layerflow-common/audit-checklist.md) plus arch-specific items.
11. After completing Q&A rounds, write confirmed decisions to `memory_bank/index.md` under the `Confirmed Decisions` section with a `layerflow-arch` heading.

## Interaction Style

- Present one architectural decision at a time, wait for feedback.
- When multiple approaches exist, present 2–3 options with trade-offs.
- Proactively surface implications: "This choice means X for deployment / testing / performance."
- Accept direction changes without defending previous proposals.

## References

- Common audit checklist: [layerflow-common/audit-checklist.md](../layerflow-common/audit-checklist.md)
