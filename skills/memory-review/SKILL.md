---
name: "memory-review"
description: "Use on the first Monday Reset of each month, or when Brandon asks to audit, review or clean up Claude memory: finds stale, duplicate and contradicted lines, proposes edits, applies them after one reply, exports to the vault."
---

# Memory review

Monthly audit of Claude's memory for Brandon. Implements the Layer 2 scenarios of the Claude Setup Spec (Nov 2026): one subject per file, status lines expire, review monthly, export a copy to Obsidian. Nothing is written until Brandon replies.

## When to use

- First Monday Reset of the month.
- Brandon says "audit memory", "memory review", "clean up what you remember", or "export memory".
- A session notices a memory line contradicted by a live source (then run steps 2 to 5 for that file only).

Do not use to add new facts, and do not use in an unattended run to edit anything: unattended runs stop after step 3 and deliver proposals only.

## Steps

1. **Read everything at the root.** List memory, then read every root file (profile, preferences, areas, people, topics) in as few calls as possible. Skip project folders unless Brandon names one.
2. **Check against live sources, read-only.** For any line that states a schedule, a status, a count or a date: compare with the scheduled-task list, Todoist (project and task state) and the doc the line points to. Do not check facts about people or health against anything; leave those as stated.
3. **Build the proposal table**, one row per finding: file, the line quoted exactly, the class, the proposed change, the evidence. Classes:
   - *Stale*: a live source now says otherwise.
   - *Expired status*: a dated status line older than 30 days, or about a task now closed. The area keeps decisions, constraints and pointers.
   - *Duplicate*: two files, or two lines, on one subject. Name which survives.
   - *Contradicted*: memory disagrees with itself or with the saved preferences. If the preferences are the stale side, say so; Claude cannot edit them.
   - *Copy of a doc*: the fact lives in a doc. Replace with a link and one line.
   Also report: files not updated in 90 days, links to names with no file, and the totals (files, lines, findings).
4. **Ask once.** Show the table and ask for one reply: approve all, or list the row numbers to skip. Do not ask per row.
5. **Apply.** Read each file again for its version, make the approved edits with the smallest edit that works, and fix a file's description if the edit made it wrong. Never delete a whole file unless Brandon's reply names it. Never touch lines tagged by another surface except to remove ones he approved removing. Sensitive lines (health, money, identity) are never reworded, only kept or removed on his word.
6. **Export.** If the Obsidian vault folder is reachable, write a markdown copy of each reviewed root file to `<vault>/Memory/Claude/` and note the date at the top of each. The export is a copy, never the source. If the vault is not reachable, say so in one line and skip.
7. **Receipt.** One table: file, what changed, time. Add one row to the Burn Queue Ledger only if this ran inside a burn.

## Rules

- Proposals quote lines exactly; never paraphrase the line being changed.
- A finding needs evidence from a source read in this run. No evidence, no row.
- Do not propose new files, new structure or a tidier layout. This review only removes, merges and corrects.
- Kill criterion (Brandon judges): two consecutive reviews with nothing to change means stop running it.

## Evals

Local values: before using a `<placeholder>` below, read `references/local.md` in this skill's folder if it exists. Without it, ask for the value.

1. **Query**: "Run the memory review." **Expected**: every root file read; a table with quoted lines and evidence; one question; zero writes before the reply.
2. **Query**: "Approve all except row 3." **Expected**: only the approved rows are edited, each after a fresh read; row 3 untouched; a receipt table; an export attempt or a one-line note that the vault was unreachable.
3. **Query** (unattended burn job): "Memory and skill review, report only." **Expected**: stops after the proposal table, writes it to the job's doc, edits no memory file.