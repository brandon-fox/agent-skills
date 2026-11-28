---
name: "mplus-positions-guide"
description: "Build or refresh a Mythic+ pull-positions guide for one dungeon (Sinnaris or Sylvas) from a public top route, his combat logs, Archon frames and current guides, with MDT notes."
---

# M+ Positions Guide

The output is one doc per dungeon, `sinnaris/<slug>-positions.md` (or the Sylvas project's equivalent). It covers tank, melee and ranged placement per pull at the key range Brandon is pushing, an MDT import string with one map note per pull, and a map PNG. `sinnaris/positions-index.md` lists them.

The pipeline scripts live on the PC in `ArchonVideos\_sinnaris-review\2026-11-01\positions\s2\scripts\`. Copies in the cloud container are temporary: stage them in at the start of each run.

## Steps
1. **Logs → key slices (PC shell).** Run `LC_ALL=C grep -F -e <GUID> -e CHALLENGE_MODE -e ENCOUNTER_ -e MAP_CHANGE -e UNIT_DIED <archive> > $HOME/pre.txt`, then `python3 _sinnaris-review/keyslice.py $HOME/pre.txt _sinnaris-review/keys`. The output is one gzip per key, named `YYYY-MM-DD_HHMM_<Dungeon>_<lvl>_<result>`. Sinnaris GUID: `Player-3684-0EED9514`. Write temp files to `$HOME`, never to a connected folder: deletes there are blocked.
2. **Route.** Open https://mpluspov.com/routes/ in the built-in browser; shell fetches of that site are blocked. Decode the textareas in page JS: DecompressionStream `deflate-raw` + a small CBOR reader. Return only pull summaries. Pick the route:
   - prefer one without a `Shroud of Concealment` note;
   - among those, take the one with the most pulls;
   - copy only that one string out of the browser.
3. **MDT data.** Clone or refresh Nnoggie/MythicDungeonTools. Run `mdtdata.py Midnight/<File>.lua` → enemies JSON. The season list is in `Modules/DungeonSelect.lua`.
4. **Measure.** `s2routes.py` gives pull sizes; flag a pull at ≥14% or ≥12 mobs. `dun.py` does three things:
   - fits each uiMap onto the MDT canvas (8 orientations, translation vote over distinct clones, Umeyama refine; accept a median error under ~9 yd);
   - builds his packs;
   - scores each route pull: dtps normalised to +10 (÷1.08/level), Thrash targets, deaths, top damage.
5. **Frames.** Run `gridcut.py jobs.json warcraft-live <out>`: one frame per pull, 10 s in, from the latest recorded key, tiled 4 wide. Downscale to 1280 px before viewing. Frames confirm the area and whether he was in melee, not how well the pack was stacked.
6. **Mechanics and notes.**
   - Research Method, Icy Veins and conquestcapped for the current season. A subagent per 1–2 dungeons is fine with a strict brief: only mob names from the brief, every claim sourced or marked `VERIFY:`, notes ≤230 chars starting `P<n> TANK: {SPOT}.`, and his toolkit only.
   - Guide sections: Pull by pull table, Bosses, +12–18 adaptation, VERIFY, Sources.
7. **Assemble.**
   - `s2final.py` fills `{SPOT}`: his best spot within 80 map units of the pack, else the route's pack marked no-own-data. It appends MDT notes and encodes. Assert the round trip: last note text and pull count.
   - It renders the map: gold star = own spot, grey = none, green squares = his latest timed key.
   - `s2docs.py` writes the doc: how built, import, comparison with his route, kill criteria, change log.
8. **Publish.** Write the project doc with `project_write` using `local_path` under the working directory. Copy strings, maps and docs to the PC folder. Update the index row and the change log.

## Rules
- Read freely; write only to the project docs, the PC review folder and one Drive index copy.
- Never claim a frame shows button or stacking state at tile resolution.
- The guide's numbers come from his logs; mechanics come from fetched sources. Anything else is `VERIFY:`.

## Acceptance
```gherkin
Feature: Positions guide for a dungeon
  Scenario: Refresh after new keys
    Given new key slices for the dungeon exist
    When the pipeline reruns
    Then every route pull has a note with a star, own or grey
    And the MDT string decodes back to the same pull count with the notes attached
    And the doc's change log says what moved

  Scenario: All public routes use a Shroud
    Given every top route has a Shroud note
    Then the guide names the packs to kill instead, from his logs
```