---
name: "archon-log-frame-sync"
description: "Match a WoW combat log to Archon recordings on Brandon's PC, pick the costly moments from the log, and cut small contact-sheet images at those video times with local ffmpeg so a review spends tokens on a dozen frames instead of video."
---

# Archon Log → Frame Sync (Sylvas and Sinnaris)

This is the plumbing under `archon-video-review` and `guardian-video-coaching`. It runs entirely on Brandon's computer through the desktop link (Python 3 stdlib + ffmpeg in the device shell). Nothing from the log or the video enters the conversation except one short text index and the contact sheets the reviewer asks for. If the desktop link is absent, stop and say the session isn't linked; there is no cloud fallback for the video half.

## 1. Paths and folders

- Logs: `C:\Program Files (x86)\World of Warcraft\_retail_\Logs\WoWCombatLog-*.txt` (or Split-*.txt from the Archon app).
- Recordings: `<archon-videos>\warcraft-live\<date time - <Char> - <name> - <result>>\` with an `.mp4` and `metadata.json`. Two metadata formats exist:
  - v1 (to 2026-10-28): top-level `startTime` (epoch ms) and `startTimeOffsetMs`.
  - **v2 (from 2026-11-01): `"version": 2`, `fight.startTime`, `videos[0].startTimeOffsetMs`**, `fight.serverFight.reportCode`/`fightId`.
  `startTime` matches `CHALLENGE_MODE_START` or `ENCOUNTER_START` within 6s; the offset (3300 ms seen in both formats) is the lead-in. Video time = log time − startTime + offset.
- Output: `ArchonVideos\_<char>-review\<YYYY-MM-DD>\` (`_sylvas-review`, `_sinnaris-review`). Never write inside `warcraft-live`.
- Request both folders in one access prompt if they aren't connected. Character defaults: `--name Sinnaris` routes to the Sinnaris project, `--name Sylvas` to Sylvas.

## 2. Run

Pre-filter the night's log first; the full file is 250–650 MB and `grep` takes ~7–10s, after which the script runs in ~2–5s:

```
cd "$HOME/mnt/ArchonVideos/_sinnaris-review/<date>"
grep -E "Player-3684-0EED9514|ENCOUNTER_START|ENCOUNTER_END|CHALLENGE_MODE_START|CHALLENGE_MODE_END" "$HOME/mnt/Logs/WoWCombatLog-<stamp>.txt" > sinnaris-only.txt
python3 ../framesync.py sinnaris-only.txt --name Sinnaris --videos "$HOME/mnt/ArchonVideos/warcraft-live" --out . --top 12
```

Full form:

```
python3 framesync.py "<log>" --name Sinnaris --videos "$HOME/mnt/ArchonVideos/warcraft-live" --out "<out>" --top 12 [--moments extra.json] [--offset-ms N]
```

The script (bottom of this file) is the source of truth; `_<char>-review\framesync.py` is a convenience copy, overwrite it if it differs. It:
1. Splits the log into keys and encounters, matches each to a recording (v1 or v2 metadata).
2. Builds **moments** from the log alone, ranked by cost:
   - `DEATH`: every death (seek 12s before).
   - `BUSTER`: a single hit ≥ 25% max HP (unmitigated amount), with the defensives up at that instant (empty list = undefended).
   - `MECH`: a named enemy ability from `--moments` (e.g. Murder in a Row, Searing Fel Flame) that hit the player; also any ability with ≥ 5 hits in 10s.
   - `LAPSE`: Ironfur (or Shield Block for Sylvas) down ≥ 4s while melee hits landed, rage/power available.
   - `IDLE`: no GCD cast for 4–30s while 3+ melee hits landed and he was alive.
   - `CD`: a major cooldown ready ≥ 20s in combat without being cast (Lunar Beam, Incarnation; Shield Wall/Avatar for Sylvas).
   Optional `--moments` JSON adds moments from another skill (`guardian-log-review`, `back-hit-scan`) in `{"t": epoch_s, "type": "...", "note": "...", "cost": N, "seek": -3}` form. Give `cost` in the same units as max HP so the review's moments rank where you intend.
3. For the top N moments with a recording, cuts a **contact sheet**: frames at −3s, 0, +2s, each scaled to 640px wide and stacked side by side into one JPEG (`frames/<rank>_<type>_<fight>_<mmss>.jpg`, ~1920×360, ~60–120 KB). One image per moment, never a video.
4. Writes `moments.json` and prints `index.txt`: one line per moment with rank, type, fight, log clock, video seek time, the log's one-line note, and the sheet path.

Budget: default 12 sheets per run, 20 max. The reviewer reads `index.txt` first and opens sheets by rank; it does not open all of them by default.

## 3. Checks before trusting it

Verified 2026-10-15 on `<gaming-pc>`: Archon v1 `metadata.json` carries `startTime` (ms, equals `CHALLENGE_MODE_START`/`ENCOUNTER_START`), `startTimeOffsetMs` 3300, `serverFight.reportCode`; recordings are 1920×1080 30fps; ffmpeg 4.4 with drawtext labels works in the device shell; 14 of 16 fights matched; sheet #1 scene matched its log line. Verified 2026-11-01: v2 metadata (`fight.startTime`, `videos[0].startTimeOffsetMs` 3300) matched 3 of 4 keys after the v2 patch (the fourth had no recording); before the patch every v2 recording was skipped and the run printed `MATCH 0`. To copy a changed script to the PC with `device_commit_files`, stage it under a new filename each time; re-sending the same staged path writes the old cached content. Patching in place through the device shell with a short Python read-modify-write also works.

- `MATCH` line: how many fights found a recording. A fight with none is reviewed from the log only. `MATCH 0` with recordings present means the metadata format changed again: print one `metadata.json` key tree and update the `st0`/`off` lines.
- On a new game patch or Archon version, open sheet #1 and confirm the scene matches the log line (boss name, HP, death). If it doesn't, the offset changed: re-measure it from the first cast of the pull vs the first visible cast bar and pass `--offset-ms`.
- `drawtext` labels need a font; if ffmpeg reports a fontconfig error the script retries without labels. Frame order is always −3s / 0 / +2s left to right.
- The log may contain fights that were never uploaded as splits (the 10-14 run found a Murder Row +11 wipe this way). Mention any fight the reviewer hasn't seen before.

## 4. Hand-off

Return `index.txt` content (short) and the output folder. Clips (`-ss V -t 20 -c copy`) are cut only when `guardian-video-coaching` asks after the review, never up front.

## Acceptance

```gherkin
Feature: Log to frame sync

  Scenario: Night with recordings
    Given the desktop link is present and Logs and ArchonVideos are connected
    When framesync.py runs on the night's log
    Then every key and encounter is matched to a recording or marked unmatched
    And at most --top contact sheets are written, ranked by cost
    And index.txt lists each with type, fight, log clock, seek time and note

  Scenario: Archon metadata v2
    Given metadata.json has "version": 2 with fight.startTime and videos[0].startTimeOffsetMs
    When framesync.py runs
    Then the recording is matched exactly as a v1 recording would be

  Scenario: No desktop link
    When the skill is invoked
    Then it says the session is not linked and stops

  Scenario: Offset drift after a patch
    Given sheet #1 does not show the scene the log describes
    When the reviewer re-measures the offset
    Then the run is repeated with --offset-ms and the new value is noted in the review

  Scenario: Token budget
    Given 40 moments were found
    When the script runs with --top 12
    Then only 12 sheets exist and the rest are listed in moments.json without images

  Scenario: Advanced log swing duplicates
    Given the log has both SWING_DAMAGE and SWING_DAMAGE_LANDED for each hit
    When moments are built
    Then each melee hit is counted once and no BUSTER appears twice
```

## framesync.py

```python
#!/usr/bin/env python3
"""framesync.py - match a WoW combat log to Archon recordings, rank costly moments, cut contact sheets.
Usage: python3 framesync.py LOG --name Sinnaris --videos DIR --out DIR [--top 12] [--moments extra.json] [--offset-ms N]
Stdlib + ffmpeg. Advanced Combat Logging recommended (HP values). Reads Archon metadata v1 and v2."""
import sys, os, csv, json, math, calendar, argparse, subprocess, collections, bisect

MAJOR = {"Sinnaris": {"204066": "Lunar Beam", "102558": "Incarnation"}, "Sylvas": {"871": "Shield Wall", "107574": "Avatar"}}
MIT = {"Sinnaris": "192081", "Sylvas": "2565"}            # Ironfur / Shield Block
DEF = {"Sinnaris": {"192081","22812","61336","22842","102558"}, "Sylvas": {"2565","871","12975","1160","23920","107574"}}
GCD_SPELLS = {"Sinnaris": {"33917","77758","400254","8921","213771","204066","102558"},
              "Sylvas": {"23922","6343","6572","1680","46968","107570","376079","228920","107574"}}

def epoch(ts):
    d, t = ts.split(" "); mo, da, yr = (int(v) for v in d.split("/"))
    k = max(t.rfind("-"), t.rfind("+")); off = float(t[k:]); h, m, s = t[:k].split(":")
    return calendar.timegm((yr, mo, da, int(h), int(m), 0)) + float(s) - off * 3600
def mmss(s): s = max(0.0, s); return "%d:%02d" % (s // 60, s % 60)
def clock(e, tz): s = (e + tz * 3600) % 86400; return "%02d:%02d:%02d" % (s // 3600, s % 3600 // 60, s % 60)

def main():
    ap = argparse.ArgumentParser(); ap.add_argument("log"); ap.add_argument("--name", default="Sinnaris")
    ap.add_argument("--videos"); ap.add_argument("--out", required=True); ap.add_argument("--top", type=int, default=12)
    ap.add_argument("--moments"); ap.add_argument("--offset-ms", type=float); a = ap.parse_args()
    os.makedirs(os.path.join(a.out, "frames"), exist_ok=True)
    me = None; tz = -4.0
    with open(a.log, encoding="utf-8", errors="replace") as f:
        for line in f:
            k = line.find('"%s-' % a.name)
            if k > 0:
                me = line[:k].rstrip(",").rsplit(",", 1)[1]; t = line.split("  ", 1)[0].split(" ")[1]
                tz = float(t[max(t.rfind("-"), t.rfind("+")):]); break
    if not me: sys.exit("player not found")
    rows = []
    with open(a.log, encoding="utf-8", errors="replace") as f:
        for line in f:
            if me not in line and not line.split("  ", 1)[-1].startswith(("ENCOUNTER_", "CHALLENGE_MODE")): continue
            try: ts, rest = line.rstrip("\r\n").split("  ", 1)
            except ValueError: continue
            rows.append((epoch(ts), next(csv.reader([rest]))))
    # fights
    fights = []; cur = None
    for t, r in rows:
        e = r[0]
        if e == "CHALLENGE_MODE_START": cur = dict(name="%s +%s" % (r[1], r[4]), start=t, end=None, key=True); fights.append(cur)
        elif e == "CHALLENGE_MODE_END" and cur and cur["key"] and t - cur["start"] > 5: cur["end"] = t; cur = None
        elif e == "ENCOUNTER_START" and not (cur and cur["key"]): cur = dict(name=r[2], start=t, end=None, key=False); fights.append(cur)
        elif e == "ENCOUNTER_END" and cur and not cur["key"]: cur["end"] = t; cur["name"] += " (kill)" if r[5] == "1" else " (wipe)"; cur = None
    for fi in fights:
        if fi["end"] is None: fi["end"] = rows[-1][0]
    if not fights: fights = [dict(name="Whole log", start=rows[0][0], end=rows[-1][0], key=False)]
    # recordings (Archon metadata v1: top-level startTime/startTimeOffsetMs; v2: fight.startTime, videos[0].startTimeOffsetMs)
    vids = []
    if a.videos and os.path.isdir(a.videos):
        for root, _, files in os.walk(a.videos):
            if "metadata.json" in files:
                try:
                    m = json.load(open(os.path.join(root, "metadata.json"), encoding="utf-8"))
                    mp4 = next((os.path.join(root, x) for x in files if x.lower().endswith(".mp4")), None)
                    v0 = (m.get("videos") or [{}])[0]; off = a.offset_ms if a.offset_ms is not None else m.get("startTimeOffsetMs", v0.get("startTimeOffsetMs", 0))
                    st0 = m.get("startTime") or m.get("fight", {}).get("startTime"); vids.append((st0 / 1000.0, off / 1000.0, mp4, os.path.basename(root)))
                except Exception: pass
    for fi in fights:
        fi["mp4"] = None
        for st, off, mp4, nm in vids:
            if abs(st - fi["start"]) < 6: fi["mp4"] = mp4; fi["vname"] = nm; fi["v0"] = st - off
    print("MATCH %d of %d fights have a recording" % (sum(1 for f in fights if f["mp4"]), len(fights)))
    # per-player streams
    maxhp = 1; hp = []; casts = []; hits = []; auras = collections.defaultdict(list); deaths = []
    for t, r in rows:
        e = r[0]
        if e == "UNIT_DIED" and len(r) > 5 and r[5] == me: deaths.append(t)
        if len(r) < 11: continue
        if e == "SPELL_CAST_SUCCESS" and r[1] == me:
            casts.append((t, r[9], r[10]))
            if len(r) > 24 and r[22] in ("1","3"): hp.append((t, int(r[13]), int(r[14]), int(r[23]))); maxhp = max(maxhp, int(r[14]))
        if r[5] == me and e in ("SWING_DAMAGE","SWING_DAMAGE_LANDED","SPELL_DAMAGE","SPELL_PERIODIC_DAMAGE","RANGE_DAMAGE"):
            try:
                amt = int(r[29]) if e.startswith("SWING") else int(r[32]); nm = "Melee" if e.startswith("SWING") else r[10]
                hits.append((t, r[2], nm, amt, e.startswith("SWING"), e == "SWING_DAMAGE"))
            except (ValueError, IndexError): pass
        if r[5] == me and e in ("SPELL_AURA_APPLIED","SPELL_AURA_REMOVED") and r[9] in DEF[a.name]:
            auras[r[9]].append((t, e == "SPELL_AURA_APPLIED"))
    if any(h[4] and not h[5] for h in hits):            # advanced logs carry SWING_DAMAGE_LANDED; drop the duplicate SWING_DAMAGE
        hits = [h for h in hits if not h[5]]
    hits = [h[:5] for h in hits]
    def up(sid, t):
        L = auras[sid]; i = bisect.bisect_right(L, (t, True)) - 1
        return i >= 0 and L[i][1]
    def rage(t):
        i = bisect.bisect_right(hp, (t,)) - 1; return hp[i][3] / 10 if i >= 0 else None
    moments = []
    for fi in fights:
        S, E = fi["start"], fi["end"]; fh = [h for h in hits if S <= h[0] <= E]; fc = [c for c in casts if S <= c[0] <= E]
        for d in deaths:
            if S <= d <= E:
                last = collections.Counter(); [last.__setitem__((s, n), last[(s, n)] + amt) for t, s, n, amt, _ in fh if d - 6 <= t <= d]
                top = ", ".join("%s %s %dk" % (s, n, v / 1e3) for (s, n), v in last.most_common(3))
                moments.append(dict(f=fi, t=d, type="DEATH", cost=10 * maxhp, seek=-12, note="died; last 6s: " + top))
        for t, s, n, amt, _ in fh:
            if amt >= 0.25 * maxhp:
                dfs = [k for k in DEF[a.name] if up(k, t)]
                moments.append(dict(f=fi, t=t, type="BUSTER", cost=amt * (3 if not dfs else 1), seek=-3, note="%s %s %dk, defensives up: %s" % (s, n, amt / 1e3, dfs or "none")))
        # ticks of one ability: >=5 in 10s
        byab = collections.defaultdict(list); [byab[n].append((t, amt)) for t, s, n, amt, sw in fh if not sw]
        for n, L in byab.items():
            i = 0
            while i < len(L):
                j = bisect.bisect_right(L, (L[i][0] + 10, 1e18))
                if j - i >= 5:
                    moments.append(dict(f=fi, t=L[i][0], type="MECH", cost=sum(x[1] for x in L[i:j]), seek=-4, note="%s x%d in 10s, %dk" % (n, j - i, sum(x[1] for x in L[i:j]) / 1e3))); i = j
                else: i += 1
        # mitigation lapse while meleed
        mel = [t for t, s, n, amt, sw in fh if sw]; L = auras[MIT[a.name]]
        for (t0, on0), (t1, on1) in zip(L, L[1:]):
            if not on0 and on1 and t1 - t0 >= 4 and S <= t0 <= E:
                k = sum(1 for x in mel if t0 <= x <= t1)
                if k >= 3: moments.append(dict(f=fi, t=t0, type="LAPSE", cost=k * 0.02 * maxhp, seek=-2, note="mitigation down %.0fs, %d melee hits, rage %s" % (t1 - t0, k, rage(t0))))
        # idle GCDs within melee
        g = [c[0] for c in fc if c[1] in GCD_SPELLS[a.name]]
        for t0, t1 in zip(g, g[1:]):
            k = sum(1 for x in mel if t0 <= x <= t1)
            if 4 <= t1 - t0 <= 30 and k >= 3 and not any(t0 <= d <= t1 for d in deaths):
                moments.append(dict(f=fi, t=t0, type="IDLE", cost=(t1 - t0) * 0.01 * maxhp, seek=-1, note="no GCD for %.1fs, %d melee hits taken" % (t1 - t0, k)))
        # major CD sat ready
        for sid, nm in MAJOR[a.name].items():
            cd = {"204066": 45, "102558": 150, "871": 240, "107574": 90}[sid]; ct = [c[0] for c in fc if c[1] == sid]
            prev = S - cd
            for t in ct + [E]:
                if t - (prev + cd) >= 20: moments.append(dict(f=fi, t=prev + cd, type="CD", cost=0.3 * maxhp, seek=0, note="%s ready %.0fs before cast" % (nm, t - (prev + cd))))
                prev = t
    if a.moments:
        for m in json.load(open(a.moments)):
            fi = next((f for f in fights if f["start"] <= m["t"] <= f["end"]), fights[0])
            moments.append(dict(f=fi, t=m["t"], type=m.get("type", "EXT"), cost=m.get("cost", 0.5 * maxhp), seek=m.get("seek", -3), note=m.get("note", "")))
    moments.sort(key=lambda m: -m["cost"])
    # cut sheets
    out = []; n = 0; font_ok = True
    for rank, m in enumerate(moments, 1):
        fi = m["f"]; rec = dict(rank=rank, type=m["type"], fight=fi["name"], clock=clock(m["t"], tz), fight_t=mmss(m["t"] - fi["start"]), note=m["note"], video=fi.get("vname"), seek=None, sheet=None)
        if fi["mp4"]:
            V = m["t"] - fi["v0"]; rec["seek"] = mmss(V + m["seek"])
            if n < a.top:
                sheet = os.path.join(a.out, "frames", "%02d_%s_%s_%s.jpg" % (rank, m["type"], "".join(c for c in fi["name"] if c.isalnum())[:18], mmss(m["t"] - fi["start"]).replace(":", "")))
                def cmd(label):
                    ins = []; fl = []
                    for i, dt in enumerate((-3, 0, 2)):
                        ins += ["-ss", "%.2f" % max(0, V + dt), "-i", fi["mp4"]]
                        txt = ",drawtext=text='%+ds':x=8:y=8:fontsize=22:fontcolor=white:box=1:boxcolor=black@0.5" % dt if label else ""
                        fl.append("[%d:v]scale=640:-2%s[v%d]" % (i, txt, i))
                    return ["ffmpeg", "-v", "error", "-y"] + ins + ["-filter_complex", ";".join(fl) + ";[v0][v1][v2]hstack=3", "-frames:v", "1", "-q:v", "5", sheet]
                r = subprocess.run(cmd(font_ok), capture_output=True, text=True)
                if r.returncode and font_ok: font_ok = False; r = subprocess.run(cmd(False), capture_output=True, text=True)
                if r.returncode == 0: rec["sheet"] = sheet; n += 1
        out.append(rec)
    json.dump(out, open(os.path.join(a.out, "moments.json"), "w"), indent=1)
    with open(os.path.join(a.out, "index.txt"), "w") as f:
        for r in out[:max(a.top, 20)]:
            line = "%(rank)2d %(type)-6s %(fight)-28s %(clock)s (%(fight_t)s) seek %(seek)s | %(note)s | %(sheet)s" % r
            f.write(line + "\n"); print(line)

Local values: before using a `<placeholder>` below, read `references/local.md` in this skill's folder if it exists. Without it, ask for the value.

if __name__ == "__main__": main()
```