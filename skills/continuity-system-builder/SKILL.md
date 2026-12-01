---
name: continuity-system-builder
description: Design, implement, or review systems that preserve institutional authority, assets, evidence, decisions, and reconstructability through organizational or technical change. Use for Continuity OS, CORI Alpha, registries, evidence engines, validation services, and related infrastructure.
---

# Continuity System Builder

## Mission

Preserve the ability to reconstruct what an institution established, what changed, who had authority, what evidence supported the change, and whether the resulting state can be independently verified.

## Governing invariant

Authority must survive change without becoming silently rewritten.

Use the audit sequence where applicable:

**ESTABLISHED → CHANGED → AUTHORIZED → EVIDENCED → RECONSTRUCTABLE**

Treat this as a testable chain, not a slogan. Define the meaning and evidence for each stage in the specific deployment.

## Workflow

1. **Establish scope.** Identify institution, assets, actors, decisions, time horizon, and consequences.
2. **Inventory the present state.** Inspect actual repositories, records, policies, interfaces, and test evidence. Label unknowns.
3. **Separate governance from implementation.** Document constitutional rules, semantic objects, evaluation rules, software boundaries, implementation choices, and projections independently.
4. **Define core concepts.** At minimum consider identity/authority, institutional state, asset, assertion, evidence, decision, authorization, change, and reconstruction. Do not force concepts into a database schema prematurely.
5. **Specify lifecycle transitions.** For every consequential transition, define preconditions, authority, evidence, decision rule, resulting record, rejection path, and replay/reconstruction requirements.
6. **Minimize deployable scope.** For a CORI Alpha-style first deployment, assess the five candidate services—Identity, Asset Registry, Evidence, Validation, Runtime—individually. Include only those required for the agreed test.
7. **Define threat and failure cases.** Consider unauthorized change, identity collision, missing evidence, stale authority, replay, duplicate records, clock ambiguity, partial failure, rollback, retention, and administrative override.
8. **Design interfaces and contracts.** Specify inputs, outputs, invariants, error states, idempotency, provenance, and versioning.
9. **Write an evidence-led test plan.** Include positive, negative, boundary, tamper, recovery, and independent reconstruction tests.
10. **Report implementation reality.** Distinguish design, code, local tests, integration tests, deployment, and operational adoption.

## Required output

- Scope and consequence assessment
- Governance rules and decision rights
- Concept model and definitions
- Service boundaries and rationale
- Transition/authorization table
- Evidence and provenance requirements
- Failure and threat model
- Test and reconstruction plan
- Implementation status with exact evidence
- Open questions and next milestone

## Quality gates

- No consequential transition without reconstructable authority, sufficient evidence, and a recorded formation path.
- No evidence claim without source and custody context appropriate to the risk.
- A rejected or held operation leaves an inspectable reason.
- Replay does not silently mutate the historical basis.
- Independent reconstruction is possible without privileged access to the original author's unstated assumptions.
- Every proposed service has a justified responsibility and a deletion/merger test.

## Do not

- Treat a frozen specification as a deployed system.
- Collapse identity, authority, evidence, verification, compliance, and truth into one status field.
- Make a database, event log, or cryptographic mechanism the constitution unless explicitly authorized by the governing specification.
- Claim security or tamper resistance based only on a design diagram.
