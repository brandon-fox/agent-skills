---
name: "wow-video-coaching"
description: "Coach Brandon's tank play from Archon recordings: sync a combat log to the videos and cut contact sheets locally, read only those frames, then merge log and screen into a dated critique and drill plan in the character's project."
---

# wow-video-coaching

One skill, several modes. Pick the mode from what Brandon asked and which character it is for, then read only that mode's file and follow it. Do not load the other modes.

| Mode | Read | Replaces |
|---|---|---|
| Match a log to Archon recordings and cut contact sheets (local compute) | [references/frame-sync.md](references/frame-sync.md) | `archon-log-frame-sync` |
| Read the contact sheets: what the screen shows at each moment | [references/frame-review.md](references/frame-review.md) | `archon-video-review` |
| Critique and drill plan from log plus frames | [references/coaching.md](references/coaching.md) | `guardian-video-coaching` |

Ability or mechanic facts in any mode go through `wow-fact-check` first. Machine-specific values (`<placeholders>`) come from `references/local.md` in this folder; ask when it is missing.

Placeholders here: `<archon-videos>` (Archon recordings folder) and `<wow-logs>` (WoW Logs folder), both as the device shell sees them.
