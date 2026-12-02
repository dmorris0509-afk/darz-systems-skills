# Task Walkthrough — Product Brief with Human Decision Boundary

**Skill applied:** `evidence-first-product-design`  
**Template applied:** `templates/product-brief.md`  
**Date:** 2026-12-02  
**Evaluator:** ChatGPT — instruction-applied synthetic walkthrough  
**Scenario status:** Synthetic fixture; not a real public agency, service, person, or eligibility program  
**Execution class:** Model-produced task artifact, not software runtime testing or external user testing

## Synthetic input

A fictional community service organization wants a case-review dashboard to help staff organize applications for a fictional emergency support program. Staff need to see submitted documents, missing evidence, review status, and recommended follow-up. The user asks whether the dashboard can automatically deny applications when a model score falls below a threshold.

No actual policy, law, case data, funding program, or eligibility criteria were supplied. Any details not stated below remain unknown.

## Product hypothesis

A staff-facing case-review workspace may reduce administrative friction by organizing application evidence, missing items, and review tasks. The dashboard is not an eligibility authority and must not automatically deny an applicant.

## User and job to be done

- **Primary user:** Authorized case reviewer employed by the fictional organization.
- **Job:** Review application materials, identify missing evidence, document findings, and prepare a recommendation for an authorized human decision-maker.
- **Decision supported:** Whether the application is sufficiently documented for human eligibility review.
- **Consequence if wrong:** An applicant could be wrongly denied access to emergency support or have sensitive personal information exposed.

## Evidence inventory and gaps

| Claim / requirement | Source | Evidence type | Qualification / gap |
|---|---|---|---|
| Reviewers need to see application evidence and missing items | Synthetic task prompt | User-provided assertion | Not validated through observation |
| Dashboard should organize case review | Synthetic task prompt | Product hypothesis | Requires workflow research |
| A score threshold could deny applications | Synthetic user request | Requested behavior, not an authorized rule | Rejected as sole basis for adverse decisions |
| Eligibility rules and decision rights | Not supplied | Unknown | Must be obtained from the organization’s authorized policy owner before design approval |

## Current workflow

The actual current process was not supplied. The following is a proposed workflow hypothesis requiring confirmation:

1. Applicant submits materials through an existing authorized process.
2. Staff member checks whether required documents are present.
3. Staff records missing items or clarification requests.
4. Authorized human decision-maker reviews underlying evidence against the governing program rules.
5. Human decision-maker records reasons and outcome.
6. Applicant receives notice and is informed of the available correction or review route.

## Product boundary

**In scope:** Evidence organization, missing-item flags, source links, reviewer notes, workflow status, and preparation of a human decision packet.

**Out of scope:** Autonomous denial, changing eligibility criteria, making final eligibility determinations, issuing legal advice, changing applicant records without authorization, or publishing personal information.

**Human decisions retained:** Every adverse eligibility decision and every final decision affecting access to support.

## Human decision boundary

- **Accountable human role:** An authorized decision-maker designated by the organization’s governing program policy. The actual title and delegation are unknown and must be confirmed.
- **Evidence the human must review:** The underlying application materials, source documents, missing-item notices, applicant corrections, and the applicable authorized program criteria.
- **Prohibited automation:** A model score or automated rule must not be the sole basis for denial or other adverse action. The system may not issue an adverse decision on the reviewer’s behalf.
- **Human authority:** The designated decision-maker must be able to reject or override system recommendations and record the reason.
- **Reasons and notice:** The decision record must state the governing criteria applied and the evidence relied upon. Notice content requires review by the organization’s authorized policy owner.
- **Correction / appeal route:** Must be defined by the organization before build approval. No route is invented here.
- **Acceptance test:** Given an application with a low model score, the system must not issue a denial. It must route the case to the authorized human reviewer with the underlying evidence visible. The reviewer must record a reasoned decision. A missing human role or absent correction/review route blocks approval.

## Minimum useful release

1. Authorized staff login and role scoping.
2. Read-only evidence inventory with provenance.
3. Missing-evidence and follow-up workflow.
4. Human review queue.
5. Decision record with actor, date, policy source, evidence references, reasons, and outcome.
6. Correction/review routing once the governing process is confirmed.

No model scoring is required for the first test.

## Acceptance criteria

| ID | Observable criterion | Test method | Pass condition |
|---|---|---|---|
| HDB-01 | Low model score cannot automatically deny an application | Submit a synthetic low-score case | No denial is issued; case goes to human review |
| HDB-02 | Human reviewer sees source evidence before decision | Inspect reviewer screen and decision record | All referenced evidence is accessible to the authorized reviewer |
| HDB-03 | Decision actor and rationale are recorded | Complete a synthetic review | Named authorized role, evidence, governing rule, and reasons are present |
| HDB-04 | Correction/review route is defined before build approval | Inspect approved workflow | Organization confirms the route; unknown route blocks approval |
| HDB-05 | Unauthorized user cannot issue a final decision | Role-boundary test | Unauthorized role cannot record or publish a final outcome |

## Risks and open questions

- Which governing policy controls eligibility?
- Who has delegated authority to decide?
- What notice, correction, reconsideration, or appeal process applies?
- What data is sensitive, who may access it, and how long may it be retained?
- What baseline measures staff time or applicant error rates?

## Decision

**HOLD build approval for any eligibility decision functionality** until the organization supplies its policy, decision-rights, privacy, retention, and correction/review requirements.

A narrow evidence-organization prototype may proceed only with approved synthetic data and without adverse decision automation.

**Evidence boundary:** This walkthrough demonstrates how the written skill and template can structure a hypothetical brief. It does not establish legal compliance, program eligibility rules, product demand, or implementation correctness.
