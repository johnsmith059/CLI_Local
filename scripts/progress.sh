#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

status() {
  local marker="$1"
  local label="$2"
  if [[ -f "${REPO_ROOT}/${marker}" ]]; then
    echo "[DONE] ${label}"
  else
    echo "[TODO] ${label}"
  fi
}

echo "Linux CLI Bootcamp Progress"
echo "---------------------------"
status ".orientation_done" "Module 00 - Orientation"
status ".module01_done" "Module 01 - Files and Directories"
status ".module02_done" "Module 02 - View and Search Text"
echo
echo "Tip: run module check scripts to validate each module."
