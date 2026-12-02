# Human Review Submission Guide

**Purpose:** Make it straightforward for a reviewer who did not author the skills to submit an inspectable decision record.

## Reviewer sequence

1. Open the [human review packet](HUMAN-REVIEW-PACKET.md) and read its scope and instructions.
2. Obtain the repository snapshot you intend to review. Record the commit identifier.
3. From the repository root, run:

   ```sh
   python3 evaluations/verify-human-review-snapshots.py
   ```

4. Proceed only if every listed source snapshot matches. If any file is missing or its hash differs, stop and request a refreshed packet or explicit reconciliation.
5. Inspect the canonical skill files, templates, synthetic task runs, and case records identified in the packet. Record exact quotations and file paths for material findings.
6. Submit the completed findings using the repository's GitHub **Human review report** issue form, or submit a completed copy of the packet as a pull request if issue forms are unavailable.

## Submit a review

[Open a new GitHub issue](https://github.com/dmorris0509-afk/darz-systems-skills/issues/new/choose) and select **Human review report**.

A reviewer should state whether they are independent of authorship. The issue form is public; do not include confidential, personal, or sensitive third-party information. A reviewer who participated in authorship should disclose that and should not be represented as independent.

## Evidence and status rules

- A review decision must be supported by exact source references, rationale, and required retests.
- A submitted issue is a review record, not automatic approval.
- No skill should be promoted to evaluated, released, or adopted merely because an issue was submitted.
- Registry maturity and evaluation status remain unchanged until the evidence is assessed and the controlling records are deliberately updated.
- This workflow does not establish runtime enforcement, legal compliance, privacy/security conformance, accessibility, field performance, or market adoption.
