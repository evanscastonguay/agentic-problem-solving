---
name: s6-implement
description: Step 6 of 6 — Local change to test to self-review to PR loop. Reduce uncertainty with small changes and fast feedback. Use when the user asks to implement, build, fix, or ship a change, when a plan file exists and is ready to execute, or to execute an agreed research, writing, strategy, or decision plan.
---

# Step 6 — Implement

Use when: a small, isolated change where speed matters. First principle: reduce uncertainty with small changes and fast feedback. Review effort should scale with change risk.

Code changes follow the process below; research, writing, strategy, or decision work follows [Non-code work](#non-code-work).

## Process

- read the spec, ticket, or plan the user supplied for scope before starting; with none supplied, follow project instructions and conventions, then a spec or plan file at the repo root if one exists. Ask only for missing context the change depends on
- clarify the goal and constraints
- inspect current behavior (read the code before changing it)
- create a feature branch from the default branch
- TDD: write a failing test, make the smallest change, test passes
- run the full test suite to catch regressions
- do the inline self-review (below)
- commit and push
- open a pull request; summarize the change and the test results

Act only through tools this session actually provides. When a step's capability is missing (editing, running tests, branching, pushing, opening the PR), complete every step you can, then provide a patch or exact instructions for the rest. Report each unperformed step by name, including in any proposed commit or PR text; a proposed command or expected result is not evidence that it ran. A missing PR tool leaves completed local work and test results standing. If files cannot be written, give the change in chat labelled **Unsaved**.

## Inline self-review (mandatory, ~30 seconds)

- re-read the diff: does it touch only the files you meant? Any debug prints, commented-out code, or stray edits?
- confirm the test run actually happened and was green — never commit on a red/yellow suite
- if a spec/plan exists, confirm the change matches its scope and decisions; if it diverges, update the doc or stop and ask
- if success criteria were defined, verify each one with evidence before claiming done
- branch/staging sanity: correct feature branch, no accidental staging of config or secrets

## Optional deeper review

For a load-bearing change, before opening the PR, spawn one adversarial reviewer covering:
- correctness and edge cases (try to break it; cite file:line)
- test-coverage gaps (behaviors the diff introduces but tests do not exercise)
- spec alignment (flag scope creep or missing items)

If you cannot spawn a reviewer, keep the inline self-review and report that the deeper review did not run.

On requested changes: apply, re-push, stop — do not auto-loop.

## Non-code work

For research, writing, strategy, or decisions, keep the same small-step loop with deliverable-appropriate evidence in place of the Git and test steps (use those only when the deliverable lives in a repository):

- carry out the agreed plan in small increments
- after each increment, check it against the scope and success criteria with evidence: sources cited and opened, acceptance checks run, the user's confirmation
- self-review for completeness, accuracy, and unresolved assumptions; name any source you could not consult
- save outputs at the supplied or established destination; otherwise give them in chat labelled **Unsaved**

## Key rules

- TDD: tests fail before implementation, pass after
- full test suite green before pushing
- never amend after push — new fix commits only
- feature branch from the latest default branch
- if success criteria exist: verify each with evidence before claiming done
