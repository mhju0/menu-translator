#!/usr/bin/env bash
# Single verify entry point. --fast skips the production frontend build.
# No test suite or lint config exists yet: checks are typecheck, Python compile, and build.
set -euo pipefail
cd "$(dirname "$0")/.."

FAST=0
for a in "$@"; do
  case "$a" in
    --fast) FAST=1 ;;
    *) echo "usage: scripts/check.sh [--fast]" >&2; exit 2 ;;
  esac
done

trap 'rc=$?; [ "$rc" -eq 0 ] || echo "GATE: FAIL"' EXIT

run() { echo "==> $*"; "$@"; }

PY=python3
[ -x backend/.venv/bin/python ] && PY=backend/.venv/bin/python
run "$PY" -m compileall -q backend/app
(cd frontend && run npx tsc --noEmit)
if [ "$FAST" -eq 0 ]; then
  (cd frontend && run npm run build)
fi

echo "GATE: PASS"
