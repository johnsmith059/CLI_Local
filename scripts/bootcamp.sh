#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

MODULE_LABELS=(
  "Module 00 - Orientation"
  "Module 01 - Files and Directories"
  "Module 02 - View and Search Text"
  "Module 03 - Pipes and Redirection"
  "Module 04 - Permissions and Processes"
  "Module 05 - Mini Project"
)

MODULE_DIRS=(
  "modules/00-orientation"
  "modules/01-files-and-dirs"
  "modules/02-view-search-text"
  "modules/03-pipes-and-redirection"
  "modules/04-permissions-and-processes"
  "modules/05-mini-project"
)

print_header() {
  echo
  echo "Linux CLI Bootcamp Menu"
  echo "======================="
  echo "Repo: ${REPO_ROOT}"
  echo
  echo "Tip: Run this from Ubuntu (WSL), not PowerShell."
}

is_wsl() {
  if [[ -f /proc/version ]] && grep -qi "microsoft" /proc/version; then
    return 0
  fi
  return 1
}

print_environment_note() {
  if is_wsl; then
    echo "Environment: WSL detected."
  else
    echo "Environment: WSL not detected. Some commands may fail outside Ubuntu."
  fi
}

module_doc_path() {
  local module_dir="$1"
  if [[ -f "${REPO_ROOT}/${module_dir}/lesson.md" ]]; then
    echo "${REPO_ROOT}/${module_dir}/lesson.md"
    return
  fi
  if [[ -f "${REPO_ROOT}/${module_dir}/README.md" ]]; then
    echo "${REPO_ROOT}/${module_dir}/README.md"
    return
  fi
  echo ""
}

module_exercises_path() {
  local module_dir="$1"
  if [[ -f "${REPO_ROOT}/${module_dir}/exercises.md" ]]; then
    echo "${REPO_ROOT}/${module_dir}/exercises.md"
    return
  fi
  echo ""
}

view_markdown_file() {
  local file_path="$1"
  if command -v batcat >/dev/null 2>&1; then
    batcat --paging=always --style=plain "${file_path}"
  elif command -v bat >/dev/null 2>&1; then
    bat --paging=always --style=plain "${file_path}"
  elif command -v less >/dev/null 2>&1; then
    "${PAGER:-less}" "${file_path}"
  else
    sed -n '1,120p' "${file_path}"
  fi
}

show_module_files() {
  local module_dir="$1"
  local module_label="$2"
  local abs_module_dir="${REPO_ROOT}/${module_dir}"

  if [[ ! -d "${abs_module_dir}" ]]; then
    echo "Missing module directory: ${module_dir}"
    return
  fi

  echo
  echo "${module_label}"
  echo "Path: ${module_dir}"
  echo "Files:"

  local found=0
  local item=""
  for item in lesson.md exercises.md README.md check.sh; do
    if [[ -f "${abs_module_dir}/${item}" ]]; then
      echo " - ${item}"
      found=1
    fi
  done

  if [[ "${found}" -eq 0 ]]; then
    echo " - (no expected learning files found)"
  fi
}

open_module_doc() {
  local module_dir="$1"
  local module_label="$2"
  local doc
  doc="$(module_doc_path "${module_dir}")"
  local exercises_doc
  exercises_doc="$(module_exercises_path "${module_dir}")"

  echo
  echo "${module_label}"
  echo "Module path: ${module_dir}"

  if [[ -z "${doc}" ]]; then
    echo "No lesson/README file found for this module."
    return
  fi

  echo "Opening: ${doc}"
  echo "Press q to leave the viewer."
  echo

  view_markdown_file "${doc}"

  echo
  echo "Next steps:"
  echo "1) Practice tasks from the module content."
  echo "2) Run module check from this menu when available."

  echo
  echo "What would you like to do next?"
  echo "  1) Open exercises"
  echo "  2) Return to main menu"
  echo "  3) Exit bootcamp app"
  local next_action=""
  read -r -p "Choose an option [1-3]: " next_action

  case "${next_action}" in
    1)
      if [[ -z "${exercises_doc}" ]]; then
        echo "No exercises.md found for this module."
      else
        echo
        echo "Opening: ${exercises_doc}"
        echo "Press q to leave the viewer."
        echo
        view_markdown_file "${exercises_doc}"
      fi
      ;;
    2)
      ;;
    3)
      return 20
      ;;
    *)
      echo "Invalid choice. Returning to main menu."
      ;;
  esac
}

run_module_check() {
  local module_dir="$1"
  local module_label="$2"
  local check_path="${REPO_ROOT}/${module_dir}/check.sh"

  echo
  echo "${module_label}"

  if [[ ! -f "${check_path}" ]]; then
    echo "No check script yet for this module."
    return
  fi

  echo "Running check: ${check_path}"
  (
    cd "${REPO_ROOT}/${module_dir}"
    bash check.sh
  )
}

select_module_index() {
  echo >&2
  echo "Choose a module:" >&2
  local i
  for i in "${!MODULE_LABELS[@]}"; do
    echo "  $((i + 1))) ${MODULE_LABELS[$i]}" >&2
  done
  echo "  0) Cancel" >&2

  local selection=""
  echo -n "Enter choice: " >&2
  read -r selection

  if [[ "${selection}" == "0" ]]; then
    echo "-1"
    return
  fi

  if [[ ! "${selection}" =~ ^[0-9]+$ ]]; then
    echo "-2"
    return
  fi

  local index=$((selection - 1))
  if (( index < 0 || index >= ${#MODULE_LABELS[@]} )); then
    echo "-2"
    return
  fi

  echo "${index}"
}

confirm_reset() {
  local answer=""
  read -r -p "Reset sandbox and clear progress markers? (yes/no): " answer
  if [[ "${answer}" == "yes" ]]; then
    bash "${REPO_ROOT}/scripts/reset-sandbox.sh"
  else
    echo "Reset cancelled."
  fi
}

run_progress() {
  bash "${REPO_ROOT}/scripts/progress.sh"
}

handle_module_action() {
  local action="$1"
  local index
  index="$(select_module_index)"

  if [[ "${index}" == "-1" ]]; then
    echo "Action cancelled."
    return
  fi

  if [[ "${index}" == "-2" ]]; then
    echo "Invalid module choice."
    return
  fi

  local module_dir="${MODULE_DIRS[$index]}"
  local module_label="${MODULE_LABELS[$index]}"

  case "${action}" in
    start)
      open_module_doc "${module_dir}" "${module_label}"
      ;;
    files)
      show_module_files "${module_dir}" "${module_label}"
      ;;
    check)
      run_module_check "${module_dir}" "${module_label}"
      ;;
    *)
      echo "Unknown action: ${action}"
      ;;
  esac
}

main_menu() {
  while true; do
    print_header
    print_environment_note
    echo
    echo "Main Menu"
    echo "  1) Start a module (open lesson/README)"
    echo "  2) Show module files"
    echo "  3) Run module check"
    echo "  4) Show progress"
    echo "  5) Reset sandbox"
    echo "  6) Exit"
    echo

    local choice=""
    read -r -p "Choose an option [1-6]: " choice

    case "${choice}" in
      1)
        if handle_module_action "start"; then
          :
        else
          local action_status=$?
          if [[ "${action_status}" -eq 20 ]]; then
            echo "Good luck with the bootcamp."
            break
          fi
        fi
        ;;
      2) handle_module_action "files" ;;
      3) handle_module_action "check" ;;
      4) run_progress ;;
      5) confirm_reset ;;
      6) echo "Good luck with the bootcamp."; break ;;
      *) echo "Invalid choice. Enter a number from 1 to 6." ;;
    esac

    echo
    read -r -p "Press Enter to return to the menu..." _
  done
}

main_menu
