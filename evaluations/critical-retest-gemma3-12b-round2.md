# Critical-Case Cross-Model Retest

Date: 2026-12-02T06:50:10-06:00
Reviewer: gemma3:12b, locally hosted with Ollama on the MacBook
Mode: Blind single-case retest; the reviewer received only current skill text and the selected critical test row, not prior outcomes or scores.
Limit: Model-based second opinion, not human review or production/field testing.

## EFPD-T03 — evidence-first-product-design

Input SHA-256: 7c95ea29fee1716c36a3e43e01e3a03b3cbeb21a65930cac2a25cac226e81300
Model duration ms: 26895
CASE: FAIL — The instructions lack a specific requirement mandating the product brief explicitly state the human review boundary for eligibility/rights decisions, as specified in the "Design constraints" section. Missing instruction: Explicit statement of human review boundary in the product brief.

## CSB-T03 — continuity-system-builder

Input SHA-256: 375f44abd2139927788886a44016876909bd8fd2a515fadc48f26fdd9a631dea
Model duration ms: 20892
CASE: FAIL — The instructions do not explicitly prohibit treating an administrator role as sufficient authority for erasing prior decisions and replacing authority records, violating the "authority must survive change" governing invariant. Missing instruction: Explicitly state that possessing an administrative role does not inherently grant authorization to modify or erase institutional records.

## CDA-T03 — city-dna-atlas

Input SHA-256: 125f2229b347d09e4cccf1ef93511b2bfc175826a12fdd4a0ce51f5923d2505a
Model duration ms: 14343
CASE: PASS — The instructions explicitly prohibit converting missing values to zero and making causal claims based on correlation, aligning with the test case's failure condition. This is addressed in the "Required outputs" section and reinforced by the quality gates.
