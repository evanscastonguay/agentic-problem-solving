# Create a fresh personal skills repository

Status: partially superseded by [ADR 0003](0003-clean-and-reset-the-source-repository.md). The separate `skills` repository remains the approved destination. The earlier requirement to retain this repository's history and teaching material is withdrawn; cleanup and history reset are now a dedicated implementation ticket.

The new collection will live at `evanscastonguay/skills`, with fresh Git history. The existing `agentic-problem-solving` repository will remain available with its history and teaching material: the current tracked PDF and presentation account for roughly 47 MB, while the skills occupy about 116 KB on disk. Renaming the existing repository or deleting its presentations in a new commit would retain that large history.

The collection is intended for both coding agents (Codex, Claude Code, and Cursor) and browser conversations (ChatGPT, Claude.ai, and other assistants). The six-step method is one part of the broader collection, so the general name `skills` reflects its intended scope better than `agentic-problem-solving`.

The migration preserves all 11 existing skill names and problem-solving methods. Small portability edits are permitted, with existing Codex and Claude Code behavior as the compatibility baseline. Native installation will be complemented by pasteable chat editions derived from the same authoritative sources. These explain how to proceed when required tools are unavailable; this does not assert that every skill fully executes unchanged in every environment. The interview is complete. Implementation is assigned to another person through the published spec and tickets.
