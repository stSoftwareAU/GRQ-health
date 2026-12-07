# PR Summary — Issue #221: seven-day retention for every published health log

## Summary

Every published health log now follows one rule: it is kept for 7×24 h (604800 s) after its **source** write time, and removed after that. Exactly seven days old is kept; anything older is removed. `helpers/log-retention.sh` owns the rule, and `docs/log-retention.js` is its browser twin.

- **Publishing (run.sh):** `run.sh` publishes through `publish_user_log` → `grq_publish_host_log`.
  - It records the source log's own modification time in a first-line header: `[grq-log source_ts=… source_utc=… source=node-<pid>.log]`.
  - It refuses a local log last written more than seven days ago.
  - It never substitutes `node.log` for a missing `node-<NODE_PID>.log`.
- **Failure logs (repos.sh):** `helpers/repos.sh --failed` names the stored log after the source log's UTC write time. A source log more than seven days old is not stored; the failure is still recorded, and the earlier run's `last_failure_log` is removed.
- **Daily prune:** `run.sh` runs a prune on every invocation, at most once per 24 h, and before the heartbeat check.
  - It removes every expired host and task log, whatever host or task it belongs to.
  - It clears references to logs that no longer exist and keeps every other failure field.
  - It pushes race-safely, with bounded retries.
- **Log viewer:** the viewer shows the log's real write time and refuses an expired log, including a copy served from the cache while offline.

Closes #221.

## Spec

### Intent and Rationale

- Commit 40421df was a one-off cleanup. It needed doing because three things let old logs survive or come back:
  - `run.sh` checked only that the local log existed, so it republished old logs.
  - Failure logs had only a 5-file cap, so they stayed forever once a task stopped failing.
  - Nothing recorded a log's real age, and a checkout's mtime is not that age.
- The log's age now travels with the log: in the header line for host logs, and in the UTC filename for task logs. The prune and the viewer both read it from there, so no sidecar file can drift from the content.
- The prune runs from `run.sh` on the hosts rather than from a scheduled GitHub workflow. Hosts already push to `Develop` directly. The `Develop` ruleset requires five status checks, and I could not see its bypass list, so I could not confirm that a workflow's `GITHUB_TOKEN` push would be accepted.

### Essential Design Decisions

- **One owner per rule.**
  - `GRQ_LOG_RETENTION_SECS` in `helpers/log-retention.sh` is the owner. `LOG_RETENTION_SECONDS` in `docs/log-retention.js` is its twin, because the browser cannot call bash.
  - `tests/test-log-viewer-retention.sh` fails when the two disagree, on the constant, the filename parsing, or the header round trip.
  - The 5-file cap remains as an additional bound.
- **Source time.** A host log's age is its header timestamp; a task log's age is its UTC filename.
  - For a legacy log with neither, the prune uses the last content-changing git commit, as a migration fallback only. It never uses filesystem or checkout mtime.
  - When a shallow clone cannot answer (the commit is the shallow boundary), the log is kept and reported on stderr as not checked. An unknown age is never treated as fresh-and-verified.
- **A missing source publishes nothing.**
  - The previously published copy keeps its own header, which names its run (`source=node-<pid>.log`), and is pruned on its own age.
  - An expired source also removes a published copy that is headerless or expired.
- **Race safety.**
  - `grq_prune_logs_and_push` decides on the tip it has just fetched and pushes without force.
  - When a push is rejected, it drops only its own prune commit and decides again on the new tip. A log another host rewrote in between is therefore judged on its fresh content.
  - It refuses to run when there are tracked local changes or unpushed commits.
  - It makes 3 attempts. A failed day writes no stamp, so the next run retries.
- **Version 1.1.33.** Changing the version renames the service-worker cache, so clients drop the cached old viewer.

### Undiscoverable Facts

- Intent revalidation: clear — reviewed Develop@d8e3626cb64e — since 2026-12-05T20:02:04Z (issue opened) — 0 overlapping, 0 cited by an owner, 0 delivered by this issue. Classification: **actionable**.
- The `Develop` ruleset (16791731) requires `gitleaks`, `markdownlint`, `dependency-review`, `semgrep` and `shellcheck`. Its bypass actors were not visible to this run.
- **GRQ worker log identity:** `run.sh` keeps the worker's `NODE_PID` convention (`~/logs/node-<NODE_PID>.log`), and the header records that file name. No change was made in the GRQ repo. GRQ-logs is a separate repository and is not touched.

## Evidence

Fresh log: the header line is stripped, and the time shown is the source write time, not the time the page was opened.

![Log viewer showing a fresh log with its write time](docs/evidence/issue-221-viewer-fresh-log.png)

Expired log (header 2026-11-27): the content is not shown.

![Log viewer refusing a log older than seven days](docs/evidence/issue-221-viewer-expired-log.png)

Both screenshots were taken with the headless browser against a local copy of `docs/` with fixture logs. Bootstrap's CDN was unreachable from the sandbox, so the pages render unstyled.

```mermaid
flowchart TD
    A[run.sh invocation] --> B{prune due?<br/>stamp older than 24 h}
    B -- yes --> C[fetch tip, prune expired logs<br/>clear dead refs, commit, push]
    C -- rejected --> D[drop own commit, re-fetch,<br/>decide again on new tip]
    D --> C
    C -- pushed --> E[record stamp]
    B -- no --> F{heartbeat due?}
    E --> F
    F -- yes --> G{local node-PID.log}
    G -- missing --> H[publish nothing,<br/>never substitute node.log]
    G -- older than 7 days --> I[refuse; remove stale<br/>headerless or expired copy]
    G -- fresh --> J[publish header with source_ts<br/>+ 64 KB tail]
```

## Test Plan

New tests:

- `tests/test-log-retention.sh` (101 checks) covers the library:
  - the boundary at 604800 s (kept) and 604801 s (expired), and UTC date arithmetic, including leap years;
  - publishing a fresh log, a missing PID log, an expired source, and a future mtime;
  - a dormant host or task pruned without a heartbeat, with non-log JSON left byte-identical;
  - the legacy commit fallback applied while the file's mtime is fresh;
  - a shallow clone, where the age is unknown and the log is kept;
  - dead references cleared while the failure status is kept;
  - a concurrent update, using a real `pre-push` hook that pushes a fresh rewrite;
  - no network, where it stops after the bounded attempts with nothing changed locally;
  - the refusals, and the daily gating.
- `tests/test-run-log-retention.sh` (19 checks) drives run.sh's real `publish_user_log` and `run_daily_log_prune` through `tests/health-harness.sh`.
- `tests/test-repos-log-retention.sh` (28 checks) covers repos.sh:
  - source-time naming, with expected names worked out independently with perl;
  - an expired log, recorded without a link, and with the old link removed;
  - a brand-new task; just inside the boundary; stdin; and a future mtime.
- `tests/test-log-viewer-retention.sh` with `tests/log-viewer-retention-check.js` (28 checks) covers the JS rules, hostile regex inputs, and bash↔JS parity.

Edited existing tests:

- `tests/test-log-tail.sh`: removed the grep for `grq_copy_log_tail "$LOG_SRC" "$LOG_DEST_USER"` in run.sh. That line no longer exists, and the check was a source-text "how" assertion. The behaviour it guarded — run.sh publishes only a bounded tail — is now asserted by `tests/test-run-log-retention.sh` ("published log is bounded to the tail limit", "keeps the newest source line"). All other assertions are unchanged.
- `tests/test-xss-log-viewer.sh`: now loads `docs/log-retention.js` first. Without it, the success path threw and passed only through the error panel. All assertions are kept, plus a new `success-branch-rendered` check.
- `tests/test-repos-failure.sh` and `tests/test-repos-status-line.sh`: their fixtures now also copy `helpers/log-retention.sh` and `helpers/log-tail.sh`, which `--failed` mode needs. No assertion changed.

Result: `./quality.sh < /dev/null` was run after the final code edit and passed — 86 total, 86 passed, 0 failed.

## Not checked / remaining risk

- Bash 3.2 was not run; only bash 5.2 is installed here. The library avoids the GNU-only and bash 4+ forms by construction.
- The prune runs only while at least one host runs `run.sh`. If the whole fleet is down, nothing is pruned until a host returns.
- `scan_log_errors` still counts exceptions from the full local log, whatever its age. That is outside this issue's publishing scope.
- `log-viewer.html` and `log-retention.js` are cached on first use, not precached by `docs/sw.js`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
