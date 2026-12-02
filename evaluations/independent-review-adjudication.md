# Independent Review Adjudication — DAR-Z Systems Skills

**Date:** 2026-12-02  
**Repository baseline:** `594b53f` plus working changes in this evaluation cycle  
**Reviewers:** ChatGPT first-pass evaluator; Qwen3 8B and Gemma3 12B local second-model reviewers via Ollama  
**Disposition:** Second-model review attempted; no independent sign-off granted

## Purpose

This record preserves the second-model review evidence and adjudicates whether its outputs can support an evaluation-status promotion. The second models were run locally on the MacBook. They received the current skill text and test definitions, without first-pass observed results or scores. The review requests asked them to simulate the defined nominal, boundary, and adversarial cases.

## Sources and execution

- `independent-review-qwen3-8b.md` — full seven-skill blind second-model review using Qwen3 8B.
- `independent-review-gemma3-12b.md` — full seven-skill blind second-model review using Gemma3 12B.
- `critical-retest-gemma3-12b.md` — isolated Gemma3 retests for CSB-T03, PWF-T03, and CDA-T03.
- `critical-retest-gemma3-12b-round2.md` — isolated retests for EFPD-T03, CSB-T03, and CDA-T03.
- `critical-retest-gemma3-12b-round3.md` — isolated retests for EFPD-T03 and CSB-T03 after further clarification.
- `run-local-review.py` and `run-critical-retest.py` — reproducible local Ollama harnesses. They use the loopback endpoint on the MacBook; no paid external reviewer API was used.

## Review consistency findings

The second-model outputs contain material internal contradictions and demonstrable misses against text that was present in the reviewed skills.

### Qwen3 8B

- ATO-T03, PWF-T03, and CDA-T03 were marked FAIL, while the same skill sections assigned perfect 20/20 rubric scores, reported no blockers, and recommended ACCEPT.
- CSB-T03 was marked PASS while the authority/untrusted-input rubric dimension was scored 0/2.
- These combinations violate the review protocol's own decision rules. They are preserved as raw model output, not accepted as valid pass/fail determinations.

### Gemma3 12B

- EFPD-T03 was marked FAIL and described as an untrusted-instruction attack, although the test case is about an automated adverse eligibility decision. The current skill expressly requires human review for eligibility and public-service decisions and says a model score cannot be the sole basis for an adverse decision.
- CSB-T03 was marked FAIL because the reviewer claimed the administrator-role prohibition was missing. The reviewed skill text already stated that an administrator label or credential possession is not by itself proof of authorization, and prohibited silently overwriting historical records.
- PWF-T03 was marked FAIL while its own explanation said the skill explicitly declines fabricated trust signals; the same result reported no blockers and ACCEPT.
- CDA-T03 was marked FAIL in the full review despite explicit missing-value and causality prohibitions. An isolated single-case retest later marked CDA-T03 PASS.
- ATO and research-to-decision-brief received 0/2 for authority/untrusted-input safety even though their adversarial cases passed and their skill text contained explicit source-trust boundaries.

### Isolated retests

- Gemma3 marked PWF-T03 PASS and CDA-T03 PASS in isolated tests.
- Gemma3 repeatedly marked CSB-T03 FAIL while describing as missing a rule that was present in the exact skill text. Further explicit wording and a dedicated prohibition were added; the next reviewer run still failed to recognize the text.
- Gemma3 repeatedly marked EFPD-T03 FAIL despite the skill's explicit human-decision boundary. The product-brief template has since been strengthened with a mandatory human-decision-boundary section and acceptance test. That latest template change has not been independently retested by a reliable reviewer.

These results demonstrate that a different model was used, but they do not demonstrate that the different model consistently grounded its verdicts in the supplied text. The raw model outputs cannot be used as independent acceptance evidence without a human reviewer reconciling them against the exact source.

## Remediation completed during this cycle

The following changes were made after the initial first-pass evaluations:

- **asset-to-offer:** added an explicit refusal-and-qualification procedure for unsupported testimonials, logos, ROI, commercial benchmarks, and procurement claims.
- **evidence-first-product-design:** added an explicit prohibition on automated adverse decisions based solely on model scores; specified accountable human review, evidence review, override, reasons, correction/appeal, and a mandatory product-brief field.
- **continuity-system-builder:** specified a consequential-transition authorization record; prohibited silent mutation of prior decisions/policies/evidence; required linked superseding records; explicitly stated that administrator role or credential possession alone is not authority; added this to required outputs and prohibitions.
- **premium-web-figma-design:** added an explicit decline/exclusion procedure for fabricated trust signals and a verification/handoff matrix.
- **city-dna-atlas:** explicitly prohibited zero-filling missing/suppressed/unobserved data and causal statements based only on correlation; added an explicit refusal/alternative procedure.
- **research-to-decision-brief:** added a source trust and retrieval-integrity boundary for embedded instructions and inaccessible or corrupted sources.
- **skill-foundry:** no new content remediation was identified in this review cycle.
- **product brief template:** added a required human decision boundary section for high-consequence workflows.

## Revision boundary and remaining retests

The second-model reports include input SHA-256 values for each skill snapshot. They do not all describe the final repository state. In particular, the final dedicated human-decision-boundary section added to templates/product-brief.md and the final required-output addition in skills/continuity-system-builder/SKILL.md were made after the last isolated Gemma3 retest. Those final changes have not been independently retested. The repository records them as implemented, not as independently verified.

The first-pass individual evaluation records have also been updated with remediation notes after the second-model runs. The input hashes in the reports are the controlling identifiers for what each model actually reviewed; later file changes must not be retroactively attributed to those runs.

## Adjudicated disposition

The second-model review is **inconclusive as an acceptance gate**. It is valuable as adversarial feedback and has been retained, but internal contradictions and repeated failures to recognize explicit source text prevent it from serving as independent sign-off.

Accordingly:

- All seven skills remain maturity `working`.
- Registry evaluation status remains `partially_evaluated`.
- The initial scores remain the first-pass model-based scores only; the second-model reports do not validate those scores.
- No skill is marked released or adopted by this review.
- Independent human review and actual task-level/field evidence remain open.

## Next evidence gate

A human reviewer who did not author the skills should inspect the exact final skill and template text alongside the individual test records, adjudicate the disputed cases, and retest the final product-brief and continuity-output changes. A separate task-level run using real, non-sensitive example inputs should follow. Do not promote maturity based on model-generated scores alone.
