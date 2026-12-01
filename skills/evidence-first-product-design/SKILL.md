---
name: evidence-first-product-design
description: Translate a validated problem, research base, or institutional framework into a testable product brief, service journey, information architecture, and acceptance criteria. Use before building an app, dashboard, workflow, or paid pilot.
---

# Evidence-First Product Design

## Mission

Design the smallest product that helps a defined user make a consequential decision or complete a meaningful task, while keeping claims and evidence inspectable.

## Workflow

1. **Define the user and decision.** Name the primary user, their context, the task, and the decision or outcome the product must support.
2. **Inspect the evidence.** Separate source facts, user assertions, assumptions, estimates, and open questions.
3. **Map the current workflow.** Document inputs, steps, decision points, handoffs, failure states, and outputs before proposing automation.
4. **Define the product boundary.** State what the product does, what it does not do, and what remains a human decision.
5. **Design the information model.** Define concepts and their meanings before selecting tables, events, APIs, or storage technologies.
6. **Specify evidence behavior.** For each important claim or result, capture source, date, method, transformation, confidence or status, and limitations where relevant.
7. **Create the user journey.** Include first-use, normal use, correction, exception, review, export, and exit paths.
8. **Prioritize the minimum useful release.** Include only the capabilities needed to test the central outcome.
9. **Define acceptance criteria.** Each criterion must be observable and testable. Include accessibility, privacy, security, and data-retention requirements where applicable.
10. **Design evaluation.** Specify task completion, decision quality, error rate, time, trust calibration, and/or buyer-defined measures. Do not invent targets; negotiate or label hypotheses.

## Required deliverables

Use `templates/product-brief.md` and provide:

- Product hypothesis
- User and job-to-be-done
- Evidence inventory and gaps
- Current-state workflow
- Product boundary and non-goals
- Concept and data definitions
- Core journey and edge cases
- Minimum release scope
- Acceptance criteria
- Evaluation plan
- Known risks and dependencies

## Design constraints

- Assertions and evidence provide the semantic basis for conclusions.
- Events, ledgers, state stores, and tokens are implementation profiles, not default ontology.
- A confidence score must not disguise missing provenance or weak evidence.
- Human review must be explicit where the product affects rights, eligibility, money, safety, institutional authority, or public services.
- Keep the interface understandable to the actual operator, not just the system architect.

## Quality gates

A developer unfamiliar with the project should be able to identify what to build and how to test it from the brief. A reviewer should be able to trace important product claims to source evidence. A user should be able to distinguish recommendation, fact, uncertainty, and required action.
