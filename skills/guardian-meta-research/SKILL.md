---
name: "guardian-meta-research"
description: "Research the current Guardian Druid meta for Sinnaris (patch notes, rotation priority, talents, stat priority, BiS, dungeon pool) and record dated changes in the Sinnaris project."
---

# Guardian Meta Research — Sinnaris

Use this when Brandon asks what changed, before a log review after a patch, when a new season or dungeon pool starts, or roughly weekly during an active season. Output is a short diff against the last known state, saved to the project, so `guardian-log-review` and `guardian-boss-cheat-sheet` judge against the current meta rather than training-data memory.

## 1. Establish the baseline

Read `sinnaris/meta.md` in the Sinnaris project (create it on first run). It holds the last-confirmed: patch/build, hero tree, rotation priority, talent build string or summary, stat priority, M+ BiS by dungeon, trinket list, dungeon pool, and the date each was confirmed. Also read `sinnaris/gear-plan.md` so recommendations don't contradict the gear path.

## 2. Search (WebSearch, standard mode first; extended for patch-week changes)

Run these in one turn:
- `Guardian Druid rotation <current patch>` — Icy Veins (`icy-veins.com/.../guardian-druid-pve-tank-rotation-cooldowns-abilities`), Method (`method.gg/guides/guardian-druid/playstyle-and-rotation`).
- `Guardian Druid talents <patch> Mythic+` and `... raid` — Method talents page, Icy Veins builds, Wowhead if needed. Note Elune's Chosen vs Druid of the Claw and whether the recommendation flipped.
- `Guardian Druid stat priority <patch>` and `Guardian Druid BiS <season>` — Method gearing.
- `Guardian Druid hotfix` / `Druid class changes <patch>` — Wowhead news, Blizzard patch notes.
- `Mythic+ dungeon pool <season>` and dungeon tier list — for which cheat sheets to build next.
- Archon (`archon.gg`) Guardian Mythic+ page for top-player cast counts, uptimes and talent popularity; cite it when it loads, flag it when it doesn't.

Prefer pages dated within the current patch. WebFetch each one with a prompt that asks for the priority list verbatim and the cooldown values; don't paraphrase a rotation from memory.

## 3. Diff

For each baseline field: unchanged / changed (old → new, source, date). Translate changes into what Sinnaris should do differently:
- Priority or cooldown change → update the "Standing facts" block in `guardian-log-review` (propose a skill update) and the flow chart if one is published.
- Talent change → say which abilities appear or disappear so reviews don't recommend buttons he lacks.
- BiS or stat change → one line on how the gear plan shifts; don't rewrite the gear plan here.
- Dungeon pool change → list cheat sheets to build or retire.

Flag anything the sources disagree on and pick one, stating why (Method for talents/gear, Icy Veins for rotation wording, Archon for what top players actually do).

## 4. Record

Rewrite `sinnaris/meta.md` with the new confirmed state and a dated changelog entry at the bottom (newest first, five lines max per entry). In chat: the diff only, then sources as markdown links. No change → say so in one line and still update the confirmed-on dates.

## Acceptance

```gherkin
Feature: Guardian meta research for Sinnaris

  Scenario: Weekly check with no changes
    Given sinnaris/meta.md exists
    When the skill runs and sources match the baseline
    Then chat says nothing changed in one line
    And meta.md confirmed-on dates are updated

  Scenario: Rotation priority changed
    Given a source shows a different priority order or cooldown than the baseline
    When the skill runs
    Then the diff shows old → new with source and date
    And it proposes updating the standing facts in guardian-log-review

  Scenario: Source disagreement
    Given Method and Icy Veins recommend different hero trees
    When the skill runs
    Then it names both, picks one, and gives the reason

  Scenario: First run
    Given sinnaris/meta.md does not exist
    When the skill runs
    Then it creates it with every baseline field and a confirmed-on date
```