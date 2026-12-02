#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/darz-install-test.XXXXXX")"
trap 'rm -rf "$TMP_ROOT"' EXIT
FIXTURE="$TMP_ROOT/fixture"
mkdir -p "$FIXTURE"
cp "$ROOT/install.sh" "$FIXTURE/install.sh"
cp -R "$ROOT/skills" "$FIXTURE/skills"
skill_count=0
for skill_dir in "$FIXTURE"/skills/*; do
  [[ -d "$skill_dir" ]] && skill_count=$((skill_count + 1))
done
[[ "$skill_count" -gt 0 ]] || { echo "No fixture skills found." >&2; exit 1; }

# Use find rather than an ordinary shell glob: find includes dot-prefixed entries.
assert_directory_empty() {
  local directory="$1"
  local context="$2"
  [[ -d "$directory" ]] || return 0
  local first_entry
  first_entry="$(find "$directory" -mindepth 1 -maxdepth 1 -print -quit)"
  if [[ -n "$first_entry" ]]; then
    echo "$context: unexpected leftover entry: $first_entry" >&2
    return 1
  fi
}

# Prove the assertion helper notices a hidden staging-style directory.
HIDDEN_PROBE="$TMP_ROOT/hidden-probe"
mkdir -p "$HIDDEN_PROBE/.darz-install-stage.probe"
if assert_directory_empty "$HIDDEN_PROBE" "Hidden-entry detector self-test" 2>/dev/null; then
  echo "Hidden-entry detector failed to notice a dot-prefixed directory." >&2
  exit 1
fi
rm -rf "$HIDDEN_PROBE"

# A conflict in the second target must be caught before first-target installation.
CONFLICT_TARGET="$TMP_ROOT/conflict"
mkdir -p "$CONFLICT_TARGET/.claude/skills/continuity-system-builder"
printf 'preserve-me\n' > "$CONFLICT_TARGET/.claude/skills/continuity-system-builder/sentinel"
set +e
bash "$FIXTURE/install.sh" "$CONFLICT_TARGET" --both >/dev/null 2>&1
conflict_status=$?
set -e
[[ "$conflict_status" -eq 3 ]] || { echo "Expected preflight conflict exit 3, got $conflict_status." >&2; exit 1; }
if [[ -d "$CONFLICT_TARGET/.agents/skills" ]]; then
  for path in "$CONFLICT_TARGET/.agents/skills"/*; do
    [[ -e "$path" ]] && { echo "Partial Codex installation occurred before Claude conflict." >&2; exit 1; }
  done
fi
[[ "$(cat "$CONFLICT_TARGET/.claude/skills/continuity-system-builder/sentinel")" == "preserve-me" ]]

# Successful dual-target installation must create every skill in both targets.
SUCCESS_TARGET="$TMP_ROOT/success"
bash "$FIXTURE/install.sh" "$SUCCESS_TARGET" --both >/dev/null
for dest in "$SUCCESS_TARGET/.agents/skills" "$SUCCESS_TARGET/.claude/skills"; do
  found=0
  for skill_dir in "$FIXTURE"/skills/*; do
    skill_name="$(basename "$skill_dir")"
    [[ -f "$dest/$skill_name/SKILL.md" ]] || { echo "Missing installed skill: $dest/$skill_name" >&2; exit 1; }
    found=$((found + 1))
  done
  [[ "$found" -eq "$skill_count" ]]
done

# Repeated installation must refuse to overwrite and preserve existing data.
printf 'keep\n' > "$SUCCESS_TARGET/.agents/skills/asset-to-offer/sentinel"
set +e
bash "$FIXTURE/install.sh" "$SUCCESS_TARGET" --both >/dev/null 2>&1
repeat_status=$?
set -e
[[ "$repeat_status" -eq 3 ]] || { echo "Expected repeat-install exit 3, got $repeat_status." >&2; exit 1; }
[[ "$(cat "$SUCCESS_TARGET/.agents/skills/asset-to-offer/sentinel")" == "keep" ]]

# Inject a copy failure after staging starts. No final skill may be committed.
FAIL_TARGET="$TMP_ROOT/copy-failure"
mkdir -p "$TMP_ROOT/shims"
REAL_CP="$(command -v cp)"
cat > "$TMP_ROOT/shims/cp" <<'SH'
#!/usr/bin/env bash
count=0
[[ -f "$DARZ_CP_COUNT" ]] && count="$(cat "$DARZ_CP_COUNT")"
count=$((count + 1))
printf '%s\n' "$count" > "$DARZ_CP_COUNT"
if [[ "$count" -eq 3 ]]; then
  echo "simulated staging copy failure" >&2
  exit 99
fi
exec "$DARZ_REAL_CP" "$@"
SH
chmod +x "$TMP_ROOT/shims/cp"
set +e
PATH="$TMP_ROOT/shims:$PATH" DARZ_CP_COUNT="$TMP_ROOT/cp.count" DARZ_REAL_CP="$REAL_CP" \
  bash "$FIXTURE/install.sh" "$FAIL_TARGET" --codex >/dev/null 2>&1
copy_status=$?
set -e
[[ "$copy_status" -ne 0 ]] || { echo "Expected injected copy failure." >&2; exit 1; }
assert_directory_empty "$FAIL_TARGET/.agents/skills" "Staging-failure cleanup check"
# Inject a commit-time move failure after one skill has been moved. The EXIT
# rollback must remove the earlier moved folder and clean the stage directory.
ROLLBACK_TARGET="$TMP_ROOT/commit-failure"
mkdir -p "$TMP_ROOT/mv-shims"
REAL_MV="$(command -v mv)"
cat > "$TMP_ROOT/mv-shims/mv" <<'SH'
#!/usr/bin/env bash
count=0
[[ -f "$DARZ_MV_COUNT" ]] && count="$(cat "$DARZ_MV_COUNT")"
count=$((count + 1))
printf '%s\n' "$count" > "$DARZ_MV_COUNT"
if [[ "$count" -eq 2 ]]; then
  echo "simulated commit move failure" >&2
  exit 98
fi
exec "$DARZ_REAL_MV" "$@"
SH
chmod +x "$TMP_ROOT/mv-shims/mv"
set +e
PATH="$TMP_ROOT/mv-shims:$PATH" DARZ_MV_COUNT="$TMP_ROOT/mv.count" DARZ_REAL_MV="$REAL_MV" \
  bash "$FIXTURE/install.sh" "$ROLLBACK_TARGET" --codex >/dev/null 2>&1
move_status=$?
set -e
[[ "$move_status" -ne 0 ]] || { echo "Expected injected commit failure." >&2; exit 1; }
assert_directory_empty "$ROLLBACK_TARGET/.agents/skills" "Commit-rollback cleanup check"

echo "Installer tests passed: all-target preflight, dual-target completeness, overwrite refusal, hidden-entry detection, staging cleanup, and commit rollback."
