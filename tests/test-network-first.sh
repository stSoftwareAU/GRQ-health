#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
node --test tests/network-first.test.cjs
