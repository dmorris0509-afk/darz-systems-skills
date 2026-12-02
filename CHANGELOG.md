# Changelog

## Unreleased (working) — 2026-12-02

- Added the initial machine-readable Skill Registry at `registry/skills.json`, with entries for all seven canonical skills.
- Added `registry/schema.json` as the JSON Schema contract and `registry/README.md` documenting fields, status meanings, limitations, and update procedure.
- Added `registry/validate.py`, a Python 3 standard-library validator invoked by `validate.sh`. It checks registry and schema JSON, required contract fields, unique identities, skill frontmatter alignment, safe source and dependency paths, evaluation-state consistency, and registry-to-folder parity.
- Kept `validate.sh` as the shell syntax and registry-validation entry point; no third-party Python packages are required.
- Added seven skill evaluation records, each with nominal, boundary, and adversarial walkthrough cases, rubric scores, observed outcomes, limitations, and remediation notes.
- Recorded all seven evaluations as partially_evaluated; skill maturity remains working pending independent and field evidence.
- Tested the Codex installer against a fresh temporary target and a pre-existing target; corrected a stray trailing delimiter exposed by the first execution test.
- Strengthened source-trust, authority, record-preservation, human decision, web trust-signal, and geospatial missingness/privacy boundaries across the relevant skills.
- Added a mandatory human decision-boundary section to the product brief template and explicit record-integrity/succession outputs to the continuity skill.
- Ran blind second-model reviews locally with Qwen3 8B and Gemma3 12B and recorded isolated critical-case retests. Their outputs were internally inconsistent, so adjudication is explicitly inconclusive and no skill maturity was promoted.
- Added the adjudication report and local Ollama review harnesses; no paid external reviewer service was used.
- Added 15 deterministic source-contract regression assertions and two synthetic task walkthroughs for the product human-decision boundary and continuity record preservation.
- Prepared a hash-bound human-review packet; independent human adjudication remains outstanding.
- Updated the root README to document the registry and its validation requirements.
- Registry initialization preserves unknowns: separate skill-level versions and formal per-skill release records remain unrecorded; repository ownership is not treated as proof of an individual steward assignment.
- This is working registry groundwork, not a ratified governance standard or a formal tagged release.
- Added a hash-verification script, reviewer submission guide, and structured GitHub human-review issue form; human adjudication remains outstanding.
- Hardened installation with all-target preflight, staged copies, rollback of newly committed folders on failure, and installer regression tests.
- Strengthened installer cleanup assertions to inspect hidden directory entries and self-test detection of dot-prefixed staging artifacts.
- Added GitHub Actions validation for pushes to main, pull requests, and manual runs.
- Recorded the licensing decision as unresolved; no license was selected or implied, and public visibility is not described as a reuse grant.

## 0.2.0 — 2026-12-02

- Added Skill Foundry workflow for source-grounded skill design, evaluation, integration, and release control.
- Added reusable skill specification and skill evaluation templates.
- Reworked package validation to discover skills dynamically and check frontmatter, folder/name alignment, duplicate names, templates, and shell syntax.
- Updated the package catalog and version to 0.2.0.
- This release adds authoring and validation guidance; it does not claim that every future skill is automatically reliable or externally validated.

## 0.1.0 — 2026-12-01

- Initial modular skill library created.
- Added six workflows: asset-to-offer, evidence-first product design, continuity system builder, premium web/Figma design, City DNA Atlas, and research-to-decision brief.
- Added global agent instructions, offer and product brief templates, and a local installer.
- Initial release is a working package, not a ratified standard or externally validated product.
