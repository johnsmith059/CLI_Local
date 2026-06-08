#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"

PASS_COUNT=0
FAIL_COUNT=0

pass() {
  echo "[PASS] $1"
  PASS_COUNT=$((PASS_COUNT + 1))
}

fail() {
  echo "[FAIL] $1"
  FAIL_COUNT=$((FAIL_COUNT + 1))
}

if [[ -f "${REPO_ROOT}/.orientation_done" ]]; then
  pass ".orientation_done file exists."
else
  fail "Create .orientation_done in repo root."
fi

if [[ -d "${REPO_ROOT}/modules/00-orientation" ]]; then
  pass "Module directory is accessible."
else
  fail "Cannot find modules/00-orientation."
fi

echo
if [[ "${FAIL_COUNT}" -eq 0 ]]; then
  echo "All checks passed (${PASS_COUNT}/${PASS_COUNT})."
  exit 0
fi

echo "Checks passed: ${PASS_COUNT}"
echo "Checks failed: ${FAIL_COUNT}"
echo "Fix the failed items and run: bash check.sh"
exit 1
