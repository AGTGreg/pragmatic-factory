---
name: pragmatic-factory-build
description: Stage 4 of the Pragmatic Factory. Build the approved spec in vertical slices with a coding agent, showing the owner a running slice after each one. The owner reviews behavior, not code.
---

# Build — vertical slices, one at a time

## Purpose

Build the smallest useful slice end-to-end, show it running, and let the owner accept or send it back before the next slice. Avoid the big-bang build that hides integration and UX problems until the end.

## Inputs

- Approved `SPEC.md` and `ACCEPTANCE.md`.
- The approved demo.
- The IT/security answers and access.
- The coding agent or IT builder.

## Builder adapters (optional)

If the coding agent supports a builder methodology, use it inside this stage without changing the owner-facing process. The recommended adapter is **Superpowers** (`obra/superpowers`), available for Claude Code, OpenCode, and other Agent Skills clients.

Use only:

- `writing-plans` — the implementation plan for each slice.
- `test-driven-development` — the slice, test-first.
- `requesting-code-review` — the independent review.
- `verification-before-completion` — verify before showing the owner.

Do not run `brainstorming` here; `frame` already compared 1–2 directions and `demo` confirmed the shape. Worktrees and subagents are optional; use them only if the repo and agent support them. If Superpowers is not installed, follow this skill directly — it is not a dependency. See the pack’s `references/builder-adapters.md`.

## Steps

### 1. Confirm the environment

Before writing code, confirm:

- Where the code will live (repo, folder, internal platform).
- Who has access, and with what permissions.
- Where the data will live in development and production.
- How the tool will be hosted, and who approves it.
- Which secrets or external services are needed, and where they live.
- What the rollback/restore path is.

If any of these is unknown, stop and put it in `LOG.md` as a blocker. Do not build on an environment the owner cannot get approved.

### 2. Plan the slices

Write the slice list in `BUILD.md`:

- **Slice 1:** the smallest end-to-end path a user can try. Example: “see the list, open one record.”
- **Slice 2:** the next user action. Example: “add a record.”
- **Slice 3:** the next. Example: “edit the renewal date and owner.”
- **Slice 4:** the remaining must-have. Example: “filter to the next 90 days.”

Each slice must be demoable on its own. Do not build horizontal layers (all database, then all UI).

### 3. Choose the build mode

After the spec is approved, ask the owner:

> “Do you want to review each slice as it is built, or should the agent build the whole approved spec in one go and you test the finished product?”

- **Guided (default):** build one slice, show it, wait for accept/revise/stop, repeat.
- **One-go (optional):** build all slices in one run or goal, then show the final product for manual testing.

Record the answer in `BUILD.md` and `LOG.md`. The owner can switch from one-go to guided at any time.

### 4. Build

**Guided path.** For the current slice:

- Write the code and the tests.
- Run the checks: tests, lint/type, build, security scan, accessibility, performance.
- Seed realistic mock data (not real customer/employee data unless approved).
- Start the app and verify the slice end-to-end.
- Capture a screenshot or a short recording.
- Update `BUILD.md`: what changed, what passed, what is still mocked.
- Show the running slice, not a code diff. Ask: Does this do what you expected from the demo? Is anything missing? Is anything here that should not be? Can the owner (or a real user, if available) complete the task without help?
- Record the owner’s answer in `LOG.md`: **accept**, **revise**, or **stop**. Move to the next slice only after acceptance.

**One-go path.** Build the whole approved spec in one run or goal:

- Give the agent the approved `SPEC.md`, `ACCEPTANCE.md`, and demo as the target.
- If the agent has a goal or one-shot mode (for example `/goal`), use it. Otherwise, ask it to build the full spec end-to-end in one session.
- Set a budget and a stop condition (time or tokens) before starting. Stop on any item in “Stop and ask on.”
- Use the builder adapter if available: `writing-plans` for the whole spec, TDD for each slice, `requesting-code-review`, and `verification-before-completion`.
- Run the full check suite. Capture the results and a short demo recording.
- Show the final product and a summary: what is done, what is not, what is mocked, what is blocked, and the check results.
- The owner manually tests the final product against `ACCEPTANCE.md`. That manual test is required; it is G3.
- If the final product misses the demo or the spec, switch to guided mode for the fixes. Do not treat a failed one-go as a reason to lower the bar.

### 5. Record the result

Update `BUILD.md`:

- The build mode.
- The slice status (guided) or the full-build status (one-go).
- The check results.
- Any stop-and-ask event and its approver.

If the owner chose one-go, the slice decision column can read “not reviewed — one-go” for each slice, and the final manual test is recorded at G3.

## Stop and ask on

- A change to identity, authentication, roles, or who can see what.
- A migration, deletion, or bulk update of stored data.
- A new external service, paid API, or vendor.
- A change to the approved data flow or a new copy of data.
- A promise the demo did not make (a button, a count, a setting).
- A security finding that cannot be fixed within the slice.

## Output

- A working tool built in the chosen mode (guided slices or one-go).
- `BUILD.md` with the build mode, the slice log or full-build log, and the check results.
- Test/check evidence.
- For guided: a record of owner accept/revise decisions. For one-go: the final manual test record at G3.

## Do not

- Start a one-go build before G2 and the spec are approved.
- Use one-go as permission to skip tests, security, G3, or the owner’s manual testing.
- Use real customer/employee data in development without approval.
- Put secrets in the repo, the chat, or a config file that is committed.
- Ask the owner to review code, tests, or architecture.
- Skip the checks because the demo “looked fine.”
- Continue after a “stop.”
