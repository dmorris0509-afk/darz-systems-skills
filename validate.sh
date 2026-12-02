#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$ROOT/skills"

[[ -d "$SKILLS_DIR" ]] || { echo "Missing skills directory: $SKILLS_DIR" >&2; exit 1; }
[[ -f "$ROOT/README.md" ]] || { echo "Missing README.md" >&2; exit 1; }
[[ -f "$ROOT/AGENTS.md" ]] || { echo "Missing AGENTS.md" >&2; exit 1; }
[[ -d "$ROOT/templates" ]] || { echo "Missing templates directory" >&2; exit 1; }

count=0
names_file="$(mktemp)"
trap 'rm -f "$names_file"' EXIT
shopt -s ullglob
skill_dirs=("$SKILLS_DIR"/*)

for skill_dir in "${skill_dirs[@]}"; do
 [[ -d "$skill_dir" ]] || continue
  file="$skill_dir/SKILL.md"
 [[ -f "$file" ]] || { echo "Missing SKILL.md: $skill_dir" >&2; exit 1; }
  count=$((count + 1))

  folder_name="$(basename "$skill_dir")"
 [[ "$(head -n 1 "$file")" == '---' ]] || { echo "Missing YAML frontmatter: $file" >&2; exit 1; }
  name="$(sed -n 's/^name:[[:space:]]*//p' "$file" | head -n 1 | tr -d '\r')"
  description="$(sed -n 's/^description:[[:space:]]*//p' "$file" | head -n 1 | tr -d '\r')"

 [[ -n "$name" ]] || { echo "Missing name field: $file" >&2; exit 1; }
 [[ -n "$description" ]] || { echo "Missing description field: $file" >&2; exit 1; }
 [[ "$name" == "$folder_name" ]] || { echo "Skill name '$name' does not match folder '$folder_name': $file" >&2; exit 1; }
 [[ "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || { echo "Skill name is not lowercase kebab-case: $name" >&2; exit 1; }
 printf '%s\n' "$name" >> "$names_file"
done

[[ "$count" -gt 0 ]] || { echo "No skill folders found." >&2; exit 1; }

duplicates="$(LC_ALL=C sort "$names_file" | uniq -d)"
if [[ -n "$duplicates" ]]; then
 echo "Duplicate skill names detected:" >&2
 printf '%s\n' "$duplicates" >&2
  exit 1
fi

template_count=0
for template in "$ROOT"/templates/*.md; do
 [[ -f "$template" ]] || continue
  template_count=$((template_count + 1))
done
[[ "$template_count" -gt 0 ]] || { echo "No Markdown templates found." >&2; exit 1; }

bash -n "$ROOT/install.sh"
bash -n "$ROOT/validate.sh"
printf 'Package validation passed: %s skills; frontmatter, directory names, uniqueness, templates, and shell syntax valid.\n' "$count"
