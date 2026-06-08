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

if [[ -f "${REPO_ROOT}/sandbox/results/errors.txt" ]]; then
  if [[ -s "${REPO_ROOT}/sandbox/results/errors.txt" ]]; then
    pass "errors.txt exists and is non-empty."
  else
    fail "errors.txt exists but is empty."
  fi
else
  fail "Create sandbox/results/errors.txt with ERROR lines."
fi

if [[ -f "${REPO_ROOT}/.module02_done" ]]; then
  pass ".module02_done marker exists."
else
  fail "Create .module02_done in repo root."
fi

if grep -q "ERROR" "${REPO_ROOT}/sandbox/results/errors.txt" 2>/dev/null; then
  pass "errors.txt contains ERROR lines."
else
  fail "errors.txt should contain at least one line with ERROR."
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
