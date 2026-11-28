---
name: "forever-log-review"
description: "Pull Brandon's WoW Forever combat log from his PC and review his Tauren Protection Warrior tanking per dungeon pull; record fixes in the WoW FOREVER project."
---

# Forever Log Review — Tauren Prot Warrior

Forever is a separate game from retail. Do not apply retail Prot Warrior kit, talents, or Archon data. Source of truth: project doc `claude/forever-character-spec.md`.

## 1. Get the log
1. Raw `WoWCombatLog*.txt` from the Forever install's `Logs` folder via the device bridge. VERIFY the folder name the first time (`_classic_` or a Forever-specific folder) and write it back into this step.
2. Warcraft Logs report link — only if WCL supports Forever (VERIFY). If yes, reuse the API flow from `prot-warrior-log-review` 2A (credentials stay in env vars on Brandon's PC, run through the device shell).
3. If neither: ask for the file. Do not retry blocked network routes.

Prereqs Brandon controls: `/combatlog` before the first pull; Advanced Combat Logging on (System → Network). Outside raids the file only flushes after enough events — a short log may be incomplete; say so.

Parse with a script; never load the log into context. Split pulls on `ENCOUNTER_START/END` for bosses and on combat gaps > 10s for trash.

## 2. Analyze per pull (Forever kit)
| Check | Flag when |
|---|---|
| Coverage | Log ends mid-pull |
| Shield Block | Not used on CD while taking melee (off-GCD, blocks two) |
| Revenge | Proc available > 1 GCD unused |
| Threat spread | A pack mob never got Sunder/Revenge/Thunder Clap before a healer was hit |
| Taunt | Mob on healer > 2s without Taunt/Mocking Blow |
| Opener | Demoralizing Shout used as first threat (generates none in Forever) |
| Thunder Clap / Demo Shout | Missing on 2+ mobs |
| Shield Bash | Caster casts completed with Bash available |
| Rage | Pulls started at 0 rage; Heroic Strike queued into a dying mob |
| Defensives | Shield Wall/Last Stand/Retaliation/War Stomp unused in a spike |
| Deaths | Last 10s: damage taken, buttons pressed |

Always cite timestamps. Mechanics facts: run `wow-fact-check` first; Forever values differ from retail.

## 3. Report (chat)
Coverage line → what went right (2–4) → biggest cost (one, with numbers) → timestamped gaps → one drill → sources.

## 4. Record (offer; do on yes)
Append a dated row to project doc `claude/forever-run-log.md` (create if missing): date, dungeon, level, deaths, top 3 fixes. One drill max as a Todoist task only if Brandon asks.

## Acceptance
```gherkin
Feature: Forever log review
  Scenario: Raw log from the PC
    Given the desktop link is present and a Forever combat log exists
    When the skill runs
    Then it parses the file with a script and reports per pull with timestamps

  Scenario: Retail data leak
    Given a retail Archon page or Sylvas talent note is available
    When the skill judges an ability
    Then it uses only Forever sources and the Forever character spec

  Scenario: Unknown log folder
    Given the Forever Logs path is still VERIFY
    When the skill finds the file
    Then it records the confirmed path in step 1
```