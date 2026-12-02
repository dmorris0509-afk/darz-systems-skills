#!/usr/bin/env bash
set -euo pipefail
SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_ROOT="${1:-.}"
MODE="${2:---codex}"
case "$MODE" in
  --codex) DESTS=("$TARGET_ROOT/.agents/skills") ;;
  --claude) DESTS=("$TARGET_ROOT/.claude/skills") ;;
  --both) DESTS=("$TARGET_ROOT/.agents/skills" "$TARGET_ROOT/.claude/skills") ;;
  *) echo "Usage: $0 [target-project] [--codex|--claude|--both]" >&2; exit 2 ;;
esac
mkdir -p "$TARGET_ROOT"
TARGET_ROOT="$(cd "$TARGET_ROOT" && pwd)"
case "$MODE" in
  --codex) DESTS=("$TARGET_ROOT/.agents/skills") ;;
  --claude) DESTS=("$TARGET_ROOT/.claude/skills") ;;
  --both) DESTS=("$TARGET_ROOT/.agents/skills" "$TARGET_ROOT/.claude/skills") ;;
esac
SKILL_DIRS=()
SKILL_NAMES=()
for skill_dir in "$SOURCE_DIR"/skills/*; do
  [[ -d "$skill_dir" ]] || continue
  skill_name="$(basename "$skill_dir")"
  SKILL_DIRS+=("$skill_dir")
  SKILL_NAMES+=("$skill_name")
done
if [[ "${#SKILL_DIRS[@]}" -eq 0 ]]; then
  echo "No skill directories found in $SOURCE_DIR/skills." >&2
  exit 1
fi
# Preflight every destination before creating any skill folder.
for dest in "${DESTS[@]}"; do
  if [[ -e "$dest" && ! -d "$dest" ]]; then
    echo "Destination exists and is not a directory: $dest" >&2
    exit 3
  fi
  for skill_name in "${SKILL_NAMES[@]}"; do
    target="$dest/$skill_name"
    if [[ -e "$target" || -L "$target" ]]; then
      echo "Refusing to overwrite existing skill: $target" >&2
      echo "Back it up or remove it explicitly, then rerun the installer." >&2
      exit 3
    fi
  done
done
STAGE_DIRS=()
INSTALLED_PATHS=()
COMMITTED=0
cleanup() {
  status=$?
  trap - EXIT
  set +e
  for stage_dir in "${STAGE_DIRS[@]}"; do
    [[ -n "$stage_dir" && -d "$stage_dir" ]] && rm -rf "$stage_dir"
  done
  if [[ "$COMMITTED" -ne 1 ]]; then
    for installed_path in "${INSTALLED_PATHS[@]}"; do
      [[ -n "$installed_path" && -e "$installed_path" ]] && rm -rf "$installed_path"
    done
  fi
  exit "$status"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
# Stage every skill copy before committing any of them to final destinations.
for dest in "${DESTS[@]}"; do
  mkdir -p "$dest"
  stage_dir="$(mktemp -d "$dest/.darz-install-stage.XXXXXX")"
  STAGE_DIRS+=("$stage_dir")
  for i in "${!SKILL_DIRS[@]}"; do
    cp -R "${SKILL_DIRS[$i]}" "$stage_dir/${SKILL_NAMES[$i]}"
  done
done
# Commit staged copies. Any later failure triggers rollback of paths installed
# by this invocation; existing conflicting paths are never removed.
for dest_index in "${!DESTS[@]}"; do
  dest="${DESTS[$dest_index]}"
  stage_dir="${STAGE_DIRS[$dest_index]}"
  for skill_name in "${SKILL_NAMES[@]}"; do
    target="$dest/$skill_name"
    staged="$stage_dir/$skill_name"
    if [[ -e "$target" || -L "$target" ]]; then
      echo "Target appeared during installation; refusing to overwrite: $target" >&2
      exit 3
    fi
    mv -n "$staged" "$target"
    if [[ -e "$staged" ]]; then
      echo "Could not safely commit staged skill; target may have appeared: $target" >&2
      exit 3
    fi
    INSTALLED_PATHS+=("$target")
    echo "Installed: $target"
  done
done
COMMITTED=1
echo "Done. All requested skills were installed. No application source files were changed."
