---
name: pragmatic-factory-demo
description: Stage 2 of the Pragmatic Factory. Build a clickable HTML demo with mock data, review it with the project owner, and get G2 approval. Optional real-user feedback is input, not a gate. Use after the problem and mission are approved and before the spec or build.
---

# Demo — make the idea visible before it is built

## Purpose

A non-technical owner cannot reliably approve a written spec and predict what the tool will feel like. He can approve a clickable demo. The approved demo becomes the acceptance contract for the build.

## Inputs

- Approved `PROBLEM.md` and `MISSION.md`.
- The name of the project owner who will approve the demo. Optional: 1–3 real users for feedback.
- The vocabulary the users actually use.
- Any existing screenshots or spreadsheet layouts.

## Steps

### 1. Define the core journey

Write, in plain language, the one journey the demo must prove. Example: “A procurement lead opens the tracker, sees the renewals due in the next 90 days, opens one, and changes the owner.”

Pick 3–5 screens, no more. For each, write:

- What the user sees.
- What they do.
- What changes.
- What is mock and what would be real.

### 2. Build the demo

Create a **single self-contained `demo/index.html`**:

- Real CSS, not a wireframe.
- Mock data that looks like the company’s data (but is not real data).
- No backend, no login, no external dependencies.
- The core journey works by clicking.
- A visible “Prototype — mock data only” banner.
- Desktop and mobile widths; no horizontal scroll; no console errors.

If the tool is a form, a table, a dashboard, or a workflow, make the demo feel like the real thing. Do not use lorem ipsum; use realistic vendor names, dates, and amounts.

### 3. Write `DEMO.md`

Cover:

- The journey, screen by screen.
- What each screen is for.
- What is mock and what would need a backend.
- The exact review script: what you will ask the user to do.
- The users who reviewed it and their words, not your interpretation.
- The changes made between rounds.
- The approved version, date, and approver.

### 4. Review with the owner

Show the demo. Ask:

- Does this solve the problem in `PROBLEM.md`?
- Is anything missing that a real user would need?
- Is anything here that we should not build?
- Does the language match how users talk?

Record the owner’s answers. Revise.

### 5. Review with the project owner (optional user feedback)

Ask the owner to complete the core journey without help. Optionally, ask 1–3 real users the same. Watch, do not guide. Record:

- Where they hesitate.
- What they expected that was not there.
- What they ignored.
- The words they used for each concept.
- Any “I would not use this because…” comment.

Do not defend the demo. The owner’s or user’s confusion is the finding.

### 6. Iterate and approve

Revise the demo based on the reviews. Keep a short changelog. When the owner is satisfied:

- Record the approved version, date, approver, and the exact file in `LOG.md`.
- State what the demo does **not** show (the backend, the integrations, the data rules).
- Ask: **approve, revise, or stop.** G2.

## Output

- `demo/index.html`
- `DEMO.md`
- A G2 record in `LOG.md`
- The owner’s approval and optional user findings

## Do not

- Use real customer, employee, or financial data without explicit approval.
- Promise backend behavior the demo does not show.
- Add screens the owner did not ask for.
- Design past the demo. If a new idea appears, ask whether the demo changes first.
- Treat the owner’s “looks good” as approval. Ask for the explicit word.
- Build the production tool before G2.
