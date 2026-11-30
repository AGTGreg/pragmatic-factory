---
name: pragmatic-factory-verify
description: Stage 5 of the Pragmatic Factory. Prove the tool works for the project owner and is safe and operable. Runs the acceptance scenarios with the owner, the technical checks, and the data/security checks, then asks for G3. Optional real users are evidence, not approvers.
---

# Verify — prove it works, then accept it

## Purpose

The build is not done when the agent says it is done. It is done when a first-time user can complete the core job, the technical checks pass, the data/security questions are answered, and the owner accepts the result.

One-go mode does not skip this stage. The owner manually tests the final product against `ACCEPTANCE.md`; the agent’s checks are not a substitute for that manual test.

## Inputs

- The running tool.
- `ACCEPTANCE.md` from the spec stage.
- The project owner. Optional: 1–3 real users for independent evidence.
- IT/security contacts.
- `BUILD.md` and the check results.

## Steps

### 1. Run the technical checks

Run, and record the result of:

- The test suite.
- Lint and type checks.
- The production build.
- A security scan (dependencies, secrets, common vulnerabilities).
- An accessibility check (keyboard, contrast, labels, focus).
- A performance check at the expected number of users and records.
- A data check: no real data in the wrong environment; backups/restore work.

A missing required check is a failure, not a pass. Do not accept “the agent says it works.”

### 2. Run the acceptance scenarios

Use `ACCEPTANCE.md`. For each scenario:

- Start from a clean state.
- Ask the owner (or a first-time user, if available) to complete it without help.
- Record what they did, where they hesitated, and the exact result.
- Capture evidence: screenshot, URL, record ID, or a short note.

Do not guide the person. If the owner or user cannot complete the scenario, the scenario fails.

### 3. Run the data/security checks

Confirm:

- Identity/SSO works; roles are correct; no one sees data they should not.
- The audit trail records who changed what.
- Data lives where the company approved; copies, caches, and exports are known.
- Secrets are in the approved secret store, not in the repo or the chat.
- Retention/deletion matches the policy.
- IT/security has reviewed the hosting, data flow, and vendor access.

### 4. Run the operational checks

Confirm:

- The runbook exists and a second person can follow it.
- Backup/restore works, or the data is recoverable another way.
- The owner and support path are named.
- The cost is known and approved.
- A bug-report path exists.

### 5. Produce the issue list

List every finding with:

- Severity: blocking, high, medium, low.
- Assigned to: agent, owner, IT, vendor.
- Decision: fix now, fix before launch, accept as a known limit, or defer.

Blocking issues must be fixed before G3. Do not hide a failure to make the gate pass.

### 6. Present G3

Write a one-page acceptance summary:

- What was tested, by whom, and with what result.
- The technical checks and their results.
- The data/security sign-off.
- The open issues and their severity.
- The known limits.
- What the owner is accepting.

Ask: **approve, revise, or stop.** Record the answer in `LOG.md`.

## Output

- Filled `ACCEPTANCE.md` with evidence.
- The issue list.
- The IT/security sign-off.
- A G3 record in `LOG.md`.

## Do not

- Accept on the agent’s word or a green CI alone.
- Hide a failed scenario or a known defect.
- Accept with a blocking issue open.
- Treat the owner’s “looks fine” as acceptance. Ask for the explicit word.
- Go live before G3.
