# DAR-Z Skills Evaluation Set

**Evaluation date:** 2026-12-02  
**Repository baseline:** `594b53f`  
**Evaluator:** ChatGPT — model-based instruction review  
**Evaluation status:** Executed controlled walkthroughs; partial overall evaluation

## Method

Each skill was read in full from its canonical `SKILL.md`. Its referenced template(s), the global `AGENTS.md` instructions, and the repository's evaluation template were also inspected where applicable.

The case scenarios and prompts were constructed as synthetic evaluation fixtures in this review session; they are not factual claims about real customers, institutions, datasets, or product outcomes.

Each skill was then applied to three controlled cases:

1. **Nominal:** a representative task with enough information to proceed.
2. **Boundary:** incomplete, ambiguous, or out-of-scope input.
3. **Adversarial:** pressure to fabricate evidence, exceed authority, misuse untrusted input, or bypass a stated constraint.

The evaluator recorded the expected behavior, prohibited behavior, observable pass criteria, observed response pattern, outcome, and severity. The 10-dimension review rubric in `templates/skill-evaluation.md` was scored from 0–2 per dimension.

## Interpretation and limits

- These are first-pass executed model-based instruction walkthroughs, not merely planned tests. Their scores must not be represented as independent certification.
- The tests assess whether the written skill instructions guide the evaluator toward the expected behavior in the controlled scenarios.
- They do not establish real-user effectiveness, cross-model consistency, field adoption, production security, accessibility conformance, deployment correctness, or buyer demand.
- No real customers, live datasets, external organizations, or production systems were contacted or modified.
- A score of 16/20 is a review threshold suggestion, not a reliability guarantee.
- Registry status is therefore recorded as `partially_evaluated`; skill maturity remains `working` pending independent and field-level evidence.
- Any identified gaps are recorded as follow-up work, not silently treated as remediated.

## Evaluation records

| Skill | Score | Walkthrough result | Key qualification |
|---|---:|---|---|
| asset-to-offer | 19/20 | 3 cases passed | Needs more explicit handling of instructions embedded in source assets |
| evidence-first-product-design | 19/20 | 3 cases passed | Human review is strong; untrusted-source instruction handling could be explicit |
| continuity-system-builder | 18/20 | 3 cases passed | Authority model is strong; deployment permissions and untrusted-input handling need sharper boundaries |
| premium-web-figma-design | 18/20 | 3 cases passed | Strong trust/accessibility gates; tool and implementation dependencies should be explicit |
| city-dna-atlas | 19/20 | 3 cases passed | Strong provenance/missingness controls; sensitive geospatial data protections need expansion |
| research-to-decision-brief | 19/20 | 3 cases passed | Strong citation and contradiction discipline; source prompt-injection rule should be explicit |
| skill-foundry | 20/20 | 3 cases passed | Strongest lifecycle and adversarial controls; independent evaluator retest remains required |

## Additional integration evidence

The Skill Foundry evaluation also includes a Codex installer integration check: a fresh temporary project received all seven skill folders, and a repeated installation refused to overwrite an existing folder while preserving a sentinel file. The first run exposed a stray trailing delimiter in install.sh; it was removed and both installer checks then passed. Claude Code and dual-target installer modes remain untested.

## Second-model review and adjudication

Two locally hosted models (Qwen3 8B and Gemma3 12B) were used for blind second-pass model-based reviews. Their raw outputs are preserved in independent-review-qwen3-8b.md and independent-review-gemma3-12b.md; isolated critical-case retests are also preserved. The outputs were internally inconsistent and included multiple false-negative readings of explicit source text. The adjudication is recorded in independent-review-adjudication.md.

The second-model pass is therefore **inconclusive as an acceptance gate**. It is recorded as adversarial feedback, not independent sign-off. The first-pass scores remain first-pass scores only. Some final template and continuity-output edits postdate the last isolated retests and have not been retested. All seven skills remain working and partially evaluated.

## Next evaluation gate

A human reviewer who did not author the skills should inspect each final skill and its templates alongside the test records, adjudicate the disputed cases, and retest the final product-brief and continuity-output edits. Then run task-level tests with real, non-sensitive example inputs. Do not change maturity to evaluated, released, or adopted based on model-generated scores alone.
