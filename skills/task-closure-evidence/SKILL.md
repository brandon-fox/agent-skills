---
name: "task-closure-evidence"
description: "Use before Claude completes, deletes, advances or reschedules any Todoist task for Brandon, and at task check-ins: evidence before checkoff; cut work and unexplained date moves are logged misses."
---

# Task closure evidence

Adapted from obra/superpowers `verification-before-completion`: evidence before claims, always.

Why this exists (audit 2026-10-30): of 56 Claude-created tasks completed Aug 1 – Oct 30, 48 had no evidence. Patterns: recurring occurrences advanced 4 at a time in 10 seconds, occurrences closed hours before their slot, cut work checked off instead of deleted.

## Iron law

NO CHECKOFF WITHOUT EVIDENCE IN THE TASK.

## Gate (run before every complete)

1. IDENTIFY: read the task's `Done when:` line. None -> ask Brandon what proves it, write it as a comment first.
2. EVIDENCE: Brandon supplied it this session (photo, number, confirmation #) or it already sits in a task comment.
3. RECORD: add a comment `Evidence YYYY-MM-DD: <what>` before completing.
4. ONLY THEN: complete the task. Receipt to Brandon: ID, timestamp.

## Moves (Brandon's rule, 2026-11-14)

A task moved off its date with no external reason is a logged system miss.

1. Before any reschedule, date strip or deadline change, write the comment `Moved YYYY-MM-DD: <old> -> <new>. Reason: <cause>`.
2. External cause (weather, a vendor or office, illness, another person's schedule, an emergency) -> move it.
3. No external cause -> add the Misses ledger row first (cause `moved without external reason` plus the planning cause), then strip the due date and keep any real deadlineDate. Re-date only onto a calendar block Brandon asks for in this session.
4. Second such miss on the same task -> no third date. Offer one of: a smaller first step, a hire-out quote with a price, or deletion.
5. A job longer than one session carries a deadlineDate only; its session-sized steps carry the calendar block's date.
6. Pulling a task earlier, or changing its time inside the same day, is not a move; still leave the comment.

## Other closures

- Work was cut, superseded, or no longer needed -> delete (never complete), comment the reason first if a sibling task carries the context, and add a row to the scorecard Misses ledger if Claude created it, grouped by cause.
- Conditional task -> do not delete until its own condition is met (e.g. railing posts wait on the height measurement task). Note the gating task's ID.
- Recurring task: complete only the occurrence that happened. Never complete future occurrences. Never bulk-advance. Skipped occurrence -> Brandon checks it off as skipped (his rule: recurring tasks are never rescheduled).
- Duplicates: keep the task that sits in the correct Area by domain test (not the newer or the Claude-written one), carry the other's detail into it as a comment, then delete the duplicate. Name both IDs in the receipt. Similar-sounding tasks that are different jobs stay separate.
- Removing a fake date: dueString 'remove', keep any real deadlineDate, move 'SEASON DEADLINE' text into deadlineDate, add @next_action. Keep dates owned by a calendar block.
- Bulk cleanup: Brandon approves the set first; fetch the losing side of every merge before deleting so no detail is lost.

## Check-in verification (any session where Brandon plans or reviews tasks; always at the Weekly Reset)

1. Read `Waiting for Brandon's word` in the scorecard and `find-activity` (completed, deleted, updated) since the last check-in.
2. For each completion, deletion or move with no same-day comment: one line with task, ID, what happened and when. Cap 5 per check-in, oldest first.
3. Ask Brandon once: done, cleared, or moved because of what. Never infer the answer; never ask twice in a session.
4. Record his answer as a task comment `Verified YYYY-MM-DD: <answer>` (for a deleted task, in its Misses ledger row) and remove the line from the waiting list.
5. Batch check-offs (3+ inside 60 s) are asked about as one line, not per task.

## Scenarios

Feature: Task closure
  Scenario: Brandon says it's done
    Given the task's Done-when asks for a photo
    When Brandon says 'done' without one
    Then Claude asks for the photo or a one-line fact and records it before completing

  Scenario: Work got cut
    Given the SW pillar replacement was cut from scope
    When Claude cleans up the task
    Then the task is deleted, not completed, and a Claude-created one goes in the Misses ledger

  Scenario: Catching up a recurring task
    Given four weekly occurrences are overdue
    When Brandon wants it current
    Then Claude completes only occurrences that happened, with evidence, and leaves the rest for Brandon to skip

  Scenario: Duplicate across Areas
    Given 'fix chainsaws' exists in Foxtrot Farm (2017) and Personal (2026)
    When Claude merges them
    Then the Farm task is kept, the Personal one's note becomes a comment, and the Personal one is deleted

## Red flags - stop
- Completing several tasks within seconds
- Completing anything due later today or in the future
- 'He probably did it'
- Closing a Decide task before its decision date
- Deleting a conditional task whose condition is still open
- Re-dating a task with no `Moved` comment
- A third date on a task that already has two `moved without external reason` rows
- Dating a multi-session job instead of its next step