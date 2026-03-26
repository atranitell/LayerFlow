# LayerFlow Common Reference

## Skill Navigation Table

| Current State | Trigger | Suggested Skill | Notes |
|--------------|---------|-----------------|-------|
| New project, no memory_bank | Project setup | `/layerflow-init` | Create scaffold |
| Have PRD / requirements doc | Need to decompose requirements | `/layerflow-spec` | Optional for small projects |
| Spec completed | Need technical architecture | `/layerflow-arch` | Optional for small projects |
| Arch completed or skipped | Need batch task creation | `/layerflow-plan` | Batch planning |
| Single task plan is empty | Need implementation steps | `/layerflow-analyze TASK_NAME` | Auto-detects and guides plan supplement |
| Need to discuss approach | Interface, layering, option comparison | `/layerflow-analyze TASK_NAME` | Design mode |
| Need to analyze existing code | Call chains, data flow, issues | `/layerflow-analyze TASK_NAME` | Analyze mode |
| Quick technical question | No need to persist conclusions | `/layerflow-analyze free topic` | Optional transient mode |
| Task has plan + approach ready | Ready to write code | `/layerflow-impl TASK_NAME` | Implementation |
| Need 3+ new tasks | Batch creation and reordering | `/layerflow-plan` | Incremental planning |
| Requirements changed | PRD updated | `/layerflow-spec` | Incremental decomposition |
| Implementation complete | Need code review | `/layerflow-review` | Multi-role review |

## Common Audit Checklist

Shared post-write audit items used by multiple LayerFlow skills. Each skill references this checklist and appends its own skill-specific items.

### Common Items

These apply to any skill that writes to `memory_bank/` files:

- [ ] No `source: template` remains in files that now contain real project content
- [ ] No explanatory template notes such as "this is just a template" remain in written project docs
- [ ] No `{{placeholder}}` remains in docs written this round
- [ ] `AGENTS.md` was updated only if needed, otherwise intentionally left unchanged
- [ ] `index.md` document index matches actual file structure
- [ ] Written files are consistent with each other (no conflicting facts across docs)

### Skill-Specific Items

#### layerflow-spec

- [ ] `requirements.md` does not contain a full raw-PRD dump
- [ ] Product-handoff tasks have frontmatter and only body sections `Goal / Background / Related Specs / Open Questions`
- [ ] `requirements.md`, `specs/*.md`, and `acceptance.md` agree on key rules
- [ ] Other docs (`architecture.md`, `interfaces.md`, `glossary.md`, `roadmap.md`) have stale templates removed and product-derivable facts added, but no technical architecture decisions introduced
- [ ] `acceptance.md` contains the consolidated acceptance checklist
- [ ] Confirmed decisions written to `index.md`

#### layerflow-arch

- [ ] `architecture.md` covers all sections required by the chosen depth
- [ ] `interfaces.md` lists key API contracts, data models, or protocol definitions
- [ ] All Mermaid diagrams are syntactically valid
- [ ] `glossary.md` covers all domain-specific terms found in specs and architecture
- [ ] `architecture`, `interfaces`, and `glossary` are consistent with each other and with specs
- [ ] Confirmed decisions written to `index.md`

#### layerflow-plan

- [ ] `roadmap.md` contains all tasks organized by priority phase
- [ ] Every `tasks/*.md` has all section headings present
- [ ] Every task has `type/status/priority/specs/depends_on` in frontmatter
- [ ] Dependency chain forms a valid DAG (no cycles)
- [ ] Task priorities align with roadmap phases
- [ ] All tasks trace to at least one spec or architecture component
- [ ] No orphan tasks (file exists but not in roadmap) or phantom tasks (in roadmap but no file)
- [ ] `index.md` task index matches actual `tasks/` directory
- [ ] `AGENTS.md` task type enum includes all types used
- [ ] Confirmed decisions written to `index.md`

#### layerflow-impl

- [ ] All modified files pass lint check
- [ ] All modified files pass type check
- [ ] Task document updated with implementation details / progress
- [ ] `roadmap.md` checkbox updated
- [ ] `acceptance.md` status updated for related rows
- [ ] `CHANGELOG.md` Unreleased entry added
- [ ] If architecture/interfaces changed, corresponding docs updated and `index.md` flagged
