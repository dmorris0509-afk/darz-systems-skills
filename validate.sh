#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
count=0
for file in "$ROOT"/skills/*/SKILL.md; do
  [[ -f "$file" ]] || continue
  count=$((count + 1))
  head_line="$(head -n 1 "$file")"
  if [[ "$head_line" != '---' ]]; then
    echo "Missing YAML frontmatter: $file" >&2
    exit 1
  fi
  if ! grep -q '^name:' "$file" || ! grep -q '^description:' "$file"; then
    echo "Missing required frontmatter fields: $file" >&2
    exit 1
  fi
done
[[ "$count" -eq 6 ]] || { echo "Expected 6 skills, found $count" >&2; exit 1; }
bash -n "$ROOT/install.sh"
echo "Package validation passed: $count skills; installer syntax valid."

---
