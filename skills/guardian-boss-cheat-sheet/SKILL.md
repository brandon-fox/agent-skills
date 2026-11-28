---
name: "guardian-boss-cheat-sheet"
description: "Build a pre-fight cheat sheet for a dungeon or raid boss for Sinnaris (Guardian Druid): ability cadence from his own logs plus guide mechanics, mapped to Barkskin/SI/FR/move/kick/soothe/dispel responses."
---

# Guardian Boss Cheat Sheet — Sinnaris

Use this before a key or raid night when Brandon names a dungeon or boss, or after a log review surfaces a mechanic he keeps eating. Output is one table per boss (plus a trash table) he can read in 30 seconds before the pull, saved in the Sinnaris project.

The point is modeling fixed-cadence abilities so he pre-positions on the timer bar instead of reacting to the cast, and naming the one button for each non-cadence threat (enrage, poison, lethal cast) with the prompt that should trigger it. Movement and mechanics, not rotation, are the current struggle; the sheet exists to put the boss bar above the GCD.

## 1. Inputs

1. **His own logs for that fight** (best): run the cadence extraction below.
2. **Dungeon/raid guide** via WebFetch: Method (`method.gg/guides/dungeons/<slug>`) first, Icy Veins second, Wowhead if those fail. Pull only tank-relevant lines: tank busters, frontals, soaks, kites, interrupt priority, enrages, poisons/curses, trash that hurts the tank, CC immunities.
3. **Prior reviews** in the Sinnaris project (`sinnaris/log-review-*.md`, `sinnaris/coaching-*.md`) for abilities that already killed him.

If there is no log for the fight, build the sheet from the guide alone and mark cadence as "unmeasured".

## 2. Cadence extraction from a raw log

- Script only (files are 40–650 MB). For each boss window (`ENCOUNTER_START/END`) and for key trash (key window minus boss windows):
  - Top damage to Sinnaris (`Player-3684-0EED9514`) by source and ability: total, hits, max hit. Count `SWING_DAMAGE_LANDED` only (advanced logs duplicate melee as `SWING_DAMAGE`).
  - For each named ability: cast times from the enemy's `SPELL_CAST_START` (fall back to `SPELL_CAST_SUCCESS`), deduped within 1.5s; report first cast after pull and the interval list. Steady intervals (e.g. 42, 42, 42) are the modelable timers; call them out.
  - Hits Sinnaris took from each ability and total damage, so the sheet shows what he actually ate.
  - Debuffs on Sinnaris with stacks (`SPELL_AURA_APPLIED_DOSE`): max stacks, who applied them, whether anyone dispelled (`SPELL_DISPEL` with Sinnaris as target). A Sinnaris-only slice misses enemy buffs; when a trash mob's melee spikes, grep the full log for that mob to find the buff and its caster (10-14: Keen Taskmaster's 3s cast "Back to Work!" made Warehouse Workers swing 13× faster).
- Cadence from one pull is a sample; say so when intervals vary by more than 25%.

## 3. Map each ability to a response

Use exactly one primary response per row, chosen in this order:

| Response | When | Timing / prompt to write in the row |
|---|---|---|
| **Move** | Frontal, puddle, soak, hide, knockback with a wall, kite path. | The spot and the time to be there (bar minus 3s). |
| **Kick** | A cast on the guide's interrupt list, or any cast that buffs attackers or applies a stack (Back to Work!, Fel Rage, Chaos Bolt). | "Skull Bash on the cast bar"; if the mob isn't kickable, "kill first". |
| **Soothe** | Enrage buff on a mob that is meleeing him (Fel Rage if the cast got off, Demonic Frenzy at 50%). | "Soothe the GCD after the buff lands (10s CD)"; prompt is the nameplate enrage glow. |
| **Dispel** | Poison or curse on him (Heartstop Poison from Street Sneak and Zaen's Envenom, Toxic Spew). | "Remove Corruption on the 2nd stack (8s CD); at 3+ with a boss on you, SI as well; if it won't cast in Bear Form, call for Nature's Cure at 2". |
| **SI** | Named hit ≥ 40% of his HP, or two busters overlapping (e.g. Infernal Crush + Demonic Rage), or 3+ poison stacks with a boss on him. Never on the same hit as Barkskin. SI lasts 6s: press it on the cast bar, not before. | |
| **Barkskin** | Anything on a 30–60s cadence that isn't an SI hit; tank-targeted channels (Chaos Barrage). Note when the ~35s CD lines up with the cadence and when it doesn't. | |
| **FR** | Bleeds and magic DoTs he can't dispel (Grievous Thrash, Spore Spines, Thornspike bleed). | "when a tick exceeds ~5% HP" |
| **Ironfur 3 stacks** | Physical busters that must be eaten facing out (Legion Strike). | |
| **Kill order / pull rule** | Mobs whose passive or cast makes the pull dangerous (Lashers, Magma Totem, Keen Taskmaster, Punisher at 50%), and "never pull the boss with X alive" when a log shows a death to trash inside an encounter. | |

## 4. Output

Per boss, a table: Ability · First · Repeats · What it did to you (from log, or "unmeasured") · Response (with its prompt and timing). Then a trash table for keys with the same columns, enrage and poison rows always present if the dungeon has them. End with a three-line drill order: the fight with the cleanest fixed cycle first, then the kick/soothe/dispel that was missed most.

Save to the Sinnaris project as `sinnaris/cheatsheets/<dungeon-slug>.md`, one file per dungeon or raid, replacing the previous version and keeping a "Measured from" line with the log dates. When he asks for something to glance at in-game, also render it as a single PNG (Playwright screenshot of a minimal HTML table, 2× scale) and send the file.

Keep rows short. No rotation advice in the sheet; that lives in `guardian-log-review`.

## Acceptance

```gherkin
Feature: Boss cheat sheet for Sinnaris

  Scenario: Dungeon with a log on file
    Given Brandon names a dungeon he has a Split log for
    When the skill runs
    Then each boss row shows first cast, repeat interval and damage taken from his log
    And each row has exactly one primary response from the section-3 table with its prompt and timing
    And the sheet is saved to sinnaris/cheatsheets/<slug>.md

  Scenario: Dungeon without a log
    Given no log exists for the dungeon
    When the skill runs
    Then cadence is marked unmeasured and mechanics come from the guide
    And the sheet says which guide it used

  Scenario: Fixed cycle found
    Given an ability repeats at a steady interval (within 25%)
    When the sheet is written
    Then that ability is listed first in the drill order with the time to pre-position

  Scenario: Stacking poison in the log
    Given a poison or curse reached 3+ stacks on Sinnaris with no dispel by him
    When the sheet is written
    Then its row says Remove Corruption on the 2nd stack and names the mob that applies it

  Scenario: Buffed attackers
    Given a trash mob's melee rate spikes while a named buff is on it
    When the sheet is written
    Then the buff's caster and cast name are a Kick or kill-first row
```