## Summary

Both classification suites execute `processLogContent` from
`docs/log-viewer.html` and assert rendered line classes. The copied classifiers
are deleted, and the XSS suite shares its script extractor with them.
MemoryMonitor cases now include error and emoji signals with genuine-issue
controls. Closes #231.

The classification helper receives the JavaScript runner as an explicit
argument, so ShellCheck sees both suites use their configured runner.

The branch also carries the existing test-only prerequisite from PR #237 to
remove a live-host-log dependency that made the quality gate fail (#236).

## Spec

### Intent and Rationale

- A copied classifier can pass while the page regresses. Executing the page's
  inline script connects the existing cases to the renderer being protected.
- Reuse the XSS extraction approach and keep the existing classification cases
  and MemoryMonitor scanner checks.

### Essential Design Decisions

- Normal lines have no classification class: expect an empty string, rather
  than the copied classifier's invented `normal` result.
- The shared helper supplies an empty file parameter to avoid loading a log,
  then calls the real renderer and reads its returned opening tag's class.
- The runner's HOME-cache regression still requires both MemoryMonitor halves
  to complete; its expected count rises from 10 to 15.
- Reuse PR #237's scanner fixture change verbatim from commit
  `4d5081c9414a8abf8b24bb019b8360a6880395ad` as a separate prerequisite commit.
  Production classification behaviour is unchanged.

### Undiscoverable Facts

- Intent revalidation: review — reviewed Develop@97d8b378d235, milestone/229-serve-the-dashboard-and-run-its-script-checks@ede09aa5cd50 — since 2026-12-29T21:33:47Z (issue opened) — 2 overlapping, 0 cited by an owner, 0 delivered by this issue — INCOMPLETE: `test-log-viewer-classification.sh` is named without a directory and is not a file at the root of Develop or milestone/229-serve-the-dashboard-and-run-its-script-checks, so it was not checked
- Classification: **actionable**. Completed API checks for
  `tests/test-log-viewer-classification.sh`, `tests/test-memory-monitor-exclusion.sh`,
  `tests/test-xss-log-viewer.sh`, `docs/log-viewer.html` and `INTENT.md` on both
  branches, now at `97d8b378d235`. Only `e2563d2d65da` overlaps; its relevant
  patches and PR #230 change the runner but leave both copied classifiers.
  `INTENT.md` is absent on both branches (HTTP 404).
- The first full gate passed 88 of 90 checks. It exposed the runner's outdated
  count and the unchanged scanner test reading a genuine stage failure from
  `docs/GRQ-24/node-sloth.log`. The existing #236 and PR #237 cover that fault;
  importing the fixture fix and updating the count made the full gate pass.

## Evidence

- #231: Log classification tests check their own copy of the classifier, not docs/log-viewer.html.
- #236: Quality check fails on every pull request while GRQ-24 has a real failure.
- Prerequisite: [PR #237](https://github.com/stSoftwareAU/GRQ-health/pull/237),
  “Keep the log lines for the error-scan test in the test itself (#236)”.
- Test infrastructure and documentation only; validation used the real renderer
  in headless Chromium through `tests/run-js.py`.

```mermaid
flowchart LR
    S[Classification suites] --> H[Shared script extractor]
    X[XSS suite] --> H
    H --> P[Real log viewer inline script]
    P --> R[Rendered HTML]
    R --> A[Class and escaping assertions]
```

## Test Plan

- `tests/test-log-viewer-classification.sh < /dev/null`: **passed**, 19 cases.
  Retains operational messages, discovery errors, genuine errors, warnings,
  JavaScript/C stack traces, failure emoji and directory-listing controls.
  Only the system under test and the representation of normal lines change.
- `tests/test-memory-monitor-exclusion.sh < /dev/null`: **passed**, 15 cases.
  Keeps the five scanner assertions and five existing classification cases;
  adds MemoryMonitor ERROR, failure emoji and warning emoji cases plus genuine
  emoji controls. Existing WARNING and genuine ERROR controls remain.
- `tests/test-xss-log-viewer.sh < /dev/null`: **passed**, three cases. Only
  extraction is shared; error escaping, success escaping and actual success
  rendering assertions remain.
- `tests/test-run-js.sh < /dev/null`: **passed**, including the HOME-cache
  regression with both MemoryMonitor halves and the updated 15-result total.
- `tests/test-scan-log-errors.sh < /dev/null`: **passed**, six cases. PR #237
  replaces the changing published-log assertion and missing-file skip with an
  embedded missing-cache/retried-push fixture; genuine-error controls remain.
- The renderer already implements both exclusions. These are tests protecting
  existing behaviour and pass against unchanged base production code; no
  production classification failure was reproduced or claimed.
- `bash -n`, `shellcheck -S warning` on the changed shell files and
  `git diff --check`: **passed**.
- CI repair for PR #238: `shellcheck -S warning
  tests/test-log-viewer-classification.sh tests/test-memory-monitor-exclusion.sh`
  reproduced SC2034 on both `RUN_JS` assignments. Passing the runner explicitly
  to the shared helper clears both warnings; all 19 classification and 15
  MemoryMonitor cases still pass with unchanged assertions.
- Targeted `markdownlint-cli2 --no-globs` on README and this summary: **passed**.
- CI repair: `timeout 1050 ./quality.sh < /dev/null`: **failed**, 89 of 90
  checks passed. All named suites and repository-wide ShellCheck passed.
  `test-markdown-lint` reports MD037 in worker-generated Graft Markdown under
  `.git/worktrees/GRQ-health1/graft/`; no repository lint exclusions were added.
  Targeted Markdown lint on this summary passed.

## Merge verification

GitHub CI and routine independent review remain pending.

## Not checked and remaining risks

macOS execution was not checked. The unrelated worker-generated Markdown
failure remains; GitHub CI has not yet verified the repair.
