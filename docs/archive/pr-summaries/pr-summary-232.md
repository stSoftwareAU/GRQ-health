## Summary

Refreshed the Quality enforcement record and README verification procedure.
Added failing, absent, skipped and restored-run scenarios, revision comparison
commands and the observed bypass caveat. The delivered workflow and tests are
unchanged; required-check configuration and live enforcement remain external.
This retry refreshes the protected-target observations, verifies the historical
failure and restoration patches, and records independent reviewer verdicts.

Part of #232

## Spec

### Intent and Rationale

- The milestone already executes `quality.sh` and publishes a dependent Quality
  gate. Repeating that implementation would not fix the missing ruleset settings.
- Distinguish local result-handling tests, observed CI results and demonstrated
  merge enforcement. The README matrix records what each live case needs.

### Essential Design Decisions

- Require case-sensitive `Quality` from GitHub Actions app `15368` in rulesets
  `21913292` and `16791731`, preserving existing checks, conditions and bypass
  settings. Do not PUT a ruleset response whose bypass list is hidden.
- Promote the existing gate to Develop through the normal reviewed milestone
  merge before requiring its context there. No merge or PR lifecycle action is
  performed by this executor.
- Verification needs a current, non-draft PR and a merge actor subject to the
  ruleset. Restore deliberate failures and workflow changes without merging the
  verification PR. The README contains configuration and evidence commands.

### Undiscoverable Facts

- Prior intent revalidation: review — reviewed Develop@e6f11d4002a6, milestone/229-serve-the-dashboard-and-run-its-script-checks@b884b97dddc8 — since 2026-12-29T21:33:49Z (issue opened) — 2 overlapping, 0 cited by an owner, 0 delivered by this issue. Classification: **partially superseded**. That review covered commit `e2563d2d65da` and PR #230, plus merged PRs #240–#242 and their commits. No `INTENT.md` is tracked at this head.
- Inspected on 2026-12-31: the sole protected milestone target at
  `63a6aeac5384` contains the dependent gate; Develop at `11103a824cef` lacks
  it. The branch diff against the milestone changes only README.md and this
  summary. Both rulesets still require only gitleaks, markdownlint,
  dependency-review, semgrep and shellcheck.
- The CLI reports WRITE, with `admin: false` and `maintain: false`. Both ruleset
  responses omit `bypass_actors` and report `current_user_can_bypass: always`.
  No ruleset writes were attempted.
- PR #239 at `45cf1fe4a502` is draft and `BEHIND`; comparison against the
  inspected milestone tip reports `behind_by: 28`. Its Quality check succeeds
  but is absent from `gh pr checks --required`.
- The connected GitHub tools have no ruleset-update operation. The CLI lacks
  administration access, and the user reserves pushes and PR creation for the
  worker. No available authorised action completes the external configuration
  or a new live verification experiment in this pass.

## Evidence

Documentation-only increment; no visual surface, workflow or tests changed.
The implementation below is existing evidence, not code added by this PR.

```mermaid
flowchart LR
    M[Existing milestone Quality gate] --> D[Reviewed promotion to Develop]
    M --> A[Administrator configures milestone ruleset]
    D --> B[Administrator configures Develop ruleset]
    A --> V[Current non-draft enforcement experiments]
    B --> V
    V --> R[Restore verification branch without merging]
```

- #232: No pull-request workflow runs quality.sh, so the test suite never gates a merge.
- PR #240 (`aceaeb6332d8`) adds the dependent gate in
  `.github/workflows/quality.yml`; PR #241 (`f966ecf84057`) documents the
  administrator update; PR #242 (`b884b97dddc8`) adds protected-target preflight.
- Fresh commit and metadata reads confirm PR #239's deliberate fixture commit
  `234947d46126` replaced the expected ampersand escape in
  `tests/test-escape-html.sh` with `Deliberate Issue #232 failure`.
  Both jobs failed at head `f9a267c29df6` in
  [run 52772304365](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52772304365)
  and succeeded after restoration commit `2f2ec283aec1` in
  [run 52773225830](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52773225830).
  The failure run's Chromium installer succeeded and its `Run quality.sh` step
  failed. The restoration patch reverses the deliberate assertion change.
  This historical CI experiment demonstrates failure propagation and recovery;
  it does not establish required-check configuration or merge blocking.
- Both jobs also succeed in PR #239's
  [run 52870744333](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52870744333).
  Its five required checks pass. Its draft and stale state, and the missing
  Quality requirement, prevent treating that result as merge-enforcement proof.

## Acceptance Criteria

<!-- vibe-spec-review inputs="diff+issue-body" -->

- **partial** — On every pull request, a required Quality CI check must run `./quality.sh`. — evidence: `.github/workflows/quality.yml`, `tests/test-quality-workflow.sh`, live rulesets `21913292` and `16791731` — reviewer: partial — reason: the existing unfiltered PR workflow runs the suite, but both rulesets omit required Quality and Develop lacks the dependent gate; reviewed promotion and administrator configuration remain outstanding.
- **partial** — A failing test must make that check fail and block merging; a missing or skipped quality run must not satisfy the merge gate. — evidence: `tests/test-quality-workflow.sh`, failure run `52772304365`, live required-check lists — reviewer: partial — reason: workflow tests reject failed, missing, skipped and cancelled outcomes, but Quality is not required and failing, absent and skipped-run merge-blocking experiments remain unperformed.
- **partial** — Verify this with a pull request containing a deliberately failing test. — evidence: PR #239, fixture commit `234947d46126`, restoration commit `2f2ec283aec1`, runs `52772304365` and `52773225830` — reviewer: partial — reason: the historical deliberate failure and recovery prove CI propagation, but PR #239 remains draft and behind without required Quality, so required merge enforcement is unproved.

The Spec reviewer independently inspected the issue, branch diff, workflow
tests, live rulesets and historical experiment, then approved the updated diff
as an accurate partial-delivery record on re-review. No criterion is met. Required
item 1 and unmet criteria 1–3 remain unresolved; recording partial delivery does
not complete their requested enforcement or verification work.

## Standards Review

<!-- vibe-standards-review inputs="diff+CODING-STANDARDS.md" -->

No `CODING-STANDARDS.md` exists in this repository. The independent Standards
reviewer checked the README and summary diff against README conventions,
`.markdownlint-cli2.jsonc` and `SECURITY.md`, then confirmed the updated diff is
clean on re-review.

- **clean** — README verification procedure, preservation of existing ruleset settings, security disclosure conventions and documentation scope; workflow permissions, action pins and tests remain unchanged.

## Test Plan

- No tests added, removed or modified. No demonstrated implementation or coverage
  gap was found. All commands below were rerun in this retry with stdin from
  `/dev/null`.
- `timeout 60 bash tests/test-quality-workflow.sh < /dev/null`: passed 50
  assertions, including successful execution, failing tests, installer failure,
  missing execution/output, skipped/cancelled job and step results, and unsafe
  gate settings. These execute workflow shell with controlled outcomes.
- `timeout 60 bash tests/test-pr-workflow-branch-filters.sh < /dev/null`:
  passed 18 cases across six PR workflows.
- `timeout 600 ./quality.sh < /dev/null`: passed 90 checks, zero failures.
  The run covered the documentation updates; no executable files changed.
  Named test paths are tracked.
- `timeout 30 markdownlint-cli2 --no-globs README.md docs/archive/pr-summaries/pr-summary-232.md < /dev/null`:
  passed. `git diff --check` passed.

## Merge verification

- [x] Reconcile previous delivery and inspect each current protected target.
- [x] Confirm workflow coverage and pass the full local quality gate.
- [x] Record current rulesets, access limits and verification PR state.
- [ ] External: reviewed milestone promotion to Develop.
- [ ] External: administrator configures both required Quality contexts.
- [ ] External: complete live failing, absent and skipped-run enforcement checks,
  then restore verification changes without merging the PR.

Skipped/remaining: ruleset writes, milestone promotion and new live enforcement
experiments were not performed. No PR was merged or marked ready, and no
verification branch was changed. Delivery CI remains unverified. Push and PR
creation remain with the worker. Quality runs but is not yet a required merge
gate in either ruleset.
