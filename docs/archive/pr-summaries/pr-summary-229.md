## Summary

PR #230 replaced the Deno server and the Deno-run JavaScript checks. What it
could not show was `quality.sh` passing on a machine without Deno. This PR adds
`.github/workflows/quality.yml`, which runs `quality.sh` on pull requests, on a
GitHub runner, and fails if that runner has Deno. This PR's own `Quality` check
is therefore the missing proof. It had not run when this was written, so a
reviewer should look at it before relying on the second criterion.

`quality.sh` is still red in the worker's sandbox: 86 of 90 checks pass. The
other four are refused by the sandbox's push guard, as explained under Evidence.

Part of #229

## Spec

### Intent and Rationale

- The open criterion is about a machine, so it needs one without Deno and without the worker's push guard. A GitHub runner is both, and running there on pull requests keeps the criterion true.
- The four red suites were not changed to switch the guard off. A pass gained that way would prove little, and the guard is a safety control.

### Essential Design Decisions

- The job refuses a runner that has Deno. Otherwise a later runner image could add it and a pass would stop meaning what it says.
- The job holds a read-only token, keeps no checkout credential and uses no secret, because it runs pull-request code.
- Assumption: a workflow is in scope as the proof of the second criterion. It is also what the open issue #232 asks for.
- No version bump: only a workflow, its test and the README change, as in #227.

### Undiscoverable Facts

- Intent revalidation: unverified — reviewed Develop@082d5cfda502 — since 2026-12-27T02:35:49Z (issue opened). Classification: **partially superseded**. I listed the commits since then myself: apart from automated status updates, only #228 and #230 landed, and #230 delivers everything except the second criterion. `find-deno.sh` was `tests/find-deno.sh`, which #230 deleted.
- `quality.sh` last passed on a GitHub runner on 28 December 2026, as the audit gate of `bump-deps.yml` (run 52237055387, "OK bumped: 7 action(s)"). That was before #230, with Deno installed. The run itself failed later, when it pushed the bump branch.
- The browser download host is blocked in the sandbox, so the first real download by `helpers/install-chromium.sh` will be in this PR's `Quality` check.

## Evidence

```mermaid
flowchart LR
    P[Pull request] --> D{Deno on<br/>the runner?}
    D -- yes --> F[Job fails]
    D -- no --> C[Install pinned<br/>Chromium] --> Q[quality.sh] --> R[Job result]
```

**`./quality.sh` without Deno, in the worker's sandbox.** Run on the final code
with no `deno` on `PATH`: exit 1, 86 of 90 checks passed. The four that failed:

- `tests/test-graceful-failure-recovery.sh`
- `tests/test-push-retry.sh`
- `tests/test-repos-push-final-attempt.sh`
- `tests/test-repos-push-rebase.sh`

Each pushes to a throwaway local repository. The same kind of push, run by hand,
is refused with `[PRE_PUSH_BLOCKED] dependency origin must identify an internal
GitHub repository`, from a hook the worker adds to every Git command. These
suites, `helpers/repos.sh` and `helpers/git-retry.sh` are byte for byte what
passed on the GitHub runner on 28 December. `run.sh` differs only in its version
line. That they pass on a runner without Deno is expected, not yet shown.

**The dashboard checks still catch their faults.** PR #230's description lists
the fault put into each of the 37 suites, with the same FAIL lines under Deno
and Chromium. No check, runner or dashboard script has changed since it merged.
I repeated six suites here, with no Deno on `PATH`. All six exit 1:

| Suite | Fault | FAIL lines |
| --- | --- | --- |
| `tests/test-escape-html.sh` | `<` not escaped | 2 |
| `tests/test-xss-prevention.sh` | `<` not escaped | 6 |
| `tests/test-thresholds-constants.sh` | disk warning at 80% | 1 |
| `tests/test-dark-mode-table.sh` | tables have no dark rule | 2 |
| `tests/test-status-overflow.sh` | hostname wraps | 9 |
| `tests/test-host-status-load.sh` | hostile manifest entry is fetched | 1 |

The count is of output lines containing `FAIL`. For `tests/test-status-overflow.sh`
that includes lines its own controls print when they pass.

## Acceptance Criteria

<!-- vibe-spec-review inputs="diff+issue-body" -->

- **met** — Each of the dashboard checks still fails on the fault it was written for. — evidence: the table in PR #230's description, six suites repeated above, and `tests/test-run-js.sh` for faults in the runner — reviewer: met
- **partial** — `quality.sh` passes on a machine without Deno. — evidence: `.github/workflows/quality.yml`, `tests/test-quality-workflow.sh` and the sandbox run above — reviewer: partial — reason: CI not yet verified — remaining: merge-verification-only
- **unrequested** — `.github/workflows/quality.yml` runs on pull requests — reviewer: unrequested — reason: it is the machine without Deno that the second criterion needs
- **unrequested** — `tests/test-quality-workflow.sh` — reviewer: unrequested — reason: it keeps that workflow from passing without running the gate
- **unrequested** — the `README.md` line about the workflow — reviewer: unrequested — reason: it tells contributors where the gate runs

## Standards Review

<!-- vibe-standards-review inputs="diff+CODING-STANDARDS.md" -->

The repository has no `CODING-STANDARDS.md`, so the reviewer used VibeCoder's
and this repository's README.

- **violation** — the README says a GitHub runner, but the test never read `runs-on` — evidence: `tests/test-quality-workflow.sh:62` — reason: fixed in this diff
- **violation** — workflow-level keys such as `defaults` were neither judged nor reported — evidence: `tests/test-quality-workflow.sh:62` — reason: fixed in this diff
- **violation** — the earlier summary said no pull-request workflow runs `quality.sh` — evidence: `docs/archive/pr-summaries/pr-summary-229.md:11` — reason: fixed in this diff
- **clean** — named tests exist, no over-permissive stub, tests that can fail on the wrong input, "what" tests, no existing test edited, GitHub's `bash -e` modelled, action pin matches the other workflows, read-only token, no secrets, fail loud, stdin from `/dev/null`, private temporary directory, macOS portability, Australian English

## Merge verification

- Pending: the `Quality` check on this PR. It must be green for the second criterion.

## Test Plan

- Added `tests/test-quality-workflow.sh`. It runs the workflow's own steps with stubs for `quality.sh` and the browser installer, and checks what ran and whether the job passed. It failed before the workflow existed (`quality.yml is missing`) and passes now.
- Its eleven controls each break one thing and must be refused for the listed reasons: no Deno check, `quality.sh` before the browser, each of the two failures swallowed, `continue-on-error`, a push trigger, write access, kept credentials, a moving tag, another shell, and a self-hosted runner.
- The existing workflow suites cover the new file and pass: `tests/test-pr-workflow-branch-filters.sh`, `tests/test-pr-workflow-concurrency.sh`, `tests/test-workflow-job-timeouts.sh` and `tests/test-workflow-run-strict-mode.sh`.
- No existing test was edited.
- Not run: the workflow on GitHub, the real browser download, and anything on macOS.
