---
name: "public-leak-guard"
description: "Before any commit, push, PR, issue or comment to a public repo or public surface for Brandon: scan for local paths, usernames, machine names and personal emails, fix them, verify noreply authorship."
---

# Public leak guard

Runs before anything Claude writes to a public surface: commits, pushes, PR and issue bodies, comments, the profile README, the Pages site. Brandon flagged leaked local paths in public issues; public git history must stay clean.

## Scan targets
- Staged diff (`git diff --cached`), the commit message and trailers
- PR / issue / comment body text before it is posted
- New file names and paths

## Patterns (case-insensitive)
- Absolute local paths: `C:\Users\`, `C:/Users/`, `/Users/`, `/home/`, `~/mnt/`, any absolute path into `<vault>` or `<swarm-dir>`
- Usernames and machine names: `<local-terms>`, any hostname from a log or prompt
- Personal email: any address that is not `32090240+brandon-fox@users.noreply.github.com` (flag `@gmail.com`, `@foxtrot.farm` and any other personal domain)
- Separation rule: `<employer-terms>` or internal project names in code, design docs or essays (allowed only on LinkedIn, resume and the hub About page)

## Steps
1. If the repo has `scripts/principles_audit.sh`, run it first and include its findings.
2. Grep the scan targets for the patterns above.
3. Check `git config user.email` equals the noreply address; check commit trailers use it too.
4. On a hit in unpushed work: rewrite to repo-relative paths or neutral placeholders (`<vault>/Bus`, `<host>`), then re-scan.
5. On a hit already in pushed history or a posted issue: stop. Report the commit/issue, the line, and the cleanup option (edit the issue, or a history rewrite). History rewrites are irreversible and need Brandon's approval.
6. Receipt: targets scanned, hits found, fixes made, timestamp.

## Out of scope
Private repos, Claude Docs, the Obsidian vault, Drive. Do not run on those.

Local values: before using a `<placeholder>` below, read `references/local.md` in this skill's folder if it exists. Without it, ask for the value.

## Kill criteria (Brandon judges)
If it blocks legitimate public text more than it catches leaks across a month, narrow the patterns or retire it.