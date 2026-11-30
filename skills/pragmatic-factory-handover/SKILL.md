---
name: pragmatic-factory-handover
description: Stage 6 of the Pragmatic Factory. Hand the accepted tool to its owner with a runbook, support path, known limits, cost, and next steps.
---

# Handover — leave the owner with something they can own

## Purpose

A tool nobody can run, support, or afford is not finished. The handover makes the ownership explicit and gives the next person everything they need.

## Inputs

- The accepted tool and the G3 record.
- `SPEC.md`, `ACCEPTANCE.md`, `BUILD.md`, and `LOG.md`.
- The IT/security sign-off.
- The named owner and support contact.

## Steps

### 1. Write `HANDOVER.md`

Cover:

- **What it does.** One paragraph, in the users’ language.
- **Who uses it.** The user groups and how they get access.
- **How to access it.** URL, SSO, permissions, onboarding step.
- **Who owns it.** A named person and a backup.
- **Who supports it.** A named team or person, the channel, and the response expectation.
- **How to report a bug.** The exact path and what to include.
- **Where it runs.** Hosting, environment, region, and who has admin access.
- **How to restart / roll back.** The exact steps, or a link to the runbook.
- **Data.** Sources, permissions, retention, deletion, and any copies.
- **Known limits.** What it does not do, and why.
- **Cost.** Monthly cost, who pays, and what drives it.
- **Next steps.** The three most valuable improvements, with a rough size.

### 2. Write the one-page user guide

Write `USER-GUIDE.md` for the users:

- What the tool is for.
- The first three things to do.
- The one thing not to do.
- Who to ask for help.

Do not write a manual.

### 3. Confirm ownership

Ask the owner:

- Who owns the tool after this session?
- Who supports it, and how do users reach them?
- What is the escalation path if it breaks?
- Is the cost approved, and by whom?

Record the answers in `HANDOVER.md` and `LOG.md`.

### 4. Archive the factory

Keep the factory folder with the accepted demo, spec, acceptance record, and handover. It is the record of what was built and why. Do not delete it.

### 5. Close the loop

Record in `LOG.md`:

- The handover date.
- The owner and support contact.
- The accepted version.
- The open items that moved to the next owner.
- The one improvement the owner wants next.

## Output

- `HANDOVER.md`
- A one-page user guide
- A handover record in `LOG.md`

## Do not

- Leave without a named owner and support path.
- Promise support the owner cannot provide.
- Skip the known limits or the cost.
- Delete the factory folder or the accepted demo.
- Call it “done” if the tool cannot be run by someone other than the agent.
