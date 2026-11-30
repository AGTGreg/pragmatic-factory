#!/usr/bin/env bash
# Checks the Pragmatic Factory pack before a commit or release.
set -euo pipefail
cd "$(dirname "$0")/.."

python3 - <<'PY'
import re
import sys
from pathlib import Path

root = Path.cwd()
errors = []

def read(path):
    try:
        return path.read_text()
    except FileNotFoundError:
        errors.append(f"missing file: {path.relative_to(root)}")
        return ""

# 1. Required files.
for name in ["README.md", "QUICKSTART.md", "LICENSE", "CONTRIBUTING.md", "CHANGELOG.md"]:
    if not (root / name).exists():
        errors.append(f"missing required file: {name}")

# 2. Versions must match.
root_version = read(root / "VERSION").strip()
init_version = read(root / "skills/pragmatic-factory-init/VERSION").strip()
if root_version != init_version:
    errors.append(f"VERSION mismatch: root={root_version!r} init={init_version!r}")
if not re.fullmatch(r"\d+\.\d+\.\d+", root_version):
    errors.append(f"VERSION is not semver: {root_version!r}")

# 3. The init skill must bundle all nine templates.
expected = {"ACCEPTANCE", "BUILD", "DEMO", "HANDOVER", "LOG", "MISSION", "PROBLEM", "SPEC", "USER-GUIDE"}
templates = {p.stem for p in (root / "skills/pragmatic-factory-init/templates").glob("*.md")}
if templates != expected:
    errors.append(f"template set mismatch: missing={sorted(expected - templates)} extra={sorted(templates - expected)}")

# 4. Every skill needs frontmatter name and description.
skills = sorted((root / "skills").glob("*/SKILL.md"))
if len(skills) != 8:
    errors.append(f"expected 8 skills, found {len(skills)}")
for skill in skills:
    text = skill.read_text()
    front = re.match(r"^---\n(.*?)\n---\n", text, re.S)
    if not front:
        errors.append(f"{skill.parent.name}: missing YAML frontmatter")
        continue
    body = front.group(1)
    if not re.search(r"^name:\s*\S", body, re.M):
        errors.append(f"{skill.parent.name}: missing name")
    if not re.search(r"^description:\s*\S", body, re.M):
        errors.append(f"{skill.parent.name}: missing description")

# 5. Relative markdown links must resolve.
for md in root.rglob("*.md"):
    if ".git" in md.parts:
        continue
    for target in re.findall(r"\]\(([^)]+)\)", md.read_text()):
        if target.startswith(("http://", "https://", "#", "mailto:")):
            continue
        path = target.split("#")[0].strip()
        if path and not (md.parent / path).resolve().exists():
            errors.append(f"broken link in {md.relative_to(root)}: {target}")

# 6. The public pack never calls the owner a PM. CONTRIBUTING.md is exempt:
# it states the rule and therefore contains the term.
for md in root.rglob("*.md"):
    if ".git" in md.parts or md.name == "CONTRIBUTING.md":
        continue
    for pattern in [r"\bPM\b", r"\bproduct manager\b", r"\bProduct Manager\b"]:
        if re.search(pattern, md.read_text()):
            errors.append(f"banned term in {md.relative_to(root)}: {pattern}")

if errors:
    print("FAIL")
    for error in errors:
        print(f"- {error}")
    sys.exit(1)

print(f"OK: v{root_version}, {len(skills)} skills, {len(templates)} templates")
PY
