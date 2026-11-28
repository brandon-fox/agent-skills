---
name: "forever-leveling-progress"
description: "Check Brandon's WoW Forever leveling progress against the project leveling plan and give the next three steps; use when he reports level, zone or asks what's next."
---

# Forever Leveling Progress

Inputs: Brandon's current level, zone, /played (optional), gear or professions he mentions. Source of truth: project doc `claude/forever-leveling-plan.md`.

## Steps
1. Read the leveling plan and `claude/forever-launch-log.md` (project docs).
2. Check for news since the log's last date: hotfixes, XP or class changes, queue/ruleset issues. Search the web; record anything new in the launch log with a date.
3. Place Brandon on the route table. Name, at most:
   - the next zone or dungeon (with its quests to collect first),
   - the next milestone (respec at 16, Victory Rush 20, Legacy 25/45, mount + dual spec 40, raids Dec 9),
   - one upgrade (weapon, shield, stone, bag, profession step).
   That is the whole answer — three items. No full plan dump.
4. Flag pace only if useful: compare /played to the plan's benchmarks; no judgment of hours played.
5. If a fact is contested or new, mark it VERIFY inline and keep going.

## Record (on yes)
- Update the plan's route table only when a level range, dungeon or milestone proved wrong in play; note it in the launch log change log with a timestamp.
- Never add dated Todoist tasks for leveling; leveling has no due dates.

## Acceptance
```gherkin
Feature: Forever leveling progress
  Scenario: Brandon reports his level
    Given Brandon says he is level 17 in The Barrens
    When the skill runs
    Then it returns exactly three next steps drawn from the plan
    And it mentions Ruins of Lordaeron and Wailing Caverns with their quest prep

  Scenario: Plan contradicted by play
    Given a dungeon level range in the plan was wrong in play
    When Brandon confirms
    Then the plan row is corrected and the change log gets a receipt
```