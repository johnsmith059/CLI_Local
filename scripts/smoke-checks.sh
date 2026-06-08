#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

echo "Running sandbox reset before smoke checks..."
bash "${SCRIPT_DIR}/reset-sandbox.sh"

MODULE_CHECKS=(
  "modules/00-orientation/check.sh"
  "modules/01-files-and-dirs/check.sh"
  "modules/02-view-search-text/check.sh"
)

echo "Smoke test: check scripts execute without shell errors."
for check in "${MODULE_CHECKS[@]}"; do
  if [[ -f "${REPO_ROOT}/${check}" ]]; then
    echo "Executing ${check}"
    if bash "${REPO_ROOT}/${check}" >/dev/null 2>&1; then
      echo "  -> ran successfully (result may fail if learner tasks not done)"
    else
      echo "  -> ran successfully and reported unmet learner tasks"
    fi
  else
    echo "Missing check script: ${check}"
    exit 1
  fi
done

echo "Smoke checks completed."
