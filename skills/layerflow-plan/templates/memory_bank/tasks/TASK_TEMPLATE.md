---
title: {{TASK_TITLE}}
type: {{TASK_TYPE}}
status: 待开始
priority: {{PRIORITY}}
specs: [{{RELATED_SPECS}}]
depends_on: [{{DEPENDENCIES}}]
last_updated: {{DATE}}
---

## 目标

{{What this task delivers — one clear sentence.}}

## 背景

{{Context and motivation — why this task exists.}}

## 关联 spec

{{Links to relevant spec files.}}

## 依赖

{{Upstream task dependencies and their current status.}}

## 计划

{{Numbered implementation steps. Populated by /layerflow-analyze or /layerflow-plan (detailed).}}

## 方法

{{Technical approach and decision records. Populated by /layerflow-analyze.}}

### 决策记录

{{Append-only decision log. Format:
- **YYYY-MM-DD** Decision title (one sentence)
  - Reason: why this approach
  - Rejected alternatives: what was considered and why not (optional)
  - Constraints: what this decision introduces (optional)
}}

## 实现

{{Key implementation decisions and file changes. Populated by /layerflow-impl.}}

## 进度

{{Completion tracking per plan step. Populated by /layerflow-impl.}}

## 问题

{{Discovered issues, blockers, review findings.}}

## 验证

{{What was verified and how. Populated by /layerflow-impl.}}

## 结论

{{Final summary after task completion.}}
