# DAR-Z Skill Registry

**Registry version:** 0.1.0  
**Library version at registry initialization:** 0.2.0  
**Governance status:** Working registry — not ratified

## Purpose

The registry is the machine-readable index of the skills in this repository. It records each skill's identity, canonical path, activation description, version state, maturity, maintainer basis, source lineage, declared dependencies, evaluation status, and release-history record.

The registry is an inventory and control surface. It does not independently prove that a skill is reliable, implemented beyond its committed files, evaluated, adopted, or authorized for a consequential action.

## Files

- `skills.json` — current machine-readable registry entries
- `schema.json` — JSON Schema contract for registry shape and field types
- `validate.py` — standard-library validation logic invoked by the root `validate.sh`
- `../templates/skill-spec.md` — authoring specification template
- `../templates/skill-evaluation.md` — evaluation record template
- `../skills/skill-foundry/SKILL.md` — workflow for creating and maintaining skills

## Record meanings

| Field | Meaning |
|---|---|
| `id` / `name` | Stable lowercase kebab-case skill identifier |
| `folder` | Canonical repository folder containing `SKILL.md` |
| `description` | Trigger description copied from the skill's YAML frontmatter |
| `version` | Skill-level version; `null` means no separate skill version has been declared |
| `version_status` | Explicit explanation of version state |
| `maturity` | Proposed, working, evaluated, released, or adopted; never infer a higher state |
| `maintainer` | Named repository steward and the evidence/basis for that assignment |
| `source_basis` | Canonical skill file and shared governance references |
| `dependencies` | Repository-relative templates or other declared artifacts used by the skill |
| `evaluation` | Current evaluation state, score if actually recorded, and evidence record references |
| `release_history` | Skill-level release records; an empty array means none have been formally recorded here |
| `release_history_note` | Clarifies where change evidence currently resides |

## Initial inventory qualifications

All seven skills remain `working`. Each has first-pass nominal, boundary, and adversarial walkthrough records and a 0–20 first-pass review score under `evaluations/`. Blind Qwen3 8B and Gemma3 12B second-model reports and isolated critical retests are also preserved. Those outputs were internally inconsistent and sometimes failed to recognize explicit source text; `evaluations/independent-review-adjudication.md` records why they cannot serve as acceptance sign-off. A deterministic source-contract check reports 15 passed, 0 failed, and two synthetic instruction-applied task walkthroughs are recorded under `evaluations/task-runs/`. `evaluations/HUMAN-REVIEW-PACKET.md` is prepared for independent human adjudication but is unsigned and incomplete. Registry status remains `partially_evaluated`, not `evaluated`, pending independent human adjudication and task-level evidence. Separate skill-level versions remain undeclared, so `version` is `null`. Empty release-history arrays mean no formal skill-specific release records have been registered; Git history remains the change record.

The GitHub account shown as maintainer is the repository owner. Individual skill stewards have not been separately confirmed. Do not treat repository ownership as proof of a distinct per-skill stewardship appointment.

## Update procedure

When a skill is created or changed:

1. Update its canonical `SKILL.md` first and verify its path and frontmatter.
2. Update the matching `skills.json` entry: description, version state, maturity, sources, dependencies, evaluation evidence, and release record as appropriate.
3. Add or update an evaluation record using `templates/skill-evaluation.md`. Only mark evaluation as executed when the tests were actually run and evidence was captured.
4. Add a release-history item only when the skill-specific release event, version, date, commit, and scope are known.
5. Run the built-in validator to check JSON syntax, the repository-defined registry contract, metadata alignment, safe source and dependency paths, and registry-to-folder parity.
6. Commit the registry and skill changes together where practical, so the record and implementation remain aligned.

## Status discipline

- **proposed:** a candidate or draft not yet ready for routine use.
- **working:** authored and present, but not yet supported by a completed evaluation record.
- **evaluated:** defined tests were executed and results recorded.
- **released:** a specified skill version was formally made available.
- **adopted:** evidence demonstrates use in an intended workflow.

A Git commit alone does not automatically make a skill evaluated, released, or adopted. Keep evaluation status, maturity, and release history distinct.

## Validation

Run from the repository root:

```bash
bash validate.sh
```

The standard-library validator checks JSON syntax, the declared draft-2020-12 schema contract and required fields, unique skill identities, canonical file paths, exact alignment with each skill's frontmatter, safe source and dependency paths, evaluation-state consistency, and agreement between registered skills and actual skill folders. It implements the repository's current checks; it is not a general-purpose implementation of every JSON Schema keyword.

## Boundaries

This is an initial operational registry, not a constitutional registry standard. Changes to the registry format should be documented and versioned. Do not silently reinterpret existing field meanings or convert unknown values into assumed facts.
