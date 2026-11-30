---
name: pragmatic-factory
description: Set up and run a simple software factory for a non-technical owner building an internal tool. Use when an owner wants to turn a business problem into a working internal app with a coding agent. Creates a factory folder, runs frame → demo → spec → build → verify → handover, and stops at three human gates.
---

# Pragmatic Factory

## When to use this

Use this skill when an owner says something like:

- “I want to build a small internal tool for my team.”
- “We track this in a spreadsheet and it is falling apart.”
- “Can we use AI to build this without hiring a developer?”

Do **not** use it for a public product, a high-scale system, a safety-critical system, or a tool that needs a formal procurement process. Use the `frame` stage to decide whether this is a build, a buy, or a “do not build.”

## What you need before you start

- The owner’s description of the problem, in their own words.
- Any existing material: spreadsheet, process doc, screenshots, emails, a current tool.
- The name of the person who owns or started the project and will approve the demo. Optional: 1–3 real users for feedback.
- The coding agent or IT contact who will build it.
- The company’s rules for data, hosting, identity, and security.

If the owner does not have a coding agent or IT support, still run the kit. The output becomes a build brief, a demo, and acceptance tests for whoever builds it. Do not pretend to build software the owner cannot run.

**The approver is the project owner** — the person who owns or started the project. If the person running the factory is not the owner, they must bring the owner’s explicit approval to each gate; their own “looks good” is not enough.

## The seven questions

Ask these in plain language, one at a time. Propose an answer for each from what you already know; the owner can correct it. Do not ask a question the existing material already answers.

1. **What recurring problem are we fixing, what happens if you do nothing, and what have you already tried?** Ask for the problem without naming a tool.
2. **Who uses the tool, and what do they do today instead?**
3. **What do you want to be true when this is done, and how would you observe it?**
4. **What must this tool never do or become?**
5. **What data does it touch, who can see it, and where does that data live?**
6. **Who owns and supports the tool after launch?**
7. **What is the smallest useful version we could put in front of a real user first?**

A question is answered when the owner has said something specific, or explicitly accepted it as an open question with an owner and a date. “I don’t know” is allowed; a silent gap is not.

## Start the factory

If `factory/` does not exist yet, run `pragmatic-factory-init` first. It creates the folder from the templates and records the factory version.

```
factory/
  MISSION.md
  PROBLEM.md
  DEMO.md
  SPEC.md
  ACCEPTANCE.md
  HANDOVER.md
  BUILD.md
  USER-GUIDE.md
  LOG.md
  demo/
    index.html
```

If the folder already exists, read it first and update it; never overwrite a filled file without asking.

## The route

Run the stages in order. Each stage has its own `SKILL.md`; read it before running the stage.

| Stage | Skill | Output | Gate |
|---|---|---|---|
| 1. Frame | `skills/pragmatic-factory-frame/SKILL.md` | `PROBLEM.md`, `MISSION.md`, chosen direction | **G1** |
| 2. Demo | `skills/pragmatic-factory-demo/SKILL.md` | `demo/index.html`, `DEMO.md` | **G2** |
| 3. Spec | `skills/pragmatic-factory-spec/SKILL.md` | `SPEC.md`, `ACCEPTANCE.md` | — |
| 4. Build | `skills/pragmatic-factory-build/SKILL.md` | Working tool (guided slices or one-go), `BUILD.md` | — |
| 5. Verify | `skills/pragmatic-factory-verify/SKILL.md` | Filled `ACCEPTANCE.md`, issue list | **G3** |
| 6. Handover | `skills/pragmatic-factory-handover/SKILL.md` | `HANDOVER.md`, runbook | — |

**Build mode.** After the spec is approved, ask the owner: “Do you want to review each slice as it is built, or should the agent build the whole approved spec in one go and you test the finished product?” Default: **guided** (slice-by-slice). Record the answer in `LOG.md` and `BUILD.md`. One-go changes only the slice-level review; G1, G2, and G3 still apply.

**Direction.** In the frame stage, the agent offers 1–2 concrete directions, recommends one, and asks the owner to choose or write their own. Record the choice in `PROBLEM.md` and `LOG.md`. G1 covers the problem, the direction, and the scope.

## Gate rules

At each gate:

1. Write a one-page summary in plain language: what was decided, what is still open, what happens next, what the approver is approving.
2. Ask for one of three answers: **approve**, **revise**, or **stop**.
3. Record the answer in `LOG.md` with the date, the decision, and the approver.
4. Do not continue until the approver answers. A “looks good” in passing is not an approval; ask for the explicit word.

**G1:** Do not build a demo until `PROBLEM.md`, `MISSION.md`, and the chosen direction are approved.
**G2:** Do not write the spec or build until the demo is approved.
**G3:** Do not hand over or go live until the acceptance record is approved.

## Guardrails

- **The owner reviews behavior, not code.** Show demos, screenshots, and acceptance scenarios. Do not ask the owner to read code, tests, or architecture.
- **The producer does not grade its own work.** Use a fresh reviewer or a different model for technical verification; the project owner accepts the result.
- **Builder adapters are optional.** The build stage may use Superpowers or a similar methodology if the agent supports it. It does not change the owner-facing process or the gates.
- **One-go is optional, not a shortcut.** Even in one-go, the owner approves the problem, the demo, and the final product; the agent runs the checks and stops on blockers.
- **No irreversible actions without a human:** publishing, sending, paying, deleting, changing permissions, migrating data.
- **No secrets in files or chat.** Record credential locations only.
- **No real data in the demo.** Use mock data unless the owner and IT approve real data explicitly.
- **The simplest solution that covers the requirements.** If a SaaS tool or a spreadsheet covers 80%, say so in `frame`.
- **Record assumptions.** Every assumption goes in `LOG.md` with “confirm with” and a date.
- **One user-facing word per concept.** Put the vocabulary in `SPEC.md` and use it everywhere.

## Output

At the end, the owner has:

- A working internal tool, or a build brief for IT/vendor.
- An approved demo that serves as the acceptance contract.
- A standalone spec.
- An acceptance record with evidence.
- A handover with an owner, a support path, a runbook, known limits, and cost.
- A log of decisions and open questions.

## If the owner asks for something outside this pack

Say what the pack covers and what it does not. If the request is a public product, a high-scale system, a regulated system, or a full procurement, stop and ask for the right process. Do not stretch this kit into a framework it was not designed to be.
