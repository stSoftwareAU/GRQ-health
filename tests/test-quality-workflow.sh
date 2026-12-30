#!/bin/bash
# Tests for the Deno-free quality run and required Quality gate (Issue #232).
#
# Runs the workflow's own steps in a sandbox where quality.sh and the browser
# installer are stubs, and asserts on what ran and whether the job passed. Each
# control breaks one thing and must be refused for exactly the reasons listed.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Testing the Quality workflow and required check"
echo "========================================"

python3 - "$SCRIPT_DIR/../.github/workflows/quality.yml" <<'PY'
import copy
import re
import subprocess
import sys
import tempfile
from pathlib import Path

import yaml


def run_job(steps, deno=False, broken=None, outcomes=None):
    """Run the steps as GitHub does. Returns (passed, what ran, in order)."""
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        log = root / "ran"
        log.touch()
        stubs = {"helpers/install-chromium.sh": "install", "quality.sh": "quality"}
        if deno:
            stubs["bin/deno"] = "deno"
        for path, name in stubs.items():
            stub = root / path
            stub.parent.mkdir(exist_ok=True)
            stub.write_text(f'#!/bin/bash\necho {name} >> "{log}"\nexit {int(name == broken)}\n')
            stub.chmod(0o755)
        passed = True
        for step in steps:
            if "run" not in step:
                continue
            code = subprocess.run(
                ["/bin/bash", "-e", "-c", step["run"]], cwd=root, env={"PATH": str(root / "bin")},
                stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
            ).returncode
            if outcomes is not None and "id" in step:
                outcomes[step["id"]] = "failure" if code else "success"
            if code:
                passed = False
                break
        return passed, log.read_text().split()


def problems(workflow):
    found = []
    # YAML reads the unquoted key `on` as True.
    if workflow[True] != {"pull_request": None}:
        found.append("it must run on every pull request and on nothing else")
    if workflow["permissions"] != {"contents": "read"}:
        found.append("it must only read the repository")
    job = workflow["jobs"]["quality"]
    # Job permissions replace workflow permissions rather than extending them.
    if job.get("permissions", workflow["permissions"]) != {"contents": "read"}:
        found.append("the quality job must only read the repository")
    steps = job["steps"]
    if job["runs-on"] != "ubuntu-latest":
        found.append("it must run on a GitHub-hosted runner")
    # Anything else (an `if`, an `env`, `defaults`, `continue-on-error`) could
    # let the job pass in a way run_job does not see.
    unknown = set(workflow) - {"name", True, "concurrency", "permissions", "jobs"}
    unknown |= set(job) - {"runs-on", "timeout-minutes", "steps", "outputs", "permissions"}
    for step in steps:
        unknown |= set(step) - {"name", "uses", "with", "run", "id"}
    if unknown:
        found.append(f"this test cannot judge {sorted(map(str, unknown))}")
    actions = [step for step in steps if "uses" in step]
    if not all(re.fullmatch(r"[^@]+@[0-9a-f]{40}", step["uses"]) for step in actions):
        found.append("every action must be pinned to a commit")
    if [step.get("with", {}).get("persist-credentials") for step in actions] != [False]:
        found.append("the checkout must leave no credential behind")
    if run_job(steps) != (True, ["install", "quality"]):
        found.append("quality.sh must run once, after the browser is installed")
    if run_job(steps, broken="quality")[0]:
        found.append("a failing quality.sh must fail the job")
    if run_job(steps, broken="install") != (False, ["install"]):
        found.append("a failed browser install must stop the job")
    if run_job(steps, deno=True) != (False, []):
        found.append("a runner with Deno must be refused")
    return found


def find(steps, text):
    return next(i for i, step in enumerate(steps) if text in step.get("run", ""))


def no_deno_check(workflow, steps):
    del steps[find(steps, "command -v deno")]


def quality_first(workflow, steps):
    steps.insert(find(steps, "install-chromium.sh"), steps.pop(find(steps, "./quality.sh")))


def failure_swallowed(workflow, steps):
    steps[find(steps, "./quality.sh")]["run"] += " || true"


def failure_ignored(workflow, steps):
    steps[find(steps, "./quality.sh")]["continue-on-error"] = True


def install_failure_swallowed(workflow, steps):
    steps[find(steps, "install-chromium.sh")]["run"] += " || true"


def push_trigger(workflow, steps):
    workflow[True]["push"] = None


def write_access(workflow, steps):
    workflow["permissions"]["contents"] = "write"


def credentials_kept(workflow, steps):
    del steps[0]["with"]


def moving_tag(workflow, steps):
    steps[0]["uses"] = "actions/checkout@v7"


def another_shell(workflow, steps):
    workflow["defaults"] = {"run": {"shell": "true {0}"}}


def own_machine(workflow, steps):
    job = workflow["jobs"]["quality"]
    job["runs-on"] = "self-hosted"


def gate_result(workflow, result="success", outcome="success"):
    """Run the gate's shell with documented needs/steps expression values."""
    gate = workflow["jobs"].get("required-quality")
    if gate is None:
        return "missing", "Quality gate is missing"
    if gate.get("needs") != "quality" or gate.get("if") != "${{ always() }}":
        return "invalid", "Quality must run even when its dependency is skipped"
    if gate.get("name") != "Quality":
        return "invalid", "the required context must be Quality"
    if (gate.get("runs-on") != "ubuntu-latest" or
            gate.get("permissions") != {"contents": "read"} or
            not 0 < gate.get("timeout-minutes", 0) <= 15):
        return "invalid", "Quality needs a bounded, read-only GitHub runner"
    if set(gate) - {"name", "needs", "if", "runs-on", "permissions", "timeout-minutes", "steps"}:
        return "invalid", "unsupported Quality job setting"
    values = {
        "${{ needs.quality.result }}": result,
        "${{ needs.quality.outputs.quality-result }}": outcome,
    }
    steps = gate.get("steps", [])
    if not steps:
        return "invalid", "Quality must execute its gate"
    for step in steps:
        if set(step) - {"name", "run", "env"} or "run" not in step:
            return "invalid", "unsupported Quality step setting"
        env = {key: values.get(value, value) for key, value in step.get("env", {}).items()}
        run = subprocess.run(["/bin/bash", "-e", "-c", step["run"]], env=env,
                             stdin=subprocess.DEVNULL, capture_output=True, text=True)
        if run.returncode:
            return "failure", run.stdout + run.stderr
    return "success", ""


def workflow_gate(workflow, broken=None):
    outcomes = {}
    passed, ran = run_job(workflow["jobs"]["quality"]["steps"], broken=broken, outcomes=outcomes)
    outputs = workflow["jobs"]["quality"].get("outputs", {})
    # GitHub evaluates a missing step outcome/output as an empty string.
    outcome = ""
    for step_id, value in outcomes.items():
        if outputs.get("quality-result") == "${{ steps." + step_id + ".outcome }}":
            outcome = value
    return gate_result(workflow, "success" if passed else "failure", outcome)[0], ran


path = Path(sys.argv[1])
if not path.is_file():
    sys.exit(f"  FAIL: {path.name} is missing")
real = yaml.safe_load(path.read_text())

failures = 0
for name, change, expected in (
    ("the workflow", None, []),
    ("control: no Deno check", no_deno_check, ["a runner with Deno must be refused"]),
    ("control: quality.sh before the browser", quality_first,
     ["quality.sh must run once, after the browser is installed", "a failed browser install must stop the job"]),
    ("control: failure swallowed", failure_swallowed, ["a failing quality.sh must fail the job"]),
    ("control: failure ignored", failure_ignored, ["this test cannot judge ['continue-on-error']"]),
    ("control: install failure swallowed", install_failure_swallowed, ["a failed browser install must stop the job"]),
    ("control: push trigger", push_trigger, ["it must run on every pull request and on nothing else"]),
    ("control: write access", write_access, ["it must only read the repository"]),
    ("control: credentials kept", credentials_kept, ["the checkout must leave no credential behind"]),
    ("control: moving tag", moving_tag, ["every action must be pinned to a commit"]),
    ("control: another shell", another_shell, ["this test cannot judge ['defaults']"]),
    ("control: our own machine", own_machine, ["it must run on a GitHub-hosted runner"]),
):
    workflow = copy.deepcopy(real)
    if change:
        job = workflow["jobs"]["quality"]
        change(workflow, job["steps"])
    actual = problems(workflow)
    if actual == expected:
        print(f"  PASS: {name}: {actual or 'nothing to report'}")
    else:
        failures += 1
        print(f"  FAIL: {name}: expected {expected}, got {actual}")


def check(name, actual, expected):
    global failures
    if actual == expected:
        print(f"  PASS: {name}")
    else:
        failures += 1
        print(f"  FAIL: {name}: expected {expected!r}, got {actual!r}")


for name, permissions, expected in (
    ("inherited read-only permissions", None, []),
    ("explicit read-only job permissions", {"contents": "read"}, []),
    ("writable contents override", {"contents": "write"}, ["the quality job must only read the repository"]),
    ("write-all job permissions", "write-all", ["the quality job must only read the repository"]),
    ("another writable scope", {"contents": "read", "issues": "write"},
     ["the quality job must only read the repository"]),
):
    changed = copy.deepcopy(real)
    if permissions is None:
        changed["jobs"]["quality"].pop("permissions", None)
    else:
        changed["jobs"]["quality"]["permissions"] = permissions
    check(name, problems(changed), expected)


check("successful tests pass Quality", workflow_gate(real), ("success", ["install", "quality"]))
check("failing tests fail Quality", workflow_gate(real, broken="quality"), ("failure", ["install", "quality"]))
check("installer failure fails Quality", workflow_gate(real, broken="install"), ("failure", ["install"]))
missing = copy.deepcopy(real)
del missing["jobs"]["quality"]["steps"][find(missing["jobs"]["quality"]["steps"], "./quality.sh")]
check("missing quality execution fails Quality", workflow_gate(missing), ("failure", ["install"]))
missing_output = copy.deepcopy(real)
missing_output["jobs"]["quality"]["outputs"] = {}
check("missing quality output fails Quality", workflow_gate(missing_output)[0], "failure")

# YAML layout does not change which command executes; comments and echoing a
# command must not count as executing it.
missing_command = ["quality.sh must run once, after the browser is installed",
                   "a failing quality.sh must fail the job"]
for name, command, expected in (
    ("block scalar and comment block", "./quality.sh < /dev/null", []),
    ("commented-out command", "# ./quality.sh < /dev/null\ntrue", missing_command),
    ("command inside a string", 'echo "./quality.sh < /dev/null"', missing_command),
    ("disabled command", "if false; then ./quality.sh < /dev/null; fi", missing_command),
):
    text = path.read_text().replace(
        "        run: ./quality.sh < /dev/null",
        "        # First comment\n        # Second comment\n        run: |\n" +
        "\n".join("          " + line for line in command.splitlines()),
    )
    check(name, problems(yaml.safe_load(text)), expected)

for result, outcome in (("success", "success"), ("failure", "success"), ("cancelled", "success"),
                        ("skipped", ""), ("success", "skipped"), ("success", "failure"),
                        ("success", "cancelled"), ("success", "")):
    actual, diagnostic = gate_result(real, result, outcome)
    expected = "success" if result == outcome == "success" else "failure"
    check(f"job={result}, tests={outcome!r}", actual, expected)
    if expected == "failure":
        check("refusal names both observed outcomes",
              f"job={result}, tests={outcome}" in diagnostic, True)

if "required-quality" in real["jobs"]:
    for setting, value, reason in (
        ("if", None, "Quality must run even when its dependency is skipped"),
        ("if", "${{ success() }}", "Quality must run even when its dependency is skipped"),
        ("needs", [], "Quality must run even when its dependency is skipped"),
        ("name", "renamed", "the required context must be Quality"),
        ("continue-on-error", True, "unsupported Quality job setting"),
        ("permissions", {"contents": "write"}, "Quality needs a bounded, read-only GitHub runner"),
        ("timeout-minutes", 0, "Quality needs a bounded, read-only GitHub runner"),
        ("steps", [], "Quality must execute its gate"),
        ("steps", [{"uses": "unhandled/action@v1"}], "unsupported Quality step setting"),
    ):
        changed = copy.deepcopy(real)
        changed["jobs"]["required-quality"][setting] = value
        check(f"unsafe gate setting {setting}={value!r}", gate_result(changed), ("invalid", reason))

sys.exit(1 if failures else 0)
PY
