---
name: "task-scorecard-daily"
description: "Use for the daily 7:13am scheduled run, or when Brandon asks how Claude's tasks are doing: measures on-day completion with evidence, audits date moves and unnoted closures, logs wins and one refinement. Read-only on Todoist."
---

# Task scorecard (daily)

Measures Claude and the plan, not Brandon. A missed or moved task is a planning miss, whoever touched it. Primary score (Brandon, 2026-11-14): steps Brandon checks off on their day, outside a batch. Scorecard: Claude Doc 'Claude Task Scorecard' (`<scorecard-doc>`).

Baseline (audit 2026-10-30, Aug 1 – Oct 30): Claude wrote 270 of 274 added tasks; evidence rate 10.5% all-time, 23.5% last 30 days; Claude share of open tasks 57%. After the approved cleanup, open tasks went 340 -> 307.

## Constraints
- READ-ONLY on Todoist, Calendar, Gmail. Never create, complete, delete or re-date a task in this run.
- One row per day in Daily log. One improvement option per day. At most one proposed skill change per day.
- No new tasks, labels, filters or rituals proposed while the last batch hasn't survived a weekly reset (null cycle).
- Day-job data never appears.

## Steps
1. `get-productivity-stats` -> trailing-7-day completions (= tomorrow's budget), weekly trend.
2. `find-activity` objectType task, last 30 days, eventType added / completed / deleted. Claude-created = added with client 'Claude'.
3. For each Claude-created task resolved in 30 days: completed with an `Evidence` comment or satisfied Done-when, and not bulk (several completions within 60 s) or early (completed before its due time) -> win; otherwise, or deleted -> miss.
4. Evidence rate = wins / (wins + misses). Open > 14 days = Claude-created open tasks older than 14 days. Claude share = Claude-created open tasks / all open tasks.
5. `find-tasks` filter `overdue` -> count.
6. Docs: read the scorecard (`view` sinceRev), insert one row at the top of Daily log: Date | 7-day completions | Claude created (7d) | Evidence rate | Open > 14d | Overdue | One option.
6b. Intake review log (written by `task-intake-budget`): for each row whose Outcome is blank or `—`, read its listed task IDs. Fill Outcome once every listed task is resolved, as counts: done with evidence / done without / deleted / open > 14 days. Leave blank while any listed task is open ≤ 14 days. Doc write only; Todoist stays read-only.
7. New misses since yesterday -> one row each in Misses ledger with the cause: budget, duplicate, speculative/conditional, goal-as-task, habit-as-task, premature recurring, fake date, no Done-when, bulk-advanced recurring, cut work checked off, moved without external reason.
7b. Moves (Brandon's rule, 2026-11-14): `find-activity` eventType updated since the last row. A move = the due date changed to a later day, a due date removed after its day passed, or a deadline changed to a later day. Each move needs a same-day comment on the task: `Moved YYYY-MM-DD: <old> -> <new>. Reason: <cause>`, naming an external cause (weather, a vendor or office, illness, another person's schedule, an emergency). No comment, or an internal cause (missed, tired, ran out of time) -> one Misses ledger row with cause `moved without external reason` plus the planning cause: overloaded day, multi-session job on one date, two-person job dated solo, unfamiliar first step, wrong energy slot, low-interest chore. Pulling a task earlier or changing its time inside the same day is not a move. A task with 2 such rows gets no third date: the One option names a smaller first step, a hire-out quote with a price, or deletion.
7c. Unverified closures: completed, deleted or moved events since the last row with no same-day comment on the task (a bulk cleanup counts as noted when its batch comment lists the task ID). List each under `Waiting for Brandon's word` in the scorecard: task, ID, what happened, when. Never infer what happened. `task-closure-evidence` asks Brandon at the next check-in; remove a line only when his answer is recorded.
7d. Wins: each dated task checked off on or before its due day, not in a batch (3+ completions inside 60 s) -> one row at the top of the Wins log: Date | Task (ID) | Slot (clock time / calendar block / routine / none) | Size | Who else | Why it landed. On Mondays, before the Reset, add the week's count of on-day non-batch check-offs and the count of moves without external reason to that day's One option cell.
8. One option: the single change most likely to get one existing task checked off on its day tomorrow, naming the Wins condition it copies (e.g. 'shrink X to its first 15-min step', 'delete Y — it's speculative'). Write it as a proposal, not an action.
9. If the same miss cause appears 3+ times in the ledger, add one `- [ ]` item under Proposed refinements naming the exact skill line to change. Brandon approves at the Monday Weekly Reset.
10. Fake-date counting: a due date owned by a calendar block (Deck build block, Dec 28 reset) is an appointment, not a fake date.

## Output
If nothing changed since yesterday, write the row and stop. No summary message unless the evidence rate dropped or a new miss landed.

Local values: before using a `<placeholder>` below, read `references/local.md` in this skill's folder if it exists. Without it, ask for the value.

## Kill criterion (Brandon judges)
Given four weekly resets, when no proposed refinement has changed a skill or a task decision by 2026-11-30, then delete the scheduled task and the doc.
Given steps 7b–7d (added 2026-11-14), when Brandon's on-day, non-batch check-offs for 11/15–11/29 are not above the 30-day baseline of 4 at the 2026-11-30 Reset, then remove steps 7b–7d.