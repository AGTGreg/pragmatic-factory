# Builder adapters (optional)

The Pragmatic Factory is the owner-facing process. The coding agent may use a builder methodology underneath. This file lists the supported adapters and the rules.

## Target environment

- Claude Code, OpenCode, Codex, or another Agent Skills client.
- Git is expected: the agent uses branches and commits. A GitHub remote is optional.
- The owner does not need to use git, branches, pull requests, or the agent's developer workflow.

## Superpowers (optional)

Superpowers is Jesse Vincent / Prime Radiant's open-source methodology (`obra/superpowers`), not Anthropic's. It is MIT-licensed and works across Claude Code, OpenCode, Codex, Cursor, Gemini, Copilot, and others.

Use it only **inside the build stage**. The kit's owner-facing artifacts and gates stay the same.

The adapter works in both build modes. In one-go, apply it to the whole approved spec; the owner still manually tests the final product at G3.

### Use these skills

- `writing-plans` — turn each approved slice into an implementation plan.
- `test-driven-development` — build the slice test-first.
- `requesting-code-review` — get an independent review before showing the owner.
- `verification-before-completion` — verify the slice actually works before calling it done.

### Do not use at this stage

- `brainstorming` — `frame` already asked the questions and compared 1–2 directions; the owner chose one at G1.
- Worktrees and subagents — optional; use them only if the repo and agent support them and the slice is large enough to justify the overhead.
- Any skill that changes `MISSION.md`, `SPEC.md`, `ACCEPTANCE.md`, the protected files, or the approval rules.

### Install

**Claude Code, official marketplace:**

```
/plugin install superpowers@claude-plugins-official
```

**Claude Code, Superpowers marketplace:**

```
/plugin marketplace add obra/superpowers-marketplace
/plugin install superpowers@superpowers-marketplace
```

**OpenCode:** follow the install instructions in the Superpowers repository:

```
Fetch and follow https://raw.githubusercontent.com/obra/superpowers/refs/heads/main/.opencode/INSTALL.md
```

**Other Agent Skills clients:** use the plugin or skills mechanism the client supports; the skills are plain `SKILL.md` folders.

Pin or review the version you install. A marketplace update can change behaviour mid-build.

## Git rules

- One branch per slice, e.g. `factory/slice-1`.
- Commit each slice with a clear message.
- Do not merge to the main or production branch until the owner accepts the slice, and until G3 before go-live.
- Keep `MISSION.md`, `SPEC.md`, `ACCEPTANCE.md`, `BUILD.md`, and `LOG.md` in the repo with the code.
- The owner sees the running demo, not the diff.
- No secrets in git. Use the approved secret store.

## Security

- Skills are instructions and sometimes scripts. Install only from the official repository or marketplace.
- Review hooks and scripts before enabling them.
- Do not let a builder skill edit the mission, the acceptance criteria, or the protected files.
- Do not let the agent approve its own work or merge without the owner's gate.
- Keep customer, employee, and financial data out of the demo and development environment unless IT approves it.

## Fallback

If Superpowers is not installed, or the agent does not support it, follow `skills/pragmatic-factory-build/SKILL.md` directly. The kit is not dependent on any builder methodology.
