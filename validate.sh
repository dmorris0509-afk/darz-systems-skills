#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$ROOT/skills"

[[ -d "$SKILLS_DIR" ]] || { echo "Missing skills directory: $SKILLS_DIR" >&2; exit 1; }
[[ -f "$ROOT/README.md" ]] || { echo "Missing README.md" >&2; exit 1; }
[[ -f "$ROOT/AGENTS.md" ]] || { echo "Missing AGENTS.md" >&2; exit 1; }
[[ -d "$ROOT/templates" ]] || { echo "Missing templates directory" >&2; exit 1; }
[[ -f "$ROOT/registry/skills.json" ]] || { echo "Missing registry/skills.json" >&2; exit 1; }
[[ -f "$ROOT/registry/schema.json" ]] || { echo "Missing registry/schema.json" >&2; exit 1; }
[[ -f "$ROOT/registry/README.md" ]] || { echo "Missing registry/README.md" >&2; exit 1; }
command -v python3 >/dev/null 2>&1 || { echo "Python 3 is required for registry validation." >&2; exit 1; }

bash -n "$ROOT/install.sh"
bash -n "$ROOT/validate.sh"

python3 - "$ROOT" &lt;&lt;'PY'
import json
import re
import sys
from pathlib import Path

root = Path(sys.argv[1]).resolve()
registry_path = root / "registry" / "skills.json"
schema_path = root / "registry" / "schema.json"

def fail(message):
    print(f"Registry validation failed: {message}", file=sys.stderr)
    raise SystemExit(1)

try:
    registry = json.loads(registry_path.read_text(encoding="utf-8"))
    schema = json.loads(schema_path.read_text(encoding="utf-8"))
except (OSError, json.JSONDecodeError) as exc:
    fail(f"invalid or unreadable registry/schema JSON: {exc}")

if not isinstance(schema, dict) or schema.get("$schema") != "https://json-schema.org/draft/2020-12/schema":
    fail("schema.json must declare JSON Schema draft 2020-12")

required_top = {"registry_version", "library_version", "last_updated", "governance_status", "entries"}
if not isinstance(registry, dict) or not required_top.issubset(registry):
    fail("registry is missing required top-level fields")
if registry.get("governance_status") != "working_registry_not_ratified":
    fail("governance_status must remain working_registry_not_ratified")

entries = registry["entries"]
if not isinstance(entries, list) or not entries:
    fail("entries must be a non-empty array")

seen_ids = set()
seen_names = set()
registered_folders = set()
required_entry = {
    "id", "name", "folder", "description", "version", "version_status",
    "maturity", "maintainer", "source_basis", "dependencies",
    "evaluation", "release_history", "release_history_note"
}
allowed_maturity = {"proposed", "working", "evaluated", "released", "adopted"}
allowed_evaluation = {"not_evaluated", "planned", "partially_evaluated", "evaluated", "blocked"}
slug_pattern = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")

for index, entry in enumerate(entries):
    label = f"entries[{index}]"
    if not isinstance(entry, dict) or not required_entry.issubset(entry):
        fail(f"{label} is missing required fields")

    skill_id = entry["id"]
    name = entry["name"]
    folder = entry["folder"]
    if not isinstance(skill_id, str) or not slug_pattern.fullmatch(skill_id):
        fail(f"{label}.id must be lowercase kebab-case")
    if not isinstance(name, str) or not slug_pattern.fullmatch(name):
        fail(f"{label}.name must be lowercase kebab-case")
    if skill_id in seen_ids or name in seen_names:
        fail(f"duplicate skill identity: {skill_id}/{name}")
    seen_ids.add(skill_id)
    seen_names.add(name)

    if folder != f"skills/{name}":
        fail(f"{label}.folder must equal skills/{name}")
    registered_folders.add(folder)

    if not isinstance(entry["description"], str) or not entry["description"].strip():
        fail(f"{label}.description must be non-empty")
    if entry["version"] is not None:
        if not isinstance(entry["version"], str) or not re.fullmatch(r"\d+\.\d+\.\d+", entry["version"]):
            fail(f"{label}.version must be semantic version or null")
    if entry["maturity"] not in allowed_maturity:
        fail(f"{label}.maturity is invalid")

    maintainer = entry["maintainer"]
    if not isinstance(maintainer, dict) or not all(maintainer.get(k) for k in ("name", "basis", "assignment_status")):
        fail(f"{label}.maintainer must record name, basis, and assignment_status")

    skill_dir = (root / folder).resolve()
    skill_file = skill_dir / "SKILL.md"
    if root not in skill_dir.parents or not skill_file.is_file():
        fail(f"canonical skill file does not exist: {folder}/SKILL.md")

    text = skill_file.read_text(encoding="utf-8")
    lines = text.splitlines()
    if not lines or lines[0].strip() != "---":
        fail(f"{folder}/SKILL.md is missing YAML frontmatter")
    try:
        closing = lines.index("---", 1)
    except ValueError:
        fail(f"{folder}/SKILL.md has unterminated YAML frontmatter")
    frontmatter = lines[1:closing]
    metadata = {}
    for line in frontmatter:
        if ":" in line:
            key, value = line.split(":", 1)
            metadata[key.strip()] = value.strip()
    if metadata.get("name") != name:
        fail(f"{folder}/SKILL.md frontmatter name does not match registry")
    if metadata.get("description") != entry["description"]:
        fail(f"{folder}/SKILL.md description does not match registry")

    sources = entry["source_basis"]
    if not isinstance(sources, list) or not sources:
        fail(f"{label}.source_basis must be a non-empty array")
    for source in sources:
        if not isinstance(source, dict) or not all(source.get(k) for k in ("kind", "path", "relationship")):
            fail(f"{label}.source_basis contains an incomplete source reference")
        source_path = (root / source["path"]).resolve()
        if root not in source_path.parents or not source_path.is_file():
            fail(f"{label}.source_basis path does not exist: {source['path']}")

    dependencies = entry["dependencies"]
    if not isinstance(dependencies, list) or len(dependencies) != len(set(dependencies)):
        fail(f"{label}.dependencies must be a unique array")
    for dependency in dependencies:
        dependency_path = (root / dependency).resolve()
        if root not in dependency_path.parents or not dependency_path.is_file():
            fail(f"{label} dependency path does not exist: {dependency}")

    evaluation = entry["evaluation"]
    if not isinstance(evaluation, dict) or evaluation.get("status") not in allowed_evaluation:
        fail(f"{label}.evaluation.status is invalid")
    score = evaluation.get("score")
    if score is not None and (not isinstance(score, int) or not 0 &lt;= score &lt;= 20):
        fail(f"{label}.evaluation.score must be null or an integer from 0 to 20")
    if not isinstance(evaluation.get("records"), list):
        fail(f"{label}.evaluation.records must be an array")
    if evaluation["status"] == "not_evaluated" and (score is not None or evaluation["records"]):
        fail(f"{label} cannot have a score or records while marked not_evaluated")

    if not isinstance(entry["release_history"], list):
        fail(f"{label}.release_history must be an array")
    if not isinstance(entry["release_history_note"], str):
        fail(f"{label}.release_history_note must be a string")

actual_folders = {
    path.relative_to(root).as_posix()
    for path in SKILLS_DIR.iterdir()
    if path.is_dir()
}
if registered_folders != actual_folders:
    missing = sorted(actual_folders - registered_folders)
    stale = sorted(registered_folders - actual_folders)
    fail(f"registry/skills folders differ; unregistered={missing}, missing_on_disk={stale}")

template_files = list((root / "templates").glob("*.md"))
if not template_files:
    fail("no Markdown templates found")

print(
    f"Registry validation passed: {len(entries)} skills; "
    "canonical paths, metadata, source references, dependencies, "
    "evaluation states, release-history fields, and folder parity valid."
)
PY
