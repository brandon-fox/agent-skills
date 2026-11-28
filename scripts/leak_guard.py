"""Leak guard for every committed file.

Generic checks always run. Personal terms (usernames, host names, employer,
street) come from `.leak-terms`, one regex per line, which only the private
overlay repo commits. Overlay files `skills/*/references/local.md` and
`.leak-terms` itself are exempt: they are where private values live.
"""
import pathlib
import re
import sys

GENERIC = [
    (r"(C:[\\/]Users[\\/]|/Users/|/home/)[A-Za-z0-9._-]+", "absolute local path"),
    (r"[A-Za-z0-9._%+-]+@(?!users\.noreply\.github\.com\b)[A-Za-z0-9-]+\.[A-Za-z]{2,}", "email other than GitHub noreply"),
    (r"claude\.ai/(code/)?artifact/[A-Za-z0-9-]+", "private claude.ai link"),
    (r"\b[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}\b", "document or object id"),
]
terms = pathlib.Path(".leak-terms")
LOCAL = [(t, "personal term") for t in terms.read_text().split("\n") if t.strip() and not t.startswith("#")] if terms.is_file() else []
EXEMPT = re.compile(r"(^|/)references/local\.md$|^\.leak-terms$")

hits = []
for name in sys.argv[1:]:
    if EXEMPT.search(name):
        continue
    try:
        text = pathlib.Path(name).read_text(encoding="utf-8")
    except (UnicodeDecodeError, FileNotFoundError):
        continue
    for n, line in enumerate(text.splitlines(), 1):
        for pattern, why in GENERIC + LOCAL:
            if re.search(pattern, line, re.I):
                hits.append(f"{name}:{n}: {why}")
print("\n".join(hits))
sys.exit(1 if hits else 0)
