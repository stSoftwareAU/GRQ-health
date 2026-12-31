## Summary

Refreshed the Quality enforcement record and README verification procedure.
Added failing, absent, skipped and restored-run scenarios, revision comparison
commands and the observed bypass caveat. The delivered workflow and tests are
unchanged; required-check configuration and live enforcement remain external.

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

- Intent revalidation: review — reviewed Develop@e6f11d4002a6, milestone/229-serve-the-dashboard-and-run-its-script-checks@b884b97dddc8 — since 2026-12-29T21:33:49Z (issue opened) — 2 overlapping, 0 cited by an owner, 0 delivered by this issue. Classification: **partially superseded**. Read commit `e2563d2d65da` and PR #230, plus merged PRs #240–#242 and their commits. No `INTENT.md` is tracked at this head; the Develop contents API also returned HTTP 404.
- Inspected on 2026-12-31: the sole protected milestone target at
  `44f3d4c02ceb8` contains the dependent gate; Develop at `e6f11d4002a6` lacks
  it. This checkout matched the fetched milestone tip before the documentation
  edits. Both rulesets still require only gitleaks, markdownlint,
  dependency-review, semgrep and shellcheck.
- The CLI reports WRITE, with `admin: false` and `maintain: false`. Both ruleset
  responses omit `bypass_actors` and report `current_user_can_bypass: always`.
  No ruleset writes were attempted.
- PR #239 at `45cf1fe4a502` is draft and `BEHIND`; comparison against the
  inspected milestone tip reports `behind_by: 22`. Its Quality check succeeds
  and comes from app `15368`, but is absent from `gh pr checks --required`.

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
- Fresh metadata reads confirm both jobs failed in
  [run 52772304365](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52772304365)
  and succeeded in
  [run 52773225830](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52773225830).
  The failure run's Chromium installer succeeded and its `Run quality.sh` step
  failed. These are historical job/step conclusions, not a fresh deliberate
  failure or merge-enforcement experiment.
- Both jobs also succeed in PR #239's
  [run 52870744333](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52870744333).
  Its five required checks pass. Its draft and stale state, and the missing
  Quality requirement, prevent treating that result as merge-enforcement proof.

## Acceptance Criteria

- **missing** — On every pull request, a required Quality CI check must run `./quality.sh`. — reason: external: the authorised milestone merge workflow must promote the existing dependent gate to Develop; a repository administrator must configure rulesets `21913292` and `16791731` using the README procedure with a visible bypass list. Both currently omit Quality.
- **missing** — A failing test must make that check fail and block merging; a missing or skipped quality run must not satisfy the merge gate. — reason: external: after ruleset configuration, live failing, absent and skipped-run experiments must establish BLOCKED on a current non-draft PR for an actor subject to enforcement. Local gate tests pass but cannot prove GitHub merge enforcement.
- **missing** — Verify this with a pull request containing a deliberately failing test. — reason: external: the authorised verification workflow must use a current non-draft PR after enforcement is configured, record the README matrix and restore verification changes without merging. Existing PR #239 remains draft and behind.

## Test Plan

- No tests added, removed or modified. No demonstrated implementation or coverage
  gap was found. The existing suites are expected green on the milestone base.
- `timeout 60 bash tests/test-quality-workflow.sh < /dev/null`: passed 50
  assertions, including successful execution, failing tests, installer failure,
  missing execution/output, skipped/cancelled job and step results, and unsafe
  gate settings. These execute workflow shell with controlled outcomes.
- `timeout 60 bash tests/test-pr-workflow-branch-filters.sh < /dev/null`:
  passed 18 cases across six PR workflows.
- `timeout 600 ./quality.sh < /dev/null`: passed 90 checks, zero failures.
  The bounded foreground run included the verification matrix. The current-base
  lookup and summary were documented afterwards; no executable files changed.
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
