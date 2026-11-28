---
name: "guardian-spec-keybind-reconcile"
description: "Reconcile Sinnaris's talent build, the abilities it grants, his hotbar/keybind layout and the rotation flow so every button in the priority list is talented, bound and in the right lane; record it in the Sinnaris project."
---

# Spec & Keybind Reconcile — Sinnaris

Use this when Brandon shares a talent export, a keybind file, an action-bar screenshot, or says a button "isn't where it should be"; also after `guardian-meta-research` reports a talent change. The output is one reconciliation table: talent → ability → key → lane in the decision loop, with every gap called out, saved as `sinnaris/spec-and-keybinds.md`.

The decision loop this reconciles against is the flow chart in `guardian-log-review` (GCD lane: Thrash, Mangle, Lunar Beam, Incarnation, Raze, GG Moonfire, Swipe/Moonfire; off-GCD lane: Ironfur, SI, Barkskin, FR, Skull Bash; gate: move). A button that isn't in a lane needs a reason to be on a main bar.

## 1. Inputs, in order of trust

1. **Combat log ground truth.** Casts Sinnaris actually made (from `guardian-log-review` or a fresh parse) prove what is talented and bound. Oct 2026 logs show: Mangle, Thrash, Raze, Moonfire, Swipe, Ironfur, Barkskin, Frenzied Regeneration, Survival Instincts, Lunar Beam, Incarnation: Guardian of Ursoc, Skull Bash, Growl, Wild Charge, Typhoon, Ursol's Vortex, Incapacitating Roar, Bear/Cat/Travel Form, Dash. Never cast in those logs: Soothe, Rebirth, Stampeding Roar, Remove Corruption, Rake/Rip (no catweaving), Maul.
2. **Talent export string** pasted from the in-game talent UI, or a Wowhead/Raidbots calculator link. The string can't be decoded offline; ask for the calculator link or a list of the hero tree and the chosen row nodes if the string is all he has. Hero tree expected: Elune's Chosen.
3. **Keybinds**: `WTF/Account/<ACCOUNT>/bindings-cache.wtf` (account-wide) and the character's `WTF/Account/<ACCOUNT>/<Server>/Sinnaris/bindings-cache.wtf`, read through the desktop link; or Bartender/ElvUI/Dominos profile SavedVariables if an action-bar addon is in use. Action-bar slot contents aren't in WTF; use a screenshot or `/dump GetActionInfo(n)` output for that.
4. **Screenshot of the action bars** in Bear Form, in combat if possible, so proc glows and the Bear-form bar page are visible.

If only one of 2–4 is available, run with it and mark the missing columns "unverified".

## 2. Build the table

One row per ability the spec grants or the flow uses:

| Ability | Talented? (source) | Key | Bar / page | Lane | Logged use (casts in last review) | Finding |

Rules for the Finding column:
- **Unbound in a lane** — any lane ability with no key: fix first.
- **Bound but never cast** — e.g. Soothe with Fel Rage uncounted: move it onto a reachable key and add it to the cheat sheet, or drop it from the bar.
- **Reach** — GCD-lane buttons on home-row keys or mouse buttons; off-GCD defensives on modifier combos that don't collide with movement (no Shift+WASD). Thrash and Mangle must be adjacent and equally easy, because the log shows Thrash is the muscle-memory key.
- **Paired keys across the warband** — same semantic slot gets the same key on Sylvas and Sinnaris: taunt, kick, short defensive (Barkskin / Shield Block), big defensive (SI / Shield Wall), self-heal (FR / Ignore Pain), charge (Wild Charge / Charge), stun or AoE stop (Incap Roar / Shockwave). Read `prot-warrior-log-review` and the Sylvas Character Spec for his keys; flag mismatches, don't silently change either.
- **Form pages** — Bear Form bar must carry every lane button; Cat/Travel pages only need Dash, Travel Form, Prowl and the shapeshift back.
- **Macro candidates** — only where the flow benefits: `/cast [@mouseover,harm][] Skull Bash`, `/cast [@mouseover,help][] Rebirth`, Growl with `@focus` for raid swaps, Wild Charge with `[@cursor]` if talented into the leap version. Don't write macro-rotation or castsequence macros.

## 3. Talent sanity checks

- Compare the build to `sinnaris/meta.md` (from `guardian-meta-research`). Differences are listed as "build deviates from Method M+ / raid build at node X" with the effect on the rotation (e.g. Harnessed Rage changes the Raze-at-80 rule).
- Separate M+ and raid loadouts if he keeps two; the table gets a loadout column.
- Any ability the rotation flow uses that the build doesn't grant is a hard error in the first line of the report.

## 4. Output

Chat: the gap list only (unbound, mismatched, unused, reach problems), then the proposed key changes as a short before → after list. Project: `sinnaris/spec-and-keybinds.md` with the full table, loadout(s), the warband key map, and a "Verified from" line naming which inputs were used. Replace the previous version.

Don't invent keys he hasn't shown; propose, and mark proposals as proposals.

## Acceptance

```gherkin
Feature: Spec and keybind reconciliation for Sinnaris

  Scenario: Lane ability without a key
    Given the flow uses Survival Instincts
    And the keybind file has no binding for it
    When the skill runs
    Then the first gap listed is SI unbound with a proposed key

  Scenario: Bound but never used
    Given Soothe is on a bar
    And the last log review shows zero Soothe casts and a Fel Rage mob
    When the skill runs
    Then Soothe is flagged bound-but-unused with the cheat-sheet row it belongs to

  Scenario: Warband key mismatch
    Given Sylvas's kick is on one key and Sinnaris's Skull Bash on another
    When the skill runs
    Then the mismatch is listed with both keys and no change is made silently

  Scenario: Only a screenshot available
    Given no keybind file or talent string is provided
    When the skill runs
    Then it builds the table from the screenshot and log, marks Key and Talented columns unverified where needed, and still reports gaps
```