## Summary

Replaced the README's description of the required `Quality` check with a command
a repository administrator can run, and steps to prove it blocks a merge. The
workflow itself merged in PR #240. Both rulesets still omit `Quality`, so a
failing suite does not block a merge yet; changing a ruleset needs administrator
access, which the worker's login does not have.

Part of #232

## Spec

### Intent and Rationale

- The only work left on this issue is a repository setting. The command recorded with PR #240 updated both rulesets at once, which would have blocked every pull request into `Develop` whose merge result lacks the `required-quality` job. That job is not on `Develop` yet.
- The command now lives in the README, because this file is replaced by each pull request for the issue.

### Essential Design Decisions

- The command updates the milestone ruleset first and stops before the `Develop` ruleset until `Develop` carries the `required-quality` job. Running it again is safe.
- It refuses to write when GitHub hides `bypass_actors`, which it does for a login without administrator access, so a payload that leaves the bypass list out is never sent.

### Undiscoverable Facts

- Intent revalidation: review — reviewed Develop@da2d258906cf, milestone/229-serve-the-dashboard-and-run-its-script-checks@1eb1aad1bba5 — since 2026-12-29T21:33:49Z (issue opened) — 2 overlapping, 0 cited by an owner, 0 delivered by this issue. Classification: **partially superseded**. PR #230 (`e2563d2d65da`) made the suite run without Deno, PR #233 (`974aaa558379`) added the pull-request workflow and PR #240 (`aceaeb6332d8`) added the fail-closed `Quality` check. No `INTENT.md` exists.
- On 2026-12-30 the worker's login reported `admin: false` and `maintain: false`. Both rulesets listed the same five required checks, without `Quality`. The previous run's writes to them returned HTTP 404; this run did not attempt a write.
- Open pull requests #235 and #237 into `Develop` report a `quality` check but no `Quality` check, which confirms the ordering problem.

## Evidence

Documentation-only change; no visual surface changed.

- The README command was extracted from the file and run with a `gh` wrapper that made real reads, supplied a sample `bypass_actors` list where stated, and captured writes instead of sending them:
  - `bypass_actors` hidden, as it is for this login: stopped with `bypass_actors is hidden: use a repository administrator login`, exit 5, nothing written.
  - Sample list supplied, real `Develop` workflow: wrote the milestone payload only, then `Develop does not publish Quality yet: its ruleset was left unchanged`, exit 1.
  - Sample list supplied, `Develop` workflow replaced by this branch's: wrote both payloads, exit 0. Each differed from the live ruleset only by the added `Quality` context from app `15368`; the bypass list was carried through.
- Earlier CI evidence, from draft verification PR #239: with a deliberately failing test, both `quality` and `Quality` failed in [run 52772304365](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52772304365); with the test restored, both passed in [run 52773225830](https://github.com/stSoftwareAU/GRQ-health/actions/runs/52773225830).
- The latest checks on PR #239 report `Quality` as not required.

## Acceptance Criteria

- **missing** — On every pull request, a required Quality CI check must run `./quality.sh`. — reason: external: a repository administrator must run the command in the README's "Required Quality Check" section. The check already runs on pull requests that carry the workflow; it is not required.
- **missing** — A failing test must make that check fail and block merging; a missing or skipped quality run must not satisfy the merge gate. — reason: external: a failing test already fails the check, but nothing blocks the merge until a repository administrator runs that same command.
- **missing** — Verify this with a pull request containing a deliberately failing test. — reason: external: the failing check was observed on PR #239, but the blocked merge can only be observed after the administrator's change, using the steps in the same README section.

## Test Plan

- No test was added or edited: the change is documentation, and `tests/test-quality-workflow.sh` already covers the workflow's gate.
- `./quality.sh < /dev/null`: passed, 90 of 90 checks.
- `markdownlint-cli2` on the repository's Markdown: 0 issues in 48 files.
- Not done: the command has not been run with an administrator login, and a blocked merge has not been observed.
