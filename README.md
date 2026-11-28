# agent-skills

Brandon Fox's skills for coding agents, one copy for every agent: personal ops (task intake, closure evidence, daily scorecard, project reviews), memory and token-budget runs, a public-repo leak guard, and World of Warcraft tank coaching from combat logs and recordings.

Each skill is `skills/<name>/SKILL.md`. Why one repo: [ADR 0001](docs/decisions/0001-one-repo-for-all-agents.md). Why a public base with a private overlay: [ADR 0002](docs/decisions/0002-public-base-private-overlay.md). Behaviour: [specs/](specs/).

Skills that need machine-specific values use `<placeholders>` and read `references/local.md` in their folder. Add your own file there (it's git-ignored) or let the agent ask.

## Install (one command per agent)

| Agent | Install | Update |
|---|---|---|
| Claude Code | `/plugin marketplace add brandon-fox/agent-skills` then `/plugin install agent-skills@agent-skills` | `/plugin marketplace update agent-skills` |
| Gemini CLI | `gemini extensions install https://github.com/brandon-fox/agent-skills` | `gemini extensions update agent-skills` |
| Antigravity | `agy plugin install https://github.com/brandon-fox/agent-skills` | same command again |
| Hermes | VERIFY: needs a `.hermes-plugin/` bootstrap; not built yet | |

## Checks

`pre-commit install` once. CI runs `pre-commit run --all-files` and nothing else.

## Adding a skill

`skills/<kebab-name>/SKILL.md` with frontmatter `name` equal to the directory and a `description`. Agent-specific detail goes in `skills/<name>/references/<agent>.md`, never a second copy.
