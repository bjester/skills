# Curated LLM Skills & Tooling

A canonical collection of modular, production-ready LLM agent skills, shared software engineering references, and build automation tooling.

This repository equips AI coding assistants and autonomous agents with structured methodologies for requirements gathering, architecture design, test-driven implementation, multi-scale code reviews, git commit curation, and issue authoring.

---

## Table of Contents

- [Overview](#overview)
- [Skills Catalog](#skills-catalog)
- [Shared Engineering References](#shared-engineering-references)
- [Tooling & Build System](#tooling--build-system)
  - [Makefile Targets](#makefile-targets)
  - [Agent Tooling Requirements](#agent-tooling-requirements)
- [Repository Structure](#repository-structure)
- [Workflow & Authoring Guide](#workflow--authoring-guide)
  - [Adding a New Skill](#adding-a-new-skill)
  - [Wiring Shared References](#wiring-shared-references)
  - [Packaging & Deployment](#packaging--deployment)
  - [Calibrating Skills from PR Reviews](#calibrating-skills-from-pr-reviews)
- [License](#license)

---

## Overview

Modern agentic software engineering requires moving beyond raw code generation to disciplined engineering workflows. These skills encode battle-tested engineering practices centered around a unifying principle: **managing cognitive load in the presence of inevitable change and production chaos**.

Each skill is a self-contained package containing:
- **`SKILL.md`**: The primary prompt specification with YAML metadata, execution phases, and verification gates.
- **`references/`**: Domain knowledge, engineering invariants, and checklists bundled into the skill during build packaging.

---

## Skills Catalog

The repository currently provides curated skills across the software lifecycle:

| Skill | Purpose | Key Capabilities |
| :--- | :--- | :--- |
| **[`auditing-security`](skills/auditing-security/)** | Defensive Security Audits & Guidance | 6-phase vulnerability discovery harness (Cloudflare): reconnaissance, coverage ledger, adversarial verifier testing, and 10 domain attack companions with zero-dependency validators. Supports both conversational guidance and full autonomous audits. |
| **[`analyzing-blast-radius`](skills/analyzing-blast-radius/)** | Hidden Breakage & Blast Radius Analysis | Discovers lifecycle, root-wrapper, minimum matrix floor, sibling-repo consumer, and wire-format hazards beyond symbol search (`grep`). Isolates the single load-bearing safety fact and ascends the 5-level certainty ladder to executable proof. |
| **[`investigating-code-lineage`](skills/investigating-code-lineage/)** | Codebase Archaeology & Intent Discovery | Discovers historical intent and incident scar tissue behind defensive/unintuitive code across 7 evidence sources (git, issues, docs, chat, traces) with strict epistemic confidence. |
| **[`generating-verification-harnesses`](skills/generating-verification-harnesses/)** | Autonomous Verification Driver Generator | Inspects unfamiliar codebases to generate project-local headless verification drivers (`verify-<app>`) with Launch, Doctor, Drive, Evidence, and living Feature Maps. |
| **[`writing-specs`](skills/writing-specs/)** | Specification & Architecture Design | Collaborative requirements elicitation, bounded context isolation, deep module design, and verifiable acceptance criteria before coding. |
| **[`writing-plans`](skills/writing-plans/)** | Implementation Planning | Decomposes approved specifications into ordered, bite-sized tasks with explicit TDD steps and verification checkpoints. |
| **[`executing-plans`](skills/executing-plans/)** | Plan Execution & TDD | Guides task-by-task plan execution with pragmatic red-green-refactor loops, multi-scale reviews, and verification gates. Supports both inline and subagent execution. |
| **[`engineering-software`](skills/engineering-software/)** | Foundational Software Invariants | Synthesizes 14 classic software engineering texts across 4 scales: macro-resilience, strategic DDD/Clean boundaries, deep modularity, and craftsmanship. |
| **[`engineering-with-agents`](skills/engineering-with-agents/)** | Disciplines for Autonomous & Paired LLM Development | Operational guardrails for agentic software engineering: context guarding, laziness protocol, side-by-side prototyping, branded types, one-wave migrations, primary artifact verification, and two-edit behavioral tests. |
| **[`diagnosing-bugs`](skills/diagnosing-bugs/)** | Systematic Debugging & Diagnostics | 6-phase hypothesis-driven diagnosis loop, tight automated feedback loops, load-bearing minimization, root-cause tracing, 4-layer defense in depth, and secret redaction. |
| **[`test-driven-development`](skills/test-driven-development/)** | Test-Driven Development (TDD) | Strict red-green-refactor discipline, public seam testing, vertical tracer bullets, and testing anti-pattern prevention before writing production code. |
| **[`reviewing-code`](skills/reviewing-code/)** | Local Code Review | Analyzes git diffs, working tree changes, and branches across 4 architectural scales with counterfactual test mutation, caller-verified remediations (`Rename-Over-Comment`), calibrated comment/doc hygiene, and multi-model adversarial review. |
| **[`reviewing-prs`](skills/reviewing-prs/)** | Pull Request Review (`gh` & `gt`) | Uses GitHub (`gh`) or Gitea (`gt`) CLI with pre-flight forge/reviewer identity gates, commit/stack scope checks, strict approval gates, and rebase-safe delta diffing (`git range-diff`) to stage or submit diff-verified inline reviews. |
| **[`verifying-prs-in-browser`](skills/verifying-prs-in-browser/)** | Live Browser PR Verification | Conditional, profile-isolated browser and devserver verification using bundled `drive-browser.py` (standalone Playwright + axe-core WCAG AA) or Chrome DevTools MCP, with multimodal screenshot inspection, PR defect attribution, and non-blocking graceful fallback. |
| **[`resolving-pr-feedback`](skills/resolving-pr-feedback/)** | PR Review Feedback Resolution (`gh` & `gt`) | Author-side PR resolution workflow across GitHub (`gh`) and Gitea (`gt`): enforces pre-flight author identity matching, fetches unresolved inline review threads, classifies items (`fix-now`, `clarify`, `defer`), verifies against `HEAD`, and replies with commit/test evidence. |
| **[`using-gitea-cli`](skills/using-gitea-cli/)** | Gitea CLI (`gt`) Operations & Workflows | Non-interactive Gitea 28+ CLI (`gt --no-input`) operations covering target/auth checks, JSON output (`--json`/`--jq`), Gitea Actions runs/logs/workflows (`.gitea/workflows`), releases, wikis, search, and `gt api` escapes. |
| **[`composing-commit-history`](skills/composing-commit-history/)** | Git Commit Curation | Uses `git reset --soft` and selective staging to transform messy working trees or WIP commits into clean, atomic, review-ready git history. |
| **[`replaying-file-revisions`](skills/replaying-file-revisions/)** | Revision Sequence Replay | Reconstructs and replays chronological iterations of specific files (e.g., prompt iterations, algorithm tuning, database migrations) into cohesive history. |
| **[`retrieving-developer-knowledge`](skills/retrieving-developer-knowledge/)** | Google Developer Knowledge Retrieval | Searches, retrieves, and synthesizes official Google documentation across Google Cloud, Gemini/AI, Android, Web, Go, and Firebase via MCP tools or REST API fallback. |
| **[`writing-issues-for-bugs`](skills/writing-issues-for-bugs/)** | Bug Report Issue Authoring (`gh` & `gt`) | Authors reproducible, non-prescriptive GitHub and Gitea bug reports with observed vs. expected behavior, uncertainty markers, severity criteria, root-cause pointers, and anti-slop Plain prose. |
| **[`writing-issues-for-features`](skills/writing-issues-for-features/)** | Feature Issue Authoring (`gh` & `gt`) | Authors clear, non-prescriptive GitHub and Gitea feature requests and decomposes specs into vertically sliced issues focusing on observable outcomes, boundaries, and anti-slop Plain prose. |
| **[`writing-prs`](skills/writing-prs/)** | Pull Request Description Authoring (`gh` & `gt`) | Authors template-first, slop-free GitHub and Gitea PR titles and descriptions grounded in diffs and linked issues, enforcing pre-flight `gh`/`gt` author identity checks, DEEP AI disclosure, and `--body-file` submission. |
| **[`writing-technical-docs`](skills/writing-technical-docs/)** | Technical Documentation & ASD-STE100 | Enforces verifiable Plain English and optional Strict ASD-STE100 rules across documentation, PR descriptions, issues, code reviews, specifications, runbooks, READMEs, ADRs, and release notes. |
| **[`authoring-skills`](skills/authoring-skills/)** | Agent Skill Authoring & Auditing | Guides authoring, refactoring, packaging, and capability-to-purpose security auditing of `SKILL.md` packages with 3-level progressive disclosure and routing hygiene. |
| **[`handing-off-sessions`](skills/handing-off-sessions/)** | Cross-Session State Handoff & Restore | Snapshots and restores verified state across `/compact`, `/clear`, or multi-day boundaries with dead-end tracking, `[Unverified]` markers, and `HEAD` SHA reconciliation. |
| **[`analyzing-agent-sessions`](skills/analyzing-agent-sessions/)** | Post-Mortem Agent Session Analysis | Forensically analyzes agent transcripts and artifacts to classify rework shapes, scope drift, and root causes (`SPEC_AMBIGUITY`, `REPO_FRAGILITY`, `AGENT_ARCHITECTURAL_ERROR`, `VERIFICATION_CHURN`). |
| **[`pairing-with-adhd`](skills/pairing-with-adhd/)** | Action-First ADHD Pairing & Dialogue | Shapes interactive AI-human communication: leads with runnable next actions, numbers tasks (max 5), restates state, and eliminates conversational filler with Plain English discipline. |
| **[`learning-equality`](skills/learning-equality/)** | Learning Equality Conventions | Engineering guidelines and on-demand ecosystem references for Learning Equality repositories: Django Values ViewSets, KolibriAuth permissions, Morango multi-DB sync & SQLite/PostgreSQL rules, KDS components, `RootVue` lifecycles, WCAG 2.2 AA, RTLCSS, and `kolibri` workspace packaging. |

---

## Shared Engineering References

Shared references located in `references/` provide deep domain context and cross-cutting standards:

- **[`references/decision-log-template.tsv`](references/decision-log-template.tsv)**: Append-only decision ledger schema (`ts`, `phase`, `decision`, `why`, `evidence`, `result`) for multi-phase and unattended agent plan execution.
- **[`references/forge-cli.md`](references/forge-cli.md)**: Deterministic `Forge Selection Gate` (`gh` vs. `gt`), active CLI login checks, fork `-R` overrides, and pre-flight `Author` and `Reviewer Identity Gates`.
- **[`references/issue-guidelines.md`](references/issue-guidelines.md)**: Forge-neutral quality standards, DOs/DON'Ts, duplicate search, safe `--body-file` submission, and the DEEP AI disclosure framework for issue authoring.
- **[`references/word-swaps.md`](references/word-swaps.md)**: Slop-to-plain word mappings and syntactic AI tell eradication rules shared across documentation, PR/issue authoring, and communication skills.

---

## Tooling & Build System

The repository uses GNU `make` to manage packaging, dependency injection, and installation into agent environments.

### Makefile Targets

| Command | Description |
| :--- | :--- |
| `make build` | Cleans `output/`, copies skills to `output/skills/` via `rsync` minus `PACKAGE_EXCLUDES` (`CHANGELOG.md`, `README.md`, `LICENSE*`, `*.test.*` are left out of packages), and packages declared shared references into each skill's `references/` directory. |
| `make copy-references` | Resolves and copies shared references declared in `Makefile` into the packaged skill folders. |
| `make install` | Builds the distribution packages, synchronizes each skill via `rsync --delete` to every directory in `$(INSTALL_DIRS)` (`~/.agents/`, `~/.claude/`, `~/.codex/`, `~/.gemini/antigravity-cli/`, and `~/.vibe/` by default), and prunes retired repository-owned skills while preserving third-party/ad-hoc skills. |
| `make validate` | Builds the packages, checks that the installed `shinyskills` binary matches the pinned `SHINYSKILLS_VERSION`, and validates every packaged skill. Must exit 0. |
| `make install-shinyskills` | Installs the pinned `shinyskills` version with `cargo install --git … --tag`. |
| `make clean` | Removes generated files in `output/`. |
| `make sources` | Clones upstream open-source inspiration repositories into `sources/` (git-ignored). |

### Agent Tooling Requirements

Skills declare tool dependencies in their frontmatter (`allowed-tools`). The following tool capabilities power the skills:

- **File System**: `read_file` / `view_file`, `write_file` / `replace_file_content`.
- **Search & Inspection**: `grep` / `grep_search`, `find_by_name`, `list_dir`.
- **Execution & Version Control**: `run_command` (powers `git`, `gh` and `gt` CLIs, test runners like `pytest`/`jest`, linters).
- **Coordination & Subagents**: `invoke_subagent`, `task` / `manage_task`, `ask_user_question`.

---

## Repository Structure

```
.
├── .github/                   # GitHub Actions workflows
│   └── workflows/
│       └── validate-skills.yml   # Required `Validate skills` check: runs `make validate`
├── .shinyskills.toml          # shinyskills config: allowed frontmatter fields and ignored files
├── AGENTS.md                  # Instructions and packaging rules for AI agents
├── Makefile                   # Build automation, packaging, and install targets
├── README.md                  # Repository documentation and catalog
├── docs/                      # Repo-local maintenance guides & runbooks (not packaged)
│   └── pr-review-calibration-runbook.md
├── references/                # Canonical shared engineering references
│   ├── decision-log-template.tsv
│   ├── forge-cli.md
│   ├── issue-guidelines.md
│   └── word-swaps.md
├── skills/                    # Canonical source definitions for each skill
│   ├── analyzing-agent-sessions/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── analyzing-blast-radius/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── auditing-security/
│   │   ├── CHANGELOG.md
│   │   ├── SKILL.md
│   │   ├── RECONNAISSANCE.md
│   │   ├── HUNTING.md
│   │   ├── VALIDATION-AND-REPORTING.md
│   │   ├── ATTACK-CLASSES.md
│   │   ├── report-schema.json
│   │   ├── validate-coverage-ledger.cjs
│   │   └── ... (10 domain companions & validators)
│   ├── authoring-skills/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── composing-commit-history/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── diagnosing-bugs/
│   │   ├── CHANGELOG.md
│   │   ├── SKILL.md
│   │   ├── condition-based-waiting.md
│   │   ├── defense-in-depth.md
│   │   ├── root-cause-tracing.md
│   │   ├── examples/
│   │   │   └── condition-based-waiting-example.ts
│   │   └── scripts/
│   │       ├── find-polluter.sh
│   │       └── hitl-loop.template.sh
│   ├── engineering-software/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── engineering-with-agents/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── executing-plans/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── generating-verification-harnesses/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── handing-off-sessions/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── investigating-code-lineage/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── learning-equality/
│   │   ├── CHANGELOG.md
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── frontend-and-packaging.md
│   │       └── sync-and-databases.md
│   ├── pairing-with-adhd/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── replaying-file-revisions/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── resolving-pr-feedback/
│   │   ├── CHANGELOG.md
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── gitea-gt.md
│   │       └── github-gh.md
│   ├── retrieving-developer-knowledge/
│   │   ├── CHANGELOG.md
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── api-fallback.md
│   │       ├── mcp-usage.md
│   │       └── supported-domains.md
│   ├── reviewing-code/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── reviewing-prs/
│   │   ├── CHANGELOG.md
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── gitea-gt.md
│   │       └── github-gh.md
│   ├── test-driven-development/
│   │   ├── CHANGELOG.md
│   │   ├── SKILL.md
│   │   ├── mocking-guidelines.md
│   │   └── testing-anti-patterns.md
│   ├── using-gitea-cli/
│   │   ├── CHANGELOG.md
│   │   ├── NOTICE.md
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── api.md
│   │       ├── automation.md
│   │       ├── monitoring.md
│   │       ├── resources.md
│   │       ├── search.md
│   │       └── workflow-authoring.md
│   ├── verifying-prs-in-browser/
│   │   ├── CHANGELOG.md
│   │   ├── SKILL.md
│   │   └── scripts/
│   │       └── drive-browser.py
│   ├── writing-issues-for-bugs/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── writing-issues-for-features/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── writing-plans/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── writing-prs/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   ├── writing-specs/
│   │   ├── CHANGELOG.md
│   │   └── SKILL.md
│   └── writing-technical-docs/
│       ├── CHANGELOG.md
│       ├── SKILL.md
│       └── references/
│           ├── rule-catalog.md
│           ├── strict-vocabulary.md
│           └── use-cases.md
├── output/                    # Generated build output (git-ignored, disposable)
│   └── skills/                # Packaged skills with injected references
└── sources/                   # Upstream research repositories (git-ignored)
```

---

## Workflow & Authoring Guide

### Adding a New Skill

1. Create a new directory under `skills/<skill-name>/`.
2. Author `skills/<skill-name>/SKILL.md` with:
   - YAML frontmatter: `name`, `description`, `license`, `user-invocable`, `compatibility`, `allowed-tools`, `metadata`.
   - Core philosophy and operational guidelines.
   - Step-by-step workflow phases and verification gates.
3. Keep skill-specific documentation or scripts inside `skills/<skill-name>/`.

### Wiring Shared References

If a skill needs a reference from `references/`:
1. Add the skill name to `REFERENCE_SKILLS` in `Makefile`.
2. Define the references using `<skill-name>_REFERENCES := <reference-file.md>`.
3. Run `make build` to verify the references are copied to `output/skills/<skill-name>/references/`.

### Packaging & Deployment

Build and install skills to the local agent environment:

```bash
# Build packaged output
make build

# Install to all default agent directories
make install

# Install to one custom directory (legacy override)
make install INSTALL_DIR=/path/to/target/

# Install to a custom set of directories
make install INSTALL_DIRS="/path/to/first/ /path/to/second/"
```

### Calibrating Skills from PR Reviews

To audit an AI reviewer's multi-reviewer GitHub PR history, extract recurring blind spots, and turn verified peer-review lessons into atomic skill updates, follow [`docs/pr-review-calibration-runbook.md`](docs/pr-review-calibration-runbook.md).

---

## License

Curated skills in this repository are licensed under the MIT License. See individual `SKILL.md` headers for specific metadata and author details.
