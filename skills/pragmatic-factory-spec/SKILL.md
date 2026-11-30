---
name: pragmatic-factory-spec
description: Stage 3 of the Pragmatic Factory. Turn the approved demo into a standalone build brief and acceptance scenarios that a coding agent or IT team can build from without asking the owner technical questions. Use after G2.
---

# Spec — the standalone build brief

## Purpose

The spec is the bridge between “the owner approved this demo” and “a builder can build it without guessing.” It must stand alone: a coding agent or an outside IT team should be able to read it without the owner, the chat history, or the internal notes.

The spec is written **after** the demo, so it describes what the owner actually approved.

## Inputs

- Approved `PROBLEM.md` and `MISSION.md`.
- Approved `demo/index.html` and `DEMO.md`.
- The owner’s demo approval and any optional user findings.
- The IT/security answers from `frame`, or the open questions.

## Steps

### 1. Write `SPEC.md`

Use these sections, in this order:

**1. Purpose and users.** One paragraph; the personas and what each needs.

**2. Vocabulary.** One user-facing word per concept. Include the words users actually use and the words to avoid.

**3. Flows and screens.** For each screen: what the user sees, what they do, what changes, what happens on error, and what is out of scope. Link the approved demo screen.

**4. Acceptance criteria.** Numbered, testable statements in plain language. Each one should be something a first-time user can do or see. Example: “A user can filter the list to renewals due in the next 90 days and sees only those rows.”

**5. Data entities.** In plain language: what a vendor is, what a contract is, what a renewal is, who owns it, what fields are required, what is sensitive. Do not design the schema; name the entities and the rules.

**6. Non-functional requirements.** Identity/SSO, roles, audit trail, hosting, data residency, retention, backup/restore, performance, accessibility, browser/device support, and cost ceiling. If an answer is unknown, write the question and the owner.

**7. IT/security requirements.** The approvals, data flows, integrations, secrets, and access needed. Mark what is a blocker.

**8. Slices.** The order of build: the smallest useful slice first, then 2–4 more. Each slice is end-to-end and demoable.

**9. Out of scope.** What this build will not do, even if it is easy.

**10. Open questions.** With an owner and a date.

### 2. Write `ACCEPTANCE.md`

Cover:

- 8–12 scenarios a first-time user completes without help. Each has: setup, steps, expected result, and the evidence to capture.
- The technical checks: tests, lint/type, build, security scan, accessibility, performance.
- The data/security checks: SSO, roles, audit, copies, retention, secrets.
- The operational checks: runbook, backup/restore, support, cost.
- The sign-off block: owner, IT/security, date.

### 3. Check the spec against the demo

Walk through every demo screen and every acceptance criterion. Flag:

- Anything in the spec that is not in the demo.
- Anything in the demo that is not in the spec.
- Any promise the demo makes that the backend cannot keep (a button that implies a write, a count that implies a live query, a setting that implies a policy).

Put the mismatches in `LOG.md` and ask the owner which wins. Never resolve a demo-vs-spec conflict silently.

### 4. Present the spec for a plain-language review

Give the owner a one-page summary: what the tool will do, what it will not do, the three riskiest assumptions, the IT/security blockers, and the first slice. Ask for corrections. The owner does not need to read the full spec, but he must recognize the product in the summary.

## Output

- `SPEC.md`
- `ACCEPTANCE.md`
- A list of demo/spec mismatches in `LOG.md`
- A one-page summary for the owner

## Do not

- Add features that are not in the approved demo.
- Use code jargon without a plain-language line next to it.
- Decide data/security policy for the company.
- Write a 30-page document. The spec should be as long as it needs to be, and no longer.
- Start the build before the owner has seen the summary and the open questions.
