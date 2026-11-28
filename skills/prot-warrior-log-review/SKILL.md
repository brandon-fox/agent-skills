---
name: "prot-warrior-log-review"
description: "Pull Sylvas's WoW logs (Warcraft Logs report, Archon app upload link, raw combat log, or Events CSV) and review his Protection Warrior play for the Sylvas project."
---

# Prot Warrior Log Review — Sylvas

Use this skill when Brandon shares a Warcraft Logs link, an Archon app upload result, a combat log, or an Events CSV, or asks for a run/pull/boss review. The output is a direct, timestamped review of Sylvas's Protection Warrior play, plus an offer to record it in the Sylvas project.

Character: **Sylvas**, Protection Warrior, Mountain Thane hero tree. Warcraft Logs character page: https://www.warcraftlogs.com/character/id/112699825

## 1. Identify the input

Accept any of these. Use the first one that is available.

1. **Warcraft Logs report URL or code.** This is what the Archon app gives back after an upload (`warcraftlogs.com/reports/<code>`, sometimes with `#fight=N`). Go to 2A.
2. **Archon app upload output pasted as text.** Pull the report link or code out of it, then go to 2A. *Unknown:* the exact output format of the Archon app hasn't been confirmed. The first time Brandon pastes one, note its shape and update this step.
3. **Raw combat log** (`WoWCombatLog*.txt` from `World of Warcraft/_retail_/Logs/`), reachable through the desktop link. Go to 2B.
4. **Events CSV** exported from the Warcraft Logs Events tab. Go to 2C.

## 2. Get the data

### 2A. Warcraft Logs API v2 (preferred when there's a report code)

- Get a token: `POST https://www.warcraftlogs.com/oauth/token` with `grant_type=client_credentials`, using basic auth `WCL_CLIENT_ID:WCL_CLIENT_SECRET`.
- GraphQL endpoint: `https://www.warcraftlogs.com/api/v2/client`
- **Credentials** live only in environment variables on Brandon's machine. Never write them to memory, Drive, Todoist, files, or chat. If they're missing, tell him to create a client at https://www.warcraftlogs.com/api/clients/ and set `WCL_CLIENT_ID` and `WCL_CLIENT_SECRET`.
- **Where to run it:** the cloud workspace's network allowlist usually blocks warcraftlogs.com. Run API calls through the device shell when the desktop link is present. If it isn't, ask Brandon to link the desktop app or to send a CSV or raw log instead. Don't retry with other commands.
- Queries to run, in order:
  1. `reportData { report(code) { title startTime fights { id name encounterID kill keystoneLevel startTime endTime } masterData { actors(type: "Player") { id name } } } }` to get fights, the key level, and Sylvas's `sourceID`.
  2. `events(fightIDs, sourceID, dataType: Casts | Buffs | Resources, startTime, endTime, limit: 10000)`. Page through with `nextPageTimestamp` until it comes back null.
  3. Run `events` or `table` with `dataType: DamageTaken`, `Healing`, `Interrupts`, and `Deaths`, scoped to Sylvas as the target.
- Save raw JSON to files and compute everything in Python. Don't eyeball numbers from the conversation.

### 2B. Raw combat log

- Advanced Combat Logging must be on, and logging must have been started (`/combatlog` or an auto-log addon).
- Split runs on `CHALLENGE_MODE_START` / `CHALLENGE_MODE_END`, and bosses on `ENCOUNTER_START` / `ENCOUNTER_END`.
- Keep only lines where Sylvas is the source or the destination. Key events: `SPELL_CAST_SUCCESS`, `SPELL_AURA_APPLIED`, `SPELL_AURA_APPLIED_DOSE`, `SPELL_AURA_REMOVED`, `SWING_DAMAGE`, `SPELL_DAMAGE`, `SPELL_PERIODIC_DAMAGE` (to Sylvas), `SPELL_HEAL`, `SPELL_INTERRUPT`, `UNIT_DIED`.
- Parse the file with a script. Never load the whole log into context.

### 2C. Events CSV

- **Check coverage first.** The Events tab exports only the page that was loaded. Compare the last timestamp to the pull length. If the export ends mid-combat, say so in the first line of the review, review only what's there, and ask for per-pull exports or the report link.
- Format: columns `Time` and `Event`. Event strings look like:
  - `Sylvas casts X`
  - `Sylvas gains X from Y`
  - `Sylvas is afflicted by X (N) from Y`
  - `<Source> <Ability> <Target> <amount>`, where `*n*` means a crit, `(A: n)` means absorbed, and `(B: n)` means blocked.
  - Passive blocks show up as `(B:)` even when Shield Block wasn't cast. Confirm Shield Block from `casts Shield Block` or `gains Shield Block`.

## 3. Load context before judging

- **Drive `23_World_of_Warcraft/Sylvas`:**
  - Character Spec: the talents and hero tree. This is the source of truth for what Sylvas has.
  - Optimization Loop doc: fixes from earlier reviews. Check each one for a regression.
- **Known talent notes** (Sept 2026; the Character Spec wins if they differ): has Shockwave, Storm Bolt, Piercing Howl, Disrupting Shout. Does *not* have Intervene, Champion's Spear, or Intimidating Shout. Don't recommend abilities he doesn't have unless you're explicitly recommending a talent change.
- **Archon** (archon.gg), the Mythic+ Protection Warrior Mountain Thane page, fetched with WebFetch: current stat priority, talent build, and typical cast counts or uptimes from top players. Cite it. If a page can't be read, flag that in the review and keep going.
- **Dungeon guide** (Method, Icy Veins, or similar) for any enemy ability that shows up in damage taken or in stacking debuffs. Note the intended counter (defensive, dispel, freedom, kick, or avoid).

## 4. Analyze (per pull or per boss)

| Check | Compute | Flag when |
|---|---|---|
| Data coverage | First to last event vs. fight start and end | Export or log ends mid-fight |
| Shield Block | Buff uptime while taking melee | Below Archon's typical uptime; zero casts during heavy melee |
| Ignore Pain | Casts, absorb amount, rage spent | Zero casts while taking sustained melee |
| Shield Slam | Time of first cast after the pull; casts vs. possible; how long `Shield Slam!` resets sat unused | First cast is later than the 3rd GCD; a reset waits more than one GCD |
| Thunder Clap / Thunder Blast | Casts vs. cooldown availability; Rend spread | Fewer casts than availability allows on 3+ targets |
| GCD gaps | Gaps between Sylvas's casts in combat | Any gap over about 1.5s |
| Rage | Split of rage spent: Revenge vs. Ignore Pain and Shield Block | All spend goes to offense while damage intake is high |
| Stacking debuffs | Max stacks and tick growth per debuff on Sylvas; source mob | Ticks climb while no defensive, dispel, or freedom is used |
| Defensives | Shield Wall, Last Stand, Demoralizing Shout, Spell Reflection, Rallying Cry vs. spike windows | Big damage windows with nothing pressed |
| Stops | Pummel, Storm Bolt, Shockwave: target, spell, whether it landed | Priority casts (from the dungeon guide) go off |
| Healer strain | Large single heals and externals on Sylvas | Emergency heals point to a mitigation gap |
| Deaths | Last 10s before death: damage taken, buffs up, buttons pressed | Any death |

Always cite timestamps.

## 5. Report (in chat)

Follow this order:

1. **Coverage line.** What data you reviewed, and anything missing.
2. **What went right.** Two to four points.
3. **Biggest cost.** Just one, with the numbers (for example, a stack ramp or a damage spike).
4. **Rotation gaps.** Timestamped.
5. **Drill.** One concrete sequence or habit to practice next session.
6. **Stats.** Only mention these if they differ from Archon's current priority.
7. **Sources.**

Give direct recommendations, not hedged options. Flag unknowns inline and don't stop on them. Don't restate data Brandon can see for himself.

## 6. Record (offer; do it when he says yes)

- Add a row to the **Gear Path & Run Tracker** sheet: date, dungeon, key level, timed or not, deaths, and the top 3 fixes.
- Add the fixes to the **Optimization Loop** doc, and mark any earlier fix that regressed.
- If there's a new drill, add it as a p4 task in Todoist **⚔️ WoW — Sylvas**.

## Acceptance

```gherkin
Feature: Prot Warrior log review for Sylvas

  Scenario: Report link from the Archon app
    Given Brandon pastes the Archon app upload output
    And the desktop link and WCL credentials are available
    When the skill runs
    Then it pulls fights, casts, buffs, damage taken, interrupts and deaths through the WCL API
    And it reports per pull with timestamps in the section-5 format

  Scenario: Truncated Events CSV
    Given the CSV ends before the fight ends
    When the skill runs
    Then the first line of the review says the data is partial
    And it asks for per-pull exports or the report link

  Scenario: No network path to Warcraft Logs
    Given the workspace blocks warcraftlogs.com and there is no desktop link
    When a report link is provided
    Then the skill asks for the desktop link, a raw combat log, or a CSV
    And it does not retry by other routes

  Scenario: Stacking tank debuff
    Given a debuff on Sylvas reaches high stacks with rising ticks
    When no defensive, dispel or freedom was used
    Then the review names the debuff, the source mob and the counter from the dungeon guide
```