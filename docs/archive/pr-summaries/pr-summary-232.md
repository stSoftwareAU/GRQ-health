## Summary

Historical delivery: added a stable `Quality` check that rejects unsuccessful or
missing quality-job and test-step outcomes. Extended the existing workflow tests and documented the
required repository settings. The workflow tests also reject writable job-level
permission overrides as well as writable workflow permissions. Ruleset
enforcement remains unconfigured: the shell credential cannot update either
ruleset, and the GitHub connector has no ruleset-editing tool.

Part of #232

Merge refresh for verification PR #239: the milestone base already contains the
workflow, gate, documentation and permission regression tests described below.
The merged diff against that base only refreshes this archive; those behaviours
are preserved, not newly delivered by this PR. Evidence and review verdicts below
record earlier runs, not checks performed during this conflict resolution.

## Spec

### Intent and Rationale

- PR #233 already runs the Deno-free suite on pull requests. The remaining code change is a dependent check that cannot pass merely because its upstream job was skipped.

### Essential Design Decisions

- Preserve the existing unrestricted PR trigger, Chromium installer, Deno refusal, timeout, concurrency and verified checkout pin. `Quality` uses `always()` and requires both `needs.quality.result` and the test step's outcome to equal `success`.
- The exact required context is case-sensitive `Quality`, from GitHub Actions app `15368`; the existing `quality` context remains the suite's job. Both repository rulesets must retain their five existing required checks.
- This is CI-only work; the application version is unchanged, matching PR #233's scope.

### Undiscoverable Facts

- Intent revalidation: review — reviewed Develop@7a0f92261a11, milestone/229-serve-the-dashboard-and-run-its-script-checks@227773c878c7 — since 2026-12-29T21:33:49Z (issue opened) — 2 overlapping, 0 cited by an owner, 0 delivered by this issue. Classification: **partially superseded**. Read commit `e2563d2d65da` / PR #230 and PR #233's merge `974aaa558379`: they supply Chromium-based checks and the PR workflow. No `INTENT.md` exists at the inspected head.
- Initial and retried ruleset PUTs (retry on 2026-12-30) returned `gh: Not Found (HTTP 404)`. The shell credential reports `admin: false`, `maintain: false`, `push: true`. The GitHub connector reports admin access but exposes no ruleset-editing tool. Read-back confirmed both rulesets unchanged, with only their five existing required checks and no `Quality` context.
- The deliberately failing revision of verification PR #239 reported `Quality` as `FAILURE` and `isRequired: false`, while the five existing required checks were successful and required. Its draft `BLOCKED` state does not prove merge enforcement.

## Evidence

CI-only change; no visual surface changed.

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

- #232: No pull-request workflow runs quality.sh, so the test suite never gates a merge.
- [Verification PR #239](https://github.com/stSoftwareAU/GRQ-health/pull/239) remains open and draft. [Failure run 52772304365](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52772304365) exercised a deliberately incorrect expectation in `tests/test-escape-html.sh`: `FAIL: ampersand — expected Deliberate Issue #232 failure, got Tom &amp; Jerry`. The suite reported 89/90 passing; both `quality` and `Quality` failed. The gate logged `Quality did not succeed: job=failure, tests=failure`.
- The original escaping expectation was restored in verification commit `2f2ec283ae`; its focused test passed 8/8. In [recovery run 52773225830](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52773225830), all 90 checks passed, both `quality` and `Quality` succeeded, and the other five required checks passed. The workflow and original gate tests match the delivery; the subsequent permission regression cases are also retained in this merge.
- Resolved `actions/checkout` tag `v7.0.1` through GitHub's commits API to the retained SHA `3d3c42e5aac5ba805825da76410c181273ba90b1`. Workflow and job tokens are read-only; checkout retains no credential, and gate results enter the shell through quoted environment variables.

## Acceptance Criteria

<!-- vibe-spec-review inputs="diff+issue-body" -->

- **partial** — On every pull request, a required Quality CI check must run `./quality.sh`. — evidence: `.github/workflows/quality.yml`, `tests/test-quality-workflow.sh`, `tests/test-pr-workflow-branch-filters.sh` — reviewer: partial — reason: the Spec reviewer independently confirmed both rulesets still omit `Quality`; both configuration writes were refused, so the check runs but is not required. Repository rules write access is still needed to add `Quality` from app `15368` to both rulesets.
- **partial** — A failing test must make that check fail and block merging; a missing or skipped quality run must not satisfy the merge gate. — evidence: `tests/test-quality-workflow.sh::failing tests fail Quality`, missing/skipped-outcome cases, failure run `52772304365`, recovery run `52773225830` — reviewer: partial — reason: failure and missing/skipped-outcome refusal are verified; merge blocking remains unenforced and unproved until both rulesets require `Quality`. Failed and absent check merge enforcement still need verification after configuration.

## Standards Review

<!-- vibe-standards-review inputs="diff+CODING-STANDARDS.md" -->

- **clean** — The Standards reviewer checked README testing conventions, sandboxed execution and specific negative assertions, read-only workflow and effective job permissions, bounded jobs, SHA-pinned checkout, disabled credential persistence, and quoted gate environment variables. No violations found on changed lines. `CODING-STANDARDS.md` is absent; this verdict covers the listed areas, not compliance with an unavailable document.

## Test Plan (historical runs)

- `tests/test-quality-workflow.sh`: passed. New gate cases failed against the unchanged base workflow before implementation; the original 12 workflow/control cases stayed green. Existing Deno, installer, action-pin, permission, credential, shell and runner assertions remain; none were removed. Added success, failing tests, install failure, missing execution/output, failed/cancelled/skipped job or step, and unsafe-gate cases. Negative YAML fixtures assert the specific refusal alongside an executable block-scalar control.
- Permission regression red/green: an isolated fixture with only `jobs.quality.permissions.contents` changed to `write` passed all 45 original assertions, reproducing required item 1. Added inherited/explicit read-only controls and rejection cases for `contents: write`, `write-all`, and another writable scope while workflow permissions remain read-only. All three writable cases failed before the fix. After validating effective job permissions, `bash tests/test-quality-workflow.sh < /dev/null` passed all 50 assertions. The Spec and Standards reviewers independently confirmed the fix.
- YAML corpus: the validator polices `.github/workflows/quality.yml` only. Base rejected for the missing gate; head and the wrapped/comment-block control accepted. Commented, quoted and disabled commands rejected. Zero false positives or false negatives in these cases; Markdown archives are outside this validator's input.
- `bash tests/test-pr-workflow-branch-filters.sh < /dev/null`: passed, 18 cases across six PR workflows.
- `shellcheck --severity=warning tests/test-quality-workflow.sh < /dev/null` and `actionlint .github/workflows/quality.yml < /dev/null`: passed.
- `timeout 600 ./quality.sh < /dev/null`: passed on implementation head `7e75f27986`, 90 checks, 0 failures; the base summary also records a subsequent retry passing 90 checks with 0 failures.
- Workflow result semantics follow [GitHub's contexts reference](https://docs.github.com/en/actions/reference/workflows-and-actions/contexts#needs-context); required-check handling follows [GitHub's protected-branch documentation](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches#require-status-checks-before-merging).

## Merge verification

- Verification CI passed as recorded above. The delivery PR must pass its own required checks before merging; routine code review remains pending.
- Live blocked-merge and absent-required-check proof remain external; no merge was attempted.

## Remaining repository configuration

The payload below was dry-tested against both fetched rulesets: it adds the
exact context, preserves other settings and is idempotent. A repository rules
administrator must apply it to the Develop ruleset `16791731` and milestone
ruleset `21913292`, then verify merge enforcement as described below.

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
