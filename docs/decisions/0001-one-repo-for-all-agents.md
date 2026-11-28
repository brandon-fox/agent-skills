# 0001: One skills repo for every agent

- Status: accepted
- Date: 2026-11-27

## Context
Brandon runs the same custom skills in Claude Code, Gemini CLI, Antigravity and Hermes. All four read the same `SKILL.md` format (YAML frontmatter `name` + `description`, kebab-case directory). A repo per agent means a copy of every skill per agent, kept in sync by hand.

## Decision
One private repo, `brandon-fox/agent-skills`. Each skill lives once at `skills/<name>/SKILL.md`. Each agent gets a thin manifest at the root (`.claude-plugin/`, `gemini-extension.json`, `.antigravity-plugin/`) that points at the same `skills/` tree. Prior art: obra/superpowers uses the same layout.

Scope: Brandon's own skills only. Anthropic's built-in skills stay out.

## Split criterion
Split only when a skill must behave differently per agent. First step is an agent-specific file inside the skill (`skills/<name>/references/<agent>.md`), not a second skill and not a second repo.

## Visibility
Public. Personal values live in a private overlay repo; see [ADR 0002](0002-public-base-private-overlay.md).

## Kill criterion (Brandon judges)
If any agent's installed copy of a skill drifts from this repo within the first month (by 2026-12-27), single source isn't holding: revisit this decision.

## Consequences
- One edit updates every agent after each agent's update command.
- Agent-specific tool names inside a skill body (for example `mcp__…` tools) only work where that agent has the tool; that is acceptable until the split criterion trips.
