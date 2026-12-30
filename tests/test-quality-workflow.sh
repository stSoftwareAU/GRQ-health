#!/bin/bash
# Test for Issue #229: .github/workflows/quality.yml shows on every run that
# quality.sh passes on a machine without Deno.
#
# Runs the workflow's own steps in a sandbox where quality.sh and the browser
# installer are stubs, and asserts on what ran and whether the job passed. Each
# control breaks one thing and must be refused for exactly the reasons listed.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Testing Issue #229: the Quality workflow"
echo "========================================"

python3 - "$SCRIPT_DIR/../.github/workflows/quality.yml" <<'PY'
import copy
import re
import subprocess
import sys
import tempfile
from pathlib import Path

import yaml


def run_job(steps, deno=False, broken=None):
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
            if "run" in step and subprocess.run(
                ["/bin/bash", "-e", "-c", step["run"]], cwd=root, env={"PATH": str(root / "bin")},
                stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
            ).returncode:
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
    (job,) = workflow["jobs"].values()
    steps = job["steps"]
    if job["runs-on"] != "ubuntu-latest":
        found.append("it must run on a GitHub-hosted runner")
    # Anything else (an `if`, an `env`, `defaults`, `continue-on-error`) could
    # let the job pass in a way run_job does not see.
    unknown = set(workflow) - {"name", True, "concurrency", "permissions", "jobs"}
    unknown |= set(job) - {"runs-on", "timeout-minutes", "steps"}
    for step in steps:
        unknown |= set(step) - {"name", "uses", "with", "run"}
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
    (job,) = workflow["jobs"].values()
    job["runs-on"] = "self-hosted"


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
        (job,) = workflow["jobs"].values()
        change(workflow, job["steps"])
    actual = problems(workflow)
    if actual == expected:
        print(f"  PASS: {name}: {actual or 'nothing to report'}")
    else:
        failures += 1
        print(f"  FAIL: {name}: expected {expected}, got {actual}")
sys.exit(1 if failures else 0)
PY
