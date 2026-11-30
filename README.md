# Pragmatic Factory

**Turn a business problem into a small working internal tool — without writing code.**

Pragmatic Factory is a small, repeatable process for building internal tools with a coding agent. You decide what to build and whether it is good. The agent does the building. The process keeps the work small, visible, and supportable.

It is not a platform. It is a folder of skills and templates that runs in a chat with Claude Code, OpenCode, Codex, or another coding agent.

New here? Start with the [Quickstart](QUICKSTART.md).

## Who it is for

You own a recurring problem at work, and the current workaround is a spreadsheet, email, or a tool that almost fits. You want a small internal tool, not a six-month project.

You do **not** need to write code. You need to be able to:

- Describe the problem and who feels it.
- Approve what the tool should do, and what it must never do.
- Get the data, access, and IT approvals the tool needs.
- Test the finished product as a real user.

## What you get

- A working internal tool.
- A clickable demo that becomes the acceptance contract.
- A standalone spec a coding agent or IT team can build from.
- The checks and acceptance scenarios that prove it works.
- A handover: who owns it, how to run it, how to support it, what it does not do.

## How it works

Six steps. Three gates. Two build modes.

1. **Frame** — what problem, for whom, what good looks like, what not to build, the smallest useful slice, build or buy, and 1–2 directions to choose from, plus the data/IT questions.
2. **Demo** — a clickable HTML mock with fake data. The owner approves it. The approved demo is the acceptance contract.
3. **Spec** — a standalone build brief and the acceptance scenarios.
4. **Build** — the agent builds in guided slices, or in one go if you choose that.
5. **Verify** — the acceptance scenarios, the technical checks, the data/security checks, and the owner’s manual test.
6. **Handover** — owner, support, runbook, known limits, cost, next steps.

### The three gates

- **G1 — Problem and scope.** The owner approves the problem, users, outcome, non-goals, smallest slice, build/buy call, chosen direction, and data/IT questions. Nothing is built before this.
- **G2 — Demo.** The owner approves the clickable demo. Real-user feedback is optional input. Nothing is built at scale before this.
- **G3 — Release acceptance.** The owner accepts the result after the acceptance scenarios, the technical checks, and IT/security sign-off. The handover is complete. Only then does it go live.

### Two build modes

- **Guided (default).** The agent builds one slice, shows it running, and waits. You accept or send it back. Then the next slice.
- **One-go (optional).** After the demo and spec are approved, the agent builds the whole spec in one run or goal. You test the finished product manually.

One-go is not a dark factory. You still approve the problem, the demo, and the final product. The agent still runs the checks and stops on blockers.

## Install

```bash
npx skills add AGTGreg/pragmatic-factory -g
```

Then open your project and ask:

> Use `pragmatic-factory-init`.

That creates `factory/` and `PRAGMATIC_FACTORY.md`. The init skill carries its own templates; there is no separate clone step.

**No Node?** Clone the repo and copy `skills/*` into your agent’s skills folder.

The [Quickstart](QUICKSTART.md) has the exact commands and troubleshooting.

## First run

1. Open your project in Claude Code, OpenCode, or another coding agent.
2. Run `pragmatic-factory-init` if `factory/` does not exist.
3. Run `pragmatic-factory`.
4. Answer seven plain-language questions.
5. Choose one of 1–2 directions the agent proposes, or write your own.
6. Approve the problem and scope. **G1.**
7. Review and approve the demo. **G2.**
8. Choose guided or one-go.
9. Test the final product against the acceptance scenarios. **G3.**
10. Hand over: owner, support, limits, cost.

## Example

Maya works in procurement at a 400-person company. She tracks 120 vendor contracts in a spreadsheet. Three renewals were missed last year, finance cannot see committed spend, and legal keeps asking for dates.

She uses Pragmatic Factory to build a small renewal tracker: a list, a detail view, owner and date editing, and a “due in 90 days” filter. She approves the problem, approves a clickable demo, chooses guided build, tests the final product, and hands it to IT for support. The tool takes weeks, not quarters. It is not a procurement suite, and it does not try to be.

See the full example in [`examples/vendor-renewal-tracker/`](examples/vendor-renewal-tracker/).

## What it does not do

- It is not a platform. There is no server to run.
- It is not a dark factory. You approve the problem, the demo, and the final product.
- It does not ask you to review code. You review behavior.
- It does not replace IT or security review. It makes the review earlier and better-scoped.
- It does not automate publishing, sending, paying, deleting, or permissions changes.
- It does not promise every idea should be built. Sometimes the right answer is a spreadsheet, a SaaS tool, or “do not build this.”

## FAQ

**Do I need to code?** No. You need to describe the problem, approve the demo, and test the result.

**Do I need GitHub?** No. Git is used by the coding agent; a remote is optional.

**Which agents work?** Claude Code, OpenCode, Codex, and other Agent Skills clients.

**How long does it take?** A first demo in one working session. A small tool usually takes weeks, not months.

**Can I use Superpowers?** Yes, optionally, inside the build stage. The kit works without it.

**Where do the files go?** In a `factory/` folder in your project, plus a `PRAGMATIC_FACTORY.md` pointer at the root.

**Is it proven?** It is early. Version 0.1.0. Test it on one real problem before using it for anything important.

## Status

Version 0.1.0. Early draft. MIT licensed. Test it on one real problem before using it for anything important.

## Maintainers

See [CONTRIBUTING.md](CONTRIBUTING.md) for the layout, checks, and release steps. Changes are recorded in [CHANGELOG.md](CHANGELOG.md).
