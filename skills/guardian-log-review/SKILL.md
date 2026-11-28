---
name: "guardian-log-review"
description: "Review Sinnaris's Guardian Druid combat logs (raw WoWCombatLog splits, WCL report, or Events CSV) for rotation timing, cooldown usage, defensives and deaths, and record the review in the Sinnaris project."
---

# Guardian Log Review — Sinnaris

Use this when Brandon uploads combat log splits, pastes a Warcraft Logs link, or asks for a run, boss, rotation or death review for Sinnaris. Output is a direct, timestamped review in chat plus a doc in the Sinnaris project. Keep Sinnaris and Sylvas (Prot Warrior, `prot-warrior-log-review`) separate. Any ability fact stated in a review that isn't a measured value goes through `wow-fact-check` first; `sinnaris/meta.md` holds the verified rows. `sinnaris/spec-and-keybinds.md` holds his macros and bar layout.

Standing goal (2026-11-01): **cut damage taken while raising DPS**, and map every recommended change to a measured, projected gain. Don't assume what needs changing; measure the value of each press first.

## Standing facts (update when the Character Spec changes)

- **Sinnaris-Mal'Ganis-US**, Guardian Druid, log GUID `Player-3684-0EED9514`. Elune's Chosen, loadout "Stop Trolling Spec" (export string in `sinnaris/spec-and-keybinds.md`). No Raze. Swipe is talented but Moonfire is the filler (0 Swipes on 11-01). Maul has a cooldown. Wild Guardian apex, Gore, Galactic Guardian, Scintillating Moonlight, Incarnation: Guardian of Ursoc talented.
- Spell IDs that matter: Mangle 33917 · Thrash 77758 (bear dot 192090) · Maul 6807 · Moonfire 8921 (dot 164812, 18s, pandemic cap 23.4s; initial hit is 164812 non-periodic) · Ironfur 192081 · Barkskin 22812 · Frenzied Regeneration 22842 (10 rage) · Survival Instincts 61336 (6s) · Lunar Beam 204066 (ignore the duplicate 1270292 cast) · Incarnation 102558 · Wild Guardian reactivation cast 1269658, Wild Guardian buff 1269616, **Dream Conduit 1308176**, Spirit's Wrath 1308093 (spirit attacks) · Skull Bash 106839 (ignore 93985) · Soothe 2908 (10s CD; castable in Bear Form) · Remove Corruption 2782 (8s CD, poison and curse; **castable in Bear Form on this build**, log-proven 10-24/10-25/10-28) · Wild Charge 16979 · Growl 6795 · Gore buff 93622 · Galactic Guardian buff 213708 · Natural Resilience 1278800 · Ursoc's Fury 372505 · Matted Fur 385787. Legacy, only if re-talented: Raze 400254.
- Measured effective cooldowns (Nov 2026 gear): Mangle ~4.8s (Gore resets), Thrash ~4.8s, GCD ~1.2s outside Lust, Ironfur 7s/stack, Barkskin ~34s, **Lunar Beam 40s** (60s base, Lunation −20s flat since 12.1.0; Moonfire does not shorten it), Incarnation 110–135s (rage-dependent via Ursoc's Guidance, ~35s duration), SI 2 charges / 180s.
- Measured value per press (11-01, four keys; re-measure each review): Lunar Beam ~539k; Thrash ~279k + ~21 rage; Moonfire on an undotted mob = the dot + **12% DR on that mob** (Scintillating Moonlight); Gore Mangle ~46k + 11.6 rage; Moonfire on a mob with ≥8s of dot left ~8k and no added DR. Ironfur damage-taken ratio by stack (melee, no Barkskin/SI): 0.41 / 0.30 / 0.23 / 0.19 / 0.16 / 0.13 for 0–5 stacks.
- **His macros fire defensives** (see `sinnaris/spec-and-keybinds.md`): Thrash Fur = Thrash + Ironfur (81–85% of Ironfurs on 11-01), Barkskin mang = Mangle + Barkskin (57%), Moon Growl = Growl + Moonfire. Attribute each Ironfur/Barkskin to a macro press before judging timing: a success or fail within 0.1s of a Thrash/Mangle press, success or fail. Confirm a macro by offset clustering (Ironfur−Thrash offsets pile up at fixed values, e.g. +0.04s) and by Ironfur "Not enough rage" fails landing in the same millisecond as a Thrash press. The Ironfur macro stays (decision 11-01: hit coverage 96%); Shift-E is the 0-stack top-up.
- **His deliberate choices — never flag these as faults:**
  - Incarnation lined up with Lunar Beam, and Incarnation held for some boss fights, because Incarnation removes the FR cooldown. FR pressed back to back at full HP inside Incarnation is intentional: the overheal becomes Natural Resilience shields (18.0M absorbed on 11-01).
  - Moonfire tags on pull openers (ranged tag from the door; 12% DR on each tagged mob), even at 0 rage.
  - Moonfire while running or out of melee range (no swing of his within 1.5s, or Mangle range/facing fails nearby): it is the only press.
  - The post-Incarnation press: a Wild Guardian reactivation fires 0.0–0.9s after every Incarnation (42/42 on 11-01). It grants Dream Conduit; it is not the spirit.
- **Wild Guardian two-press mechanic:** Incarnation → reactivation (1269658) → Dream Conduit (60s, "your next Maul will awaken a guardian spirit") → a real Maul (6807) consumes it → spirit (resets Thrash and Mangle, +30% to them for 8s, +8 rage per spirit attack). A Dream Conduit that expires at 60s with no Maul pressed is a lost spirit.
- Decision loop: boss bar under 3s → defensive or move first (Barkskin, SI or Incarnation on every named tank buster). Utility row, one GCD, above the rotation: enrage on a mob hitting him → Soothe (Voidscar: Bolster, then Feral Rage; never Brutal Overseer); poison or curse at 2+ stacks → Remove Corruption (works in Bear Form) or call the healer dispel, SI at 3. GCD lane: Lunar Beam on cooldown unless Incarnation is due within ~10s (then together) → Thrash on CD → Mangle on CD → **in melee with Gore up and the target's Moonfire dot ≥8s, Mangle** → Maul inside Dream Conduit → GG Moonfire → Moonfire on an undotted attacker → Moonfire filler. Off-GCD: Ironfur (macro) while anything melees, Shift-E at 0 stacks with 40+ rage, Barkskin on CD or on the buster, SI on named 40%+ hits or HP < 50%, FR below ~70% HP, on bleeds/magic, or freely inside Incarnation.
- Known standing faults (10-12 → 11-01): tank busters taken with the boss-mod bar visible and nothing up (11-01 Atroxus Hulking Claw: 3 of 4 reviewed frames); Dream Conduit expiring without the Maul (22 of 42 on 11-01); in-melee early-refresh Moonfires inside Gore (55/key on 11-01); Lunar Beam holds not tied to Incarnation (~12% of combat); pulls entered with low rage (median 13–26) and 0 Ironfur; SI charges spent early and gone for the big hit; Soothe pressed on mobs with no enrage; packs held in ground effects (Magma Totem, Poison Splash puddles); kick-ready Volley/Lava Bolt completing.

## 1. Identify the input

1. **Raw combat log splits** (`Split-<ts>-<Fight>.txt` or `WoWCombatLog*.txt`), uploaded or reachable through the desktop link. Preferred; go to 2A. The full night log on the PC may hold fights that were never uploaded as splits, and an uploaded file may be a partial snapshot of a log that kept growing (11-01: 139 MB uploaded, 257 MB on the PC); list every `CHALLENGE_MODE_START` in the PC copy before choosing what to review. An uploaded `Split-` file and the full log can be the same content; check before parsing both.
2. **Warcraft Logs report** from the Archon app: follow section 2A of `prot-warrior-log-review` with Sinnaris's name; credentials and network rules there apply.
3. **Events CSV**: follow section 2C of `prot-warrior-log-review`.

## 2A. Parse raw logs (always with a script, never into context)

- Files are 40–650 MB; `grep`/Python only. Keep lines where Sinnaris is source or destination plus `ENCOUNTER_*`, `CHALLENGE_MODE_*`, `UNIT_DIED`, `ZONE_CHANGE`. On the PC: `grep -E "Player-3684-0EED9514|ENCOUNTER_START|ENCOUNTER_END|CHALLENGE_MODE_START|CHALLENGE_MODE_END"` takes ~7–10s.
- A Sinnaris-only slice loses enemy-side casts and buffs. Grep the full log a second time for named mob abilities (casts, `SPELL_INTERRUPT`, enrage `SPELL_AURA_APPLIED/REMOVED`, `SPELL_DISPEL`) when a death, burst, kick or Soothe question needs them.
- Split keys on `CHALLENGE_MODE_START/END`, bosses on `ENCOUNTER_START/END` (`ENCOUNTER_END` field 6 = 1 is a kill). A split file with no `CHALLENGE_MODE_START` is a raid boss. A key with no `CHALLENGE_MODE_END` was abandoned; use the last event as its end.
- **Delves** (`ZONE_CHANGE` difficulty 208, no `ENCOUNTER_*` events): solo, no healer. Split fights by combat gaps (> 15s with no damage involving him) and name bosses from `UNIT_DIED`. Flag that delve numbers don't compare directly with key numbers; trends still count.
- Advanced logs carry both `SWING_DAMAGE` and `SWING_DAMAGE_LANDED` per hit: count `SWING_DAMAGE_LANDED` only, or every melee figure doubles.
- Field map (0-indexed after splitting the CSV, verified 11-01): the advanced-params unit is the **source** on `SPELL_CAST_SUCCESS` and the **destination** on `*_DAMAGE`. On Sinnaris's `SPELL_CAST_SUCCESS`: `f[14]` current HP, `f[15]` max HP, `f[22]` power type (1 = rage), `f[23]` rage ×10, `f[25]` power cost ×10, `f[26]/f[27]` position, `f[28]` uiMapID. `SPELL_*_DAMAGE`: amount `f[31]`, **unmitigated amount `f[32]`**, overkill `f[33]`, school `f[34]`, absorbed `f[37]`. `SWING_DAMAGE_LANDED`: amount `f[28]`, unmitigated `f[29]`, school `f[31]`, absorbed `f[34]`, rage of the hit unit `f[20]`, position `f[23]/f[24]`, uiMapID `f[25]`. `SPELL_ENERGIZE` trailing fields: amount, overflow, power type. `SPELL_ABSORBED`: amount `f[-3]`, absorbing spell name `f[-5]`. Fully absorbed hits arrive as `SPELL_MISSED`/`SWING_MISSED` with `ABSORB`.
- Incoming damage = amount + absorbed (plus fully absorbed misses). Mitigation ratio = (amount + absorbed) / unmitigated; group by Ironfur stacks with Barkskin/SI off to measure each stack.
- `SPELL_CAST_SUCCESS` precedes the `SPELL_AURA_REMOVED` that consumes a proc, so Mangle-then-Gore-removed = used; Gore `REMOVED` with no Mangle = expired; Gore `REFRESH` while active = overwritten.
- Moonfire dot state per target: rebuild expiry from `SPELL_AURA_APPLIED/REFRESH/REMOVED` of 164812 by Sinnaris (applied = +18s; refresh = min(remaining + 18, 23.4)).
- Auras can be up before `ENCOUNTER_START`: pre-scan to seed buff state. All auras are removed and logged *before* `UNIT_DIED`: read "what was up at death" at death minus 1s.
- `SPELL_CAST_FAILED` "Not yet recovered" counts key-mashing per button; "Not enough rage" on Ironfur/Maul/FR shows rage competition.
- "Active" time = seconds within 6s of any damage event involving Sinnaris. "Tanking" = within 3s of a melee hit taken. "In melee" for a cast = one of his own swings landed or missed within 1.5s and no Mangle range/facing fail within 1s.
- Positions: fine for *where* (pack locations, normalized with the `MAP_CHANGE` bounds) and for a moving / not-moving flag from position change between his own casts; don't report yards moved as a precise number.

## 3. Analyze per key and per boss

| Check | Compute | Flag when |
|---|---|---|
| Cast rate | GCD casts per active minute; split tanking vs off-tank | Key bosses < 35 cpm; raid < 30; off-tank < 25 |
| Per-press value | Damage and rage per Thrash, Mangle (Gore / no Gore), Moonfire (fresh / pandemic / ≥8s refresh), Lunar Beam, Maul, spirit | Re-measure every review; feeds Projections |
| Gore and Moonfire | Gore procs used/expired/overwritten; **in-melee plain Moonfires inside Gore on a target with ≥8s of dot** (the swap); Mangle/Thrash as a secondary read | > 20 per key |
| Moonfire DR coverage | Share of creature damage taken from mobs without the dot; Moonfires that dotted a fresh mob; split all Moonfires in-melee vs out-of-melee | Undotted share > 8% |
| Thrash | Casts and median interval; bear dot uptime on primary target | Dot uptime < 90% on a boss |
| Galactic Guardian | Procs used vs wasted | > 30% wasted |
| Dream Conduit | Reactivation presses per Incarnation; Conduits consumed by a Maul vs expired at 60s; spirit (Spirit's Wrath) within 3s of the Maul | Any Conduit expired |
| Ironfur | Melee hits with ≥1 stack (count and damage-weighted); 0-stack hits with rage ≥ 40; share fired by the Thrash macro | Hit coverage < 92%; 0-stack-with-rage hits > 10 per key |
| Absorb layers | Ursoc's Fury, Matted Fur, Natural Resilience (inside vs outside Incarnation), healer shields | Report; no flag |
| Damage school | Physical vs magic damage taken | Magic > 50% while rage goes to Ironfur — point at kicks/stops |
| Rage | Overflow; casts at full rage; rage at the first hit of each pull and at pull end | Overflow > 100 per key; median rage at first hit < 40 |
| Pull opener | Per pull: Ironfur stacks at the first melee hit, seconds to first Ironfur, first casts, seconds to first Lunar Beam when ready (Moonfire tags at 0 rage are fine) | 0 stacks after 4s with rage; first Lunar Beam > 3s after the first hit with it ready |
| Barkskin / Lunar Beam / Incarnation | Ready-but-unused seconds inside combat; **exclude Lunar Beam holds that end within 5s of an Incarnation**; Incarnation holds are a choice — judge where the held Incarnation landed (on the dangerous window or not) | Non-aligned Lunar Beam holds > 8% of combat |
| Tank busters | For every named tank buster (boss-mod tank hits, trash channels): Barkskin, SI, Incarnation or Lunar Beam up at the first hit; Ironfur stacks; HP | Any buster with nothing up while Barkskin/SI was ready; HP < 30% |
| Survival Instincts | Casts; HP at cast; charges available at each big hit and death | Both charges spent within 30s before a fixed-cadence buster |
| Frenzied Regeneration | Casts and HP at cast outside Incarnation | Median HP > 80% outside Incarnation |
| Skull Bash | Landed / presses; enemy casts completed while his kick was ready, by spell | < 70% landed; any party-wide cast completing with the kick ready |
| Soothe | Enrages on mobs meleeing him (full-log grep) vs `SPELL_DISPEL` by Soothe; Soothes on mobs with no enrage; raw-damage change while buffed (same-mob unmitigated amounts) | Any enrage that lasted > 1 GCD on a mob hitting him; any Soothe on a mob with no enrage |
| Avoidable | Ground effects and puddles that hit him, per key | Report with key-to-key comparison |
| Dispels | Poison/curse stacks on him; Remove Corruption casts; healer dispels | Stacks ≥ 3 with no dispel |
| Pull composition | Non-boss mobs meleeing him in the first 20s of an `ENCOUNTER_START` | Any boss pulled with trash alive |
| Deaths | Last 6s of damage by source, ability and school; buffs at death−1s; casts in last 10s; SI charges | Every death |

Always cite clock timestamps (HH:MM:SS from the log).

## 3B. Projections

For each recommended change, compute the projected change in damage dealt and damage taken from tonight's own numbers: count of presses or hits affected × measured per-press value or per-stack ratio (Barkskin 20%, SI 50% from meta.md). Exclude his deliberate choices. Give a total as % and per second of DPS and damage taken, say which rows overlap, and present a range where the model is rough.

## 4. Report in chat

1. Coverage line (files, fights, anything missing, fights found in the full log that weren't uploaded).
2. Plan alignment: each target from the previous review and the latest plan docs, tonight's number, verdict.
3. Biggest cost, one item, with numbers.
4. Projections table (change → measured tonight → taken → dealt).
5. Rotation, defensive, kick, Soothe and avoidable findings, each with the fix.
6. Next steps in priority order with a measurable target and kill criteria Brandon judges.
7. Sources.

Direct recommendations, unknowns flagged inline as VERIFY, no restating of tables he can read. When Brandon corrects a finding, re-measure before accepting or rejecting it, and update every doc that carried the old number.

## 5. Record

Write `sinnaris/log-review-YYYY-MM-DD.md` to the Sinnaris project in the same section order as the chat report, with a runs table (fight, result, deaths, DPS, incoming/s, cpm, Ironfur hit coverage, busters answered, lowest HP). Copy it to Drive `23_World_of_Warcraft/Sinnaris` as `sinnaris — log-review-YYYY-MM-DD.md` (text/markdown). Append nothing to older reviews. Apply verified facts to `sinnaris/meta.md` and macro findings to `sinnaris/spec-and-keybinds.md`; propose a skill update when a standing fact here changes. Carry the next key's one fix as a comment on the recurring Wednesday "ONE fix per key" Todoist task. When Archon recordings exist for the night, run or offer `guardian-video-coaching` and export the flagged moments as `extra.json` (with `cost` and `seek`) for it.

## Acceptance

```gherkin
Feature: Guardian log review for Sinnaris

  Scenario: Uploaded split logs
    Given Brandon uploads one or more Split-*.txt combat logs
    When the skill runs
    Then it parses them with a script without loading them into context
    And it reports per key and per boss with timestamps in the section-4 order
    And it writes sinnaris/log-review-<date>.md to the project

  Scenario: Partial upload
    Given the uploaded log ends before the PC copy does
    When the desktop link is available
    Then the review stages the PC copy and covers every key in it

  Scenario: Delve session
    Given the log has difficulty 208 zone changes and no ENCOUNTER events
    When the skill runs
    Then fights are split by combat gaps and bosses named from UNIT_DIED
    And the report says delve numbers don't compare directly with keys

  Scenario: Early-refresh Moonfire inside Gore
    Given plain Moonfires were cast in melee inside Gore on targets with 8s or more of dot left
    When the review is written
    Then it counts them per key, excludes out-of-melee Moonfires and those that dotted a fresh mob
    And it projects the Mangle swap from measured per-press damage and rage

  Scenario: Deliberate choices
    Given Lunar Beam was held to line up with Incarnation, or FR was pressed at full HP inside Incarnation, or Moonfire was cast while out of melee
    When the review is written
    Then none of these is counted as a fault

  Scenario: Dream Conduit expired
    Given a Dream Conduit aura ran its full 60s with no Maul cast
    Then the review counts it as a lost spirit and separates it from the post-Incarnation reactivation press

  Scenario: Tank buster with the bar visible
    Given a named tank buster landed with Barkskin, SI, Incarnation and Lunar Beam all down
    Then the review lists it with time, damage, Ironfur stacks, HP and whether Barkskin was ready

  Scenario: Projections
    Given the review recommends changes
    Then each change has a measured count, a projected change in damage taken and dealt, and a total

  Scenario: Lunar Beam held at pull start
    Given Lunar Beam was ready when a pull began
    And the first Lunar Beam came more than 3s after the first hit
    And no Incarnation was cast within 5s of that Lunar Beam
    Then it reports the delay with the worst pulls and timestamps

  Scenario: Death with Survival Instincts available
    Given Sinnaris dies with an SI charge unused
    When the review is written
    Then the death entry lists the last-6s damage by ability, active buffs at death minus 1s and the unused charge

  Scenario: Pre-pull Ironfur
    Given Ironfur was applied before ENCOUNTER_START
    When Ironfur uptime is computed
    Then the pre-pull state is seeded so coverage is not under-reported

  Scenario: Boss pulled with trash alive
    Given non-boss mobs melee Sinnaris within 20s of ENCOUNTER_START
    Then the review flags pull composition before any rotation finding for that fight

  Scenario: Enrage never soothed
    Given an enrage buff sat on a mob meleeing Sinnaris for more than one GCD
    Then the review names the mob and the buff, the Soothe casts and their targets
```