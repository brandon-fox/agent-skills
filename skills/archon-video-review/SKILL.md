---
name: "archon-video-review"
description: "Read the contact sheets that archon-log-frame-sync cut from Brandon's Archon recordings and say what the screen shows at each costly moment (position, facing, cursor, cast bars, timers, UI) without ever loading video."
---

# Archon Video Review (frame comprehension)

Use after `archon-log-frame-sync` has produced `index.txt` and `frames/`. This skill turns a frame into an observation the log can't make: where he stood, which way he faced, what the cursor was doing, which bars were on screen, whether the UI showed the thing he missed. It never opens an .mp4, never asks for more than the budgeted sheets, and writes observations in a fixed shape so `guardian-video-coaching` can merge them with the log.

## 1. Token rules

- Read `index.txt` first (text). Stage sheets from the PC with `device_stage_files` (several per call) and open them with Read; default budget 12 per session, 20 hard cap. Prefer DEATH and undefended BUSTER sheets, then MECH, then one LAPSE and one IDLE as samples; skip ranks whose note is already fully explained by the log (e.g. a death during a wipe-reset) and skip a sheet whose moment was already viewed in another run.
- One sheet = three frames (−3s / 0 / +2s, left to right) at 640px. If a detail is unreadable (action bar state, timer text, debuff stacks), ask for one crop via the device shell rather than a larger sheet: `ffmpeg -ss V -i mp4 -frames:v 1 -vf "crop=W:H:X:Y" crop.jpg`, with the crop box named in UI terms (center, bottom bars, top timers). At 640px the default action bars are a row of dots; never claim a button was lit or dark without a crop.
- Never summarize a whole fight from frames; frames answer the moment's question only.

## 2. What the Archon frames reliably show (verified 2026-10-15, default Blizzard UI)

- **Top-center text**: boss emotes and addon warnings ("Zaen begins casting Murder in a Row!", "Nowhere to hide.", "Don't just stand there, move those …") are legible at 640px. If this text is present at −3s, the warning was visible.
- **Death**: the "A member of your group is in combat / Release" dialog or "You have died" at +2s confirms the moment and the sync.
- **Low HP**: red screen-edge vignette at 0s.
- **Targeted mechanics**: red ground circle under the character; red line-of-sight beams from Zaen during Murder in a Row; the player's own barrel is the red-tinted one.
- **Form**: bear vs cat silhouette is clear; running vs standing between −3s and 0s is clear.
- **Not reliable at 640px**: action-bar glow state, debuff stack numbers, boss-mod bar text, cursor. Crop for those.

## 3. Per-sheet checklist (answer each in a few words)

| Question | Why |
|---|---|
| Where is the character relative to the pack/boss? (in melee, edge, behind, mid-room, alone) | Positioning errors are the main mechanic failure |
| Facing: camera and character pointing at the target, away, or spinning? | Frontals eaten, back hits, Mangle "needs to be in front" fails |
| Movement between −3s and +2s: still, stepping, running, kiting? | Late move vs no move vs wrong direction |
| Ground: visible swirl, puddle, beam, barrel, loam circle under or near him? | Avoidable damage |
| Top-center text or enemy cast bar visible with a name? Boss-mod bar visible? | Was the warning on screen when the hit came |
| How many enemies are on screen around him, and is a boss among them? | Pull composition (trash alive at a boss) |
| Player HP bar level; defensive icons lit on the bars? (crop only) | Defensive timing |
| Cursor position (ground, UI, off-target)? (crop only) | Mouse-driven abilities, camera control |
| Anything occluding the center (chat, map, loot, wide frames, spell effects)? | UI clutter feeding `guardian-ui-addons` |

If a frame is black, a loading screen or a death-cam shot, say so and don't guess.

## 4. Output shape

For each sheet, one block:

```
#<rank> <type> <fight> <fight_t> (video <seek>)
log: <note from index>
sees: <2–4 short observations from the checklist>
verdict: late-move | no-move | wrong-spot | facing | tunnel-rotation | ui-blind | defensive-late | pull-composition | unavoidable | unclear
```

Verdict rules: `tunnel-rotation` only if the warning was visible (cast bar, top text or boss bar) and he kept casting in place; `late-move` if he was moving at 0s but not yet at the spot; `ui-blind` if no warning was visible on screen for an ability the cheat sheet lists; `pull-composition` if non-boss mobs surround him during a boss or on a run-back; `unavoidable` only when the log and the frame agree nothing was pressable or steppable.

End with a one-line sync check (sheet #1 scene matches its log note: yes/no) and the list of sheets not opened.

## Acceptance

```gherkin
Feature: Frame comprehension from Archon contact sheets

  Scenario: Budgeted review
    Given index.txt lists 18 moments with sheets
    When the skill runs with the default budget
    Then at most 12 sheets are opened, deaths and undefended busters first
    And unopened ranks are listed at the end

  Scenario: Unreadable detail
    Given the action bar state is needed and the sheet is too small
    When the skill needs it
    Then it requests one ffmpeg crop through the device shell and does not request a bigger sheet or a clip
    And no verdict about button state is given without that crop

  Scenario: Fixed output
    Given a sheet is reviewed
    Then its block has log, sees and one verdict from the allowed list

  Scenario: Warning text visible
    Given the −3s frame shows top-center text naming the ability that hit him
    Then the verdict is late-move, no-move, wrong-spot or tunnel-rotation, never ui-blind

  Scenario: Sync failure
    Given sheet #1 shows a scene that does not match its log note
    Then the review says sync failed and hands back to archon-log-frame-sync for --offset-ms
```