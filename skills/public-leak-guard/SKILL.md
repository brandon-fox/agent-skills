---
name: "public-leak-guard"
description: "Before any commit, push, PR, issue or comment to a public repo or public surface for Brandon: run gitleaks with the repo's leak rules, fix hits in unpushed work, verify noreply authorship."
---

# Public leak guard

The rules live in `.gitleaks.toml` (and `.gitleaks.local.toml` in the private overlay); gitleaks runs them. This skill only says when to run it and what to do with a hit.

1. Commits and pushes: `pre-commit run --all-files` (the gitleaks hook scans every file).
2. PR, issue or comment text before posting: `gitleaks stdin --config .gitleaks.toml --no-banner --redact < body.md`. In a repo without the config, use this repo's `.gitleaks.toml`.
3. `git config user.email` and every commit trailer must be `32090240+brandon-fox@users.noreply.github.com`.
4. Hit in unpushed work: replace with a repo-relative path or a `<placeholder>`, then run again.
5. Hit in pushed history or a posted issue: stop and report the commit or issue and the line. History rewrites are irreversible and need Brandon's approval.
6. Receipt: what was scanned, hits, fixes, timestamp.

Out of scope: private repos, Claude Docs, the Obsidian vault, Drive.

## Kill criteria (Brandon judges)
If it blocks legitimate public text more than it catches leaks across a month, narrow the rules in `.gitleaks.toml` or retire it.
