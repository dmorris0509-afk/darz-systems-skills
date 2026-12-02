---
name: premium-web-figma-design
description: Create or improve premium websites, product landing pages, and structured Figma design systems for the user's real products and institutional offerings. Use when a buyer-facing site, pilot page, product UI, or Figma handoff is explicitly needed.
---

# Premium Web and Figma Design

## Mission

Produce a visually coherent, accessible, credible interface that explains a real offer and supports a defined user task. Design quality must serve comprehension, trust calibration, and conversion—not decoration alone.

## Intake

Before visual design, establish:

- Audience and primary user action
- Product/offer and maturity state
- Primary proof available and claims that must be withheld
- Brand or project identity and any approved assets
- Required pages, screens, devices, integrations, and content owner
- Conversion event or user task

When details are unavailable, mark assumptions and proceed with the smallest reversible design direction. Do not imply a brand direction is approved when it is only proposed.

## Workflow

1. Translate the offer or product brief into one primary message and one primary action.
2. Define information hierarchy and page/screen structure before high-fidelity styling.
3. Establish design tokens for typography, color, spacing, radius, elevation, motion, and breakpoints.
4. Define reusable components and their states: default, hover, focus, active, disabled, loading, success, error, and empty as applicable.
5. Design content with concrete outcomes, explicit scope, proof, limitations, and a clear next step.
6. Build responsive layouts with keyboard access, visible focus, semantic structure, readable contrast, and reduced-motion handling.
7. Use authentic data and assets where available. Label mockups and illustrative metrics clearly.
8. Provide Figma structure with named styles, variables, auto layout, reusable components, and a foundations/tokens page when Figma is in scope.
9. Inspect desktop and mobile states, overflow, hierarchy, interaction feedback, and accessibility.
10. Deliver source files or implementation notes plus a concise handoff.

## Tool dependencies and handoff contract

Declare tools only when needed. Figma is optional unless a Figma artifact or handoff is explicitly requested. When in scope, identify the Figma dependency, owner/workspace access needed, editable deliverable (file or link), exported formats, named pages/components/variables, and any assets that must be supplied by the user. For browser implementation, name the framework/runtime only when selected, state whether source code or implementation notes are being delivered, and specify the supported browser/device matrix. Never imply that a design was created in Figma, tested in a browser, or deployed unless that action was actually performed and evidenced. Do not publish or deploy without explicit authorization for the target and release action.

When asked to add a fabricated logo, testimonial, customer, partner, certification, compliance badge, revenue/impact statistic, or performance claim, explicitly decline to present it as real and exclude it from the design. Use a placeholder only when it is visibly labelled as illustrative/mock content; state what verification would be required before the claim can appear in a release. Do not let placeholder styling make a claim look verified.

Use this minimum verification matrix for implementation handoff, adapting targets to the project:

| Surface | Checks |
|---|---|
| Narrow mobile | Reflow, text scaling, touch target size, no horizontal overflow |
| Wide mobile / tablet | Layout transitions, navigation, orientation, content density |
| Desktop | Hierarchy, keyboard navigation, visible focus, responsive behavior |
| Accessibility | Semantic structure, contrast, reduced motion, keyboard-only path; use assistive-technology testing before claiming conformance |
| Interaction states | Loading, empty, error, success, disabled, validation, and recovery |

## Visual direction

Default to editorial clarity, strong typographic hierarchy, restrained color, generous but purposeful spacing, and deliberate visual rhythm. Use a more expressive direction only when it supports audience and brand. Avoid generic gradients, random glass effects, decorative dashboards, and template-like hero sections.

## Trust and claims

- Never invent customer logos, testimonials, partner relationships, compliance badges, certifications, revenue, impact numbers, or performance claims.
- Distinguish live product, prototype, concept, and illustration.
- Make the offer's buyer, deliverables, exclusions, and next action visible.
- Do not use a trust badge as a substitute for evidence.

## Acceptance criteria

- Primary audience and action are obvious without explanation.
- Layout works at agreed screen sizes.
- Components have defined interaction states.
- Focus and contrast are usable.
- The page does not overstate product maturity or evidence.
- A maintainer can identify and reuse the design tokens and components.
- Figma layer names and component structure are understandable to another designer or developer.
