#!/bin/bash
# Test for Issue #109: Markdown Lint workflow
# Verifies that .github/workflows/markdown-lint.yml exists, is valid YAML,
# and is wired up correctly (pull_request-only trigger — no push trigger per
# Issue #159, read-only permissions, markdownlint-cli2 install + run steps,
# SHA-pinned actions).

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKFLOW_FILE="$SCRIPT_DIR/../.github/workflows/markdown-lint.yml"

echo "Testing Issue #109: Markdown Lint workflow"
echo "=========================================="
echo ""

PASS_COUNT=0
FAIL_COUNT=0

pass_test() { echo "  PASS: $1"; PASS_COUNT=$((PASS_COUNT + 1)); }
fail_test() { echo "  FAIL: $1"; FAIL_COUNT=$((FAIL_COUNT + 1)); }

# Test 1: workflow file exists
if [ -f "$WORKFLOW_FILE" ]; then
    pass_test "markdown-lint.yml exists at .github/workflows/markdown-lint.yml"
else
    fail_test "markdown-lint.yml is missing from .github/workflows/"
    echo ""
    echo "Results: $PASS_COUNT passed, $FAIL_COUNT failed"
    exit 1
fi

# Test 2: valid YAML
if python3 -c "import yaml,sys; yaml.safe_load(open('$WORKFLOW_FILE'))" 2>/dev/null; then
    pass_test "markdown-lint.yml is valid YAML"
else
    fail_test "markdown-lint.yml has YAML syntax errors"
fi

# Helper that reads YAML directly (PyYAML parses bare `on:` as boolean True).
run_yaml() {
    local code="$1"
    python3 - "$WORKFLOW_FILE" <<PYEOF
import yaml, sys
wf = yaml.safe_load(open(sys.argv[1]))
on = wf.get('on')
if on is None:
    on = wf.get(True)
$code
PYEOF
}

# Test 3: name set to "Markdown Lint"
NAME=$(run_yaml "print(wf.get('name',''))")
if [ "$NAME" = "Markdown Lint" ]; then
    pass_test "Workflow name is 'Markdown Lint'"
else
    fail_test "Workflow name is '$NAME', expected 'Markdown Lint'"
fi

# Test 4: pull_request trigger present
HAS_PR=$(run_yaml "print('yes' if isinstance(on, dict) and 'pull_request' in on else 'no')")
if [ "$HAS_PR" = "yes" ]; then
    pass_test "Workflow triggers on pull_request"
else
    fail_test "Workflow is missing pull_request trigger"
fi

# Test 4b: push trigger is absent — workflow runs on pull_request only (Issue #159)
HAS_PUSH=$(run_yaml "print('yes' if isinstance(on, dict) and 'push' in on else 'no')")
if [ "$HAS_PUSH" = "no" ]; then
    pass_test "Workflow has no push trigger (pull_request only)"
else
    fail_test "Workflow still has a push trigger; expected pull_request only"
fi

# Test 5: top-level permissions are read-only (contents: read)
PERM=$(run_yaml "print((wf.get('permissions') or {}).get('contents',''))")
if [ "$PERM" = "read" ]; then
    pass_test "Top-level permissions grant contents: read"
else
    fail_test "Expected permissions.contents = 'read', got '$PERM'"
fi

# Test 6: markdownlint job exists and runs on ubuntu-latest
JOB_RUNS_ON=$(run_yaml "print(((wf.get('jobs') or {}).get('markdownlint') or {}).get('runs-on',''))")
if [ "$JOB_RUNS_ON" = "ubuntu-latest" ]; then
    pass_test "markdownlint job runs on ubuntu-latest"
else
    fail_test "markdownlint job runs-on is '$JOB_RUNS_ON', expected ubuntu-latest"
fi

# Test 7: setup-node step is present
HAS_SETUP_NODE=$(run_yaml "
steps=((wf.get('jobs') or {}).get('markdownlint') or {}).get('steps') or []
print('yes' if any('actions/setup-node' in str(s.get('uses','')) for s in steps) else 'no')
")
if [ "$HAS_SETUP_NODE" = "yes" ]; then
    pass_test "actions/setup-node step is present"
else
    fail_test "Missing actions/setup-node step"
fi

# Test 7b: Node is pinned to an exact release at or above its line's patched
# floor (Issue #226).
NODE_PIN=$(run_yaml "
import re
FLOORS={22: (22,24,0), 24: (24,24,0), 26: (26,15,1)}
steps=((wf.get('jobs') or {}).get('markdownlint') or {}).get('steps') or []
pins=[str((s.get('with') or {}).get('node-version','')) for s in steps if 'actions/setup-node' in str(s.get('uses',''))]
def patched(pin):
    match=re.fullmatch(r'([0-9]+)[.]([0-9]+)[.]([0-9]+)', pin)
    version=tuple(int(part) for part in match.groups()) if match else (0,)
    return version[0] in FLOORS and version >= FLOORS[version[0]]
print(pins[0] if len(pins) == 1 and patched(pins[0]) else 'rejected: %s' % pins)
")
case "$NODE_PIN" in
    rejected:*) fail_test "node-version must be one exact patched release, $NODE_PIN" ;;
    *) pass_test "Node is pinned to exact patched release $NODE_PIN" ;;
esac

# Test 7c: the step directly after setup-node asserts that pin, so nothing is
# installed or linted on an unexpected Node (Issue #226).
NODE_ASSERTION=$(run_yaml "
steps=((wf.get('jobs') or {}).get('markdownlint') or {}).get('steps') or []
after=[steps[i+1] for i, s in enumerate(steps[:-1]) if 'actions/setup-node' in str(s.get('uses',''))]
print(after[0].get('run','') if after and not {'if','continue-on-error'} & set(after[0]) else '')
")
# shellcheck disable=SC2016 # the workflow holds this command unexpanded
EXPECTED_ASSERTION='test "$(node --version)" = "v'"$NODE_PIN"'"'
if [ "$NODE_ASSERTION" = "$EXPECTED_ASSERTION" ]; then
    pass_test "The step after setup-node asserts the pinned Node"
else
    fail_test "The step after setup-node must run '$EXPECTED_ASSERTION', got '$NODE_ASSERTION'"
fi

# Test 8: install + run markdownlint-cli2 steps are present
HAS_INSTALL=$(run_yaml "
steps=((wf.get('jobs') or {}).get('markdownlint') or {}).get('steps') or []
print('yes' if any('markdownlint-cli2' in str(s.get('run','')) and 'install' in str(s.get('run','')) for s in steps) else 'no')
")
if [ "$HAS_INSTALL" = "yes" ]; then
    pass_test "markdownlint-cli2 install step present"
else
    fail_test "Missing markdownlint-cli2 install step"
fi

HAS_RUN=$(run_yaml "
steps=((wf.get('jobs') or {}).get('markdownlint') or {}).get('steps') or []
ok=False
for s in steps:
    run=str(s.get('run',''))
    if 'markdownlint-cli2' in run and 'install' not in run:
        ok=True
        break
print('yes' if ok else 'no')
")
if [ "$HAS_RUN" = "yes" ]; then
    pass_test "markdownlint-cli2 run step present"
else
    fail_test "Missing markdownlint-cli2 run step"
fi

# Test 9: every `uses:` reference is pinned to a 40-char commit SHA, not a tag
UNPINNED=$(grep -E '^\s*-?\s*uses:\s*' "$WORKFLOW_FILE" | grep -vE '@[0-9a-f]{40}(\s|$)' || true)
if [ -z "$UNPINNED" ]; then
    pass_test "All uses: references are pinned to 40-char commit SHAs"
else
    fail_test "Unpinned actions found:"
    echo "$UNPINNED" | sed 's/^/    /'
fi

# Test 10: a markdownlint config exists at the repo root so the lint passes
CONFIG_FILE="$SCRIPT_DIR/../.markdownlint-cli2.jsonc"
if [ -f "$CONFIG_FILE" ]; then
    pass_test ".markdownlint-cli2.jsonc config exists at repo root"
else
    fail_test ".markdownlint-cli2.jsonc config is missing"
fi

# Test 11: running markdownlint-cli2 locally against the repo passes (if installed)
if command -v markdownlint-cli2 >/dev/null 2>&1; then
    cd "$SCRIPT_DIR/.." || exit 1
    # A fresh file: a fixed /tmp name left by another user cannot be overwritten.
    LINT_LOG="$(mktemp)"
    PROBE_DIR="$(mktemp -d)"
    trap 'rm -rf "$LINT_LOG" "$PROBE_DIR"' EXIT
    if markdownlint-cli2 >"$LINT_LOG" 2>&1 < /dev/null; then
        pass_test "markdownlint-cli2 passes against current repo content"
    else
        fail_test "markdownlint-cli2 reports issues:"
        sed 's/^/    /' "$LINT_LOG" | tail -20
    fi

    # Test 12: the config skips Markdown that tools keep under .git/, not the rest
    cp "$CONFIG_FILE" "$PROBE_DIR/"
    mkdir -p "$PROBE_DIR/.git/cache"
    printf '# Title\n\nSpaces * inside * emphasis.\n' > "$PROBE_DIR/.git/cache/bad.md"
    IGNORED=0
    (cd "$PROBE_DIR" && markdownlint-cli2) >"$LINT_LOG" 2>&1 < /dev/null || IGNORED=$?
    cp "$PROBE_DIR/.git/cache/bad.md" "$PROBE_DIR/bad.md"
    LINTED=0
    (cd "$PROBE_DIR" && markdownlint-cli2) >"$LINT_LOG" 2>&1 < /dev/null || LINTED=$?
    if [ "$IGNORED" -eq 0 ] && [ "$LINTED" -eq 1 ] && grep -q '^bad\.md:' "$LINT_LOG" &&
        ! grep -q '^\.git/' "$LINT_LOG"; then
        pass_test "markdownlint-cli2 skips .git/ and still lints repository files"
    else
        fail_test "Expected .git/ skipped and bad.md reported (exits $IGNORED, $LINTED)"
        sed 's/^/    /' "$LINT_LOG" | tail -20
    fi
else
    echo "  SKIP: markdownlint-cli2 not installed locally"
fi

echo ""
echo "Results: $PASS_COUNT passed, $FAIL_COUNT failed"

if [ "$FAIL_COUNT" -gt 0 ]; then
    exit 1
fi
