## Summary

Resolved the archive conflict for verification PR #239 by preserving its
PR delivery history, the earlier milestone preflight and review record, and the
base's later ruleset-mirroring documentation record. Relative to the milestone
base, this PR changes only this archive; the workflow, tests, README procedure
and Gitleaks exemption are already delivered on that base.

Part of #232

The three records below describe earlier revisions and runs. Their statements
about branch freshness, credentials, rulesets, test results and pending steps
are historical observations, not fresh verification during this merge. Each
record retains its own headings and evidence; none supersedes another as a
historical record. The earlier ruleset payload is historical evidence only.
Use the maintained README administrator procedure, including its warning that
setup drops milestone-only `Quality` requirements until `Develop` requires it.

## PR history — Summary

Historical delivery: added a stable `Quality` check that rejects unsuccessful or
missing quality-job and test-step outcomes. Extended the existing workflow tests and documented the
required repository settings. The workflow tests also reject writable job-level
permission overrides as well as writable workflow permissions. Ruleset
enforcement remains unconfigured: the shell credential cannot update either
ruleset, and the GitHub connector has no ruleset-editing tool.

The milestone base also carries the README administrator command to require
that check without dropping existing ruleset settings.

Both live rulesets still omit `Quality`, so this delivery does not yet make
the suite block merging. The shell login cannot administer the repository;
the connected GitHub app reports administrator permissions but exposes no
ruleset-update tool. The required setting and blocked-merge verification
remain outstanding.

The milestone base also carries a narrowly scoped Gitleaks exemption for scorer
cache stamps, loads it in the Gitleaks workflow and tests it with real scans. CI's Gitleaks
8.27.2 silently dropped the first form of the exemption, so the stamp was
still reported there; the exemption now hangs off the rule it narrows.

Part of #232

Merge refresh for verification PR #239: the milestone base already contains the
workflow, gate, documentation, permission regression tests and Gitleaks changes
described below.
The merged diff against that base only refreshes this archive; those behaviours
are preserved, not newly delivered by this PR. Evidence and review verdicts below
record earlier runs, not checks performed during this conflict resolution.

## PR history — Spec

### PR history — Intent and Rationale

- The remaining enforcement work is a repository setting and live merge-block
  verification. Requiring `Quality` before the base carries its job can leave
  existing pull requests waiting for a context they cannot publish.
- The command now lives in the README, because this file is replaced by each pull request for the issue.

### PR history — Essential Design Decisions

- The command updates the milestone ruleset first and stops before the `Develop` ruleset until `Develop` carries the `required-quality` job. Running it again is safe.
- It refuses to write when GitHub hides `bypass_actors`, which it does for a login without administrator access, so a payload that leaves the bypass list out is never sent.
- The Gitleaks workflow must explicitly load `.github/gitleaks.toml`; that
  location is not automatically discovered. The configuration extends all
  default rules and exempts only `generic-api-key` findings whose path is
  `docs/<HOST>/node-scorer.log` and whose matched text is exactly
  `key inputs: stamp=<12 lowercase hex>`. The stamp identifies cached scoring
  inputs; it is a content hash rather than an authentication credential.
  Another credential in the log, including on the same line, remains a finding.
- The allowlist is attached to the `generic-api-key` rule, not listed at the
  top level with `targetRules`. In Gitleaks 8.27.2, `extendDefault` increments
  a global depth counter that the root config then tests for zero before
  attaching targeted allowlists, so with `useDefault` they are dropped without
  an error. Version 8.30.1 attaches them, which is why local runs passed.

### PR history — Undiscoverable Facts (historical observations)

- Intent revalidation: review — reviewed Develop@7a0f92261a11, milestone/229-serve-the-dashboard-and-run-its-script-checks@227773c878c7 — since 2026-12-29T21:33:49Z (issue opened) — 2 overlapping, 0 cited by an owner, 0 delivered by this issue. Classification: **partially superseded**. Read commit `e2563d2d65da` / PR #230 and PR #233's merge `974aaa558379`: they supply Chromium-based checks and the PR workflow. No `INTENT.md` exists at the inspected head.
- Initial and retried ruleset PUTs (retry on 2026-12-30) returned `gh: Not Found (HTTP 404)`. The shell credential reports `admin: false`, `maintain: false`, `push: true`. The GitHub connector reports admin access but exposes no ruleset-editing tool. Read-back confirmed both rulesets unchanged, with only their five existing required checks and no `Quality` context.
- The deliberately failing revision of verification PR #239 reported `Quality` as `FAILURE` and `isRequired: false`, while the five existing required checks were successful and required. Its draft `BLOCKED` state does not prove merge enforcement.
- Intent revalidation: review — reviewed Develop@da2d258906cf, milestone/229-serve-the-dashboard-and-run-its-script-checks@1eb1aad1bba5 — since 2026-12-29T21:33:49Z (issue opened) — 2 overlapping, 0 cited by an owner, 0 delivered by this issue. Classification: **partially superseded**. PR #230 (`e2563d2d65da`) made the suite run without Deno, PR #233 (`974aaa558379`) added the pull-request workflow and PR #240 (`aceaeb6332d8`) added the fail-closed `Quality` check. No `INTENT.md` exists.
- Rechecked on 2026-12-30: the shell login reports `admin: false` and
  `maintain: false`. Rulesets `16791731` (Develop) and `21913292` (milestone
  branches) are active and require only `gitleaks`, `markdownlint`,
  `dependency-review`, `semgrep` and `shellcheck`. Both hide `bypass_actors`.
  No ruleset write was attempted in this retry.
- The connected GitHub app reports `admin: true`, but its available tools
  cannot update rulesets. Its permissions do not make the shell login an
  administrator.
- The inspected base, `origin/Develop@a8d94a9b2013`, runs the suite but lacks
  `required-quality`. PR #239 is still draft and behind its base; its latest
  required-check list excludes `Quality`.

## PR history — Evidence

The historical workflow, test, documentation and secret-scan changes below are
already on the milestone base; this merge changes only this archive. No visual
surface changed.

```mermaid
flowchart LR
    PR[Pull request] --> Q[Deno refusal, Chromium, quality.sh]
    Q --> G[Quality runs with always]
    G --> R{Job and test step succeeded?}
    R -- yes --> P[Pass]
    R -- no or missing --> F[Fail]
    P --> S[Rulesets must require Quality]
    F --> S
```

- Original #232 report: no pull-request workflow ran quality.sh, so the test suite never gated a merge. The workflow and gate are now present; required-check enforcement remains outstanding.
- [Verification PR #239](https://github.com/stSoftwareAU/GRQ-health/pull/239) remains open and draft. [Failure run 52772304365](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52772304365) exercised a deliberately incorrect expectation in `tests/test-escape-html.sh`: `FAIL: ampersand — expected Deliberate Issue #232 failure, got Tom &amp; Jerry`. The suite reported 89/90 passing; both `quality` and `Quality` failed. The gate logged `Quality did not succeed: job=failure, tests=failure`.
- The original escaping expectation was restored in verification commit `2f2ec283ae`; its focused test passed 8/8. In [recovery run 52773225830](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52773225830), all 90 checks passed, both `quality` and `Quality` succeeded, and the other five required checks passed. The workflow and original gate tests match the delivery; the subsequent permission regression cases are also retained in this merge.
- Resolved `actions/checkout` tag `v7.0.1` through GitHub's commits API to the retained SHA `3d3c42e5aac5ba805825da76410c181273ba90b1`. Workflow and job tokens are read-only; checkout retains no credential, and gate results enter the shell through quoted environment variables.
- The README command was extracted from the file and run with a `gh` wrapper that made real reads, supplied a sample `bypass_actors` list where stated, and captured writes instead of sending them:
  - `bypass_actors` hidden, as it is for this login: stopped with `bypass_actors is hidden: use a repository administrator login`, exit 5, nothing written.
  - Sample list supplied, real `Develop` workflow: wrote the milestone payload only, then `Develop does not publish Quality yet: its ruleset was left unchanged`, exit 1.
  - Sample list supplied, `Develop` workflow replaced by this branch's: wrote both payloads, exit 0. Each differed from the live ruleset only by the added `Quality` context from app `15368`; the bypass list was carried through.
- Earlier CI evidence, from draft verification PR #239: with a deliberately failing test, both `quality` and `Quality` failed in [run 52772304365](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52772304365); with the test restored, both passed in [run 52773225830](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52773225830).
- The latest checks on PR #239 report `Quality` as not required.
- The original workflow scan was reproduced on a fixture commit: a scorer
  stamp alone failed with `generic-api-key` because the configuration was
  ignored. The scan now explicitly loads the exemption.
- The `gitleaks` check then failed in CI (8.27.2) on the fixture case
  `stamp passes`. Replacing the configuration with the defaults alone, under
  8.30.1, prints the same failure line.
- With the exemption matching the whole line, a second credential on a stamp
  line produced no finding. The new fixture case failed before the exemption
  was narrowed to the matched text and passes after.

## PR history — Acceptance Criteria (historical reviews)

<!-- vibe-spec-review inputs="diff+issue-body" -->

- **partial** — On every pull request, a required Quality CI check must run `./quality.sh`. — evidence: `.github/workflows/quality.yml`, `tests/test-quality-workflow.sh`, `tests/test-pr-workflow-branch-filters.sh` — reviewer: partial — reason: the Spec reviewer independently confirmed both rulesets still omit `Quality`; both configuration writes were refused, so the check runs but is not required. Repository rules write access is still needed to add `Quality` from app `15368` to both rulesets.
- **partial** — A failing test must make that check fail and block merging; a missing or skipped quality run must not satisfy the merge gate. — evidence: `tests/test-quality-workflow.sh::failing tests fail Quality`, missing/skipped-outcome cases, failure run `52772304365`, recovery run `52773225830` — reviewer: partial — reason: failure and missing/skipped-outcome refusal are verified; merge blocking remains unenforced and unproved until both rulesets require `Quality`. Failed and absent check merge enforcement still need verification after configuration.
- **partial** — On every pull request, a required Quality CI check must run `./quality.sh`. — evidence: `.github/workflows/quality.yml`, `tests/test-quality-workflow.sh` and live ruleset reads — reviewer: partial — reason: the unfiltered pull-request workflow runs the suite, but neither ruleset requires `Quality`.
- **partial** — A failing test must make that check fail and block merging; a missing or skipped quality run must not satisfy the merge gate. — evidence: `tests/test-quality-workflow.sh` and PR #239 run `52772304365` — reviewer: partial — reason: failing, missing, skipped and cancelled results fail the gate, but the repository does not enforce it for merging.
- **partial** — Verify this with a pull request containing a deliberately failing test. — evidence: PR #239, failed run `52772304365` and restored passing run `52773225830` — reviewer: partial — reason: both checks failed on the deliberate failure, but a non-draft, up-to-date pull request blocked by required `Quality` has not been observed.
- **unrequested** — Gitleaks cache-stamp exemption and its regression test. — reviewer: unrequested — reason: the false positive was encountered during this issue; the pre-PR verifier requires the exemption to be loaded, tested and disclosed.

## PR history — Standards Review (historical reviews)

<!-- vibe-standards-review inputs="diff+CODING-STANDARDS.md" -->

No `CODING-STANDARDS.md` exists in this repository; the Standards reviewer
checked the README conventions and `SECURITY.md`, then re-reviewed the final
code and updated disclosure.

- **violation** — SECURITY.md requires a false-positive rule exemption to be explained in the PR. — evidence: `docs/archive/pr-summaries/pr-summary-232.md` — reason: fixed in the base delivery and retained here
- **clean** — README behaviour-test and action-pinning conventions; bounded read-only Gitleaks job and scoped default-preserving exemption.

## PR history — Test Plan (historical runs)

- `tests/test-quality-workflow.sh`: passed. New gate cases failed against the unchanged base workflow before implementation; the original 12 workflow/control cases stayed green. Existing Deno, installer, action-pin, permission, credential, shell and runner assertions remain; none were removed. Added success, failing tests, install failure, missing execution/output, failed/cancelled/skipped job or step, and unsafe-gate cases. Negative YAML fixtures assert the specific refusal alongside an executable block-scalar control.
- Permission regression red/green: an isolated fixture with only `jobs.quality.permissions.contents` changed to `write` passed all 45 original assertions, reproducing required item 1. Added inherited/explicit read-only controls and rejection cases for `contents: write`, `write-all`, and another writable scope while workflow permissions remain read-only. All three writable cases failed before the fix. After validating effective job permissions, `bash tests/test-quality-workflow.sh < /dev/null` passed all 50 assertions. The Spec and Standards reviewers independently confirmed the fix.
- YAML corpus: the validator polices `.github/workflows/quality.yml` only. Base rejected for the missing gate; head and the wrapped/comment-block control accepted. Commented, quoted and disabled commands rejected. Zero false positives or false negatives in these cases; Markdown archives are outside this validator's input.
- `bash tests/test-pr-workflow-branch-filters.sh < /dev/null`: passed, 18 cases across six PR workflows.
- `shellcheck --severity=warning tests/test-quality-workflow.sh < /dev/null` and `actionlint .github/workflows/quality.yml < /dev/null`: passed.
- `timeout 600 ./quality.sh < /dev/null`: passed on implementation head `7e75f27986`, 90 checks, 0 failures; the base summary also records a subsequent retry passing 90 checks with 0 failures.
- Workflow result semantics follow [GitHub's contexts reference](https://docs.github.com/en/actions/reference/workflows-and-actions/contexts#needs-context); required-check handling follows [GitHub's protected-branch documentation](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches#require-status-checks-before-merging).

- `tests/gitleaks-config.sh < /dev/null`: passed seven actual-scan fixture
  cases. The workflow runs this helper after installing Gitleaks; it is
  separate from `quality.sh` so the suite does not acquire a local Gitleaks
  requirement. Stamp-only commits pass; another credential in the same log or
  on the same line, nonmatching paths and another rule still fail.
- The workflow's range scan with this configuration: no leaks found.
- Local Gitleaks execution used version **8.30.1**. CI remains pinned to
  **8.27.2** and runs the same regression helper. Downloading 8.27.2 returned
  HTTP 403, so that version was not executed here; its rule-allowlist merge
  and matching were checked against the `v8.27.2` source.
- `./quality.sh < /dev/null`: passed, **90 of 90** checks, in a clean worktree
  of the fix commit.
- Not done: ruleset updates and a non-draft, up-to-date failing pull request
  blocked by required `Quality`.

## PR history — Merge verification

- Verification CI passed as recorded above. The delivery PR must pass its own required checks before merging; routine code review remains pending.
- Live blocked-merge and absent-required-check proof remain external; no merge was attempted.

## PR history — Remaining repository configuration

The payload below records the earlier dry-tested proposal. It is retained as
historical evidence, not the current administrator procedure: it can omit hidden
`bypass_actors` and does not check whether Develop publishes `Quality`. Use the
README command instead; it refuses hidden bypass settings and updates the
milestone ruleset before checking Develop. The target rulesets remain Develop
`16791731` and milestone `21913292`.

```bash
set -euo pipefail
for ruleset_id in 16791731 21913292; do
    payload="$(mktemp)"
    gh api "repos/stSoftwareAU/GRQ-health/rulesets/$ruleset_id" |
        jq '({name, target, enforcement, conditions, rules} +
            (if has("bypass_actors") then {bypass_actors} else {} end)) |
            (.rules[] | select(.type == "required_status_checks") |
             .parameters.required_status_checks) |=
            (map(select(.context != "Quality")) +
             [{context: "Quality", integration_id: 15368}])' > "$payload"
    gh api --method PUT "repos/stSoftwareAU/GRQ-health/rulesets/$ruleset_id" --input "$payload"
    rm "$payload"
done
```

Then read both rulesets back, verify the previous checks and settings remain,
and repeat failed, missing-workflow and skipped-upstream verification on a PR.
Check `Quality`'s `isRequired(pullRequestNumber: ...)` and check conclusions;
a draft PR's `BLOCKED` state alone is insufficient. Keep verification PR #239
open; its deliberate failure has been removed.

Skipped/remaining: ruleset writes were refused; blocked-merge verification is
unperformed. Until configured, `Quality` does not enforce merging. No PR was
merged or closed.

Merge-resolution checks: conflict markers and staged diff inspected; no test or
quality suite rerun in this pass. The worker runs the required checks after staging.

## Milestone history — Summary

Documented the protected-branch preflight and the remaining live verification
for the Quality merge gate. Revalidated the existing delivery without changing
the workflow, Chromium installation or regression tests. The retry records
independent Spec and Standards reviews; all three criteria remain partial
because required-check configuration and live merge enforcement are unfinished.

Part of #232

## Milestone history — Spec

### Milestone history — Intent and Rationale

- The pull-request workflow is delivered, but both active rulesets still omit
  `Quality`. This update distinguishes a passing CI job from merge enforcement.
- The README now requires inspection of each milestone target before configuring
  its ruleset and records the failed, missing and skipped-run verification steps.

### Milestone history — Essential Design Decisions

- Require case-sensitive `Quality` from GitHub Actions app `15368` in rulesets
  `16791731` and `21913292`, preserving existing checks, bypass actors, branch
  conditions and other settings. The README command refuses a hidden bypass list.
- The milestone preflight is a separate read-only step; the existing update
  command checks `Develop` for `required-quality`. Promote the delivered gate
  through the normal milestone review and merge path before requiring it there.
- Existing workflow tests cover the requested result handling. No concrete
  coverage gap required new tests or changes to production behaviour.

### Milestone history — Undiscoverable Facts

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

## Milestone history — Evidence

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

## Milestone history — Acceptance Criteria

<!-- vibe-spec-review inputs="diff+issue-body" -->

- **partial** — On every pull request, a required Quality CI check must run `./quality.sh`. — evidence: `.github/workflows/quality.yml`, `tests/test-quality-workflow.sh`, live rulesets `16791731` and `21913292` — reviewer: partial — reason: the existing unfiltered PR workflow executes the suite, but both active rulesets omit required `Quality`.
- **partial** — A failing test must make that check fail and block merging; a missing or skipped quality run must not satisfy the merge gate. — evidence: `tests/test-quality-workflow.sh`, failure run `52772304365`, live required-check lists — reviewer: partial — reason: the dependent check rejects failed, absent, skipped and cancelled outcomes, but `Quality` is not required and live merge blocking remains unproved.
- **partial** — Verify this with a pull request containing a deliberately failing test. — evidence: PR #239, failure run `52772304365`, recovery run `52773225830` — reviewer: partial — reason: the deliberate failure failed both jobs and recovery passed both; PR #239 remains draft and behind its base, without required `Quality`, so it does not establish merge enforcement.

The Spec reviewer inspected the issue body and branch diff and independently
confirmed these verdicts. No criterion is marked met. Required item 1 remains
unresolved: recording partial delivery does not close the missing enforcement
or verification findings.

## Milestone history — Standards Review

<!-- vibe-standards-review inputs="diff+CODING-STANDARDS.md" -->

No `CODING-STANDARDS.md` exists in this repository. The Standards reviewer
checked the actual README and summary diff against README conventions and
`SECURITY.md`; no changed code, tests, action pins or security rules introduce
a standards breach.

- **clean** — README documentation and behavior-test conventions; SECURITY.md change-disclosure requirements; protected-target preflight and explicit limits of merge-enforcement evidence.

## Milestone history — Test Plan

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

## Milestone history — Merge verification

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

## Milestone mirroring history — Summary

Corrected the README's administrator steps for making `Quality` a required
check. They updated the milestone ruleset first without saying that the setting
does not last: Vibe Coder's setup rewrites that ruleset to mirror the checks
`Develop` requires, so `Quality` is dropped until `Develop` requires it too.

The workflow side of this issue was delivered by earlier pull requests and is
unchanged here. `./quality.sh` runs on every pull request. On this milestone
branch a failing test also fails the `Quality` check; `Develop` has only the
older `quality` job until the milestone merges. **Neither ruleset requires
`Quality` yet, so it does not block a merge**. What remains needs a repository
administrator.

Part of #232

## Milestone mirroring history — Spec

### Milestone mirroring history — Intent and Rationale

- An administrator following the old steps could set the milestone ruleset, see it work, and lose it at the next setup run with nothing in the README to explain why.

### Milestone mirroring history — Essential Design Decisions

- The command and its order are unchanged. Updating the milestone ruleset first is still right, because `Develop` does not publish `Quality` yet; the README now says when the command has to be run again.
- `Quality` was not attached to an already-required check such as `shellcheck`. That would block merges without a ruleset change, but the issue asks for a required Quality check, and it would report test failures under another check's name.

### Milestone mirroring history — Undiscoverable Facts

- Intent revalidation: review — reviewed Develop@1fb1165a9392, milestone/229-serve-the-dashboard-and-run-its-script-checks@249dab36d16f — since 2026-12-29T21:33:49Z (issue opened) — 2 overlapping, 0 cited by an owner, 0 delivered by this issue. Classification: **partially superseded**. The listed commit `e2563d2d65da` (PR #230) made the suite run without Deno; PR #233 added the pull-request workflow and PR #240 the `Quality` check. No `INTENT.md` exists.
- The mirroring was read from stSoftwareAU/VibeCoder on 2026-12-31: `docs/SETUP.md` ("a later hand edit is reverted on the next run") and `planMilestoneRulesetSync` in `worker/deno/lib/milestone_ruleset_check.ts`. It was not observed happening to this repository.
- Read on 2026-12-31: rulesets `16791731` (Develop) and `21913292` (milestone branches) are active and require only `gitleaks`, `markdownlint`, `dependency-review`, `semgrep` and `shellcheck`. This run's login has `push` but not `admin`, and GitHub hides `bypass_actors` from it, so no ruleset write was attempted.

## Milestone mirroring history — Evidence

Documentation-only change; no visual surface changed.

```mermaid
flowchart LR
    A[Administrator adds Quality<br/>to milestone ruleset] --> B{Does Develop's ruleset<br/>require Quality?}
    B -- no --> C[Next setup run drops it]
    C --> A
    B -- yes --> D[Setup keeps it]
```

- The README command's `jq` filter was run on both live ruleset responses. As returned to this login it refused each one (`bypass_actors is hidden: use a repository administrator login`). With a sample bypass list added, it appended `Quality` with app ID `15368`, kept the other rules and checks, and gave the same output when run on its own result. The `PUT` itself was not run.
- Merged milestone PRs #240, #241, #242 and #243 all reported `Quality`, so setup has the evidence it needs to mirror the check once `Develop` requires it.
- A deliberately failing test was exercised on PR #239, before this pull request: `quality` and `Quality` both failed in [run 52772304365](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52772304365) and passed after the test was restored in [run 52773225830](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52773225830). `Quality` was not a required check at the time, so this shows the check failing, not a blocked merge.

## Milestone mirroring history — Acceptance Criteria

<!-- vibe-spec-review inputs="diff+issue-body" -->

The issue has no acceptance-criteria list. These are the requirements in its
Failure Detection section. None is fully met.

- **partial** — "a required Quality CI check must run `./quality.sh`" — evidence: `.github/workflows/quality.yml` — reviewer: partial — reason: external: the check runs but is not required. A repository administrator must run the command in the README's "Required Quality Check" section now for milestone branches, and again once this milestone has merged into `Develop`.
- **missing** — "block merging; a missing or skipped quality run must not satisfy the merge gate" — reviewer: missing — reason: external: nothing blocks a merge until an administrator makes that ruleset change. On milestone branches `Quality` already fails when the suite fails, is skipped or is cancelled.
- **partial** — "Verify this with a pull request containing a deliberately failing test." — evidence: [run 52772304365](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52772304365) on PR #239 — reviewer: partial — reason: external: the failing check is shown, but a blocked merge can only be shown after the ruleset change, using the scenario table in the same README section.

## Milestone mirroring history — Test Plan

- No tests were added, removed or changed. The README correction has no code behind it in this repository.
- `./quality.sh < /dev/null`: 90 checks passed, 0 failed.
- `tests/test-quality-workflow.sh`: 50 assertions passed, covering failed, skipped, cancelled and missing suite results. It is unchanged.
- `markdownlint-cli2 --no-globs README.md docs/archive/pr-summaries/pr-summary-232.md`: no issues.

Not done: no ruleset was changed, PR #239 was not touched, and merge blocking
has not been demonstrated. Until an administrator acts, a pull request with a
failing test can still merge.

## Resolution validation

Only the archive is changed relative to the milestone base. No source, workflow
or test assertions were changed by this resolution. The PR description still
accurately records the verification runs and their enforcement limits and was
left unchanged. The base's README correction is preserved; its delivery record
above is historical, not a README change newly introduced by this PR.

Skipped/remaining: no tests or quality checks were run during this merge; the
worker runs the required checks after staging. Live ruleset configuration and
merge-enforcement verification remain unperformed in this pass. The merge
commit and push are left to the worker.
