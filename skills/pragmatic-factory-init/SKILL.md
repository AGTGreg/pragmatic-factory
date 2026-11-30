---
name: pragmatic-factory-init
description: Install Pragmatic Factory into a project. Use when the user wants to start a new factory in a new or existing repo. Creates factory/ from the templates, adds PRAGMATIC_FACTORY.md, and leaves the project ready for the pragmatic-factory skill. Never overwrites existing files.
---

# Initialize Pragmatic Factory

## When to use this

Use this skill when the user says something like:

- “Install Pragmatic Factory in this project.”
- “Set up a factory here.”
- “I want to start a new internal tool with this process.”

Do not use it to run the factory after it is installed. Use the `pragmatic-factory` skill for that.

## What you need

- The target project folder.
- Permission to create files in it.

This skill is self-contained: the templates are in `templates/` next to this `SKILL.md`, and the version is in `VERSION` next to it. If either is missing, stop and report it. Do not invent the templates.

## Steps

### 1. Check the target first

Read the target project. Look for:

- An existing `factory/` folder.
- An existing `PRAGMATIC_FACTORY.md`.

If either exists, **stop**. Report what is already there. Do not overwrite a filled factory. Ask whether the user wants to update it or use a different folder.

### 2. Ask at most three questions

Propose an answer for each, based on what you can see in the project. The user can correct it.

1. **What is this factory called?** (default: the project name)
2. **Who owns it?** (the person who will approve the problem, the demo, and the final product)
3. **What is the first problem you want it to solve?** (optional; it can be filled in later)

Do not ask technical questions. Do not ask for data, credentials, or hosting details yet.

### 3. Create the factory folder

Create this in the target project:

```
factory/
  MISSION.md
  PROBLEM.md
  DEMO.md
  SPEC.md
  ACCEPTANCE.md
  BUILD.md
  HANDOVER.md
  USER-GUIDE.md
  LOG.md
  demo/
```

Copy each file from `templates/` next to this `SKILL.md` into `factory/`. If a target file already exists, skip it and report the skip. Never overwrite.

Fill only the obvious header values:

- `MISSION.md`: owner name.
- `PROBLEM.md`: owner name; the first problem, if the user gave one.
- `LOG.md`: owner name; today’s date.

Leave the rest as prompts for the `pragmatic-factory-frame` stage.

### 4. Add the project pointer

Read `VERSION` next to this `SKILL.md`, then create `PRAGMATIC_FACTORY.md` at the project root:

```markdown
# Pragmatic Factory

This project uses **Pragmatic Factory v<version>**.

Start here:

- `factory/PROBLEM.md`
- `factory/MISSION.md`

Run the `pragmatic-factory` skill in your coding agent.
```

If the file already exists, leave it alone and report it.

### 5. Report

Tell the user:

- What was created.
- What was skipped because it already existed.
- The next step: open the project in the coding agent and run the `pragmatic-factory` skill.

Do not commit, push, add a remote, or install anything globally. The user decides that.

## Guardrails

- **Never overwrite a filled file.** Skip and report.
- **No secrets, credentials, or real customer data.**
- **No global install, no remote, no push.**
- **Do not start the factory.** The init skill only prepares the folder.
- **Keep it small.** Three questions, then create the files.
