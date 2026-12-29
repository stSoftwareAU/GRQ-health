## Summary

The dashboard is served by a standard-library Python script, and its JavaScript
checks run in a pinned headless Chromium started by `tests/run-js.py`, the tool
chosen in stSoftwareAU/NEAT-AI-Explore#703. `helpers/server.ts`,
`tests/find-deno.sh` and `tests/test-deno-path-resolution.sh` are deleted. The
Deno crash count in `run.sh` stays, as the issue asks.

What remains is one fully green `quality.sh` run on a machine without Deno and
without this sandbox's push guard, which stops four unrelated git suites. No
pull-request workflow runs `quality.sh`, so merging will not show it.

Part of #229

## Spec

### Intent and Rationale

- The assertions did not change, only how the JavaScript is started, so each check still proves what it proved before.
- A check runs in a Web Worker inside Chromium, not in a page: the checks supply their own `document` and `window`, which a page refuses.

### Essential Design Decisions

- The browser is `$CHROMIUM_PATH`, else the copy `helpers/install-chromium.sh` installs. An unpinned browser on `PATH` is never picked up, because the decision asks for a pinned one.
- Assumption: a missing browser fails the check and names the install command, as a missing Deno did, rather than starting a large download inside the gate.
- A check can read only its arguments and its own directory, and cannot reach the network. Deno's flags gave the same limits.
- `helpers/server.py` differs from the old server on purpose: a port that is not a number is refused instead of becoming 8000, symlinks and encoded `..` leading out of `docs/` get 404, and the per-request debug text is gone.

### Undiscoverable Facts

- Intent revalidation: unverified — reviewed Develop@020fdafa20f3 — since 2026-12-27T02:35:49Z (issue opened). Classification: **actionable**. I listed the commits since then to `tests`, `helpers`, `quality.sh`, `run.sh`, `docs/dashboard.js`, `.github` and `INTENT.md` through the API: only 2bf4ef8220 (#228) touched them, and it added the Deno install step replaced here.
- The owner recorded the decision on stSoftwareAU/NEAT-AI-Explore#703 on 29 December 2026 (UTC) and closed it.
- The browser download host is blocked here, so the real download has not been run. The hashes are copied from ones already in use: Linux 161.0.8219.4 from VibeCoder's `container/Containerfile`, macOS 159.0.8154.112 from GRQ's `worker/shared/ato_pdf_renderer.sh`. That is why the versions differ.
- `tests/test-network-first.sh` runs under Node, not Deno, so it is unchanged.

## Evidence

```mermaid
flowchart LR
    T[tests/test-*.sh] --> R[tests/run-js.py]
    R -->|serves the check on 127.0.0.1| C[Headless Chromium<br/>Web Worker]
    C -->|output and exit status| R
    R --> T
```

**Each check against its fault.** Each fault was put into two throwaway trees:
the base commit, running Deno, and this branch, running Chromium. In all 37
suites both exited 1 with identical FAIL lines.

| Suite | Fault | FAIL lines in each |
| --- | --- | --- |
| `tests/test-critical-vs-warning.sh` | a stale user hides the host's own heartbeat | 1 |
| `tests/test-dark-mode-host-cards.sh` | MIA card has no dark surface | 2 |
| `tests/test-dark-mode-table.sh` | tables have no dark rule | 1 |
| `tests/test-decoration-stacking.sh` | MIA decoration paints over the badge | 1 |
| `tests/test-disk-hysteresis.sh` | hysteresis band ignored | 3 |
| `tests/test-disk-warning-message.sh` | band message claims the threshold was crossed | 2 |
| `tests/test-escape-html.sh` | `<` not escaped | 2 |
| `tests/test-xss-prevention.sh` | `<` not escaped | 6 |
| `tests/test-feed-completion-panel.sh` | absent feed reads as healthy | 3 |
| `tests/test-gpu-display.sh` | `unknown` GPU shown as data | 1 |
| `tests/test-holiday-aware-staleness.sh` | holidays accrue staleness | 2 |
| `tests/test-host-status-load.sh` | hostile manifest entry is fetched | 1 |
| `tests/test-idle-worker-detection.sh` | idle workers missed | 2 |
| `tests/test-log-button-fix.sh` | second user lost | 2 |
| `tests/test-log-viewer-classification.sh` | directory listing flagged (fault in the test's own copy) | 5 |
| `tests/test-memory-monitor-exclusion.sh` | MemoryMonitor flagged (fault in the test's own copy) | 1 |
| `tests/test-log-viewer-retention.sh` | eight-day retention | 4 |
| `tests/test-repo-failed-classification.sh` | a failed repo reads as stale | 5 |
| `tests/test-single-log-upload.sh` | generic log name | 3 |
| `tests/test-stale-threshold.sh` | stale threshold equals the heartbeat | 2 |
| `tests/test-stale-user-highlight.sh` | wrong users named | 7 |
| `tests/test-staleness-weekend-thresholds.sh` | explicit thresholds ignored | 3 |
| `tests/test-status-overflow.sh` | hostname wraps instead of truncating | 9 |
| `tests/test-theme-toggle-shape.sh` | square behind the round button | 2 |
| `tests/test-theme-toggle.sh` | tap order changed | 2 |
| `tests/test-thresholds-constants.sh` | disk threshold changed | 1 |
| `tests/test-user-exception-status.sh` | user errors read as ok | 2 |
| `tests/test-vibe-coder-dead-after-8h.sh` | dead worker not declared | 1 |
| `tests/test-vibe-coder-hourly-checkin.sh` | dead worker not declared | 3 |
| `tests/test-vibe-coder-warning-4h.sh` | flagged at 2h | 1 |
| `tests/test-vibe-coder-hooks-failing.sh` | failing hooks not diagnosed | 4 |
| `tests/test-vibe-coder-row-render-order.sh` | rows render before the host records | 2 |
| `tests/test-weekend-aware-repos.sh` | weekends accrue staleness | 3 |
| `tests/test-weekend-grace.sh` | weekends accrue staleness | 6 |
| `tests/test-worker-silent-on-healthy-host.sh` | silent worker not reported | 4 |
| `tests/test-xss-log-viewer.sh` | nothing escaped | 2 |
| `tests/test-xss-simple-html.sh` | nothing escaped | 2 |

Two of them, `tests/test-log-viewer-classification.sh` and
`tests/test-memory-monitor-exclusion.sh`, test a copy of the classifier held in
the test, so a fault in `docs/log-viewer.html` itself would not turn them red.
That was already so.

`tests/hostname-truncation-check.js` changed after that table was made, so
`tests/test-status-overflow.sh` was run again: it still gives 9 FAIL lines.

**Without Deno.** `./quality.sh` ran twice: with `deno` on `PATH` replaced by a
script that records any call, which recorded none, and on the current code with
no `deno` on `PATH`. Each time it exited 1 with 85 of 89 checks passed. The four
that failed also fail on the untouched base commit here:
`tests/test-graceful-failure-recovery.sh`, `tests/test-push-retry.sh`,
`tests/test-repos-push-final-attempt.sh` and `tests/test-repos-push-rebase.sh`.
They push to local fixture repositories, and this session's pre-push guard
refuses that (`[PRE_PUSH_BLOCKED] dependency origin must identify an internal
GitHub repository`). The guard was left in place, so that they pass without it
is inferred, not shown. This branch does not change them.

**The server in a browser.** The real `docs/` loaded through
`helpers/server.sh` with every request answered 200, 26 hosts loaded and the
service worker registered. The Bootstrap CDN is blocked here, so its tooltip
object was stubbed; all 26 host cards then rendered. The HTML changes are
version stamps only, so there is no screenshot.

## Acceptance Criteria

<!-- vibe-spec-review inputs="diff+issue-body" -->

- **met** — Each of the dashboard checks still fails on the fault it was written for. — evidence: the 37-suite table above, with the one checker edited since then run again; `tests/test-run-js.sh` covers faults in the runner — reviewer: met
- **partial** — `quality.sh` passes on a machine without Deno. — evidence: `quality.sh` run with no `deno` on `PATH`: every check that used Deno passed, 85 of 89 overall — reviewer: partial — reason: no fully green run has been shown; this sandbox's push guard stops the other four, and one run on a machine without Deno or the guard would close it
- **unrequested** — version 1.1.34 to 1.1.35 in `run.sh` and the files `update_version.sh` stamps — reviewer: unrequested — reason: README "Version Management" requires it for a code change
- **unrequested** — stricter port and symlink handling, and less logging, in `helpers/server.py` — reviewer: unrequested — reason: the old server let an encoded `..` out of `docs/`, and a mistyped port should not start on another one
- **unrequested** — read and network limits in `tests/run-js.py` — reviewer: unrequested — reason: they keep what Deno's permission flags enforced
- **unrequested** — macOS and Linux arm64 builds in `helpers/install-chromium.sh` — reviewer: unrequested — reason: developers and fleet hosts run `quality.sh` on those machines

## Standards Review

<!-- vibe-standards-review inputs="diff+CODING-STANDARDS.md" -->

The repository has no `CODING-STANDARDS.md`, so the reviewer used VibeCoder's
and this repository's README.

- **violation** — signalling a process group that may no longer be ours — evidence: `tests/run-js.py:167` — reason: fixed in this diff
- **violation** — a test that fires a real process-group signal — evidence: `tests/test-run-js.sh:110` — reason: fixed in this diff
- **violation** — the runner's header misstated what a check can read and its exit statuses — evidence: `tests/run-js.py:10` — reason: fixed in this diff
- **violation** — the server checked one path and opened another — evidence: `helpers/server.py:55` — reason: fixed in this diff
- **violation** — failure outcomes with no test (failed download, a browser that does not start, no pinned build, no such script) — evidence: `helpers/install-chromium.sh:68` — reason: fixed in this diff
- **clean** — named tests exist, workflow validator extended with controls, path-confinement tests, stale docs sweep, dead code removed, "what" tests, no timing assertions, host state isolated, macOS portability, fail loud, supply chain, Australian English

## Test Plan

Results are from the final code, except that only the status-overflow fault was
repeated after the last checker edit; each passed unless stated.

- Added `tests/test-run-js.sh`: output, arguments, exit status, syntax errors, stray rejections, timer errors, timeouts, refused reads, refused network, missing or broken browser, and a stopped run leaving no browser.
- Added `tests/test-install-chromium.sh`: failed download, wrong hash, a browser that does not start, a good install, a repeat install, a damaged one, and each platform. `curl` is a stub that exits 22 on failure, as `curl -f` does.
- Added `tests/test-server.sh`: entry pages, content types, `HEAD`, caching, refused paths and a bad port.
- Edited `tests/test-bump-deps-workflow.sh`, test 15: Chromium, not Deno, must be installed before `bump-deps.sh`, with two broken workflows as controls. The checksum it used to look for is now proved by `tests/test-install-chromium.sh`.
- Edited `tests/test-log-viewer-retention.sh`: the body comes back on stdout instead of through a file, still compared byte for byte.
- Edited the other Deno-run suites and their `tests/*-check.js` files only in how the JavaScript is started. All 37 gave the same verdicts as under Deno.
- Deleted `tests/test-deno-path-resolution.sh` with the `tests/find-deno.sh` it tested; finding the browser is covered by `tests/test-run-js.sh`.
- `./quality.sh` with no `deno` on `PATH`: failed here, 85 of 89, for the push-guard reason above.
- Not run: the real browser download, `.github/workflows/bump-deps.yml` on a GitHub runner, and anything on macOS.
