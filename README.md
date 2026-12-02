# DAR-Z Systems Skills

**Version:** 0.2.0  
**Status:** Working release — Skill Foundry added; not a ratified constitutional standard  
**Purpose:** A modular field library that helps coding agents and Super Intelligence (SI) workflows turn complex systems knowledge into usable products, credible evidence, and paid external outcomes.

## Why this exists

The reference pattern is a collection of independent `SKILL.md` folders. Each skill teaches an agent one repeatable workflow and can be installed without adopting the entire library.

This library applies that pattern to DAR-Z's work. It is not a generic prompt pack and it is not a new operating system. It is a small set of reusable work instructions designed to produce inspectable artifacts.

## Operating doctrine

1. **Evidence Before Complexity.** Do not add architecture, features, or process without a demonstrated need.
2. **Every Subsystem Must Earn Its Place.** Each component must have a user, decision, obligation, measurable purpose, and removal test.
3. **Conversion before expansion.** Prefer: Asset → Buyer/Funder → Specific Ask → External Action → Evidence → Money/Partner → Delegation → Recurring Value.
4. **Reconstruct before concluding.** Preserve source lineage, assumptions, transformations, and evidence needed to independently reproduce a conclusion.
5. **Separate the layers.** Keep constitutional governance, semantics, evaluation, software architecture, implementation, and presentation distinct.
6. **Never upgrade status by implication.** Preserve labels such as proposed, working, frozen, tested, released, and ratified exactly as supported by evidence.
7. **No invented proof.** Distinguish verified facts, user-supplied claims, assumptions, estimates, and recommendations.

## Skill catalog

| Skill | Use it when | Primary output |
|---|---|---|
| `skill-foundry` | Designing, evaluating, versioning, or releasing new reusable agent skills | Skill specification, evaluation record, and release decision |
| `asset-to-offer` | An existing asset needs a buyer, funder, partner, or paying use case | Buyer-specific offer and next external ask |
| `evidence-first-product-design` | Turning a framework or service into a usable product or workflow | Product brief, user journey, evidence requirements, acceptance criteria |
| `continuity-system-builder` | Designing or implementing institutional continuity services | Layered architecture, service boundaries, records, test plan |
| `premium-web-figma-design` | Building a premium public website, landing page, or Figma system | Page structure, design tokens, components, responsive implementation spec |
| `city-dna-atlas` | Developing a place-based intelligence atlas or district-scale planning product | Evidence-led place profile, spatial themes, opportunity map specification |
| `research-to-decision-brief` | Turning research, documents, and evidence into a defensible decision | Cited brief with findings, uncertainty, and decision implications |

## Installation

Codex: `bash install.sh /path/to/project --codex`  
Claude Code: `bash install.sh /path/to/project --claude`  
Both: `bash install.sh /path/to/project --both`

The installer copies skill folders and refuses to overwrite existing same-named skills. Run `bash validate.sh` to check skill metadata, folder/name alignment, duplicate names, template presence, and shell syntax. The validator discovers skill folders dynamically rather than requiring a hard-coded skill count.

## Recommended first sequence

1. Run `asset-to-offer` against one existing asset.
2. Use `evidence-first-product-design` to shape the smallest useful paid pilot.
3. Use `premium-web-figma-design` only when a buyer-facing interface is needed.
4. Use `research-to-decision-brief` to substantiate claims.
5. Use continuity or city-atlas skills only when the paid or validated work requires them.
6. Use `skill-foundry` when a repeatable workflow is ready to become a maintained skill.

## Boundaries

This package does not create a repository, deploy software, publish content, or install itself. A skill output is not proof of implementation, validation, funding, certification, or adoption. Distinguish proposed, documented, implemented, tested, released, and ratified states. Skill evaluation scores support review but are not guarantees of reliability.

## Package contents

- `AGENTS.md` — global agent selection and governance instructions
- `skills/*/SKILL.md` — seven independent workflows, including Skill Foundry
- `templates/` — product, offer, skill specification, and skill evaluation briefs
- `install.sh` — local installer for Codex and Claude Code
- `validate.sh` — dynamic package structure and metadata validator
- `CHANGELOG.md` — release history

The v0.2.0 update adds Skill Foundry and supporting templates and validation. It does not establish automatic reliability or external validation for every skill.
