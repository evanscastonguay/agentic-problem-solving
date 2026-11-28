---
name: handoff
description: Compact the current conversation into a handoff document for another agent to pick up.
argument-hint: "What will the next session be used for?"
---

# handoff

Write a handoff document summarising the current conversation so a fresh agent can continue the work. Save it at the destination the user supplied or the project's established handoff location; otherwise in the temporary directory of the user's OS - not the current workspace. Without file writing (act only through tools you actually have), give the complete document in chat labelled **Unsaved**: it reaches the next session only if the user carries it there.

Include a "suggested skills" section in the document, which suggests skills that the agent should invoke.

Do not duplicate content already captured in other artifacts (PRDs, plans, ADRs, issues, commits, diffs). Reference them by path or URL instead, when the next agent can open them; otherwise include the essential decisions and context.

Redact any sensitive information, such as API keys, passwords, or personally identifiable information.

If the user passed arguments, treat them as a description of what the next session will focus on and tailor the doc accordingly.

---
Source: adapted from github.com/mattpocock/skills (skills/productivity/handoff).
