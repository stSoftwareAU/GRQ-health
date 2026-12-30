## Summary

Documented the protected-branch preflight and the remaining live verification
for the Quality merge gate. Revalidated the existing delivery without changing
the workflow, Chromium installation or regression tests. The retry records
independent Spec and Standards reviews; all three criteria remain partial
because required-check configuration and live merge enforcement are unfinished.

Part of #232

## Spec

### Intent and Rationale

- The pull-request workflow is delivered, but both active rulesets still omit
  `Quality`. This update distinguishes a passing CI job from merge enforcement.
- The README now requires inspection of each milestone target before configuring
  its ruleset and records the failed, missing and skipped-run verification steps.

### Essential Design Decisions

- Require case-sensitive `Quality` from GitHub Actions app `15368` in rulesets
  `16791731` and `21913292`, preserving existing checks, bypass actors, branch
  conditions and other settings. The README command refuses a hidden bypass list.
- The milestone preflight is a separate read-only step; the existing update
  command checks `Develop` for `required-quality`. Promote the delivered gate
  through the normal milestone review and merge path before requiring it there.
- Existing workflow tests cover the requested result handling. No concrete
  coverage gap required new tests or changes to production behaviour.

### Undiscoverable Facts

- Intent revalidation: review — reviewed Develop@8f5c55cb730d, milestone/229-serve-the-dashboard-and-run-its-script-checks@0d0165278166 — since 2026-12-29T21:33:49Z (issue opened) — 2 overlapping, 0 cited by an owner, 0 delivered by this issue. Classification: **partially superseded**. Read commit `e2563d2d65da` and merged PRs #230, #240 (`aceaeb6332d8`) and #241 (`f966ecf84057`). They deliver Chromium-based checks, the dependent Quality gate and the administrator command. No `INTENT.md` exists at the inspected checkout.
- Rechecked on 2026-12-30: `Develop@a391789b164b` runs the suite but lacks
  `required-quality`. The single listed milestone target,
  `milestone/229-serve-the-dashboard-and-run-its-script-checks@222760f50dd4`,
  contains that job. The comparison against that base changes only README.md
  and this summary; the workflow and its tests are already in the base.
- The CLI reports `admin: false`, `maintain: false`, `push: true`. Both active
  rulesets hide `bypass_actors` and require only `gitleaks`, `markdownlint`,
  `dependency-review`, `semgrep` and `shellcheck`. No configuration write was
  attempted. The connected GitHub app reports `admin: true`, but exposes no
  ruleset-update tool; its permissions do not grant administration to the CLI.
- Verification PR #239 is open, draft and `BEHIND`, at `0aff1185d97c`.
  Its latest `quality` and `Quality` jobs succeeded, but `gh pr checks --required`
  lists only the five checks above. This is not merge-enforcement evidence.

## Evidence

Documentation-only change; no visual surface changed. The workflow described
here is the existing `.github/workflows/quality.yml`, not a new implementation.

The remaining configuration and verification sequence is:

```mermaid
flowchart LR
    P[Inspect protected targets] --> G[Confirm Quality job is present]
    G --> A[Administrator updates rulesets]
    A --> V[Verify failing, missing and skipped runs]
    V --> R[Restore verification branch without merging]
```

- #232: No pull-request workflow runs quality.sh, so the test suite never gates a merge.
- Read both rulesets and the workflows on `Develop` and the milestone target
  through `gh api`; the README preflight commands successfully read those files.
- Executed the README administrator command with real reads and a wrapper
  refusing PUT requests. It stopped before a write with exit 5 and
  `bypass_actors is hidden: use a repository administrator login`.
- Re-read job metadata for [failure run 52772304365](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52772304365)
  and [recovery run 52773225830](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52773225830):
  both `quality` and `Quality` failed in the former and succeeded in the latter.
  Downloading the older failure logs returned `Forbidden`; this run verified
  job/step conclusions, not the detailed failure log.
- The retry executor inspected the workflow and behavioral tests and found no
  code gap to fix. Fresh ruleset reads still omit `Quality`; PR #239 remains
  draft and `BEHIND`, and its required-check list contains only the other five
  checks. These observations cannot prove merge enforcement.

## Acceptance Criteria

<!-- vibe-spec-review inputs="diff+issue-body" -->

- **partial** — On every pull request, a required Quality CI check must run `./quality.sh`. — evidence: `.github/workflows/quality.yml`, `tests/test-quality-workflow.sh`, live rulesets `16791731` and `21913292` — reviewer: partial — reason: the existing unfiltered PR workflow executes the suite, but both active rulesets omit required `Quality`.
- **partial** — A failing test must make that check fail and block merging; a missing or skipped quality run must not satisfy the merge gate. — evidence: `tests/test-quality-workflow.sh`, failure run `52772304365`, live required-check lists — reviewer: partial — reason: the dependent check rejects failed, absent, skipped and cancelled outcomes, but `Quality` is not required and live merge blocking remains unproved.
- **partial** — Verify this with a pull request containing a deliberately failing test. — evidence: PR #239, failure run `52772304365`, recovery run `52773225830` — reviewer: partial — reason: the deliberate failure failed both jobs and recovery passed both; PR #239 remains draft and behind its base, without required `Quality`, so it does not establish merge enforcement.

The Spec reviewer inspected the issue body and branch diff and independently
confirmed these verdicts. No criterion is marked met. Required item 1 remains
unresolved: recording partial delivery does not close the missing enforcement
or verification findings.

## Standards Review

<!-- vibe-standards-review inputs="diff+CODING-STANDARDS.md" -->

No `CODING-STANDARDS.md` exists in this repository. The Standards reviewer
checked the actual README and summary diff against README conventions and
`SECURITY.md`; no changed code, tests, action pins or security rules introduce
a standards breach.

- **clean** — README documentation and behavior-test conventions; SECURITY.md change-disclosure requirements; protected-target preflight and explicit limits of merge-enforcement evidence.

## Test Plan

- No tests added, removed or modified; the existing suites remain intact.
- `timeout 60 bash tests/test-quality-workflow.sh < /dev/null`: passed all
  50 assertions, including successful execution, failing tests, installer
  failure, missing execution/output, cancelled/skipped jobs and test steps,
  and unsafe dependent-gate settings. These tests execute the workflow's shell
  with controlled outcomes; they do not exercise GitHub's merge enforcement.
- `timeout 60 bash tests/test-pr-workflow-branch-filters.sh < /dev/null`:
  passed 18 cases across six pull-request workflows.
- `timeout 600 ./quality.sh < /dev/null`: passed 90 checks, zero failures.
- `timeout 30 markdownlint-cli2 README.md < /dev/null`: passed with zero issues.
- `git diff --check`: passed. Named test paths are tracked at the head.

## Merge verification

- [x] Revalidate previous delivery and protected-target workflows.
- [x] Run targeted workflow tests and the full local quality gate.
- [x] Record the protected-target preflight and external configuration steps.
- [ ] External: configure both rulesets with an authorised administration credential.
- [ ] External: prove failing, absent and skipped execution cannot satisfy the required check; restore the verification test without merging the PR.

Skipped/remaining: ruleset writes and new live enforcement experiments were not
performed. No verification branch was changed, and no PR was merged or marked
ready. Delivery CI remains pending. Quality currently runs but does not enforce
the merge gate. Push and PR creation are left to the worker; this executor pass
commits the repository changes only.
