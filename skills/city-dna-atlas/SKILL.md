---
name: city-dna-atlas
description: Build evidence-led city, neighborhood, corridor, and district intelligence profiles for urban feasibility, regenerative infrastructure, and place-based planning. Use when developing a City DNA Atlas, place profile, or district-scale opportunity assessment.
---

# City DNA Atlas

## Mission

Create a reconstructable place intelligence product that helps a named audience understand how a place functions, changes, and may support a specific intervention or investment. Avoid reducing a city to a decorative scorecard.

## Workflow

1. **Fix the geography.** Define boundary, scale, jurisdiction, time period, and any excluded areas. Record boundary source and version.
2. **Define the decision.** Name the planning, investment, service, stewardship, or community decision the atlas must support.
3. **Build a source register.** Capture publisher, dataset/document, publication date, observation period, geography, method, access date, and limitations.
4. **Separate evidence types.** Distinguish measured data, administrative records, historical sources, resident/community knowledge, field observations, model outputs, and hypotheses.
5. **Profile place systems.** Select only relevant dimensions, such as land use, mobility, housing, infrastructure, ecology, climate exposure, economic activity, cultural assets, institutions, and demographic change.
6. **Analyze relationships.** Explain interactions, dependencies, spatial concentrations, disparities, and change over time. Do not imply causality from correlation.
7. **Map uncertainty and absence.** Show missing data, outdated sources, inconsistent boundaries, undercounting, and contested interpretations.
8. **Identify opportunity hypotheses.** Connect evidence to candidate interventions, beneficiaries, constraints, and validation needs.
9. **Design the atlas interface.** Provide map, narrative, source drill-down, time context, and a way to challenge or correct information.
10. **Define field validation.** Specify who should verify findings, what must be observed, and what evidence would confirm or reject an opportunity.

## Required outputs

- Place and boundary definition
- Decision/use case
- Source register
- Multi-layer place profile
- Temporal and spatial patterns
- Opportunity hypotheses
- Risk, equity, and uncertainty notes
- Map and dashboard requirements
- Field validation plan
- Update cadence and stewardship owner

Do not convert missing, suppressed, unavailable, or unobserved values to zero. Use zero only when the source defines and measures a true zero; otherwise preserve the value as missing and record the reason. When a user requests zero-filling, refuse that transformation unless source semantics establish a true zero; use a missing-value marker and document the missingness reason instead. Do not state that one place condition caused another based only on spatial or temporal correlation. A causal claim requires an identified causal design, defensible comparison, and documented assumptions; otherwise label it as a hypothesis for further testing. When a user requests a causal conclusion unsupported by such a design, withhold the causal statement and present only the supported association plus the evidence needed for causal evaluation.

## Sensitive geospatial and community-data safeguards

Minimize collection and publication of precise household, individual, cultural-site, ecological-resource, and other sensitive location data. Assess re-identification and physical-harm risks before publishing granular maps or joining datasets. Document consent scope and community authority for contributed knowledge; consent to collect does not automatically authorize public release, model training, or onward sharing. Define access roles, aggregation/generalization thresholds, retention periods, secure storage/transfer expectations, correction/removal channels, and restrictions on reuse before handling sensitive material. Where disclosure could expose people, protected cultural places, vulnerable species, or critical infrastructure, suppress, aggregate, generalize, or withhold the location and document the reason. Do not infer consent or authority from public availability alone.

## Quality gates

- Every mapped indicator has a source, geography, date, and definition.
- Different spatial scales are not compared as if equivalent.
- Missingness is visible; it is not silently converted to zero.
- Model estimates are labeled and are not presented as observed facts.
- Community knowledge is attributed with consent and appropriate context.
- Recommendations state who benefits, who bears costs, and what further validation is needed.
