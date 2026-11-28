Feature: One source of skills for every agent

  Scenario: Install in each agent with one command
    Given the repo brandon-fox/agent-skills
    When Brandon runs the README install command for Claude Code, Gemini CLI or Antigravity
    Then that agent lists every skill under skills/

  Scenario: Edit once, update everywhere
    Given a change to skills/<name>/SKILL.md merged to main
    When each agent runs its update command
    Then every agent's copy of <name> matches main

  Scenario: Skill is well formed
    Given any directory under skills/
    Then it holds SKILL.md with frontmatter name equal to the directory name
    And a non-empty description
