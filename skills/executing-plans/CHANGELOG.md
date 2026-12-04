# Changelog & Provenance: executing-plans

Tracks upstream sources, imported commit revisions, and curated repository modifications.

## [2026-12-03] - Step 0 Skill Loading, Pre-Flight Audit & Subagent Skill Propagation

### 1. Curated Changes Applied
- **`SKILL.md` (`1.2` -> `1.3`)**:
  - Added `## 0. Load Companion Skills & Pre-Flight Audit` before Section 1 to load `engineering-software`, `reviewing-code`, and matching repository convention skills (such as `learning-equality`), confirm the approved plan and announce at start, and run the Pre-Flight Critical Plan Audit before Task 1, while reducing `## Prerequisites & Core Philosophy` bullets to rationale plus Step 0 pointers.
  - Updated **Path 1: Subagent-Driven Execution** (`1. Per-Task Dispatch`) so implementer and reviewer subagent briefs explicitly name the required skills to load before starting (`"Do not apply a skill from memory."`).
  - Added a Step 0 companion-skill check to `## 4. Verification & Review Gate`.

---

## [2026-12-03] - Comment Rule Precedence & Subagent Brief Propagation

### 1. Base State (A)
- Subagent dispatch briefs did not explicitly carry active project/user comment rules, and task compliance and review gates did not clarify that global/project comment rules override routine comment instructions in plan prose.

### 2. Curated Changes Applied (A -> B)
- **`SKILL.md` (`1.1` -> `1.2`)**:
  - Updated **Path 1: Subagent-Driven Execution** (`Per-Task Dispatch` and `Task Review Gate` Stages 1 and 2) to propagate active project and user coding/comment rules into implementer and reviewer subagent briefs and evaluate comments against those rules rather than plan prose (except explicit compliance or provenance headers).
  - Updated **Path 2: Primary-Agent Inline Execution** (`Checkpoints & Self-Review`) to audit added or modified comments against active project and user comment rules rather than plan prose.
  - Added **Comment Rule Precedence** under `Rule 1: Scope Discipline & Cleanliness`.
  - Added a comment-check item to `## 4. Verification & Review Gate`.

### 3. Resulting State (B)
- Implementers and reviewers (both inline and subagent) apply active project and user comment rules consistently and judge comments against those rules rather than plan prose.

---

## [2026-10-24] - Two-Stage Review Ordering, Red-Phase Halt & Pre-Flight Audits

- **Upstream Repository**: `https://github.com/sickn33/agentic-awesome-skills.git`
- **Upstream Revision**: `6d4ea183` (Release: `v20.0.0`), committed on 2026-10-24
- **Upstream Source Paths**:
  - `sources/agentic-awesome-skills/conductor-implement/`
  - `sources/agentic-awesome-skills/subagent-driven-development/`
  - `sources/agentic-awesome-skills/executing-plans/`

### 1. Base State (A)
- Execution pathways allowed subagent delegation or inline execution with 4-scale code review checkpoints, but lacked an adversarial audit gate against subagent self-reports.
- Strict TDD outlined red-green-refactor steps, but did not mandate halting when a new test passed prematurely.
- Prerequisites required an approved plan, but lacked a pre-flight code audit step to check for live drift before starting Task 1.
- Decision ledger protocol lacked explicit guidance on reconciling uncommitted state when resuming interrupted sessions.

### 2. Curated Changes Applied (A -> B)
- **Prerequisites & Core Philosophy**:
  - Added **Pre-Flight Critical Plan Audit**: audit file paths, symbols, interfaces, and environmental assumptions against the live repository before beginning Task 1.
- **Section 1 (Contextual TDD)**:
  - Added **Red-Phase Unexpected-Pass Halt** to Strict TDD: immediately halt and investigate if a newly written test passes on the first run before implementation.
- **Section 2 (Execution Pathways - Path 1 Subagent-Driven Execution)**:
  - Enforced **Two-Stage Review Ordering**: (1) distrust subagent self-reports and inspect `git diff` directly; (2) verify Stage 1 (spec compliance and fast deterministic test/lint gates) before evaluating Stage 2 (4-scale code review).
- **Section 3 (Incremental Implementation Rules - Rule 5 Decision Ledger)**:
  - Added **Paused Session Resumption**: reconcile `.plans/decisions.tsv` against `git status` and `git diff` when resuming an interrupted execution.

### 3. Resulting State (B)
- A hardened plan execution protocol that catches plan drift before execution begins, stops invalid TDD cycles early, rigorously audits subagent diffs via two-stage gates, and seamlessly recovers interrupted sessions.

### 4. Re-sync / Update Recipe
When upstream `sources/agentic-awesome-skills` updates:
1. Fetch latest changes in upstream:
   ```bash
   git -C sources/agentic-awesome-skills pull
   ```
2. Diff upstream skills against base commit `6d4ea183`:
   ```bash
   git -C sources/agentic-awesome-skills diff 6d4ea183..HEAD -- conductor-implement/ subagent-driven-development/ executing-plans/
   ```
3. Evaluate updates to review gates, TDD controls, or recovery protocols.
4. Integrate relevant additions into `skills/executing-plans/SKILL.md`.

---

## [2026-10-18] - Build the Lever from pstack (v0.15.26)

- **Upstream Repository**: `git@github.com:cursor/plugins.git`
- **Upstream Revision**: `0b8e952052d482ee6de06deebf14d590d77b1b34` (Release: `chore(pstack): bump to 0.15.26`), committed on 2026-10-18
- **Upstream Source Path**: `sources/cursor-plugins/pstack/skills/principle-build-the-lever/`

### 1. Base State (A)
- Provided task-by-task plan execution protocols supporting contextual TDD (greenfield, business logic, legacy seams), subagent vs. inline pathways, incremental implementation rules, and 4-scale code review checkpoints.
- Left the mechanics of broad, repetitive, or multi-callsite plan edits to manual execution, increasing the risk of mechanical errors and hallucinated variations across files.

### 2. Curated Changes Applied (A -> B)
- **Section 3 (Incremental Implementation Rules)**:
  - Injected **Rule 4: Build the Lever Over Manual Churn (Script the Sweep)**:
    - Directed agents to author deterministic scripts, codemods, or generators for non-trivial, repetitive edits across multiple files (updating 10+ callsites, structural renames, schema updates) rather than editing files manually one by one.
    - Codified the **First-Unit Proof** protocol: perform the transformation manually on a single unit to refine the recipe, author the script/codemod, run it, and confirm diff equivalence before executing across all targets.
    - Articulated reviewability value: a script turns *"trust me, I edited 30 files manually"* into an auditable artifact that human reviewers can rerun.
    - Enforced that a deterministic local script running in one pass beats spawning multiple subagents to hand-apply mechanical changes.
  - Injected **Rule 5: Keep a Decision Ledger for Multi-Phase or Unattended Runs (`show-me-your-work`)**:
    - Established an append-only TSV decision ledger at `.plans/decisions.tsv` based on `references/decision-log-template.tsv`.
    - Enforced pointer-based evidence (commits, line numbers, test outputs) over prose summaries.
    - Added mandatory end-of-run transcript auditing to verify that logged decisions reflect actual execution.
- **Shared Reference Wiring**:
  - Wired `references/decision-log-template.tsv` via `Makefile` into `output/skills/executing-plans/references/`.

### 3. Resulting State (B)
- A robust plan execution harness that prioritizes deterministic automation, verifiable tooling, and transparent append-only decision ledgers over manual repetitive file edits and unreviewable autonomous runs.

### 4. Re-sync / Update Recipe
When upstream `sources/cursor-plugins` updates `pstack`:
1. Fetch latest changes in upstream:
   ```bash
   git -C sources/cursor-plugins pull
   ```
2. Diff upstream principle skills against base commit `0b8e952`:
   ```bash
   git -C sources/cursor-plugins diff 0b8e952..HEAD -- pstack/skills/principle-build-the-lever/
   ```
3. Evaluate updates to lever patterns, codemod recipes, or tool authoring guidance.
4. Integrate relevant additions into `skills/executing-plans/SKILL.md` while preserving execution pathways and TDD strategies.
5. Run `make build` to verify packaging.
6. Record the new upstream commit hash, date, and changes in this changelog.
