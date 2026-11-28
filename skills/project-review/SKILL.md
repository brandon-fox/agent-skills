---
name: "project-review"
description: "Run one Claude project's scheduled review for Brandon: check whether it advanced since the last review, decide advance / hold / archive, take one advancing step, and log it in the Project Review Log."
---

# Project review

Brandon's rule: every Claude project advances regularly or moves to archive. A scheduled review with a specialized prompt is the project template. This skill is the shared procedure, so each project's scheduled task only needs: "Run project-review for <project>" plus anything project-specific.

Log: Claude Doc "Project Review Log" `<review-log-doc>`

## Steps
1. Read the project's own files and docs, and its last entry in the Project Review Log.
2. Gather evidence of movement since that entry: commits/PRs, doc revisions, Todoist completions in the project's Todoist project, sessions in the Claude project. Evidence only; no inferred progress.
3. Pick one disposition:
   - **Advance**: something moved. Name the single next step.
   - **Hold**: stalled with an external, dated reason (waiting on a person, a season, a launch date). Record the reason and its date.
   - **Archive**: no movement across two consecutive reviews and no external reason. Propose archive; do not archive without Brandon's reply.
4. Take one advancing step inside the project's existing scope: draft, research, a spec fix, a PR. No new projects, sections, labels, filters or rituals.
5. Todoist: at most one new task, through task-intake-budget. Undated with @next_action unless it is an appointment or external deadline.
6. Append to the Project Review Log: date, project, evidence, disposition, step taken, receipt (IDs, links, timestamp).

Local values: before using a `<placeholder>` below, read `references/local.md` in this skill's folder if it exists. Without it, ask for the value.

## Kill criteria (Brandon judges)
If three reviews in a row across all projects come back Hold or empty, the cadence is wrong: lengthen it or cut projects.