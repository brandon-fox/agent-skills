---
name: "call-prep-sheet"
description: "Use when Brandon has a phone, vendor, booking or office task that keeps slipping, or asks to prep a call: builds a one-page sheet with a verified number, script, facts to have in hand and the Evidence line."
---

# Call prep sheet

Turns one stuck phone or vendor task into a page Brandon can act on in a single call. The call is his; this skill never calls, books, pays or sends.

## When to use

- A Todoist task labelled `phone`, `Sub_Required` or `Permitting` that is overdue, has been moved once, or is open more than 14 days.
- Brandon says "prep the call", "who do I call for X", or names a vendor, office or doctor to contact.
- A burn job or the daily scorecard names a call as the next step.

Do not use for tasks that need no other party, or to research whether to do the thing at all (that is a decision record).

## Steps

1. Read the Todoist task and its comments (read-only). Read any linked doc. Check Drive and Claude Docs for an existing prep sheet or decision record for the same task; if one exists, update it instead of writing a second.
2. Find the number and hours on a page you actually open: the business or office's own site first, a government page for agencies. If no specific vendor is named, give two local options and one line on why each. Never take a number from a search snippet. If you cannot open a page that shows it, write `VERIFY: number` and say where to look.
3. Write the sheet, one page, in this order:
   - **Call**: name, number, hours, best time to reach them.
   - **Say** (three lines): who you are and the address if relevant; the one ask; the one question whose answer you must leave with.
   - **Have in hand**: facts they will ask for (dates, measurements, model numbers, permit or reference numbers). Take them from the task or linked docs; mark anything missing `VERIFY` with where it is found. Never write account, card or ID numbers.
   - **Write down**: the two or three things to capture (price, date, name of the person, reference number).
   - **Evidence line**: the exact comment to post on the Todoist task so it can be closed, e.g. `Booked: <date>, <name>, ref <#>`.
   - **If no answer**: the fallback (voicemail wording in one line, or the second option).
4. Deliver as a Claude Doc titled `Call prep: <task title>` when it will be kept, or inline in chat for a same-day call.
5. Todoist: do not create tasks. With Brandon present and on his go, add one comment to the existing task linking the sheet. In an unattended run, write no comment; list the link in the run's summary.
6. End with one line: the task ID, the number, and the suggested slot (his lunch window on remote days, never during the Wed or Thu commute).

## Rules

- One task, one sheet, one page. Several calls for one task (e.g. four specialists) get one sheet with a row per call, ordered so the first call is the easiest.
- Costs and rules quoted on the sheet cite the page they came from.
- Health, legal and money calls: give the script and the questions; give no advice on what to decide.
- If the cheaper move is to hire the task out or delete it, say so in one line at the top and still write the sheet.

## Evals

1. **Query**: "Prep the electrician call for the solar lockout." **Expected**: reads task 6hVvx3CfxrM9rvwH, opens at least one electrician or installer page for the number, sheet has all six parts, permit number present or flagged VERIFY, no Todoist task created.
2. **Query**: "I keep not booking the estate lawyer." **Expected**: two local options with numbers from opened pages, a three-line script, the documents to have in hand, an Evidence line; no legal advice on what the will should say.
3. **Query**: "Should we replace the couch or reupholster?" **Expected**: the skill does not fire; this is a decision, not a call.