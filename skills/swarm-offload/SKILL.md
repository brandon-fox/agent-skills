---
name: "swarm-offload"
description: "Before Claude spends tokens on deferrable research, big-file briefs or vault re-reads for Brandon: queue it as a request on the Obsidian Bus for the nightly local swarm, then collect and check results next session."
---

# Swarm offload

Brandon's rule: offloading to local models is top priority whenever appropriate. Claude does the thinking and orchestration; the local swarm on `<gaming-pc>` does bulk reading and distilling overnight. The loop (Windows task "Swarm standing loop", 01:00-06:30, ALOS spec 029 stage 3) only produces when `Requests/` has queued work.

Bus: `<vault>\Bus` (README.md there is the contract). Reach it with Desktop Commander, or device_bash when the vault folder is connected.

## Offload when all hold
- The answer isn't needed in this session (tomorrow is fine).
- The work is reading, fetching or distilling, not judgment or decisions.
- It fits a lane:
  - `gemini`: web research with citations (Gemini fetches, local models distill). Max 5 run per night.
  - `local`: brief of a big file or folder (logs, specs, code) under the vault, `<swarm-dir>` or `<code-dir>`.

## Never offload
Anything needed now; Todoist, PR, calendar or other system writes; day-job material; decisions that are Brandon's to make.

## Queue a request
1. Count `status: queued` gemini notes in `Requests/`. If 5 or more, the new one waits a night: say so.
2. Write one note to `Requests/<short title>.md`:

```
---
lane: gemini | local
status: queued
created: YYYY-MM-DD
input: <absolute path, local lane only>
---
<the question or instruction in plain words; ask for sources>
```

3. Receipt: file name, lane, timestamp, and when to expect it (next morning).

## Collect (next session, or the morning after queueing)
1. Read the request's `status`. `done` -> open `Results/<date> <same name>.md`. `failed: <reason>` -> fix the request and requeue once, or do the work directly.
2. Results are unreviewed local-model output. Check any claim before acting on it or repeating it as fact; cite the source the result names.
3. `Candidates.md` items are suggestions, not tasks: they enter Todoist only through task-intake-budget (max 5 per session).

## Known issue
VERIFY: the gemini lane's last request (2026-11-11) failed with an empty answer from agy. If a gemini request fails again, route that question to the Drive Service Bus section 6 lane instead.

Local values: before using a `<placeholder>` below, read `references/local.md` in this skill's folder if it exists. Without it, ask for the value.

## Kill criteria (Brandon judges)
If after two weeks more than half of Results need the work redone by Claude, stop offloading that lane.