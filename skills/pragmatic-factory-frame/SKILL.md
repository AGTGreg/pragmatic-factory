---
name: pragmatic-factory-frame
description: Stage 1 of the Pragmatic Factory. Turn the owner's problem into an approved problem statement, mission, smallest slice, build/buy call, chosen direction, and data/IT checklist. Use before any demo or build.
---

# Frame — problem, scope, and the build/buy call

## Purpose

Decide **what problem we are solving, for whom, how we will know it worked, and what we will not build** — before anyone opens a code editor. This is the cheapest place to stop a bad idea.

## Inputs

- The owner’s description of the problem.
- Any existing material: spreadsheet, process docs, screenshots, emails, the current tool.
- The names of the users and the people who own the data/access.
- The company’s constraints: hosting, SSO, security, procurement, budget.

## Steps

### 1. Read before asking

Read the existing material first. Summarize the current process in five lines: who does what, where the data lives, where it breaks, and what it costs. Show the summary to the owner and ask what is wrong.

### 2. Ask the seven questions

Use the seven questions from the meta-skill. For each, propose an answer from the material; ask only what would change what gets built.

Before the owner answers question 1, add: **“Describe the problem without naming a tool.”** If the answer is “build me a dashboard,” ask what the dashboard is for and what happens today without it. Keep the problem separate from the proposed solution.

Do not stop at the first plausible answer. Ask follow-ups until the problem-definition checklist below is complete.

### 3. Do the buy-vs-build check

Before offering directions, check:

- Does an existing SaaS tool cover 80% of the need?
- Can the current spreadsheet be fixed with a small change?
- Is there an internal IT tool or platform that already does this?
- Is the build cost (time, money, maintenance, security) lower than the alternative?

If the answer is “buy” or “do not build,” say so. A good factory can produce a decision not to build.

### 4. Offer 1–2 directions

After the problem is clear, offer at most two concrete directions. Each one gets:

- one sentence: what it is;
- what it includes;
- what it leaves out;
- rough effort and the main risk;
- why it fits or does not fit.

Include a non-build direction when it is credible: fix the process or spreadsheet, use an existing tool, buy, or do not build.

Recommend one, with a reason. Then ask:

> “Do you want A, B, or your own direction?”

If the owner writes their own, reflect it back in one paragraph and check it against the non-goals, the data/IT constraints, and the effort. If it conflicts, say so. Do not pick the direction for the owner.

Record the options and the choice in `PROBLEM.md` and `LOG.md`.

### 5. Write `PROBLEM.md`

Cover:

- The problem, in the owner’s words.
- The evidence: how often it happens, what it costs, what goes wrong.
- The users and their current workaround.
- The outcome and how it will be observed.
- The smallest useful slice.
- The build/buy/do-not-build recommendation.
- The 1–2 directions considered, and the owner’s chosen direction and why.
- Data sensitivity, access, and IT/security questions.
- Open questions with an owner and a date.

### 6. Write `MISSION.md`

Cover:

- What the tool is, in one paragraph.
- Who it is for.
- What it must never become (at least five things a reasonable person might ask for).
- Hard constraints: data, permissions, integrations, budget, hosting.
- What the factory does not own: the business rules that need a human, the vendor relationship, the policy.

### 7. Do the data/security check

Answer, in plain language:

- What data does the tool touch? (customer, employee, financial, health, personal, confidential)
- Where does it live today, and where will it live?
- Who can see it? Who can change it?
- Will any data be copied, cached, exported, or sent to a third party?
- Does it need SSO, roles, an audit trail, retention, or deletion?
- Which IT/security approval is needed, and how long does it take?
- Are there any rules about AI processing, EU data, or vendor access?

If you cannot answer, write the question in `LOG.md` and mark it as a blocker for G1 or G2.

### 8. Check the problem definition

G1 is not ready until all seven items are answered, or the owner has explicitly accepted one as an open question with an owner and a date:

1. **Current state** — how it works today, where it breaks, how often, and what it costs.
2. **Desired result** — what the owner wants to be true when this is done, in user words.
3. **Users and owners** — who feels the problem, who uses the tool, who owns the data.
4. **Evidence** — counts, incidents, time lost, quotes.
5. **Constraints and non-goals** — what must never happen, and the hard limits.
6. **Smallest useful slice** — the smallest end-to-end version that is useful on its own.
7. **Open questions and assumptions** — each with an owner and a date.

If an item is missing, ask the follow-up that closes it. Do not write `PROBLEM.md` around a gap. Write the gap into `LOG.md` and say it blocks G1.

### 9. Present G1

Write a one-page summary:

- The problem and the evidence.
- The users, the smallest slice, and the chosen direction.
- The build/buy/do-not-build recommendation and why.
- The non-goals.
- The data/IT questions and who answers them.
- What the owner is approving.

Ask: **approve, revise, or stop.** Record the answer in `LOG.md`.

## Output

- `PROBLEM.md`, with the directions considered and the chosen direction.
- `MISSION.md`
- A G1 record in `LOG.md`
- A list of open questions with owners

## Do not

- Ask the owner technical questions he cannot answer.
- Decide scope, budget, or data policy for the owner.
- Offer more than two directions.
- Pick the direction for the owner.
- Skip the buy-vs-build check.
- Start the demo before G1 is approved.
- Write a 20-page document. The two files should be readable in ten minutes.
