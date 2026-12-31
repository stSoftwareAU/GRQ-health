## Summary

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

## Spec

### Intent and Rationale

- An administrator following the old steps could set the milestone ruleset, see it work, and lose it at the next setup run with nothing in the README to explain why.

### Essential Design Decisions

- The command and its order are unchanged. Updating the milestone ruleset first is still right, because `Develop` does not publish `Quality` yet; the README now says when the command has to be run again.
- `Quality` was not attached to an already-required check such as `shellcheck`. That would block merges without a ruleset change, but the issue asks for a required Quality check, and it would report test failures under another check's name.

### Undiscoverable Facts

- Intent revalidation: review — reviewed Develop@1fb1165a9392, milestone/229-serve-the-dashboard-and-run-its-script-checks@249dab36d16f — since 2026-12-29T21:33:49Z (issue opened) — 2 overlapping, 0 cited by an owner, 0 delivered by this issue. Classification: **partially superseded**. The listed commit `e2563d2d65da` (PR #230) made the suite run without Deno; PR #233 added the pull-request workflow and PR #240 the `Quality` check. No `INTENT.md` exists.
- The mirroring was read from stSoftwareAU/VibeCoder on 2026-12-31: `docs/SETUP.md` ("a later hand edit is reverted on the next run") and `planMilestoneRulesetSync` in `worker/deno/lib/milestone_ruleset_check.ts`. It was not observed happening to this repository.
- Read on 2026-12-31: rulesets `16791731` (Develop) and `21913292` (milestone branches) are active and require only `gitleaks`, `markdownlint`, `dependency-review`, `semgrep` and `shellcheck`. This run's login has `push` but not `admin`, and GitHub hides `bypass_actors` from it, so no ruleset write was attempted.

## Evidence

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

## Acceptance Criteria

<!-- vibe-spec-review inputs="diff+issue-body" -->

The issue has no acceptance-criteria list. These are the requirements in its
Failure Detection section. None is fully met.

- **partial** — "a required Quality CI check must run `./quality.sh`" — evidence: `.github/workflows/quality.yml` — reviewer: partial — reason: external: the check runs but is not required. A repository administrator must run the command in the README's "Required Quality Check" section now for milestone branches, and again once this milestone has merged into `Develop`.
- **missing** — "block merging; a missing or skipped quality run must not satisfy the merge gate" — reviewer: missing — reason: external: nothing blocks a merge until an administrator makes that ruleset change. On milestone branches `Quality` already fails when the suite fails, is skipped or is cancelled.
- **partial** — "Verify this with a pull request containing a deliberately failing test." — evidence: [run 52772304365](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52772304365) on PR #239 — reviewer: partial — reason: external: the failing check is shown, but a blocked merge can only be shown after the ruleset change, using the scenario table in the same README section.

## Test Plan

- No tests were added, removed or changed. The README correction has no code behind it in this repository.
- `./quality.sh < /dev/null`: 90 checks passed, 0 failed.
- `tests/test-quality-workflow.sh`: 50 assertions passed, covering failed, skipped, cancelled and missing suite results. It is unchanged.
- `markdownlint-cli2 --no-globs README.md docs/archive/pr-summaries/pr-summary-232.md`: no issues.

Not done: no ruleset was changed, PR #239 was not touched, and merge blocking
has not been demonstrated. Until an administrator acts, a pull request with a
failing test can still merge.
