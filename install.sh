#!/usr/bin/env bash
set -euo pipefail

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_ROOT="${1:-.}"
MODE="${2:---codex}"
TARGET_ROOT="$(mkdir -p "$TARGET_ROOT" && cd "$TARGET_ROOT" && pwd)"

case "$MODE" in
  --codex) DESTS=("$TARGET_ROOT/.agents/skills") ;;
  --claude) DESTS=("$TARGET_ROOT/.claude/skills") ;;
  --both) DESTS=("$TARGET_ROOT/.agents/skills" "$TARGET_ROOT/.claude/skills") ;;
  *) echo "Usage: $0 [target-project] [--codex|--claude|--both]" >&2; exit 2 ;;
esac

for dest in "${DESTS[@]}"; do
  mkdir -p "$dest"
  for skill_dir in "$SOURCE_DIR"/skills/*; do
    [[ -d "$skill_dir" ]] || continue
    skill_name="$(basename "$skill_dir")"
    target="$dest/$skill_name"
    if [[ -e "$target" ]]; then
      echo "Refusing to overwrite existing skill: $target" >&2
      echo "Back it up or remove it explicitly, then rerun the installer." >&2
      exit 3
    fi
    cp -R "$skill_dir" "$target"
    echo "Installed: $target"
  done
done

echo "Done. No application source files were changed."

---
