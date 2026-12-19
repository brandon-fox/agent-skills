# 0002: Public base, private overlay

- Status: accepted
- Date: 2026-11-28

## Context
The skills serve two audiences. Brandon's own machines need his real paths, host names, doc links and home details. A portfolio and shared copy must carry none of them, and must be free to evolve on its own.

## Decision
Two repos.
- **Public** (this repo): scrubbed skills. Personal values appear as `<placeholders>` (for example `<vault>`, `<gaming-pc>`, `<scorecard-doc>`). A skill that uses one says to read `references/local.md` in its folder, and to ask when that file is missing.
- **Private overlay** (`brandon-fox/agent-skills-private`, the original repo, renamed): merges this repo's `main` and adds only overlay files: `skills/<name>/references/local.md` (placeholder values), `.gitleaks.local.toml` (personal rules for the leak guard; it extends `.gitleaks.toml`), private-only skills and private docs. It is the personal install.

Overlay files are git-ignored here, so they can't be committed by accident; the private repo adds them with `git add -f`. The private repo keeps its own history and syncs by merging this repo's `main` (never a force-push of its `main`). Because the overlay only adds files, those merges don't conflict.

Plugin names stay the same in both repos. Install one or the other on a machine, never both.

## Rules
- Nothing personal is ever committed here: the leak guard checks every file, and the private repo's `.gitleaks.local.toml` adds its personal terms there.
- An overlay never edits a file this repo owns. If it must, change this repo first (add a placeholder) and overlay the value.

## Kill criterion (Brandon judges)
If a public merge forces an overlay conflict, or a personal value reaches this repo's history, within the first month (by 2026-12-28), revisit the split.

## Later
Plugins and specially mapped skill sets (for example the WoW coaching skills) are candidates to move into their own repos. Until then, one skills repo serves the personal space.
