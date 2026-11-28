---
name: "career-surface-sync"
description: "Pull Brandon's master resume, GitHub (brandon-fox, vindicta-platform) and LinkedIn (brandonlouisfox) via the signed-in browser pane, then diff them against the resume. Read-only."
---

# Career surface sync

Read-only pull of Brandon's three public career surfaces, diffed against the canonical master resume. The master resume is the source of truth; GitHub and LinkedIn derive from it.

## Sources

| Surface | Location | How to read |
|---|---|---|
| Master resume (canonical) | Claude Doc "Master Resume — Brandon Fox", `<resume-doc>` (tabs: Master, Big Tech Staff, Startup) | Claude Docs `read` with ref project id, list tabs, then read the Master tab's content node |
| GitHub user | https://github.com/brandon-fox?tab=repositories&sort=updated | Built-in browser pane |
| GitHub org | https://github.com/vindicta-platform | Built-in browser pane |
| LinkedIn | https://www.linkedin.com/in/brandonlouisfox/ plus /details/experience/ and /details/skills/ | Built-in browser pane, signed in |

What does NOT work, so do not try: WebFetch on github.com or linkedin.com (robots_disallowed); user-level GitHub API from the shell (sandbox allows only repo-scoped endpoints).

## Behaviour

Feature: Pull career surfaces

  Scenario: Read GitHub
    Given the built-in browser pane is reachable
    When I open the repositories page sorted by updated
    Then I read text with get_page_text
    And I read push dates with javascript (`relative-time[datetime]` per repo row), because the page text shows "Updated" with no date
    And I record bio, repo count, the top 10 repos with date, description and fork/[LEGACY] status, and pinned repos
    And I do the same for the vindicta-platform org

  Scenario: Read LinkedIn
    Given Brandon signed in to LinkedIn in the built-in browser pane
    When I open his profile and the experience and skills detail pages
    Then I record headline, About, each position with dates and bullets, skills, and featured items

  Scenario: Sign-in wall
    Given a page redirects to a login or authwall URL
    When I detect it
    Then I stop and ask Brandon to sign in himself in the browser pane (Cmd+Shift+B to show it)
    And I never type credentials, accept terms, or click Join

  Scenario: Diff against the master resume
    Given all three sources are read
    When I compare them
    Then I output a table of mismatches: headline/title, dates, role titles, metrics, skills, projects missing from the resume
    And each row names which surface must change to match the master, or flags the master itself as the thing to change with VERIFY
    And I never invent a metric or fill a gap with plausible detail; missing specifics become questions

  Scenario: Writes are out of scope
    Given the diff suggests a change (bio, pins, archiving repos, LinkedIn edits)
    When I would act on it
    Then I draft the exact text in chat and ask for approval per change
    And I do not edit public profiles inside this skill

## Output

Chat, mobile-sized: one line per surface (last updated, headline), the mismatch table, one recommendation. Sources list with links. No recap of steps.

## Kill criteria

Local values: before using a `<placeholder>` below, read `references/local.md` in this skill's folder if it exists. Without it, ask for the value.

- If LinkedIn sign-in expires so often that most runs stop at the wall, replace the LinkedIn step with Brandon's LinkedIn PDF export dropped into the Career project.
- If the skill goes unused for 60 days, delete it.