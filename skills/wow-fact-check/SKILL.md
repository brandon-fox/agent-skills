---
name: "wow-fact-check"
description: "Before stating any WoW ability or mechanic fact for Brandon's characters (cooldown, duration, form restriction, dispel type, proc, boss mechanic), look it up on the web first, cite it, grade confidence, and record it in the character project's meta.md."
---

# WoW Fact Check (research first)

Brandon's standing rule: research before answering. Training memory of WoW is stale by design (patches move cooldowns, form rules and talents every few months), and a wrong mechanic in a flow chart or cheat sheet gets drilled into muscle memory. This skill runs *before* any reply, skill, page, cheat sheet or coaching note states a game fact, and it also runs when he asks "is that right?" about something already written.

## 1. What counts as a fact that needs checking

Anything a reader could act on in-game: a cooldown, duration, charge count, range, cost, whether a spell drops or needs a form, what it dispels or interrupts, proc rules, talent effects, boss or trash ability behavior, affix rules, item effects. Measured values from his own logs (e.g. "Barkskin came back every ~35s") are data, not claims, and are labeled as measured.

If a statement would be written with "I believe", "I recall" or "should", it is a claim that needs this skill.

## 2. Source order (stop at the first that answers)

1. **Wowhead spell/item page** (`wowhead.com/spell=<id>`): tooltip, cooldown, GCD, flags ("Cannot be used while shapeshifted", "Usable while stunned"), patch notes. Load with WebFetch; it sometimes returns empty, so fall through rather than stop.
2. **warcraft.wiki.gg** spell page: tooltip, Notes, and the patch-change list (which explains why a behavior changed).
3. **Icy Veins** spec spell summary / rotation / M+ tips, **Method** class guide, **Dreamgrove** (Guardian) or the equivalent spec site for Sylvas: interpretation and current-patch usage.
4. **Maxroll / raid and dungeon guides** for boss and trash mechanics.
5. **Blizzard forums** and dated player threads: only to confirm a behavior nobody else states, and always with the thread date.

Search with `WebSearch` (standard first; extended when the first pass is thin or the fact is patch-sensitive), then `WebFetch` with a prompt that asks for exact quotes of the tooltip and flags. Never paraphrase a tooltip from memory.

## 3. Grade and state it

- **High**: a primary page (Wowhead flag or wiki tooltip) and a current guide agree.
- **Medium**: one source, or sources from different patches that don't contradict each other.
- **Low**: only a dated forum post or an inference from an unrelated page. Say so and name the one-press test he can do at a dummy.

In the reply: state the fact, the source, the confidence, and what changes if it's wrong. If the fact overturns something already published (a page, a cheat sheet, a skill), fix those in the same turn and say what changed.

## 4. Record

Append or update the row in `sinnaris/meta.md` (or the Sylvas project's equivalent) under "Verified abilities": ability, fact, source, confidence, date. One row per ability; replace an older row rather than adding a second. `wow-meta-research` (guardian-meta mode) re-confirms these rows on its runs.

## 5. Example from 2026-10-15

Claim in the flow chart: "Remove Corruption on the 2nd stack while tanking." Check: Wowhead flags it "Cannot be used while shapeshifted"; wiki patch 8.2.0 "no longer castable in Bear Form"; forum thread confirms the shift. Result (High): it drops Bear Form, so it became an off-tank button and the in-combat answer became "call for the healer dispel at 2 stacks, SI at 3". Soothe stayed Medium (wiki notes say all forms; Wowhead didn't load) with a dummy test named.

## Acceptance

```gherkin
Feature: Research before stating a game fact

  Scenario: Fact in a new page or cheat sheet
    Given a reply is about to state a cooldown, duration, form rule, dispel type or mechanic
    When the fact is not a measured value from his logs
    Then the sources in section 2 are checked first and the reply cites the one used with a confidence grade

  Scenario: Source disagreement or no primary source
    Given only a dated forum post supports the fact
    Then the reply grades it Low, says what the one-press in-game test is, and does not present it as settled

  Scenario: Verified fact overturns published material
    Given the check contradicts a page, cheat sheet or skill already written
    Then those are corrected in the same turn and the correction is stated plainly

  Scenario: Record
    Given a fact was verified
    Then meta.md has one dated row for that ability with source and confidence
```