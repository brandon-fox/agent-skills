"""Fail unless every skills/<name>/SKILL.md has frontmatter name == <name> and a description."""
import pathlib
import re
import sys

bad = []
for skill in sorted(pathlib.Path("skills").iterdir()):
    if not skill.is_dir():
        continue
    md = skill / "SKILL.md"
    if not md.is_file():
        bad.append(f"{skill}: no SKILL.md")
        continue
    head = re.match(r"^---\n(.*?)\n---\n", md.read_text(encoding="utf-8"), re.S)
    meta = dict(re.findall(r'^(\w+):\s*"?(.*?)"?\s*$', head.group(1), re.M)) if head else {}
    if meta.get("name") != skill.name:
        bad.append(f"{md}: name {meta.get('name')!r} != {skill.name!r}")
    if not meta.get("description"):
        bad.append(f"{md}: empty description")
print("\n".join(bad))
sys.exit(1 if bad else 0)
