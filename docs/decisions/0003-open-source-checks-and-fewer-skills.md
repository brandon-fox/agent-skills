# 0003: Open-source checks, fewer skills

- Status: accepted
- Date: 2026-12-19

## Context
Brandon wants less custom code and more maintained open-source tools. The repo carried two hand-written checks (a leak-guard script and a regex for SHA-pinned Actions) and 15 separate WoW skills that load and cross-reference each other.

## Decision
- Leak guard: gitleaks (MIT) runs in pre-commit with `.gitleaks.toml`, which keeps gitleaks' built-in secret rules and adds the old personal-value rules. The private overlay extends it with `.gitleaks.local.toml`.
- Action pinning: zizmor's `unpinned-uses` audit replaces the regex and adds the rest of zizmor's workflow security audits.
- WoW: 15 skills become 5. `wow-log-review`, `wow-video-coaching`, `wow-meta-research` and `wow-prep` each route to one mode file under `references/`; `wow-fact-check` is unchanged. Mode files keep their old content and history (`git mv`).

## Consequences
- The private overlay must rename `.leak-terms` to a `.gitleaks.local.toml` and move each `references/local.md` into the merged skill's folder.
- Installs that named an old WoW skill must switch to the merged one.

## Kill criterion (Brandon judges)
If gitleaks or zizmor blocks legitimate commits more often than it catches a real problem by 2027-01-31, narrow its rules; if a merged WoW skill loads the wrong mode twice, split it back.
