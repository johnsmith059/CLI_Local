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

check_file() {
  local path="$1"
  local hint="$2"
  if [[ -f "${path}" ]]; then
    pass "${hint}"
  else
    fail "${hint}"
  fi
}

check_file "${REPO_ROOT}/sandbox/workspace/task-1.txt" "task-1.txt exists in workspace."
check_file "${REPO_ROOT}/sandbox/workspace/task-1-copy.txt" "task-1-copy.txt exists in workspace."
check_file "${REPO_ROOT}/sandbox/workspace/readme.md" "notes.md was renamed to readme.md."
check_file "${REPO_ROOT}/sandbox/archive/task-2.txt" "task-2.txt moved to archive."
check_file "${REPO_ROOT}/.module01_done" ".module01_done marker exists."

if [[ ! -d "${REPO_ROOT}/sandbox/workspace/drafts" ]]; then
  pass "drafts directory removed."
else
  fail "Remove sandbox/workspace/drafts."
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
