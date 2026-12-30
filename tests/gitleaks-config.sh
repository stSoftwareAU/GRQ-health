#!/bin/bash
# Runs after Gitleaks is installed in CI; quality.sh needs no local Gitleaks.
# Exercise the workflow's scan against committed fixtures, without printing keys.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

python3 - "$SCRIPT_DIR/.." <<'PY'
import json
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

import yaml

root = Path(sys.argv[1]).resolve()
workflow = yaml.safe_load((root / ".github/workflows/gitleaks.yml").read_text())
scan = next(step["run"] for step in workflow["jobs"]["gitleaks"]["steps"]
            if step.get("name") == "Run Gitleaks")
stamp = ("2026-12-30T16:41:24.779Z [INFO] [ScoreApp] "
         "Fresh scoring reuse key inputs: stamp=" + "cdab792a0d46"
         + " model=f01073d3a1d6 history=465545bc811e\n")
# Synthetic values assembled only inside temporary repositories, never secrets.
key = "".join(["Q7mN2vR9", "xK4pL8sT", "3wY6zA1c", "B5dE0fGh"])
credential = "api_key = " + key + "\n"
pat = "ghp_" + key + "J6kP"
cases = [
    ("stamp passes", "docs/HOST/node-scorer.log", stamp, set()),
    ("other credential in the same log fails", "docs/HOST/node-scorer.log",
     stamp + credential, {("generic-api-key", 2)}),
    ("other credential on the stamp line fails", "docs/HOST/node-scorer.log",
     stamp.rstrip() + " " + credential, {("generic-api-key", 1)}),
    ("stamp in another log fails", "docs/HOST/other.log", stamp,
     {("generic-api-key", 1)}),
    ("stamp outside docs fails", "logs/HOST/node-scorer.log", stamp,
     {("generic-api-key", 1)}),
    ("stamp in a nested directory fails", "docs/HOST/nested/node-scorer.log", stamp,
     {("generic-api-key", 1)}),
    ("another rule still applies on a stamp line", "docs/HOST/node-scorer.log",
     stamp.rstrip() + " github_token=" + pat + "\n", {("github-pat", 1)}),
]
env = {key: value for key, value in os.environ.items()
       if key not in {"GITLEAKS_CONFIG", "GITLEAKS_CONFIG_TOML", "GIT_DIR", "GIT_WORK_TREE"}}
env["BASE_REF"] = "fixture-base"
for name, path, content, expected in cases:
    with tempfile.TemporaryDirectory(prefix="gitleaks-config-") as tmp:
        repo = Path(tmp)
        (repo / ".github").mkdir()
        shutil.copy(root / ".github/gitleaks.toml", repo / ".github/gitleaks.toml")

        def git(*args):
            subprocess.run(["git", *args], cwd=repo, env=env, check=True,
                           stdin=subprocess.DEVNULL, capture_output=True)

        git("init", "-q")
        git("config", "user.name", "Gitleaks fixture")
        git("config", "user.email", "fixture@example.invalid")
        git("add", ".")
        git("-c", "commit.gpgsign=false", "commit", "-qm", "Base")
        git("update-ref", "refs/remotes/origin/fixture-base", "HEAD")
        log = repo / path
        log.parent.mkdir(parents=True)
        log.write_text(content)
        git("add", ".")
        git("-c", "commit.gpgsign=false", "commit", "-qm", "Fixture")
        run = subprocess.run(
            ["/bin/bash", "-e", "-c", scan + " --report-format json --report-path report.json"],
            cwd=repo, env=env, stdin=subprocess.DEVNULL, capture_output=True, text=True,
        )
        report = repo / "report.json"
        if not report.is_file():
            sys.exit(f"FAIL: {name}: scan produced no report (exit {run.returncode})")
        findings = json.loads(report.read_text())
        actual = {(finding["RuleID"], finding["StartLine"]) for finding in findings}
        if (run.returncode != int(bool(expected)) or actual != expected
                or any(finding["File"] != path for finding in findings)):
            sys.exit(f"FAIL: {name}: exit={run.returncode}, findings={actual}, expected={expected}")
        print(f"PASS: {name}")
PY
