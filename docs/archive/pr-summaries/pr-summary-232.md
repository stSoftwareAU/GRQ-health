## Summary

The branch adds a fail-closed `Quality` check after the pull-request job that
runs `./quality.sh`. It passes only when both the upstream job and the test
step succeed. Behavioral tests cover failing, cancelled, skipped and missing
results. The README supplies an administrator command to require this check
without dropping existing ruleset settings.

Both live rulesets still omit `Quality`, so this delivery does not yet make
the suite block merging. The shell login cannot administer the repository;
the connected GitHub app reports administrator permissions but exposes no
ruleset-update tool. The required setting and blocked-merge verification
remain outstanding.

The branch also adds a narrowly scoped Gitleaks exemption for scorer cache
stamps. This retry fixes its loading and adds a real scan regression test.
The base diff includes merged test prerequisites from #231 and #236.

Part of #232

## Spec

### Intent and Rationale

- The remaining enforcement work is a repository setting and live merge-block
  verification. Requiring `Quality` before the base carries its job can leave
  existing pull requests waiting for a context they cannot publish.
- The command now lives in the README, because this file is replaced by each pull request for the issue.

### Essential Design Decisions

- The command updates the milestone ruleset first and stops before the `Develop` ruleset until `Develop` carries the `required-quality` job. Running it again is safe.
- It refuses to write when GitHub hides `bypass_actors`, which it does for a login without administrator access, so a payload that leaves the bypass list out is never sent.
- The Gitleaks workflow must explicitly load `.github/gitleaks.toml`; that
  location is not automatically discovered. The configuration extends all
  default rules and exempts only `generic-api-key` findings whose path is
  `docs/<HOST>/node-scorer.log` and whose line matches the scorer's
  `Fresh scoring reuse key inputs: stamp=<12 lowercase hex> model=` message.
  The stamp identifies cached scoring inputs; it is a content hash rather
  than an authentication credential. Other credential lines remain findings.

### Undiscoverable Facts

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

## Evidence

Workflow, test, documentation and secret-scan configuration changes; no visual
surface changed.

- The README command was extracted from the file and run with a `gh` wrapper that made real reads, supplied a sample `bypass_actors` list where stated, and captured writes instead of sending them:
  - `bypass_actors` hidden, as it is for this login: stopped with `bypass_actors is hidden: use a repository administrator login`, exit 5, nothing written.
  - Sample list supplied, real `Develop` workflow: wrote the milestone payload only, then `Develop does not publish Quality yet: its ruleset was left unchanged`, exit 1.
  - Sample list supplied, `Develop` workflow replaced by this branch's: wrote both payloads, exit 0. Each differed from the live ruleset only by the added `Quality` context from app `15368`; the bypass list was carried through.
- Earlier CI evidence, from draft verification PR #239: with a deliberately failing test, both `quality` and `Quality` failed in [run 52772304365](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52772304365); with the test restored, both passed in [run 52773225830](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52773225830).
- The latest checks on PR #239 report `Quality` as not required.
- The original workflow scan was reproduced on a fixture commit: a scorer
  stamp alone failed with `generic-api-key` because the configuration was
  ignored. The scan now explicitly loads the exemption; its regression test
  reports another `generic-api-key` in the same log.
- The merged #231 tests execute the real log viewer renderer through a shared
  script extractor. The #236 prerequisite replaces a changing published log
  with an embedded scanner fixture. These prerequisite changes are present
  in the base diff and are not new work in this retry.

## Acceptance Criteria

<!-- vibe-spec-review inputs="diff+issue-body" -->

- **partial** — On every pull request, a required Quality CI check must run `./quality.sh`. — evidence: `.github/workflows/quality.yml`, `tests/test-quality-workflow.sh` and live ruleset reads — reviewer: partial — reason: the unfiltered pull-request workflow runs the suite, but neither ruleset requires `Quality`.
- **partial** — A failing test must make that check fail and block merging; a missing or skipped quality run must not satisfy the merge gate. — evidence: `tests/test-quality-workflow.sh` and PR #239 run `52772304365` — reviewer: partial — reason: failing, missing, skipped and cancelled results fail the gate, but the repository does not enforce it for merging.
- **partial** — Verify this with a pull request containing a deliberately failing test. — evidence: PR #239, failed run `52772304365` and restored passing run `52773225830` — reviewer: partial — reason: both checks failed on the deliberate failure, but a non-draft, up-to-date pull request blocked by required `Quality` has not been observed.
- **unrequested** — Gitleaks cache-stamp exemption and its regression test. — reviewer: unrequested — reason: the false positive was encountered during this issue; the pre-PR verifier requires the exemption to be loaded, tested and disclosed.
- **unrequested** — Merged log-viewer and scanner test prerequisites from #231 and #236. — reviewer: unrequested — reason: inherited from the milestone branch and needed to run the shared quality suite reliably.

## Standards Review

<!-- vibe-standards-review inputs="diff+CODING-STANDARDS.md" -->

No `CODING-STANDARDS.md` exists in this repository; the Standards reviewer
checked the README conventions and `SECURITY.md`, then re-reviewed the final
code and updated disclosure.

- **violation** — SECURITY.md requires a false-positive rule exemption to be explained in the PR. — evidence: `docs/archive/pr-summaries/pr-summary-232.md` — reason: fixed in this diff
- **clean** — README behavior-test and action-pinning conventions; bounded read-only Quality/Gitleaks jobs, scoped default-preserving exemption and six real committed-fixture scans.

## Test Plan

- `tests/test-quality-workflow.sh < /dev/null`: passed all 50 behavioral and
  control assertions in this retry, also independently run by the Spec reviewer.
- `tests/gitleaks-config.sh < /dev/null`: passed six actual-scan fixture cases,
  independently repeated by both reviewers. The workflow runs this helper
  after installing Gitleaks; it is separate from `quality.sh` so the suite does
  not acquire a local Gitleaks requirement. Stamp-only commits pass; another
  credential in the same log, nonmatching paths and another rule still fail.
- Local Gitleaks execution used version **8.30.1**. CI remains pinned to
  **8.27.2** and will run the same regression helper. Attempts to download
  8.27.2 locally returned HTTP 403; that version was not executed here.
- Existing Gitleaks workflow/scan-assertion, PR branch-filter/concurrency,
  strict-mode and job-timeout tests passed with stdin from `/dev/null`.
- Shell syntax, ShellCheck and `git diff --check`: passed.
- `markdownlint-cli2` on repository Markdown: passed, 0 issues in 48 files.
- `./quality.sh < /dev/null`: passed, **90 of 90** checks.
- Not done: ruleset updates and a non-draft, up-to-date failing pull request
  blocked by required `Quality`. This retry creates no pull request and pushes
  no branch.
