# Quickstart

Four steps. No repo clone needed.

## 1. Install the skills

```bash
npx skills add AGTGreg/pragmatic-factory -g
```

For one agent:

```bash
npx skills add AGTGreg/pragmatic-factory -g -a claude-code
npx skills add AGTGreg/pragmatic-factory -g -a opencode
```

No Node? Clone once and copy the skills into your agent’s skills folder:

```bash
git clone https://github.com/AGTGreg/pragmatic-factory.git
cp -r pragmatic-factory/skills/* ~/.claude/skills/
```

The init skill carries its own templates, so there is no separate template clone.

## 2. Open your project

Open the project you want to improve in Claude Code or OpenCode. Any folder works.

## 3. Initialize

Ask:

> Use `pragmatic-factory-init`.

It asks three questions: the factory name, the owner, and the first problem. It creates `factory/` and `PRAGMATIC_FACTORY.md`. It stops if a factory already exists.

## 4. Run

Ask:

> Use `pragmatic-factory`.

Answer seven plain-language questions. Choose one of 1–2 directions the agent proposes, or write your own. Approve the problem, direction, and scope (**G1**). The agent builds a demo; approve it (**G2**). Choose guided or one-go. Build. Test the final product (**G3**). Hand over.

## What good looks like

- You never review code.
- The demo is approved before the build.
- You test the final product.
- The handover names an owner and a support path.

## If something goes wrong

- **Skill not showing?** Restart the agent.
- **`factory/` already exists?** The init skill stops. Read it or use another folder.
- **No `npx`?** Use the manual install above.
