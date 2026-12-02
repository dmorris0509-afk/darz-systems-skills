#!/usr/bin/env python3
"""Validate the DAR-Z skill registry using only the Python standard library."""

from __future__ import annotations

import json
import re
import sys
from datetime import date
from pathlib import Path, PurePosixPath
from typing import Any

ROOT_FIELDS = {
    "registry_version",
    "library_version",
    "last_updated",
    "governance_status",
    "entries",
}
ENTRY_FIELDS = {
    "id",
    "name",
    "folder",
    "description",
    "version",
    "version_status",
    "maturity",
    "maintainer",
    "source_basis",
    "dependencies",
    "evaluation",
    "release_history",
    "release_history_note",
}
MATURITY_STATES = {"proposed", "working", "evaluated", "released", "adopted"}
EVALUATION_STATES = {
    "not_evaluated",
    "planned",
    "partially_evaluated",
    "evaluated",
    "blocked",
}
KEBAB_CASE = re.compile(r"[a-z0-9]+(?:-[a-z0-9]+)*\Z")
SEMVER = re.compile(r"[0-9]+\.[0-9]+\.[0-9]+\Z")


class ValidationError(Exception):
    pass


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValidationError(message)


def unique_object(pairs: list[tuple[str, Any]]) -> dict[str, Any]:
    result: dict[str, Any] = {}
    for key, value in pairs:
        if key in result:
            raise ValueError(f"duplicate JSON key: {key}")
        result[key] = value
    return result


def load_json(path: Path) -> Any:
    try:
        return json.loads(
            path.read_text(encoding="utf-8"),
            object_pairs_hook=unique_object,
        )
    except (OSError, UnicodeError, json.JSONDecodeError, ValueError) as exc:
        raise ValidationError(f"Cannot read valid JSON from {path}: {exc}") from exc


def require_object(value: Any, fields: set[str], where: str) -> dict[str, Any]:
    require(isinstance(value, dict), f"{where} must be a JSON object")
    missing = fields - set(value)
    extra = set(value) - fields
    require(not missing, f"{where} is missing fields: {sorted(missing)}")
    require(not extra, f"{where} has unsupported fields: {sorted(extra)}")
    return value


def require_text(value: Any, where: str) -> str:
    require(isinstance(value, str) and bool(value.strip()), f"{where} must be non-empty text")
    return value


def repository_file(root: Path, value: Any, where: str) -> Path:
    raw = require_text(value, where)
    pure = PurePosixPath(raw)
    require(
        not pure.is_absolute() and ".." not in pure.parts and "\\" not in raw,
        f"{where} must be a safe repository-relative path: {raw}",
    )
    candidate = (root / Path(*pure.parts)).resolve()
    try:
        candidate.relative_to(root)
    except ValueError as exc:
        raise ValidationError(f"{where} escapes the repository: {raw}") from exc
    require(candidate.is_file(), f"{where} does not identify an existing file: {raw}")
    return candidate


def frontmatter_scalar(raw: str, where: str) -> str:
    raw = raw.strip()
    if raw.startswith('"'):
        try:
            value = json.loads(raw)
        except json.JSONDecodeError as exc:
            raise ValidationError(f"Invalid quoted frontmatter value for {where}: {exc}") from exc
        require(isinstance(value, str), f"{where} must be text")
        return value
    if raw.startswith("'"):
        require(raw.endswith("'") and len(raw) >= 2, f"Unclosed quoted frontmatter value for {where}")
        return raw[1:-1].replace("''", "'")
    return raw


def read_skill_frontmatter(path: Path) -> tuple[str, str]:
    try:
        lines = path.read_text(encoding="utf-8").splitlines()
    except (OSError, UnicodeError) as exc:
        raise ValidationError(f"Cannot read skill definition {path}: {exc}") from exc
    require(bool(lines) and lines[0].strip() == "---", f"{path} must begin with YAML frontmatter")
    try:
        end = next(i for i in range(1, len(lines)) if lines[i].strip() == "---")
    except StopIteration as exc:
        raise ValidationError(f"{path} has no closing frontmatter delimiter") from exc

    values: dict[str, str] = {}
    for line in lines[1:end]:
        key, separator, value = line.partition(":")
        if separator and key.strip() in {"name", "description"}:
            values[key.strip()] = frontmatter_scalar(value, f"{path}:{key.strip()}")

    require("name" in values, f"{path} frontmatter is missing name")
    require("description" in values, f"{path} frontmatter is missing description")
    return values["name"], values["description"]


def check_schema(schema: Any) -> None:
    require(isinstance(schema, dict), "registry/schema.json must be a JSON object")
    require(
        schema.get("$schema") == "https://json-schema.org/draft/2020-12/schema",
        "registry/schema.json must declare JSON Schema draft 2020-12",
    )
    require(schema.get("type") == "object", "registry schema root type must be object")
    require(schema.get("additionalProperties") is False, "registry schema must reject undeclared root fields")
    schema_required_raw = schema.get("required")
    require(isinstance(schema_required_raw, list), "registry schema must declare required root fields")
    require(all(isinstance(item, str) for item in schema_required_raw), "registry schema required fields must be strings")
    schema_required = set(schema_required_raw)
    require(ROOT_FIELDS.issubset(schema_required), "registry schema omits required root fields")
    properties = schema.get("properties")
    require(isinstance(properties, dict), "registry schema must define root properties")
    entries_property = properties.get("entries")
    require(isinstance(entries_property, dict), "registry schema must define entries")
    entries_schema = entries_property.get("items")
    require(isinstance(entries_schema, dict), "registry schema must define entry items")
    entry_required_raw = entries_schema.get("required")
    require(isinstance(entry_required_raw, list), "registry schema must declare required entry fields")
    require(all(isinstance(item, str) for item in entry_required_raw), "entry schema required fields must be strings")
    entry_required = set(entry_required_raw)
    require(ENTRY_FIELDS.issubset(entry_required), "registry schema omits required skill-entry fields")
    require(
        entries_schema.get("additionalProperties") is False,
        "registry entry schema must reject undeclared fields",
    )


def validate(root: Path) -> int:
    root = root.resolve()
    registry_path = root / "registry" / "skills.json"
    schema_path = root / "registry" / "schema.json"

    require(registry_path.is_file(), "Missing registry/skills.json")
    require(schema_path.is_file(), "Missing registry/schema.json")
    require((root / "AGENTS.md").is_file(), "Missing AGENTS.md")
    require((root / "README.md").is_file(), "Missing README.md")
    require((root / "install.sh").is_file(), "Missing install.sh")

    registry = load_json(registry_path)
    schema = load_json(schema_path)
    check_schema(schema)
    registry = require_object(registry, ROOT_FIELDS, "registry")

    for field in ("registry_version", "library_version"):
        value = require_text(registry[field], f"registry.{field}")
        require(bool(SEMVER.fullmatch(value)), f"registry.{field} must use MAJOR.MINOR.PATCH")
    try:
        parsed_date = date.fromisoformat(require_text(registry["last_updated"], "registry.last_updated"))
        require(parsed_date.isoformat() == registry["last_updated"], "registry.last_updated must be ISO YYYY-MM-DD")
    except ValueError as exc:
        raise ValidationError(f"registry.last_updated is not a valid date: {exc}") from exc
    require(
        registry["governance_status"] == "working_registry_not_ratified",
        "registry.governance_status must remain working_registry_not_ratified until formally changed",
    )
    require(isinstance(registry["entries"], list) and registry["entries"], "registry.entries must be a non-empty array")

    skills_root = root / "skills"
    require(skills_root.is_dir(), "Missing skills directory")
    actual_dirs = {item.name for item in skills_root.iterdir() if item.is_dir()}
    for dirname in sorted(actual_dirs):
        require((skills_root / dirname / "SKILL.md").is_file(), f"Skill folder has no SKILL.md: skills/{dirname}")

    seen_ids: set[str] = set()
    seen_names: set[str] = set()
    seen_folders: set[str] = set()
    registered_dirs: set[str] = set()

    for index, raw_entry in enumerate(registry["entries"]):
        where = f"registry.entries[{index}]"
        entry = require_object(raw_entry, ENTRY_FIELDS, where)

        skill_id = require_text(entry["id"], f"{where}.id")
        name = require_text(entry["name"], f"{where}.name")
        folder = require_text(entry["folder"], f"{where}.folder")
        description = require_text(entry["description"], f"{where}.description")
        require(bool(KEBAB_CASE.fullmatch(skill_id)), f"{where}.id must be lowercase kebab-case")
        require(bool(KEBAB_CASE.fullmatch(name)), f"{where}.name must be lowercase kebab-case")
        require(skill_id == name, f"{where}.id and name must match")
        require(folder == f"skills/{name}", f"{where}.folder must be skills/{name}")
        require(skill_id not in seen_ids, f"Duplicate skill id: {skill_id}")
        require(name not in seen_names, f"Duplicate skill name: {name}")
        require(folder not in seen_folders, f"Duplicate skill folder: {folder}")
        seen_ids.add(skill_id)
        seen_names.add(name)
        seen_folders.add(folder)
        registered_dirs.add(name)

        require_text(entry["version_status"], f"{where}.version_status")
        version = entry["version"]
        if version is None:
            require(
                entry["version_status"] == "no_skill_level_version_declared",
                f"{where}.version_status must explain the null version",
            )
        else:
            require(isinstance(version, str) and bool(SEMVER.fullmatch(version)), f"{where}.version must be null or MAJOR.MINOR.PATCH")

        maturity = entry["maturity"]
        require(
            isinstance(maturity, str) and maturity in MATURITY_STATES,
            f"{where}.maturity is not a supported maturity state",
        )
        maintainer = require_object(
            entry["maintainer"], {"name", "basis", "assignment_status"}, f"{where}.maintainer"
        )
        for key, value in maintainer.items():
            require_text(value, f"{where}.maintainer.{key}")

        source_basis = entry["source_basis"]
        require(isinstance(source_basis, list) and source_basis, f"{where}.source_basis must be a non-empty array")
        canonical_count = 0
        for source_index, source in enumerate(source_basis):
            source_where = f"{where}.source_basis[{source_index}]"
            source = require_object(source, {"kind", "path", "relationship"}, source_where)
            kind = require_text(source["kind"], f"{source_where}.kind")
            source_path = require_text(source["path"], f"{source_where}.path")
            require_text(source["relationship"], f"{source_where}.relationship")
            repository_file(root, source_path, f"{source_where}.path")
            if kind == "canonical_definition":
                canonical_count += 1
                require(source_path == f"{folder}/SKILL.md", f"{source_where}.path must point to {folder}/SKILL.md")
        require(canonical_count == 1, f"{where} must have exactly one canonical_definition source")

        skill_file = repository_file(root, f"{folder}/SKILL.md", f"{where}.folder")
        frontmatter_name, frontmatter_description = read_skill_frontmatter(skill_file)
        require(frontmatter_name == name, f"{where}.name does not match {skill_file} frontmatter")
        require(
            frontmatter_description == description,
            f"{where}.description does not match {skill_file} frontmatter",
        )

        dependencies = entry["dependencies"]
        require(isinstance(dependencies, list), f"{where}.dependencies must be an array")
        require(all(isinstance(dep, str) and dep.strip() for dep in dependencies), f"{where}.dependencies must contain non-empty paths")
        require(len(dependencies) == len(set(dependencies)), f"{where}.dependencies contains duplicates")
        for dep_index, dependency in enumerate(dependencies):
            repository_file(root, dependency, f"{where}.dependencies[{dep_index}]")

        evaluation = require_object(
            entry["evaluation"], {"status", "score", "records"}, f"{where}.evaluation"
        )
        status = evaluation["status"]
        require(
            isinstance(status, str) and status in EVALUATION_STATES,
            f"{where}.evaluation.status is unsupported",
        )
        score = evaluation["score"]
        require(
            score is None or (isinstance(score, int) and not isinstance(score, bool) and 0 <= score <= 20),
            f"{where}.evaluation.score must be null or an integer from 0 to 20",
        )
        records = evaluation["records"]
        require(isinstance(records, list), f"{where}.evaluation.records must be an array")
        require(
            all(isinstance(record, str) and record.strip() for record in records),
            f"{where}.evaluation.records must contain non-empty references",
        )
        if status == "not_evaluated":
            require(score is None and not records, f"{where} is marked not_evaluated but contains evaluation results")
        if status in {"partially_evaluated", "evaluated"}:
            require(score is not None and bool(records), f"{where} has evaluation status without a score or evidence records")
        for record_index, record in enumerate(records):
            repository_file(root, record, f"{where}.evaluation.records[{record_index}]")
        if maturity in {"evaluated", "released", "adopted"}:
            require(status == "evaluated" and bool(records), f"{where} has elevated maturity without executed evaluation evidence")
        if maturity == "released":
            require(bool(entry["release_history"]), f"{where} is released but has no release-history record")

        release_history = entry["release_history"]
        require(isinstance(release_history, list), f"{where}.release_history must be an array")
        require(
            all(isinstance(record, dict) for record in release_history),
            f"{where}.release_history must contain objects",
        )
        require_text(entry["release_history_note"], f"{where}.release_history_note")

    require(
        registered_dirs == actual_dirs,
        "Registry/folder mismatch; unregistered folders: "
        + repr(sorted(actual_dirs - registered_dirs))
        + "; missing folders: "
        + repr(sorted(registered_dirs - actual_dirs)),
    )

    print(
        "Registry validation passed: "
        f"{len(seen_names)} skills, {len(seen_folders)} unique folders, "
        "frontmatter and dependency paths aligned."
    )
    print("Schema contract: draft 2020-12 declaration and required registry fields verified.")
    print("Evaluation and maturity labels: evidence-state consistency checks passed.")
    return len(seen_names)


def main() -> int:
    root = Path(sys.argv[1]).expanduser() if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]
    try:
        count = validate(root)
    except ValidationError as exc:
        print(f"REGISTRY VALIDATION FAILED: {exc}", file=sys.stderr)
        return 1
    print(f"Validated {count} registered skill entries.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
