#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="${SCRIPT_DIR}/src/skills"

# Synchronization targets
CODEX_PROJECT_TARGET="${SCRIPT_DIR}/.codex/skills"
CODEX_HOME_TARGET="${HOME}/.codex/skills"
ANTIGRAVITY_PROJECT_TARGET="${SCRIPT_DIR}/.agent/skills"
ANTIGRAVITY_HOME_TARGET="${HOME}/.gemini/antigravity/skills"

if [[ ! -d "${SRC_DIR}" ]]; then
  echo "[ERROR] Source directory not found: ${SRC_DIR}" >&2
  exit 1
fi

sync_skill_dir() {
  local src="$1"
  local dest="$2"

  mkdir -p "${dest}"

  # Note: No --delete flag ensures we only overwrite/add, never delete
  if command -v rsync >/dev/null 2>&1; then
    rsync -a "${src}/" "${dest}/"
  else
    cp -R "${src}/." "${dest}/"
  fi
}

sync_selected_skills() {
  local src_root="$1"
  local dest_root="$2"

  mkdir -p "${dest_root}"

  local skill_dir
  for skill_dir in "${src_root}"/*; do
    [[ -d "${skill_dir}" ]] || continue
    local skill_name
    skill_name="$(basename "${skill_dir}")"
    sync_skill_dir "${skill_dir}" "${dest_root}/${skill_name}"
  done
}

# Sync to all targets
sync_selected_skills "${SRC_DIR}" "${CODEX_PROJECT_TARGET}"
sync_selected_skills "${SRC_DIR}" "${CODEX_HOME_TARGET}"
sync_selected_skills "${SRC_DIR}" "${ANTIGRAVITY_PROJECT_TARGET}"
sync_selected_skills "${SRC_DIR}" "${ANTIGRAVITY_HOME_TARGET}"

echo "[OK] Synced skills from ${SRC_DIR}"
echo "     -> ${CODEX_PROJECT_TARGET}"
echo "     -> ${CODEX_HOME_TARGET}"
echo "     -> ${ANTIGRAVITY_PROJECT_TARGET}"
echo "     -> ${ANTIGRAVITY_HOME_TARGET}"
