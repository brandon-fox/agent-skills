---
name: "forever-meta-watch"
description: "Daily check of WoW Forever Prot Warrior changes from Blizzard posts, guide changelogs, creators and experienced players; report at most three graded changes and record them in the WoW FOREVER project."
---

# Forever Meta Watch — Tauren Prot Warrior

Purpose: keep Brandon's Forever docs current with what changed since the last run — hotfixes, talent or rotation shifts, stat targets, raid findings, and techniques experienced tanks are adopting. Output is a short diff, not a digest. Most runs the right answer is one line: nothing actionable changed.

Runs on two scheduled windows (section 7) or when Brandon asks "what changed". Sibling of `guardian-meta-research`; facts it adopts follow `wow-fact-check` rules.

## 0. Honest limits
- Claude cannot watch live video or read Twitch chat in real time. Creator input comes from stream titles, VOD/YouTube titles and descriptions, pinned build links, and transcripts only when a page exposes them (VERIFY per source). Never claim to have watched a stream.
- Reddit and some forums may be declined by WebFetch; fall back to search snippets and say so. Don't route around a declined site.
- Forever item stats are hidden until looted, so early BiS claims are guesses — label them.

## 1. Baseline
Read project doc `claude/forever-meta.md` (create on first run from `claude/forever-character-spec.md`, `claude/forever-raid-ready.md` and the launch log). It holds the confirmed state with a confirmed-on date per field: build/hotfix number; racials; talent build (leveling and 0/8/43 raid); rotation and threat priority; stat targets (Defense 440, hit cap); key cooldowns; class-quest rewards; raid facts; pre-raid list; addons; open VERIFY items; and the **Release windows** table (section 7). Read `claude/forever-sources.md` for the creator roster.

## 2. Sweep (budget per run in section 7; standard search first)
Newest first, since the last run:
1. **Primary (Blizzard):** Forever hotfix posts, Development Notes (Kaivax), blue tracker, Known Issues thread, Blizzard news, maintenance schedule.
2. **Change trackers:** Wowhead Forever news, foreverchanges.pro / zockify news (datamined client changes — unconfirmed until Blizzard posts).
3. **Guide changelogs:** Mobalytics Prot Warrior, Icy Veins Prot leveling/tank, wowforeverbuilds Prot PvE, ConquestCapped Warrior — fetch only if the page's updated date moved.
4. **Experienced players:** official forums Warrior class discussion; r/wowforever and r/classicwow Warrior/tank threads (via search).
5. **Creators:** roster in `forever-sources.md` plus Warrior tanks on everfor.gg/streamers: new VOD/video titles and descriptions, linked talent strings, UI/WeakAura packs.
6. **Data (when it exists):** Warcraft Logs Forever rankings or forever.wowcoach.gg aggregates — VERIFY availability; skip silently if absent.

## 3. Grade every candidate
- **Confirmed:** Blizzard post, or live tooltip quoted by a tracker after a Blizzard notice.
- **Consensus:** two or more independent experienced sources agree, dated this patch.
- **Signal:** one creator or thread. Report only if high-impact, with the one-pull in-game test that would settle it.
- **Noise:** opinion, tier-list reshuffles without new data, drama, boost-site claims without a primary source. Drop.

## 4. Diff and translate
For each Confirmed/Consensus change: old → new, source, date, and what Brandon does differently. Conflicts: name both, pick one (Blizzard > tooltip > guide consensus > creator). If a change contradicts a published doc or skill (`forever-character-spec`, `forever-leveling-plan`, `forever-guide-1-20`, `forever-raid-ready`, class auxiliaries, `forever-log-review`), fix the docs in the same run and propose the skill update.

## 5. Report (SendUserMessage when scheduled)
- No change: one line, "Forever Prot: nothing actionable since <time>." No push notification.
- Changes: at most **three** items, highest impact first: what changed · grade · what to do · link.
- One VERIFY item a single in-game check would close, if any.

## 6. Record
- Update `claude/forever-meta.md` (changed fields + confirmed-on dates; dated changelog entry, newest first, five lines max).
- Receipt row in the launch log change log for any doc edited.
- Never create Todoist tasks. At most one "Try next session" line in the meta doc.

## 7. Timing — when changes land, when to look
Rationale (researched 2026-11-04; re-verify monthly):
- Blizzard: Classic-family weekly maintenance is Tuesday 7–8 AM PT (10–11 AM ET), sometimes extended. Hotfix and development-note posts usually land the same afternoon/evening PT (e.g. Forever dev notes posted 03:20 UTC = ~10:20 PM ET). Forever's own maintenance day — VERIFY it matches Classic.
- NA creators stream afternoon through late evening ET; streams end ~midnight–2 AM ET; VODs and YouTube edits post overnight to midday. Per-creator windows are unverified — the skill measures them (below).

**Windows:**
| Run | Time (ET) | Scope | Budget |
|---|---|---|---|
| Overnight (full) | ~3:30 AM daily | All six source tiers; catches PT-evening Blizzard posts, ended NA streams, overnight VOD uploads, EU morning content | ≤ 8 searches, ≤ 6 fetches |
| Pre-play (light) | ~6:30 PM daily | Tiers 1–3 only (Blizzard, trackers, guide changelogs) so same-day hotfixes reach Brandon before he plays | ≤ 3 searches, ≤ 2 fetches |
| Maintenance follow-up | Tuesday ~3:30 PM ET | Tier 1–2 after maintenance + hotfix notes | ≤ 3 searches |

**Self-tuning release windows (resolves the VERIFY programmatically):** on each overnight run, record for every roster creator the timestamp of their newest VOD/video/stream title seen, in the meta doc's Release windows table (creator · platform · typical post time ET · samples). After 7 samples, if a creator's typical post time falls after the overnight run, note the gap and propose moving a window (Brandon approves schedule changes). Drop creators with no Forever Warrior content in 14 days from the sweep.

**Kill criteria:** after 14 consecutive overnight runs with no Confirmed/Consensus change, drop the pre-play run and move overnight to weekly; say so once. After Dec 16 raid week, re-evaluate cadence. This watches the game, never Brandon's adherence.

## Acceptance
```gherkin
Feature: Forever meta watch

  Scenario: Quiet overnight run
    Given forever-meta.md exists and no source is newer than the baseline
    When the overnight run fires
    Then the report is one line and no notification is pushed
    And every baseline field gets today's confirmed-on date

  Scenario: Same-day hotfix before play
    Given Blizzard posts a Warrior hotfix in the afternoon
    When the pre-play run fires
    Then the change reaches Brandon before 7 PM ET graded Confirmed with the action to take
    And the affected docs are corrected with a launch-log receipt

  Scenario: Single streamer claims a better talent path
    Given only one creator promotes a different talent order
    Then it is graded Signal with an in-game test, and the confirmed build is unchanged

  Scenario: Creator posts after the overnight window
    Given 7 samples show a creator's VODs post at 10 AM ET
    Then the meta doc flags the gap and proposes a schedule change for Brandon to approve

  Scenario: Source cannot be read
    Given WebFetch declines Reddit or a video has no transcript
    Then the run uses snippets or titles, says so, and does not claim to have watched it
```