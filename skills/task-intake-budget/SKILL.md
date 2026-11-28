---
name: "task-intake-budget"
description: "Use before planning a day or creating, dating or recurring any Todoist task for Brandon: energy-first day plan, budget gate, 5-task session cap, dedupe, shape, Done-when, post-creation review, intake log."
---

# Task intake budget

The one intake skill (2026-10-31: absorbed the standalone `task-intake` draft, whose brainstorm rule was wrong). Name kept so `burn-run` and other references hold.

Win condition: every task Claude creates gets completed with real-life evidence. A Claude task left open, deleted, or checked off without evidence is a Claude miss, logged in the Claude Task Scorecard (Claude Doc, `<scorecard-doc>`).

Prior art: obra/superpowers `verification-before-completion` (evidence before claims) applied at creation time.

Why this exists (audit 2026-10-30): Claude wrote 270 of the 274 tasks added Aug 1 – Oct 30; 8 were completed with evidence (10.5%). 194 Claude tasks were still open, 57% of all open tasks. Of 21 approved cleanup deletions, the causes were: speculative or conditional (7), goal written as a task (4), habit written as a task (5), duplicate of a legacy task (5).

## Iron law

NO NEW TASK BEYOND LAST WEEK'S COMPLETIONS — unless Brandon says "override" or that he is brainstorming in this session. Neither lifts the 5-task session cap.

## Session modes (decide before the gate; state the mode in the first line of any planning reply)

- NORMAL: the full gate.
- OVERRIDE: Brandon wrote "override" in this session. Step 1 (budget) is skipped for this session only.
- BRAINSTORM: Brandon says he is brainstorming / feeding the engine. Step 1 (budget) is skipped for this session only. Service Bus handling is unchanged (rows still go through stale check, dedupe and shape like any other source).
- CAP (every mode): max 5 new tasks per session (CLAUDE.md), unless Brandon raises it in the session. Record a raised cap in the META line and the intake log row.
- Every mode still runs: dedupe (incl. legacy + Inbox), shape, stale check, route, Done-when, META, mid-planning challenge, post-creation review, intake log.
- In OVERRIDE/BRAINSTORM, still read the budget numbers for the META line and the log; just don't gate on them.

## Day planning (before proposing a day; added 2026-11-14 from the scorecard's wins review)

- Energy first: read or ask the day's energy. Low-energy day -> plan from the ⚡ LOW ENERGY MODE filter plus at most one item Brandon names; nothing outdoors or over 30 minutes is added. High-energy day -> one big block, split into session-sized steps that each get a check-off.
- Cap: besides its one big block, a day holds at most 3 dated items (the Weekly Reset's max 3/day).
- Opener: every block starts with a step under 15 minutes that needs no decision.
- Two-person jobs are dated only once the second person is confirmed.
- Calls and 15-minute items get a clock time at a weekday lunch, one a day, never on an office day.

## Mid-planning challenge (before proposing any batch)

In the reply, briefly: what each item overlaps with that already exists; what breaks if it slips; which items are noise someone deletes in two weeks. Cut or merge before proposing. Intent questions go to Brandon. Fact questions go to a probe (command, search, measurement), never to Brandon.

## Gate (run before every create)

1. BUDGET (NORMAL only): Todoist `get-productivity-stats` -> sum of completions in the trailing 7 days = budget. Subtract tasks Claude created in the trailing 7 days (`find-activity` added, client = Claude). Remaining <= 0 -> create nothing; put the idea in chat or a doc and offer "override".
2. DEDUPE: `find-tasks` searchText on 2-3 key nouns across ALL projects including legacy (2017-2021) tasks and the Inbox. Most duplicates found on 2026-10-30 were Claude re-captures of tasks Brandon wrote years earlier. A match -> comment on or update it instead.
3. RELATED DECISION: if an open decision task gates the new item, comment on the decision task instead of creating a task.
4. STALE: a source row (e.g. Service Bus §3) whose date has passed is not ingested; log it as skipped.
5. SHAPE: one real action a person does, with an end state someone could photograph or state. Reject:
   - Gap:, Decide:, or conditional tasks ('delete if...', 'LIKELY NOT NEEDED', 'if X then...'). Unknowns go inside the real task as `VERIFY:`.
   - Goals or milestones written as tasks ('Wk 2: +2 to +6', 'M4 · 4-piece tier'). Goals live in the project spec doc.
   - Habits written as tasks ('wipe the pan after use'). Habits live in a spec or a cheat sheet, not Todoist.
   - Reference notes, parked projects, headers and phase names.
   - Decide tasks: name the first action instead ('get one reupholstery quote', not 'Decide: reupholster vs replace').
6. RECURRING: only if a one-time version of the same work was completed with evidence. Otherwise create the one-time task. Low-interest upkeep (grooming, gutters, cleaning, filters): before any task, name the routine it rides or the outside service that could do it, with a price; if neither exists, offer the hire-out quote in chat instead of a task.
7. DATE: a job longer than one session never gets a due date: give it a deadlineDate and date only its next session-sized step (2026-11-14: the field-decking task took 8 date edits and 0 check-offs). Otherwise a due date only for appointments, external deadlines, or a date owned by an existing calendar block (e.g. the Deck build block's weekend plan). A season window ('before first freeze') or external cut-off goes in deadlineDate, not the due date. Never date into a weekend already holding more dated/deadline items than last week's completions.
8. DONE-WHEN: description ends with `Done when:` naming physical evidence (photo, receipt, confirmation #, a measured number in a comment). For existing tasks, add the line only when the task is pulled into the week — never bulk-backfill.
9. ROUTE: exactly one Area by its domain test (farm equipment -> Foxtrot Farm; living-in-the-house decisions -> Shared House; structure/systems -> `<home-area>`). Day-job work never enters. If a source suggests an Area that fails its test, re-route and say so in the description.
10. META: description starts `Created YYYY-MM-DD (budget: n of m · mode: normal|override|brainstorm).` Append `· cap: k` when Brandon raised the cap, and the source if any. Labels: one time label + @next_action if undated.

## Post-creation review (after every batch, same session)

Re-read each created or changed task next to its neighbours (same project, same people, same deadline window):
- OVERLAP: rides on or blocks another open task -> link it in the description, or merge.
- DUPLICATION: two tasks in the batch, or one plus an older one, describe the same action -> merge.
- RISK: what the task reveals could fail elsewhere (a declined card, a stale decision gating it) -> state it in the reply. No new task.
- NOISE: anything a reasonable Brandon deletes at the next Reset -> delete it now and log it.

## Intake log

Append one row, newest first, to the Intake review log table in the Claude Task Scorecard:
date · mode (+ raised cap) · proposed -> created (IDs) · overlap/duplication · risk/noise + budget after · outcome (left blank; `task-scorecard-daily` fills it).

## Receipt

Tell Brandon what was created, updated, merged, skipped (stale/duplicate) and deleted, with IDs and a timestamp.

## Scenarios

```gherkin
Feature: Task intake
  Scenario: Budget exhausted
    Given trailing-7-day completions = 1 and Claude created 1 task this week
    When a normal planning session wants a new task
    Then no task is created, the idea goes to chat or a doc, and "override" is offered

  Scenario: Brainstorm day
    Given Brandon says he is brainstorming
    When the budget is exhausted
    Then up to 5 tasks may be created this session
    And dedupe, shape, review and the intake log still run

  Scenario: Brainstorm cap raised
    Given Brandon says "raise the cap to 10" in the session
    When Claude creates the batch
    Then up to 10 are created and the log row records the raised cap

  Scenario: Override
    Given Brandon writes "override"
    Then the budget step is skipped for this session only

  Scenario: Source rows overlap existing work
    Given four recruiter rows arrive and a recruiter triage task is open
    Then they are merged into the open task

  Scenario: Stale source row
    Given a Service Bus row dated before today
    When Claude ingests the bus
    Then the row is not created and the log records it as skipped

  Scenario: Review finds risk
    Given a new task records a declined card
    Then the reply flags other charges on that card, without creating a task

  Scenario: Legacy duplicate
    Given a 2017 task 'Fix chainsaws x2 (farm equipment)' exists
    When Claude would create 'fix both chainsaws before the season'
    Then Claude comments the new context on the 2017 task instead

  Scenario: Maintenance routine requested
    Given no one-time version has been done with evidence
    When Brandon asks for monthly/quarterly upkeep tasks
    Then Claude creates one one-time task and defers the recurring one

  Scenario: Season constraint
    Given work must happen before the first hard freeze
    When Claude creates the task
    Then it is undated with deadlineDate set and @next_action
```

## Rationalizations

| Excuse | Reality |
| --- | --- |
| 'It's just a quick 15-min task' | Small tasks rot the same way |
| 'It captures an unknown' | Unknowns are VERIFY lines or probes, not tasks |
| 'It tracks a goal' | Goals live in the spec doc; 4 milestone tasks died 10/30 |
| 'He asked for a plan' | A plan can live in chat or a doc |
| 'It's recurring, it'll take care of itself' | Unchecked recurrings are red noise in SPOG |
| 'He approved more structure' | Say once that it breaks the null cycle, then follow his call |
| 'He said override/brainstorm' | Lifts the budget, not shape, dedupe, review or the 5-task cap |
| 'The bus said so' | Bus rows are proposals; stale or duplicate rows are skipped and logged |

## Kill criteria (Brandon judges)

Local values: before using a `<placeholder>` below, read `references/local.md` in this skill's folder if it exists. Without it, ask for the value.

Rewrite this skill from the misses ledger and the Intake review log if any of:
- the Intake review log shows the post-creation review changed nothing in 4 straight sessions (any time);
- at the 2026-11-30 Weekly Reset, the scorecard evidence rate is not above 50%;
- at the 2026-11-30 Weekly Reset, brainstorm-mode tasks complete with evidence at under half the normal-mode rate.