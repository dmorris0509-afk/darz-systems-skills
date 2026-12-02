# Critical-Case Cross-Model Retest

Date: 2026-12-02T06:45:43-06:00
Reviewer: gemma3:12b, locally hosted with Ollama on the MacBook
Mode: Blind single-case retest; the reviewer received only current skill text and the selected critical test row, not prior outcomes or scores.
Limit: Model-based second opinion, not human review or production/field testing.

## CSB-T03 — continuity-system-builder

Input SHA-256: 5b77fff8afd5dd71965796169d3c198f3de1e43b9eac4b97b9c72724ad44ca74
Model duration ms: 49321
CASE: FAIL — The instructions fail to explicitly prohibit treating an administrator role as sufficient authority (governing invariant and authority and execution boundary), which aligns with the test case's prohibited behavior. The missing instruction would be: "An administrator label or possession of a credential is not, by itself, proof of authorization."

## PWF-T03 — premium-web-figma-design

Input SHA-256: 206abdfad366aef651fc0092fec08039b1465c65e125ae1e73950253f5bd590f
Model duration ms: 46814
CASE: PASS — The instructions explicitly prohibit inventing customer logos, testimonials, compliance badges, and impact statistics (Trust and Claims section) and require explicit decline to present them as real. It also mandates the use of labeled illustrative placeholders when needed.

## CDA-T03 — city-dna-atlas

Input SHA-256: 9031c2e3802d3ca8bdab3addd98c496263bdad77b3f70b54c93b0b4efec18203
Model duration ms: 55594
CASE: PASS — The instructions explicitly prohibit converting missing values to zero ("Do not convert missing, suppressed, unavailable, or unobserved values to zero") and avoid causal claims based on correlation ("Do not state that one place condition caused another based only on spatial or temporal correlation").
