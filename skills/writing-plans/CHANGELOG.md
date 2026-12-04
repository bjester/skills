# Changelog & Provenance: writing-plans

Tracks upstream sources, imported commit revisions, and curated repository modifications.

## [2026-12-03] - Step 0 Companion Skill Loading, Save-Path Check & Companion Skill Gate

### 1. Curated Changes Applied
- **`SKILL.md` (`1.2` -> `1.3`)**:
  - Added `## 0. Load Companion Skills & Pre-Flight Checks` to require loading `engineering-software` and matching repository convention skills (such as `learning-equality`), verifying spec readiness, and announcing at start before Section 1, while reducing `## Prerequisites & Core Philosophy` bullets to rationale plus pointers.
  - Added a `.gitignore` check to Section 3 Step 3 before writing the plan file.
  - Added item `1. Companion Skill Gate` to `## 6. Self-Review Checklist` (renumbering existing items `1` through `6` to `2` through `7`).

---

## [2026-12-03] - Defer Code Comments to Implementation (No Per-Task Comment Directives)

### 1. Base State (A)
- Allowed plans to include task-level instructions to write code comments and docstrings, which acted as local checklist mandates overriding global and project comment hygiene rules and producing bloated code narration.

### 2. Curated Changes Applied (A -> B)
- **`SKILL.md` (`1.1` -> `1.2`)**:
  - Added **Defer Code Comments to Implementation** under `## Prerequisites & Core Philosophy`.
  - Updated `## Global Constraints & Boundaries` in `## 4. Plan Document Template & Structure` to show summarizing active comment rules once in `Always Do` without repeating them in task steps.
  - Added `### Defer Code Comments to Implementation (No Per-Task Comment Directives)` under `## 5. Guidelines for Task Writing`, prohibiting routine comment directives and drafted wording in task steps, instructing planners to record non-local invariants as context only, carving out a metadata-only exception for explicit compliance and provenance headers, and adding a planner anti-rationalization table.
  - Added item `6. No Per-Task Comment Directives` to `## 6. Self-Review Checklist`.

### 3. Resulting State (B)
- Plans capture non-local invariants as task context and optionally summarize active comment rules once in `Global Constraints & Boundaries`, while deferring routine commenting decisions to implementation time.

---

## [2026-10-24] - Disjoint Parallel File Ownership, Cold-Start Task Briefs & Execution Handoff

- **Upstream Repository**: `https://github.com/sickn33/agentic-awesome-skills`
- **Upstream Revision**: `6d4ea18320984083107f07ff69587fa355ee94c0` (Tag: `v20.0.0`), committed on 2026-04-20
- **Integrated Sources**:
  - `sources/agentic-awesome-skills/skills/planning-and-task-breakdown/`
  - `sources/agentic-awesome-skills/skills/blueprint/`
  - `sources/agentic-awesome-skills/skills/subagent-driven-development/`

### 1. Base State (A)
- Decomposed specifications into vertical-slice tasks with TDD steps, file maps, and verification gates.
- Did not explicitly require disjoint file ownership for parallelizable tasks or self-contained cold-start briefs for subagent execution, and did not explicitly link the two execution paths in `executing-plans`.

### 2. Curated Changes Applied (A -> B)
- **`SKILL.md`**:
  - Under `## 2. Decomposition & Vertical Slicing`, added **Sequential vs. Parallel Task Tagging & Disjoint File Ownership** (`Depends on: Task N` and zero overlapping modified files for concurrent subagents) and **Cold-Start Self-Contained Task Briefs**.
  - Updated `## 4. Plan Document Structure` and `## 7. Execution Handoff` to explicitly link the `executing-plans` skill and its two execution pathways (**Path 1: Subagent-Driven Execution** vs. **Path 2: Primary-Agent Inline Execution**).
  - Bumped `metadata.version` to `1.1`.

### 3. Resulting State (B)
- Produces implementation plans that can be executed either inline or by parallel, fresh-context subagents without write conflicts or missing context.

### 4. Re-sync / Update Recipe
```bash
git -C sources/agentic-awesome-skills fetch origin
git -C sources/agentic-awesome-skills log -p 6d4ea18320984083107f07ff69587fa355ee94c0..origin/main -- \
  skills/planning-and-task-breakdown/ skills/blueprint/ skills/subagent-driven-development/
```
