---
name: "back-hit-scan"
description: "Scan Sylvas's WoW combat logs for melee hits taken from behind (turn-and-run, planted with mobs behind), score OKR O4, and list video seek times to review in the Archon recordings."
---

# Back-Hit Scan — Sylvas

Use this skill when Brandon asks about getting hit in the back, turning and running, facing, positioning, or Heroic Leap / Charge use; when he asks to scan or flag a night's logs for video review; and as the O4 section of any Prot log review of a key at +10 or higher. It complements `prot-warrior-log-review` (rotation, defensives, stops); this one only looks at where enemies stood relative to Sylvas's shield.

Why it matters (10/4 baseline): a melee swing from behind is blocked 3% of the time against 86% from the front and costs about 2.2x the damage. It was 13% of the swings and 25% of the melee damage Sylvas took in both Murder Row keys.

## 1. Inputs

- **Raw combat log with Advanced Combat Logging** (positions and facing): `C:\Program Files (x86)\World of Warcraft\_retail_\Logs\WoWCombatLog-*.txt` on `<gaming-pc>`, reached through the desktop link. Request folder access to `...\_retail_\Logs` and `<archon-videos>` in one prompt if they are not connected.
- **Archon recordings**: `ArchonVideos\warcraft-live\<date time - Sylvas - name - result>\` each with an `.mp4` and `metadata.json`. `startTime` (epoch ms) equals the log's `CHALLENGE_MODE_START` or `ENCOUNTER_START`; `startTimeOffsetMs` (3300) is the recording lead-in; `serverFight.reportCode` + `fightId` give the Warcraft Logs link.
- No desktop link: say the session is not linked and ask Brandon to link it or attach the log. Do not score O4 from an Archon or Warcraft Logs summary. Unknown: the Warcraft Logs API route (events with `includeResources` carry x, y, facing) is untested.
- Which logs: every `WoWCombatLog-*.txt` modified since the newest `back-hit-review-*.md` in the Project, unless he names a run.

## 2. Run

Run on the device shell. Python 3, standard library only. A 300 MB log parses in a few seconds. Never load the log into context.

```
python3 backhit.py "<log>" --videos "$HOME/mnt/ArchonVideos/warcraft-live" --json "<out>/back-hits.json" --top 40 > "<out>/back-hits.txt"
```

- `<out>` is `ArchonVideos\_sylvas-review\<YYYY-MM-DD>\` (date of the log). Create it if missing.
- The script at the bottom of this skill is the source of truth. `ArchonVideos\_sylvas-review\backhit.py` is a convenience copy; if it is missing or differs, write this one over it.
- `--all` scores the whole file as one segment. Use it for open-world drill logs and raid trash, which have no key or encounter markers.
- `--name` defaults to Sylvas.

## 3. Validity gate (read the CHECK line first)

The first output line is `CHECK block% front X / back Y; parries from behind N of M back swings`.

- Trust the run only if X is at least 40 points above Y and N is under 5% of M. Reference: 85.8 / 3.3 and 7 of 521 on 10/4; 50.7 / 0.7 and 12 of 656 on 10/3.
- If it fails, the geometry is not trustworthy (a patch may have moved the advanced-log fields or changed the coordinate convention). Stop, say so in the first line, and do not score O4. Recalibrate by checking that Sylvas's own melee swings have their target within 90 degrees of his facing in at least 98% of cases (bearing = atan2(dy, dx) on the logged x, y against the logged facing).
- `no position data` means Advanced Combat Logging was off: O4 is not scored for that run.

## 4. Definitions

- **From behind**: the attacker is more than 90 degrees off Sylvas's facing and at least 2 yd away at the moment of the swing. Under 2 yd the bearing is noise and the swing is not counted.
- **Run swing**: a swing from behind while Sylvas moves at 4 yd/s or more in the direction he is facing (he has turned and is running).
- **Episode**: swings from behind no more than 3 s apart.
- **Minutes under melee**: time within 2.5 s of an enemy melee swing at Sylvas. This is shorter than the combat minutes used by B7, B10 and B11.
- **Seek video to**: key or pull time + recording lead-in - 5 s. It lands 5 s before the first swing from behind.
- Damage is the log's `amount` field (after armor and block).
- Only melee swings are scored. Spell damage is not.

| Flag | Meaning |
|---|---|
| A | Ran with his back to the pack (3+ swings, at least half of them run swings) and Heroic Leap was off cooldown and not cast. The habit this skill exists to catch. |
| B | Same run, but Heroic Leap was used or on cooldown. |
| C | Planted: 6+ swings from behind while standing still. Mobs wrapped around him, or he is facing away from one. |
| D | 6+ swings from behind while turning or half-moving. |
| H | A single hit from behind of 10% of max HP or more, in an episode not otherwise flagged. Mostly bosses and elites. |
| X | Sylvas died within 8 s of the episode. |

Heroic Leap's cooldown is inferred per log: 30 s if any two casts are under 44.5 s apart (Bounding Stride), otherwise 45 s.

## 5. Load context before reporting

Project docs (Sylvas project):
- `prot-benchmark-okrs.md`: O4 targets and B19-B25 baselines. Score against these, never against numbers remembered from an earlier review.
- `movement-training-program.md`: current level, its gate, the movement cards.
- The newest `back-hit-review-*.md`: needed to spot a pull flagged again.
- `keybind-layout-v2.md`: Heroic Leap is SHIFT-Mouse 5 and SHIFT-C (`@cursor`), Charge is Mouse 5 (mouseover), Piercing Howl is SHIFT-4. Intervene is not talented; do not recommend it. Do not recommend WeakAuras or OmniCD.

## 6. Report (in chat)

In this order:

1. **Coverage line**: which log, which runs, how many swings, the CHECK numbers, which runs have a recording.
2. **O4 scorecard** for each key at +10 or higher: KR 4.1-4.5 as met or missed with the number against target and baseline. A regression below baseline comes first.
3. **Split**: how much of the damage from behind was turn-and-run (`run_back_dmg`) and how much was planted (`still_back_dmg`). Report both every time; do not assume turn-and-run is the larger one.
4. **Biggest cost**: one episode or one pull, with numbers.
5. **Repeat pulls**: the same pack flagged in two keys, in this log or against the previous review doc.
6. **Deaths**: for each Sylvas death, melee damage from behind over melee damage in the last 10 s, plus any large episode in the minute before.
7. **Watch list**: every X and A flag and the two largest C flags, at most 8 clips, each with recording name, seek time and one line on what the log shows. End with the three questions: Why did I move (or not)? Where was the pack when I turned? Where was my cursor, and was Heroic Leap lit?
8. **Level**: whether the current level's gate was met, and the one rule for the next night.

Give direct recommendations. Flag unknowns inline and keep going. A missed target is reported with its number and the timestamped cause.

## 7. Record

- Write `claude/back-hit-review-<YYYY-MM-DD>.md` to the Project in the shape of the 10/4 one: scorecard, what the log says, watch-first table, flags per recording (every A and X, and anything at 200k or more), unknowns, fix log lines.
- A pull flagged in two keys gets a movement card (Stand / Move when / Button) in `movement-training-program.md`.
- Propose baseline or target changes to `prot-benchmark-okrs.md` under its own rule (two consecutive scored keys); edit that page only after Brandon agrees.
- Offer, and do only on a yes: stills or 20 s clips of the watch list cut with ffmpeg into `_sylvas-review\<date>\`; a p4 drill task in Todoist project "WoW - Sylvas".

Stills and clips, when asked (the device shell has ffmpeg; `V` is seek time in seconds):
```
ffmpeg -v error -y -ss $V -i "<recording>.mp4" -frames:v 1 -q:v 4 "<out>/frames/<flag>_<run>_<mmss>.jpg"
ffmpeg -v error -y -ss $V -t 20 -i "<recording>.mp4" -c copy "<out>/clips/<flag>_<run>_<mmss>.mp4"
```
Never write inside `warcraft-live`; the Archon app owns it. Check one still by eye before sending a watch list from a new game patch: the scene should match the log at that second.

## Acceptance

```gherkin
Feature: Back-hit scan for Sylvas

  Scenario: A night of keys with advanced logs and recordings
    Given the desktop link is present and the Logs and ArchonVideos folders are connected
    When the skill runs on the night's logs
    Then the CHECK line is reported first
    And each key at +10 or higher is scored against KR 4.1-4.5
    And every A and X flag is listed with its recording and seek time

  Scenario: The geometry check fails
    Given front block is less than 40 points above back block
    When the skill runs
    Then it says the positions cannot be trusted
    And it does not score O4

  Scenario: No position data
    Given Advanced Combat Logging was off
    Then the review's first line says O4 was not scored for that run

  Scenario: Turn-and-run is not the larger share
    Given planted damage from behind exceeds run damage from behind
    Then the report says so with both numbers
    And the watch list still carries the two largest C flags

  Scenario: The same pull is flagged again
    Given a pack was flagged in the previous review and in this log
    Then the report names it as a repeat
    And a movement card is written for it

  Scenario: Open-world drill log
    Given the log has no key or encounter markers
    When the skill runs with --all
    Then the Level 1 gate is reported: share of swings from behind and Heroic Leap casts
```

## backhit.py

```python
#!/usr/bin/env python3
"""backhit.py - find melee swings that hit a tank from behind, group them into
episodes, classify turn-and-run vs planted, and map each to a video timestamp.
Usage: python3 backhit.py LOG [--name Sylvas] [--videos DIR] [--json OUT] [--top 12] [--all]
Needs Advanced Combat Logging (positions + facing). Stdlib only."""
import sys, csv, math, bisect, json, os, calendar, argparse, collections

LEAP_IDS = {"52174", "6544"}            # Heroic Leap (logs as 52174)
MOVE_IDS = {"52174": "Heroic Leap", "6544": "Heroic Leap", "100": "Charge",
            "385952": "Shield Charge", "3411": "Intervene"}
REAR_DEG, MIN_DIST = 90.0, 2.0          # rear arc; under 2 yd the bearing is noise
RUN_SPEED, FWD_DEG = 4.0, 60.0          # yd/s; travel direction within 60 deg of facing
GAP = 3.0                               # s between back swings that splits episodes

def epoch(ts):
    d, t = ts.split(" ")
    mo, da, yr = (int(v) for v in d.split("/"))
    k = max(t.rfind("-"), t.rfind("+"))
    off = float(t[k:]); h, m, s = t[:k].split(":")
    return calendar.timegm((yr, mo, da, int(h), int(m), 0)) + float(s) - off * 3600

def wrap(a): return (a + math.pi) % (2 * math.pi) - math.pi
def mmss(s): s = max(0.0, s); return "%d:%04.1f" % (s // 60, s % 60)
def clock(e, off):
    s = (e + off * 3600) % 86400; return "%02d:%02d:%02d" % (s // 3600, s % 3600 // 60, s % 60)

def near(track, t, maxdt):
    k = bisect.bisect_left(track, (t,)); best = None
    for j in (k - 1, k):
        if 0 <= j < len(track) and abs(track[j][0] - t) <= maxdt:
            if best is None or abs(track[j][0] - t) < abs(best[0] - t): best = track[j]
    return best

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("log"); ap.add_argument("--name", default="Sylvas")
    ap.add_argument("--videos"); ap.add_argument("--json"); ap.add_argument("--top", type=int, default=12)
    ap.add_argument("--all", action="store_true")   # score the whole log as one segment (open world, raid trash)
    a = ap.parse_args()
    me = None; tz = -4.0
    with open(a.log, encoding="utf-8", errors="replace") as f:
        for line in f:
            k = line.find('"%s-' % a.name)
            if k > 0:
                me = line[:k].rstrip(",").rsplit(",", 1)[1]
                t = line.split("  ", 1)[0].split(" ")[1]; tz = float(t[max(t.rfind("-"), t.rfind("+")):]); break
    if not me: sys.exit("player %s not found in log" % a.name)
    keep = (me, "ENCOUNTER_", "CHALLENGE_MODE", "ZONE_CHANGE")
    track = []; mobs = collections.defaultdict(list); rows = []
    with open(a.log, encoding="utf-8", errors="replace") as f:
        for line in f:
            if not any(k in line for k in keep): continue
            try: ts, rest = line.rstrip("\r\n").split("  ", 1)
            except ValueError: continue
            t = epoch(ts); r = next(csv.reader([rest])); e = r[0]; adv = None
            i = 9 if e.startswith("SWING_DAMAGE") else (12 if e[:6] in ("SPELL_", "RANGE_") and len(r) > 31 else None)
            if i is not None and len(r) > i + 18:
                try:
                    x, y, fac = float(r[i + 14]), float(r[i + 15]), float(r[i + 17])
                    if r[i] == me: track.append((t, x, y, fac, int(r[i + 2]), int(r[i + 3])))
                    elif r[i][:8] in ("Creature", "Vehicle-"): mobs[r[i]].append((t, x, y))
                    adv = (x, y, fac, i)
                except ValueError: pass
            rows.append((t, r, adv))
    if not track: sys.exit("no position data: turn on Advanced Combat Logging")

    # --- segments: keys (CHALLENGE_MODE) and raid encounters outside keys
    segs = []; cur = None
    for t, r, _ in rows:
        e = r[0]
        if e == "CHALLENGE_MODE_START":
            cur = dict(name="%s +%s" % (r[1], r[4]), start=t, end=None, zone=r[2], key=True); segs.append(cur)
        elif e == "CHALLENGE_MODE_END" and cur and cur["key"] and t - cur["start"] > 5:
            cur["end"] = t; cur = None
        elif e == "ZONE_CHANGE" and cur and cur["key"] and r[1] != cur["zone"]:
            cur["end"] = t; cur = None
        elif e == "ENCOUNTER_START" and not (cur and cur["key"]):
            cur = dict(name=r[2], start=t, end=None, key=False); segs.append(cur)
        elif e == "ENCOUNTER_END" and cur and not cur["key"]:
            cur["end"] = t; cur["name"] += " (kill)" if r[5] == "1" else " (wipe)"; cur = None
    for s in segs:
        if s["end"] is None: s["end"] = rows[-1][0]
    if a.all or not segs: segs = [dict(name="Whole log", start=rows[0][0], end=rows[-1][0], key=False)]
    vids = []
    if a.videos and os.path.isdir(a.videos):
        for root, _, files in os.walk(a.videos):
            if "metadata.json" in files:
                try:
                    m = json.load(open(os.path.join(root, "metadata.json"), encoding="utf-8"))
                    sf = m.get("serverFight") or {}
                    wcl = "https://www.warcraftlogs.com/reports/%s#fight=%s" % (sf["reportCode"], sf.get("fightId")) if sf.get("reportCode") else None
                    vids.append((m["startTime"] / 1000.0, m.get("startTimeOffsetMs", 0) / 1000.0, os.path.basename(root), wcl))
                except Exception: pass
    for s in segs:
        s["video"] = s["wcl"] = None
        for st, off, nm, wcl in vids:
            if abs(st - s["start"]) < 6: s["video"] = nm; s["voff"] = off - st; s["wcl"] = wcl

    # --- every mob melee swing aimed at the player, with geometry
    def vel(t, half=0.75):
        i0 = bisect.bisect_left(track, (t - half,)); i1 = bisect.bisect_right(track, (t + half, 9e9)) - 1
        if i1 <= i0 or i0 >= len(track): return 0.0, None
        p, q = track[i0], track[i1]; dt = q[0] - p[0]
        if dt < 0.3: return 0.0, None
        dx, dy = q[1] - p[1], q[2] - p[2]; d = math.hypot(dx, dy)
        return d / dt, (math.atan2(dy, dx) if d > 0.5 else None)
    moves = [(t, MOVE_IDS[r[9]]) for t, r, _ in rows if r[0] == "SPELL_CAST_SUCCESS" and r[1] == me and r[9] in MOVE_IDS]
    leaps = [t for t, n in moves if n == "Heroic Leap"]
    LEAP_CD = 30.0 if any(b - a < 44.5 for a, b in zip(leaps, leaps[1:])) else 45.0   # 30 s = Bounding Stride
    deaths = [t for t, r, _ in rows if r[0] == "UNIT_DIED" and r[5] == me]
    fronts = [t for t, r, _ in rows if r[0] == "SPELL_CAST_FAILED" and r[1] == me and "in front" in r[-1]]
    sw = []; pend = {}
    for t, r, adv in rows:
        e = r[0]
        if e == "SWING_DAMAGE" and r[5] == me and r[1] != me and adv:
            pend[(r[1], r[adv[3] + 19])] = (t, adv[0], adv[1])
        elif e == "SWING_DAMAGE_LANDED" and r[5] == me and r[1] != me and adv:
            i = adv[3]; p = pend.pop((r[1], r[i + 19]), None)
            if not (p and abs(p[0] - t) < 0.3): p = near(mobs.get(r[1], []), t, 1.5)
            if not p: continue
            sw.append(dict(t=t, src=r[1], mob=r[2], kind="HIT", sx=adv[0], sy=adv[1], fac=adv[2], mx=p[1], my=p[2],
                           amt=int(r[i + 19]), base=int(r[i + 20]), blk=int(r[i + 24])))
        elif e == "SWING_MISSED" and r[5] == me and r[1] != me and r[9] in ("PARRY", "DODGE", "MISS"):
            s = near(track, t, 0.6); p = near(mobs.get(r[1], []), t, 2.0)
            if s and p: sw.append(dict(t=t, src=r[1], mob=r[2], kind=r[9], sx=s[1], sy=s[2], fac=s[3], mx=p[1], my=p[2], amt=0, base=0, blk=0))
    for h in sw:
        dx, dy = h["mx"] - h["sx"], h["my"] - h["sy"]; h["dist"] = math.hypot(dx, dy)
        h["rel"] = abs(math.degrees(wrap(math.atan2(dy, dx) - h["fac"])))
        sp, hd = vel(h["t"]); h["speed"] = sp
        fwd = hd is not None and abs(math.degrees(wrap(hd - h["fac"]))) < FWD_DEG
        h["back"] = h["rel"] > REAR_DEG and h["dist"] >= MIN_DIST
        h["run"] = h["back"] and sp >= RUN_SPEED and fwd
    sw.sort(key=lambda h: h["t"])
    maxhp = sorted(p[5] for p in track)[len(track) // 2]

    out = dict(log=os.path.basename(a.log), player=a.name, leap_cd=LEAP_CD, segments=[], episodes=[], deaths=[])
    back_all = [h for h in sw if h["back"]]
    out["validation"] = dict(
        front_block_pct=round(100 * sum(1 for h in sw if not h["back"] and h["rel"] <= 90 and h["blk"] > 0) / max(1, sum(1 for h in sw if h["rel"] <= 90 and h["kind"] == "HIT")), 1),
        back_block_pct=round(100 * sum(1 for h in back_all if h["blk"] > 0) / max(1, sum(1 for h in back_all if h["kind"] == "HIT")), 1),
        back_parry=sum(1 for h in back_all if h["kind"] == "PARRY"), back_swings=len(back_all))
    for s in segs:
        S = [h for h in sw if s["start"] <= h["t"] <= s["end"]]
        if not S: continue
        B = [h for h in S if h["back"]]; F = [h for h in S if h["rel"] <= REAR_DEG]
        hits = [h for h in S if h["kind"] == "HIT"]; bh = [h for h in B if h["kind"] == "HIT"]; fh = [h for h in F if h["kind"] == "HIT"]
        fr = sum(h["amt"] for h in fh) / max(1, sum(h["base"] for h in fh))          # front mitigation ratio
        fland = len(fh) / max(1, len(F)); bland = len(bh) / max(1, len(B))
        exp = sum(h["base"] for h in bh) / max(bland, 1e-9) * fr * fland if bh else 0
        act = sum(h["amt"] for h in bh)
        ct = sorted(h["t"] for h in S); comb = 0.0; a0 = b0 = None
        for t in ct:
            if b0 is None or t - 2.5 > b0:
                if b0 is not None: comb += b0 - a0
                a0, b0 = t - 2.5, t + 2.5
            else: b0 = t + 2.5
        if b0 is not None: comb += b0 - a0
        # episodes
        eps = []; cur = []
        for h in B:
            if cur and h["t"] - cur[-1]["t"] > GAP: eps.append(cur); cur = []
            cur.append(h)
        if cur: eps.append(cur)
        E = []
        for ep in eps:
            t0, t1 = ep[0]["t"], ep[-1]["t"]
            i0 = bisect.bisect_left(track, (t0 - 1,)); i1 = bisect.bisect_right(track, (t1 + 1, 9e9))
            seg = track[i0:i1]
            path = sum(math.hypot(q[1] - p[1], q[2] - p[2]) for p, q in zip(seg, seg[1:]))
            hp = min((p[4] / max(1, p[5]) for p in seg), default=1.0)
            nrun = sum(1 for h in ep if h["run"]); dmg = sum(h["amt"] for h in ep)
            used = [n for t, n in moves if t0 - 2 <= t <= t1 + 1]
            last = max([t for t in leaps if t < t0 - 2], default=None)
            ready = last is None or t0 - last >= LEAP_CD
            if "Heroic Leap" in used: leap = "used"
            elif ready: leap = "READY, not pressed"
            else: leap = "on CD, %ds left" % round(LEAP_CD - (t0 - last))
            kind = "RUN" if len(ep) >= 3 and nrun >= 2 and nrun / len(ep) >= 0.5 else ("PLANTED" if sorted(h["speed"] for h in ep)[len(ep) // 2] < 2 else "MIXED")
            d = dict(seg=s["name"], type=kind, clock=clock(t0, tz), t=mmss(t0 - s["start"]), dur=round(t1 - t0, 1),
                     back_swings=len(ep), run_swings=nrun, landed=sum(1 for h in ep if h["kind"] == "HIT"), dmg=dmg,
                     biggest=max(h["amt"] for h in ep), hp_low=round(100 * hp), mobs=len({h["src"] for h in ep}),
                     who=collections.Counter(h["mob"] for h in ep).most_common(1)[0][0], path=round(path),
                     leap=leap, other_move=[u for u in used if u != "Heroic Leap"],
                     died=any(t0 <= x <= t1 + 8 for x in deaths),
                     video=s["video"], vt=mmss(t0 + s["voff"]) if s["video"] else None,
                     seek=mmss(t0 + s["voff"] - 5) if s["video"] else None)
            d["flag"] = ("A" if kind == "RUN" and leap.startswith("READY") else "B" if kind == "RUN" else
                         "C" if kind == "PLANTED" and len(ep) >= 6 else "D" if len(ep) >= 6 else "X" if d["died"] else
                         "H" if d["biggest"] >= 0.10 * maxhp else "")
            E.append(d)
        runE = [e for e in E if e["type"] == "RUN"]
        sl = [t for t in leaps if s["start"] <= t <= s["end"]]
        out["segments"].append(dict(
            name=s["name"], start=clock(s["start"], tz), combat_min=round(comb / 60, 1), video=s["video"], wcl=s["wcl"],
            swings=len(S), back_swings=len(B), back_pct=round(100 * len(B) / len(S), 1),
            run_back_swings=sum(1 for h in B if h["run"]),
            run_back_dmg=sum(h["amt"] for h in B if h["run"]), still_back_dmg=sum(h["amt"] for h in B if h["speed"] < 2),
            melee_dmg=sum(h["amt"] for h in hits), back_dmg=act, back_dmg_pct=round(100 * act / max(1, sum(h["amt"] for h in hits)), 1),
            dmg_per_swing_ratio=round((act / len(B)) / max(1e-9, sum(h["amt"] for h in fh) / max(1, len(F))), 2) if B else None,
            excess_dmg_est=round(act - exp), front_avoid_pct=round(100 * (1 - fland), 1), back_avoid_pct=round(100 * (1 - bland), 1),
            run_episodes=len(runE), run_leap_ready=sum(1 for e in runE if e["flag"] == "A"),
            planted_episodes=sum(1 for e in E if e["flag"] == "C"),
            leap_casts=len(sl), leap_per_min=round(len(sl) / max(comb / 60, 1e-9), 2), leap_use_pct=round(100 * len(sl) / max(1, comb / LEAP_CD)),
            charge_casts=sum(1 for t, n in moves if n == "Charge" and s["start"] <= t <= s["end"]),
            not_in_front_fails=sum(1 for t in fronts if s["start"] <= t <= s["end"]),
            deaths=sum(1 for t in deaths if s["start"] <= t <= s["end"]),
            deaths_after_back=sum(1 for e in E if e["died"])))
        out["episodes"] += [e for e in E if e["flag"]]
        for x in deaths:
            if s["start"] <= x <= s["end"]:
                L = [h for h in S if x - 10 <= h["t"] <= x and h["kind"] == "HIT"]
                out["deaths"].append(dict(seg=s["name"], t=mmss(x - s["start"]), seek=mmss(x + s["voff"] - 12) if s["video"] else None,
                    melee_dmg_10s=sum(h["amt"] for h in L), back_dmg_10s=sum(h["amt"] for h in L if h["back"]),
                    back_hits_10s=sum(1 for h in L if h["back"]), hits_10s=len(L)))
    order = {"X": 0, "A": 1, "B": 2, "H": 3, "C": 4, "D": 5}
    out["episodes"].sort(key=lambda e: (order[e["flag"]], -e["dmg"]))
    if a.json: json.dump(out, open(a.json, "w"), indent=1)
    v = out["validation"]
    print("CHECK block%% front %(front_block_pct)s / back %(back_block_pct)s; parries from behind %(back_parry)s of %(back_swings)s back swings" % v)
    print("\nSEGMENT | combat min | swings | back % | back dmg % | dmg/swing x | run eps | run eps Leap ready | planted eps | Leap casts (use %) | not-in-front | deaths (after back)")
    for s in out["segments"]:
        print("%(name)s | %(combat_min)s | %(swings)s | %(back_pct)s | %(back_dmg_pct)s | %(dmg_per_swing_ratio)s | %(run_episodes)s | %(run_leap_ready)s | %(planted_episodes)s | %(leap_casts)s (%(leap_use_pct)s%%) | %(not_in_front_fails)s | %(deaths)s (%(deaths_after_back)s)" % s)
    print("\nDEATH | segment | key time | seek video to | melee dmg last 10 s | from behind | back hits / hits")
    for d in out["deaths"]:
        print("† | %(seg)s | %(t)s | %(seek)s | %(melee_dmg_10s)s | %(back_dmg_10s)s | %(back_hits_10s)s / %(hits_10s)s" % d)
    print("\nFLAG | segment | key time | seek video to | type | back swings | dmg | biggest | HP low | mob | yd moved | Heroic Leap | other | died")
    shown = collections.Counter()
    for e in out["episodes"]:
        if shown[e["seg"]] >= a.top: continue
        shown[e["seg"]] += 1
        print("%(flag)s | %(seg)s | %(t)s | %(seek)s | %(type)s | %(back_swings)s | %(dmg)s | %(biggest)s | %(hp_low)s%% | %(who)s x%(mobs)s | %(path)s | %(leap)s | %(other_move)s | %(died)s" % e)

Local values: before using a `<placeholder>` below, read `references/local.md` in this skill's folder if it exists. Without it, ask for the value.

if __name__ == "__main__": main()
```