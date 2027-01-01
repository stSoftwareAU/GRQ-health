## Summary

When two users on one host pushed a heartbeat together, the retry's `git pull --rebase` conflicted on `docs/host-status/<HOST>.json` and nothing aborted it, so the clone stayed mid-rebase on a detached HEAD and the heartbeat was lost.

`commit_and_push` (`run.sh`) now abandons the conflicted rebase, returns to the branch at the remote's tip, regenerates this user's heartbeat there with the existing writer, and pushes it. The other user's entry is kept. If every attempt fails, or the heartbeat cannot be regenerated, the script exits non-zero and the clone is put back on its branch with no rebase in progress.

Closes #246

## Spec

### Intent and Rationale

- Regenerating with `update_json` on the remote's document, rather than merging JSON text, keeps the other user's entry and recomputes the host totals. `helpers/repos.sh` handles `docs/repos.json` the same way (#139).
- `grq_recover_to_remote` takes an optional branch. `commit_and_push` passes the branch it started on, so the final cleanup can also repair a detached clone.

### Essential Design Decisions

- If the heartbeat cannot be regenerated, the retries stop with their own error. Another push would have nothing to send and would report success for a lost heartbeat.
- `grq_recover_to_remote` with no argument still refuses a detached HEAD, so its two callers in `helpers/repos.sh` behave as before.
- **What the conflict path's `git reset --hard` discards.** Accepted as lost: every unpushed commit on the branch. They are listed by SHA in the output, and the existing failure cleanup already drops them (#117). Also accepted: tracked edits made during the run itself. Edits made earlier never get this far, because `main`'s first `git pull --rebase` refuses a dirty tree. Kept: untracked and ignored files, stashes and other branches.
- `update_json` now returns 1 if its final `mv` fails, because the conflict path calls it with errexit off.

### Undiscoverable Facts

- Intent revalidation: unverified — reviewed Develop@4fe1c6298cb0 — since 2027-01-01T11:17:25Z (issue opened). Classification: **actionable**. The worker's check was unverified, so the commits on `Develop` since then were listed through the API: all are automated data updates, and the repository has no `INTENT.md`.
- The 19:40 push output from GRQ-19 was never published, so the fault was reproduced from the issue's description, not from that log.

## Evidence

Shell-only change, with no UI files touched. `tests/test-heartbeat-push-conflict.sh` runs the real `main` path in two clones of a local bare remote. `./quality.sh` passed on the final code: 91 of 91.

```mermaid
flowchart TD
    P[git push] -->|accepted| OK[exit 0]
    P -->|rejected, attempts left| R[pull --rebase]
    R -->|no conflict| P
    R -->|conflict| A[abandon rebase, reset to origin/branch]
    A --> G[regenerate this user's heartbeat and commit]
    G -->|committed| P
    G -->|cannot regenerate| F[reset clone to origin/branch, exit 1]
    A -->|reset fails| F
    P -->|last attempt failed| F
```

## Reproduction

- **symptom** — after two users on one host push together, the clone is left mid-rebase on a detached HEAD, the heartbeat never reaches `Develop`, and later retries fail with `fatal: You are not currently on a branch`
- **status** — `verified` — the regression test was observed failing against the unfixed `run.sh` and `helpers/` at `4fe1c6298c` (25 passed, 39 failed) and passing after the fix (64 passed, 0 failed)
- **regression test** — `tests/test-heartbeat-push-conflict.sh::Scenario 1: one concurrent push to the same host document`

## Acceptance Criteria

<!-- vibe-spec-review inputs="diff+issue-body" -->

- **met** — When the retry's rebase conflicts, `commit_and_push` aborts it, returns to the branch at the remote's tip, regenerates this host's heartbeat and pushes that, so the heartbeat is not lost. It should keep the other user's entry in `docs/host-status/<host>.json`. — evidence: `tests/test-heartbeat-push-conflict.sh` scenarios 1 and 2 — reviewer: met
- **met** — When every attempt fails, the clone is left on its branch with no rebase in progress. — evidence: `tests/test-heartbeat-push-conflict.sh` scenarios 3, 4 and 6 — reviewer: met
- **met** — A test in which two clones change the same `docs/host-status/<host>.json`: the second push succeeds, and the clone ends on its branch. It should fail on today's code. — evidence: `tests/test-heartbeat-push-conflict.sh` scenario 1, red on `4fe1c6298c` and green at the head — reviewer: met
- **unrequested** — one bullet on this behaviour in `README.md` under Git Integration — reviewer: unrequested — reason: the README describes how `run.sh` pushes, so the new behaviour belongs there

## Standards Review

<!-- vibe-standards-review inputs="diff+CODING-STANDARDS.md" -->

- **violation** — the conflict path's reset had no record of what it destroys — evidence: `helpers/git-retry.sh:179` — reason: fixed in this diff; dropped commits are listed in the output and tested in scenario 1, and the full inventory is under Essential Design Decisions
- **violation** — no test reached the new branch argument at the final recovery call, or the failed-reset branch — evidence: `run.sh:1692` — reason: fixed in this diff; scenario 6 reaches both, and fails when the argument is removed
- **violation** — four assertions counted `git push` calls instead of checking outcomes — evidence: `tests/test-heartbeat-push-conflict.sh:343` — reason: fixed in this diff; the count assertions were removed
- **clean** — no dummy or source-grep tests, test isolation and portability, failure reporting, the shared helper's other callers, docs and comments, Australian English, no secrets or hidden files. The fleet's `CODING-STANDARDS.md` was used, as this repository has none. Optional note left alone: `helpers/repos.sh` keeps its own inline abort-and-reset

## Test Plan

- Added `tests/test-heartbeat-push-conflict.sh` (64 passed, 0 failed):
  - Scenario 1: one concurrent push. Both users' new heartbeats, the hand-set location and the user's log reach the remote, and a dropped unrelated commit is named.
  - Scenario 2: conflicts on two successive attempts.
  - Scenario 3: a conflict, then every later push fails.
  - Scenario 4: the heartbeat cannot be regenerated, which is reported as that and not as a successful push.
  - Scenario 5: `grq_recover_to_remote` on a stuck clone, with and without the branch argument, and with rebase state too damaged to abort.
  - Scenario 6: the first reset fails and the final cleanup repairs the clone.
- No existing test was edited. `tests/test-push-retry.sh`, `tests/test-push-rebase-quiet.sh`, `tests/test-graceful-failure-recovery.sh`, `tests/test-per-host-status.sh` and `tests/test-json-integrity.sh` pass.
- Not checked: a run on macOS, where the fault was seen. The tests ran on Linux only.
