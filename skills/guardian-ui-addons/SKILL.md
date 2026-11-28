---
name: "guardian-ui-addons"
description: "Specify and maintain Sinnaris's in-game UI and addon setup for Guardian tanking: WeakAuras timer bars from the rotation flow, BigWigs/DBM custom timers from boss cheat sheets, nameplate and Edit Mode layout; record it in the Sinnaris project."
---

# UI & Addons — Sinnaris

Use this when Brandon asks what to track on screen, how to set up timers for a boss, which addons to install, or after a log review shows a miss that a visible timer would have prevented (Mangle sitting ready, SI unused, Murder in a Row eaten, Heartstop Poison at 6 stacks, Fel Rage never soothed). Output is a UI spec he can build in-game in one sitting, saved as `sinnaris/ui-setup.md`, plus WeakAuras custom-trigger Lua where a stock trigger can't do it. Ability facts in the spec come from `sinnaris/meta.md` (verified by `wow-fact-check`), not memory.

The UI exists to serve the decision loop in `guardian-log-review`: the boss bar sits above everything, the Soothe/dispel row sits above the lanes, the GCD lane needs two clocks and two glows, the off-GCD lane needs stacks, charges and HP thresholds.

## 1. Inventory first

- Addons installed: `Interface/AddOns/` folder list and `WTF/Account/<ACCOUNT>/<Server>/Sinnaris/AddOns.txt` through the desktop link, or he pastes `/addons` list. Existing WeakAuras: `WTF/Account/<ACCOUNT>/SavedVariables/WeakAuras.lua` (large; grep for `["id"]` to list aura names, never load it whole).
- Note what's already there before proposing anything; reuse his groups.
- What the 10-14 Archon frames show: default Blizzard UI, action bars small at the bottom, no visible stack counters, center of screen unreadable in a pack. Start from that baseline. Method's interface page suggests Unhalted Unit Frames, BetterCooldownManager, Plater/Platynator, Grid2, BigWigs/DBM.

## 2. The required displays (build in this order)

| Display | Addon | Spec |
|---|---|---|
| Mangle + Thrash cooldown bars | WeakAuras, two bars side by side, center-low | Trigger: Cooldown Progress (Spell) 33917 and 77758; show always in combat; glow at 0. Mangle bar also glows on aura 93622 (Gore). This is the fix for Mangle being pressed 1/3 as often as Thrash. |
| **Poison/curse stack counter** | WeakAuras icon with stack text, next to the player frame | Trigger: Debuff on player, type Poison or Curse (any name), show stacks. At 2 stacks it turns red and the text depends on threat: **"DISPEL"** when `UnitThreatSituation("player")` is nil or 0 (nothing on him: Remove Corruption + re-bear), **"CALL DISPEL"** when he is tanking (Remove Corruption drops Bear Form, verified 2026-10-15). At 3+ while tanking, add "SI". Heartstop Poison reached 6 stacks twice on the +11 with no dispel call. |
| **Enrage on a mob hitting you** | Plater (preferred) or WeakAuras | Plater: enable the built-in enrage border/glow on nameplates and add "Fel Rage", "Demonic Frenzy", "Back to Work!" to the cast-bar color list. WeakAuras fallback: Buff on target, dispel type Enrage, icon with sound "SOOTHE". |
| **Soothe + Remove Corruption cooldown icons** | WeakAuras icon row beside the utility icons | Spells 2908 (Soothe, 10s) and 2782 (Remove Corruption, 8s). Desaturate on cooldown. Remove Corruption's icon carries a small "drops form" tag so he never presses it with a boss on him. Position next to Skull Bash so the three "stop" buttons read as one group. |
| Gore / Galactic Guardian glows | WeakAuras, icon glow on the action button or next to the bars | Aura 93622 and 213708 on player. GG icon shows "+8" text. |
| Ironfur stacks + remaining | WeakAuras bar with stack count | Aura 192081; red when < 2 stacks while in combat and a hostile is targeting player (custom check `UnitThreatSituation("player")` ≥ 2). Off-tank in raid still shows it. |
| Rage bar with 40 and 80 marks | WeakAuras or the default resource bar moved to center | Ticks at 40 (Ironfur/Raze cost) and 80 (Raze-for-Gore line if Harnessed Rage is talented). |
| Barkskin, Lunar Beam, Incarnation cooldown icons | WeakAuras icon row above the bars | 22812, 204066, 102558. Desaturate on cooldown; glow when ready in combat. Lunar Beam ready in combat for > 5s = missed cast, make it flash. |
| SI charges + FR charges | WeakAuras icons with charge count | 61336 and 22842. SI icon pulses when HP < 50% and a charge is up. SI lasts 6s: a bar under the icon so he sees it expire (on the +11 it ran out 6s before the hit that killed him). |
| Boss timers | BigWigs (preferred) or DBM; keep bars near the center, large | Stock encounter bars on; add custom bars from the cheat sheet where the stock module is missing or vague. |
| Cast bars of enemies | Plater or default nameplates with cast bars on | Interrupt list from the cheat sheet gets a nameplate highlight: Back to Work! (Keen Taskmaster), Chaos Bolt, Fel Rage in distinct colors; kickable casts bright, everything else dim. |
| Kill-order marks | Plater script or MRT note | Keen Taskmaster, Lashers, Magma Totem, Mirror Images, Nibbles: nameplate color override so the target call is visual. |
| Positioning | Edit Mode | Player and target frames flanking the center, cast bar directly under the timer bars, nameplate stacking on, camera max distance via `/console cameraDistanceMaxZoomFactor 2.6`. Raise the action bars and scale them up: at the Archon capture size they are a row of dots. |

Macros to pair with the displays (from Method/Dreamgrove): `/cast [@mouseover,help,nodead] Remove Corruption; /cast [@mouseover,harm,nodead][] Soothe` on one key; `/cast [@focus,exists,harm] Skull Bash; Skull Bash` for the focus kick.

## 3. Boss timers from cheat sheets

For every fixed-cadence ability in `sinnaris/cheatsheets/*.md` (steady interval within 25%): a BigWigs custom bar or a WeakAura with a repeating timer started on `ENCOUNTER_START` (custom trigger on `ENCOUNTER_START` event, `C_Timer.NewTicker` for the interval, stop on `ENCOUNTER_END`). Give each a 3s pre-warning sound and a text that names the action, not the ability ("BARREL", "EDGE", "SI", "CALL DISPEL"). Example from Murder Row: Zaen 42s cycle — Spree @8s, Envenom @26s (SI; the poison it leaves is the healer's dispel), Barrel @36s.

When writing WeakAuras custom code, deliver the Lua (trigger, untrigger, custom text) as a code block he pastes into a new aura; don't try to generate an import string.

## 4. Addon list

Recommend only what the displays above need: WeakAuras, BigWigs (+ season module) or DBM, Plater, Details! (cast-count check after a run: Mangle vs Thrash, Soothe casts > 0), Mythic Dungeon Tools for pull planning (three of four +11 deaths were pull composition), OmniCD if he wants party kicks visible. Flag anything installed that overlaps (two boss-mod addons, two nameplate addons).

## 5. Output

Chat: the three displays that address the latest review's biggest cost, then the rest as a checklist. Project: `sinnaris/ui-setup.md` with every display's spec, the custom-trigger code blocks, the boss timer list per dungeon, and a "Built" checkbox column he can tick. Replace the previous version; keep the checkboxes he ticked.

Unknowns to flag inline: which addons he already runs, his current WeakAuras groups, whether Harnessed Rage is talented (decides the 80-rage mark), whether Soothe casts in Bear Form without shifting (medium confidence; one press at a dummy settles it).

## Acceptance

```gherkin
Feature: UI and addon setup for Sinnaris

  Scenario: Review found Mangle under-pressed
    Given the latest log review's biggest cost is Mangle usage
    When the skill runs
    Then the first display in chat is the Mangle/Thrash cooldown pair with the Gore glow

  Scenario: Review found an undispelled poison
    Given the latest review shows a poison or curse at 3+ stacks with no dispel from anyone
    When the skill runs
    Then the stack counter with the threat-aware DISPEL / CALL DISPEL text is among the first three displays

  Scenario: Fixed-cadence boss ability
    Given a cheat sheet lists Murder in a Row every 42s from 0:36
    When the skill runs
    Then ui-setup.md contains a repeating timer for it with a 3s pre-warning labeled BARREL

  Scenario: Custom WeakAura needed
    Given a display can't be built with stock triggers
    When the skill runs
    Then it provides trigger, untrigger and display Lua in a code block and does not emit an import string

  Scenario: Existing setup
    Given WeakAuras.lua lists an aura already covering Ironfur stacks
    When the skill runs
    Then the Ironfur row says reuse existing and names the aura
```