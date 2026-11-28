---
name: "guardian-video-coaching"
description: "Coach Brandon's tank play from a night's Archon recordings: run frame sync and frame review, merge each moment's log facts with what the screen showed, critique it, and write a dated coaching plan with drills to the character's project."
---

# Video Coaching (Sinnaris; Sylvas with --name)

Use when Brandon asks to review the recordings, critique a night, or coach movement and mechanics. The log review says *what* went wrong; this says *why* it went wrong on screen and what to practice. Pipeline: `archon-log-frame-sync` (local compute) → `archon-video-review` (a dozen frames) → this skill (critique and plan). Compute stays on his PC; the conversation carries only the index, the sheets opened, and the report.

## 1. Order of operations

1. Run the character's log review first if there isn't one for the night (`guardian-log-review` for Sinnaris, `prot-warrior-log-review` + `back-hit-scan` for Sylvas). Export its flagged moments to `extra.json` (`{t, type, note, seek}`) so frame sync ranks them with its own.
2. Run `archon-log-frame-sync` with `--moments extra.json`. Read `index.txt`.
3. Run `archon-video-review` within budget.
4. Load the cheat sheet for each dungeon/boss involved (`sinnaris/cheatsheets/*.md`) and the newest coaching doc, to catch repeats.
5. Write the critique below.

## 2. Critique each reviewed moment

Merge the three sources into one judgment per moment:

| Source | Supplies |
|---|---|
| Log | what hit, how hard, what was up, what was pressed, what was ready |
| Frame | where he was, where he faced, what warning was visible, what the cursor did |
| Cheat sheet | what the intended answer was and when the bar should have moved him |

Classify the root cause, one per moment, in this order of blame (first that applies):
1. **Awareness** — warning was on screen, he didn't act (`tunnel-rotation`, `defensive-late` with SI/Barkskin ready).
2. **Plan** — no decided spot or answer for a known mechanic (`wrong-spot`, `no-move` on a cheat-sheet row).
3. **Execution** — right idea, late or sloppy (`late-move`, `facing`).
4. **UI** — the warning wasn't visible (`ui-blind`): hand off to `guardian-ui-addons` with the exact display needed.
5. **Unavoidable** — say so; don't coach what wasn't his.

Be direct. Name the mistake, the cost in HP% or damage, and the one thing to do instead, in the same sentence. No softeners, no praise padding; one line of what went right at the top is enough.

## 3. Report in chat

1. Coverage: log, recordings matched, sheets reviewed, sync check.
2. What went right (one to three lines, with numbers).
3. Moment table: rank, fight, time, root cause, cost, fix. Deaths first.
4. Three coaching themes, each tying several moments together (e.g. "moves on the hit, not the bar": Murder in a Row, Thornspike, Bedrock Slam).
5. Drills, max three, each with a measurable gate for the next night ("zero Murder in a Row hits", "SI cast before every Caustic Waves", "Mangle count ≥ Thrash count").
6. Hand-offs: UI gaps to `guardian-ui-addons`, keybind reach problems to `guardian-spec-keybind-reconcile`, new cadences to `guardian-boss-cheat-sheet`.
7. Watch list for him: at most 6 clips (recording, seek, one line), offered as 20s cuts (`ffmpeg -ss V -t 20 -c copy`) into `_<char>-review\<date>\clips\` on a yes.

## 4. Record

Write `sinnaris/coaching-YYYY-MM-DD.md` (or the Sylvas project equivalent) with sections 1–6 and a "Repeat offenders" list comparing against the previous coaching doc. On a yes, add each drill as a p4 task in the character's Todoist project. Propose cheat-sheet rows for any new fixed-cadence mechanic found.

## Acceptance

```gherkin
Feature: Video coaching from Archon recordings

  Scenario: Full night
    Given a log review, matched recordings and reviewed sheets exist
    When the skill runs
    Then every reviewed moment has one root cause from the ordered list, a cost and a fix
    And the report has three themes and at most three drills with gates
    And coaching-<date>.md is written to the project

  Scenario: Warning was visible
    Given the frame shows the boss-mod bar for an ability that hit him
    When the moment is classified
    Then the root cause is Awareness, not Execution or UI

  Scenario: Warning was not visible
    Given no cast bar or boss bar for a cheat-sheet ability appears in the frame
    Then the root cause is UI and a display request is handed to guardian-ui-addons

  Scenario: Repeat
    Given a moment matches a drill from the previous coaching doc
    Then it is listed under Repeat offenders with both dates

  Scenario: No recordings
    Given no recording matched any fight
    Then the skill reports from the log only and says video coaching was not possible for those fights
```