#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
PROJECT_ROOT="${1:-}"

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
  cat <<'USAGE'
Usage:
  ./scripts/setup_attachment_stack.sh [TARGET_PROJECT_ROOT]

Install parse dependencies into current environment and run a sanity check for OCR.

Arguments:
  PROJECT_ROOT   Optional path to the target Busy/Pillowfort checkout.
                 Defaults to this repository folder when omitted.

Examples:
  ./scripts/setup_attachment_stack.sh
  ./scripts/setup_attachment_stack.sh /home/lynn/projects/busy-38-ongoing
USAGE
  exit 0
fi

REQ_FILE="${REPO_ROOT}/requirements.txt"

if [[ -n "${PROJECT_ROOT}" ]]; then
  if [[ ! -d "${PROJECT_ROOT}" ]]; then
    echo "Target project root does not exist: ${PROJECT_ROOT}" >&2
    exit 1
  fi
  if [[ ! -d "${PROJECT_ROOT}/core/attachments" ]]; then
    echo "Target project root is missing attachment intake module: ${PROJECT_ROOT}/core/attachments" >&2
    exit 1
  fi
fi

if [[ -z "${REQ_FILE}" || ! -f "${REQ_FILE}" ]]; then
  echo "Requirements file not found: ${REQ_FILE}" >&2
  exit 1
fi

if [[ -n "${VIRTUAL_ENV:-}" && -x "${VIRTUAL_ENV}/bin/python" ]]; then
  PYTHON_BIN="${VIRTUAL_ENV}/bin/python"
else
  PYTHON_BIN="$(command -v python3)"
fi

if [[ ! -x "${PYTHON_BIN}" ]]; then
  echo "Python executable not found" >&2
  exit 1
fi

"${PYTHON_BIN}" -m pip install -r "${REQ_FILE}"

if command -v tesseract >/dev/null 2>&1; then
  echo "✔ tesseract binary detected."
else
  echo "⚠ tesseract binary not installed. Install with your OS package manager (e.g. apt install tesseract-ocr)."
fi

echo "Attachment parsing stack installed."
