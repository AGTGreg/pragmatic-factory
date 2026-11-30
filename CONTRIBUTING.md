# Contributing

Pragmatic Factory is a small skill pack. Changes should keep it small.

## What this repo is

Eight Agent Skills and nine templates that walk a non-technical owner from a business problem to a working internal tool. The README is the public contract; the skills are the implementation.

## Layout

```
skills/
  pragmatic-factory/SKILL.md          # main skill: route and gates
  pragmatic-factory-init/             # installer + templates + VERSION
  pragmatic-factory-frame/            # problem, directions, build/buy, data/IT
  pragmatic-factory-demo/             # clickable demo + G2
  pragmatic-factory-spec/             # build brief + acceptance scenarios
  pragmatic-factory-build/            # guided slices or one-go
  pragmatic-factory-verify/           # checks + G3
  pragmatic-factory-handover/         # runbook, owner, support
templates live inside pragmatic-factory-init/templates/
examples/vendor-renewal-tracker/      # worked example and demo
references/builder-adapters.md        # optional Superpowers adapter
scripts/check.sh                      # static checks
```

## Invariants

- **Eight skills, nine templates.** Do not add a stage or gate without a design decision.
- **The init skill carries its own templates.** `npx skills add` installs each skill folder as a unit. Moving `templates/` to the repo root breaks the installer.
- **Two version files, one version.** `VERSION` and `skills/pragmatic-factory-init/VERSION` must match.
- **The owner approves G1, G2, and G3.** The agent never grades its own work.
- **Guided is the default.** One-go is optional and removes only slice-level review; all gates remain.
- **Plain language.** Never call the owner a PM or a product manager in the pack.
- **No real data in demos.** Mock data unless the owner and IT explicitly approve.
- **No platform.** No server, telemetry, account system, or database. This is a folder of skills.

## Before you commit

```bash
./scripts/check.sh
```

It checks the version match, the nine templates, the eight skills, relative links, and the banned job-title shorthand. It does not test behavior.

## Test a change

1. Work in a branch.
2. Open a scratch project with Claude Code or OpenCode.
3. Point the agent at this repo’s `skills/` folder, or copy `skills/*` into the scratch project’s `.claude/skills/`.
4. Run `pragmatic-factory-init`, then `pragmatic-factory` on a toy problem.
5. Check that `factory/` has all nine files and that `PRAGMATIC_FACTORY.md` is at the project root.

After pushing, test the real install path in a clean home:

```bash
rm -rf /tmp/pf-home && mkdir -p /tmp/pf-home
HOME=/tmp/pf-home npx -y skills@latest add AGTGreg/pragmatic-factory -g -a claude-code --copy -y
find /tmp/pf-home/.claude/skills -maxdepth 2 -name SKILL.md | wc -l   # 8
ls /tmp/pf-home/.claude/skills/pragmatic-factory-init/templates        # 9 files
```

## Release

1. Update `CHANGELOG.md`.
2. Bump `VERSION` and `skills/pragmatic-factory-init/VERSION` together.
3. Run `./scripts/check.sh`.
4. Commit.
5. Tag and push:

```bash
git tag -a v0.1.1 -m "Pragmatic Factory 0.1.1"
git push origin main
git push origin v0.1.1
```

6. Test the install command again.

## Design changes

A new stage, gate, or build mode is a design change, not a feature. Open an issue first with the problem it solves and what it costs the owner. The public README explains the model that must stay true.

## License

Contributions are accepted under the MIT license.
