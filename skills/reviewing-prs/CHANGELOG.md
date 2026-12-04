# Changelog & Provenance: reviewing-prs

Tracks upstream sources, imported commit revisions, and curated repository modifications.

## [2026-12-03] - Step 0 Companion Skill Loading & Pre-Submit Check

### 1. Curated Changes Applied
- **`SKILL.md` (`2.0` -> `2.1`)**:
  - Added `### Step 0: Load Companion Skills` (requiring `reviewing-code`, `engineering-software`, `writing-technical-docs`, and matching repository convention skills such as `learning-equality` before analyzing PR diffs), updated the `PR Review Workflow` diagram, and aligned `Prerequisites & Shared Guidelines` wording to point to Step 0.
  - Updated Step 4 (`Prose & Tone Discipline`) to reference the register loaded in Step 0 and added Step 0 companion-skill confirmation (with load-and-recheck recovery) to the pre-Step-5 check note.

---

## [2026-11-12] - Forge-Neutral Rename, Level 3 Forge Adapters & Gitea (`gt`) Support

### 1. Base State (A)
- Coupled to GitHub under `skills/reviewing-github-prs/` (`version: "1.6"`), hardcoding `gh` CLI queries, `POST repos/{owner}/{repo}/pulls/<pr>/reviews` payloads, and `.github/workflows/`-only CI protections inline inside `SKILL.md`.
- Could not trigger on or execute structured pull request reviews against Gitea repositories using the official `gt` CLI.

### 2. Curated Changes Applied (A -> B)
- **Renamed & Generalized (`1.6` -> `2.0`)**:
  - Moved `skills/reviewing-github-prs/` to `skills/reviewing-prs/`, updated `compatibility` to `Git repositories hosted on GitHub (gh) or Gitea (gt)`, and wrote a Context-Search-Optimized `description` covering both `gh` and `gt` pull request review workflows.
  - Wired shared `[references/forge-cli.md](references/forge-cli.md)` in Prerequisites and Step 1 to enforce the deterministic `Forge Selection Gate` and case-insensitive `Reviewer Identity Gate` across GitHub (`pr.author.login`) and Gitea (flat `author` string).
- **Extracted Level 3 Forge Adapters**:
  - Created `skills/reviewing-prs/references/github-gh.md` encapsulating all GitHub `gh` CLI queries, hunk side rules (`side: "RIGHT" | "LEFT"`, multi-line `start_line`/`start_side`), `commit_id` REST payload drafting, Mode A Pending vs. Mode B Published submission, and HTTP 422 outside-diff recovery.
  - Created `skills/reviewing-prs/references/gitea-gt.md` defining verified non-interactive `gt --no-input` review mechanics: `gt api user --jq .login --no-input`, `gt pr view` flat string schema (`author`, `base`, `head`, and absence of `commits`), `--paginate` on the `pulls/<num>/commits` fallback, `gt pr comment list -L 100`, `gt pr review list -L 100` (including the pre-submission `PENDING` fold hazard check), `gt pr review comments -L 1000` (`resolver == ""` and `old_line`), XOR `new_position` / `old_position` inline comment JSON files, and Mode A (`--pending`) vs. Mode B (`--request-changes|--comment|--approve`) submission with pre-submit `head_sha` verification and `--commit` omitted so `gt` validates diff membership before submitting.
- **Expanded Multi-Forge Security & Governance Gates**:
  - Updated Step 3 **Untrusted PR Checkout Safety** and Step 4 **Strict Approval Gate** condition 2 to inspect and gate on `.gitea/workflows/` alongside `.github/workflows/`.
  - Preserved 100% of existing 4-scale review criteria, rebase-safe `git range-diff` delta review rules, `writing-technical-docs` Plain register discipline, 5-badge inline partitioning, summary non-duplication, and remote AI generation disclosure rules across both forges.

### 3. Resulting State (B)
- A compact (<230 lines), forge-neutral PR review skill supporting both GitHub (`gh`) and Gitea (`gt`) with zero inactive CLI bloat and identical architectural rigor, identity safety, and diff-verified inline review quality.

---

## [2026-11-11] - Plain Prose & De-Slop Register Routing (`writing-technical-docs`)

### 1. Curated Changes Applied
- **`SKILL.md` (`1.5` -> `1.6`)**: Added **Prose & Tone Discipline (`writing-technical-docs`)** under Step 4 (`Partition Findings into Inline Comments & Summary Body`) routing review prose through the conversational Plain register (direct opening sentence, zero em-dashes, zero negative parallelisms, zero sycophantic filler).

---

## [2026-11-11] - Reviewer Identity Gate, Strict Approval Gate, Rebase-Safe Deltas & Distinct Inline Badges

### 1. Base State (A)
- Did not check `gh api user -q .login` against `pr.author.login` prior to staging or publishing GitHub reviews.
- Allowed `APPROVE` without gating on unexecuted manual/browser QA or governance/supply-chain file modifications, and allowed `✅ Positive Highlight` inline diff comments that left open threads on PRs.
- Lacked a rebase-aware delta review recipe (`git range-diff`) to exclude upstream target-branch advances after force-pushes.

### 2. Curated Changes Applied (A -> B)
- **Step 1 (Verify Identity, PR Context, Scope & Linked Issues)**:
  - Added hard-fail **Reviewer Identity Gate** aborting GitHub review submission whenever `gh api user -q .login == pr.author.login`.
  - Added `pulls/<pr>/reviews` fetching and stack-aware anti-repetition guidance.
  - Added **Commit-by-Commit Scope & Stacked-Base Check** classifying out-of-scope edits and flaky-CI workarounds in unrelated modules as `🚨 Blocker (Must-Fix)`.
  - Added **Adversarial PR-Body & Issue Contract Audit** against linked issue deliverables and irreversible data writes.
  - Added **Rebase-Safe Delta Reviews** (`merge-base --is-ancestor`, `git range-diff` across advanced bases, `CHANGELOG.md` migration checks, and manual verification sign-off table checks).
- **Step 3 (Local Checkout & Empirical Verification)**:
  - Added **Conditional Manual & Browser QA Gate** with graceful non-blocking fallback (`COMMENT` + disclosure in `Verification Status` when live QA cannot execute).
- **Step 4, Step 5 & Etiquette**:
  - Defined five distinct inline emoji badges (`🚨`, `⚠️`, `💡`, `❓`, `🧹`), moved `✅ Positive Highlights` exclusively to the summary body, stopped repeating non-blocking inline findings item-by-item in the summary body (reporting key blockers if any plus non-zero category counts), and added the **Strict Approval Gate**.
- Bumped version metadata to `1.5`.

### 3. Resulting State (B)
- Enforces clean account separation, high-signal inline threads, calibrated `COMMENT` vs. `APPROVE` verdicts, and noise-free delta reviews across rebased PR stacks.

---

## [2026-10-24] - Inline Thread Fetching, CI Inspection, Untrusted PR Safety & Deterministic Commit Binding

- **Integrated Sources**:
  - `address-github-comments`
  - `github`
  - `differential-review`
  - `debate-review`
  - `code-review-ai-ai-review`
  - `git-pr-workflows-git-workflow`
  - `audit-skills`

### 1. Base State (A)
- Supported PR metadata viewing, diff analysis, 4-scale review taxonomy, local verification, and `gh api` submission.
- Did not distinguish issue-level comments from inline review threads or document fetching review discussion via API.
- Lacked commands for inspecting CI checks and failure logs directly from the CLI.
- Did not warn about the security risks of checking out and running build/test scripts on untrusted external PRs.
- Did not document deterministic `commit_id` binding or multi-line comment spans in review payloads.

### 2. Curated Changes Applied (A -> B)
- **Step 1 (Inspect PR Context, Scope & Linked Issues)**:
  - Clarified that `gh pr view --comments` only returns issue-level conversation comments, not inline review threads.
  - Added `gh api repos/{owner}/{repo}/pulls/<pr-number>/comments` command to fetch existing inline review comment threads.
  - Added CI check inspection commands (`gh pr checks <pr-number-or-url>` and `gh run view <run-id> --log-failed`).
- **Step 2 (Fetch and Analyze the PR Diff)**:
  - Added requirement to inspect removed/weakened guards (`-` lines) via `git log -S` or `git blame`.
- **Step 3 (Local Checkout & Empirical Verification)**:
  - Added `[!WARNING]` on untrusted PR checkouts: inspect build scripts, `Makefile`, `package.json`, and workflow diffs before executing test suites.
- **Step 5 (Draft and Submit Review via GitHub API)**:
  - Added `commit_id` field to review JSON payload to deterministically bind reviews to `headRefOid`.
  - Documented `start_line` and `start_side` syntax for multi-line comment spans.
- Bumped version metadata to `1.4`.

### 3. Resulting State (B)
- A more resilient and secure PR review workflow with complete comment visibility, CI failure inspection, untrusted code execution guards, and deterministic GitHub API review submission.

---

## [2026-10-19] - Clean Review Bodies: Omit Redundant Summary Headings and Empty Sections

### 1. Motivation
- Eliminate unnecessary visual clutter and placeholder noise in PR reviews submitted to GitHub.
- Avoid rendering empty sections with boilerplate text (such as `### Comments on Lines Outside Diff` with `(none)` or `*(None)*`).
- Streamline GitHub review summaries by starting directly with the summary text, omitting redundant top-level `Summary` or `Executive Summary` headers since the GitHub PR review comment UI already provides clear context.

### 2. Curated Changes Applied
- **Step 4 (Partition Findings into Inline Comments & Summary Body)**:
  - Instructed agents to omit leading `# Summary`, `## Summary`, `### Summary`, or `### Executive Summary` headings when formatting for GitHub review submission and begin directly with the summary text.
  - Mandated that agents completely eliminate empty sections rather than printing placeholders like `(none)`, `*(None)*`, or `N/A`.
  - Clarified that `### Comments on Lines Outside Diff` is conditional and must only appear if there are actual displaced findings on unmodified lines outside the diff hunks.
- **Step 5 (Draft and Submit Review via GitHub API)**:
  - Updated example review JSON payload to omit `### Executive Summary` and eliminate the empty `### Comments on Lines Outside Diff\n*(None)*` block.
  - Updated HTTP 422 remediation instructions to note that `### Comments on Lines Outside Diff` is created dynamically only when comments are displaced.
- **PR Review Etiquette**:
  - Added etiquette rule 6 to omit empty sections and redundant summary headings.
- Bumped version metadata to `1.3`.

### 3. Resulting State
- PR reviews posted to GitHub are concise and clutter-free: reviews jump directly into the summary evaluation and contain only sections with meaningful, actionable content.

---

## [2026-10-18] - Trailing AI Generation Disclosure on GitHub Review Submission

### 1. Motivation
- Provide transparent provenance on pull request reviews submitted to GitHub.
- Clearly disclose to PR authors and maintainers which agent harness and model generated the review feedback.

### 2. Curated Changes Applied
- **Step 4 (Partition Findings into Inline Comments & Summary Body)**:
  - Added requirement for a trailing generation disclosure in italics (`*Generated by <agent harness> using model <model>*`) in the review summary body when submitting reviews to GitHub.
  - Specified that this disclosure should only appear when submitting the review to GitHub (omitted from local review sessions or scratch notes).
- **Step 5 (Draft and Submit Review via GitHub API)**:
  - Updated the JSON review payload example to illustrate the trailing `*Generated by <agent harness> using model <model>*` message in the `body`.
- **PR Review Etiquette**:
  - Added etiquette rule 5 mandating the trailing AI generation disclosure whenever submitting reviews to GitHub via `gh api`.
- Bumped version metadata to `1.2`.

### 3. Resulting State
- Reviews submitted to GitHub cleanly disclose their automated origin and model provenance at the end of the summary body while maintaining all multi-scale review and diff-verification guarantees.

---

## [2026-10-18] - Blast Radius Analysis & Multi-Model Adversarial Review from pstack (v0.15.26)

- **Upstream Repository**: `git@github.com:cursor/plugins.git`
- **Upstream Revision**: `0b8e952052d482ee6de06deebf14d590d77b1b34` (Release: `chore(pstack): bump to 0.15.26`), committed on 2026-10-18
- **Upstream Source Paths**:
  - `sources/cursor-plugins/pstack/skills/blast-radius/`
  - `sources/cursor-plugins/pstack/skills/interrogate/`

### 1. Curated Changes Applied
- **Step 2 (Fetch and Analyze Diff)**:
  - Added Blast Radius analysis check referencing `analyzing-blast-radius` to detect lifecycle issues, serialization shifts, and database column dependencies.
  - Injected Comment Hygiene check under Micro-Craftsmanship.
- **Step 3 (Local Checkout & Verification)**:
  - Injected Multi-Model Adversarial PR Review (`interrogate`) option: dispatching PR diff to 2+ distinct LLM families to discover high-confidence consensus blockers.

---

## [2026-10-14] - Inline Comments via GitHub API & Curation from le-skills

- **Upstream Repository**: `https://github.com/learningequality/le-skills.git`
- **Upstream Revision**: `9dc3e40713b25f74509e01847cf80e6582421d70`, committed on 2026-08-01 (tag: `v26.08.01.1`)
- **Upstream Source Path**: `sources/le-skills/skills/github-pr-review/`

### 1. Base State (A)
- Upstream `github-pr-review` in `le-skills` provided a 5-phase PR review protocol with visual inspection, manual QA, terse writing gates, delta reviews, and submission of reviews with inline comments using `gh api repos/{owner}/{repo}/pulls/{pr_number}/reviews`.
- Handled diff line verification against hunk headers (`[ns, ns+nc-1]` for `RIGHT`, `[os, os+oc-1]` for `LEFT`) and displaced out-of-hunk findings to review body to avoid HTTP 422 errors.
- Handled pending review creation (omitting `event`) vs. autonomous publishing (`REQUEST_CHANGES`, `COMMENT`, `APPROVE`).

### 2. Curated Changes Applied (A -> B)
- **Renamed**: `github-pr-review` → `reviewing-github-prs` to adhere to repository gerund authoring conventions (`reviewing-code`, `executing-plans`, `writing-specs`).
- **Standardized Metadata**:
  - Configured repository-standard YAML frontmatter in `SKILL.md`: `license: MIT`, `user-invocable: true`, `compatibility`, `allowed-tools`, and `metadata`.
- **Integrated Multi-Scale Engineering Taxonomy**:
  - Replaced upstream terse-writing gate and bespoke severity labels with this repository's 4-scale software engineering review philosophy (`engineering-software` and `reviewing-code`) and standard 4-tier finding taxonomy (`🚨 Blocker (Must-Fix)`, `⚠️ Architecture & Design (Should-Fix)`, `💡 Tactical Suggestion (Optional)`, `✅ Positive Highlights`).
- **Inline Comment Drafting & Diff Hunk Verification**:
  - Replaced single-comment `gh pr review --body-file` submission with structured inline comment drafting via `gh api repos/{owner}/{repo}/pulls/<pr-number>/reviews`.
  - Added strict diff hunk verification using `gh pr diff <pr-number> -- <file>` to ensure comment lines fall within hunk bounds (`side: "RIGHT"` / `side: "LEFT"`).
  - Adopted out-of-hunk displacement pattern: automatically shift findings on unmodified lines into a dedicated `### Comments on Lines Outside Diff` section in the review summary body, preventing HTTP 422 API errors.
  - Standardized JSON input drafting via `--input <payload.json>` to eliminate shell escaping issues with complex multi-line Markdown and code diffs.
  - Maintained default pending review workflow (omitting `event` for human inspection via "Finish your review") while documenting autonomous submission (`REQUEST_CHANGES`, `COMMENT`, `APPROVE`).

### 3. Resulting State (B)
- A comprehensive GitHub Pull Request review skill combining multi-scale architectural analysis with battle-tested GitHub API inline diff comment submission, hunk verification, pending review staging, and HTTP 422 resilience.

### 4. Re-sync / Update Recipe
When upstream `sources/le-skills` is updated:
1. Fetch latest changes in upstream:
   ```bash
   git -C sources/le-skills pull
   ```
2. Diff upstream `skills/github-pr-review/` against base commit `9dc3e40713b25f74509e01847cf80e6582421d70`:
   ```bash
   git -C sources/le-skills diff 9dc3e40713b25f74509e01847cf80e6582421d70..HEAD -- skills/github-pr-review/
   ```
3. Evaluate updates to GitHub API review payloads, delta review logic, or diff handling.
4. Port improvements into `skills/reviewing-prs/` (and `skills/reviewing-prs/references/github-gh.md` for GitHub-specific mechanics) while preserving:
   - The skill name `reviewing-prs` and repository frontmatter.
   - Dual-forge `Forge Selection Gate` and `Reviewer Identity Gate` wiring (`references/forge-cli.md` and `references/gitea-gt.md`).
   - The 4-scale software engineering review integration and 5-badge inline finding taxonomy.
   - Cross-skill wiring with `reviewing-code`, `engineering-software`, and `learning-equality`.
   - The trailing AI generation disclosure requirement on remote review submission.
5. Run `make build` and `make validate` to verify output packaging.
6. Record the new upstream commit hash, date, and changes in this changelog.
