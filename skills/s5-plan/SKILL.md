---
name: s5-plan
description: Step 5 of 6 — Define scope, phased steps, risks, tests, checkpoints, and the first action, then write the plan to a file. Use when the user asks for a plan, roadmap, or phased steps, or before implementing anything non-trivial.
---

# Step 5 — Plan

First principle: a written plan is a persistent save point the agent (and you) can resume from across sessions.

- read the source the user supplied (spec, ticket, plan, or document) first; otherwise follow project instructions and conventions, and read a spec or plan file at the repo root if one exists — its decisions are the primary input. Ask only for missing context the plan depends on, and name any source you could not check
- read the relevant code to understand what needs to change (for non-code work: the relevant evidence and current drafts)
- define scope and deliverables (including explicit out-of-scope)
- lay out phased, testable steps (each phase proves something works)
- identify risks and mitigations
- specify tests and validation (for non-code work: observable acceptance checks)
- add checkpoints between phases if useful
- state the first concrete action
- write the plan to the supplied destination or the project's established plans location; otherwise to a markdown file at the repo root (propose a path if none is given). Without file writing, give the complete plan in chat labelled **Unsaved**: it becomes a save point only once someone stores it
