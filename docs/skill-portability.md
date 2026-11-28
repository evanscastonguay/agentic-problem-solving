# Skill portability decisions

These decisions were accepted during the repository design interview. The new collection is intended to preserve the current methods and remain lean and additive.

## Compatibility baseline

Existing Codex and Claude Code workflows remain the baseline. Keep all 11 skill names, substantive steps, completion criteria, and bundled resources. Permit small portability edits rather than broad rewrites. Use the existing tool-backed workflow when its required capabilities and context are available; adapt only the affected steps when they are unavailable. Evaluate capabilities for each required action rather than assuming that all browser chats lack tools or all coding agents have the same tools.

The six-step method explicitly supports non-code research, writing, strategy and decisions as well as software. Preserve its existing coding branch; adapt non-code execution and verification to the actual deliverable. TDD remains coding-specific. Preserve both relevant automatic discovery and explicit invocation, with independent skills and optional progression rather than a compulsory six-step chain. These choices were confirmed in the final interview round.

Keep one authoritative source per skill. Portable chat editions derive from that source instead of becoming separately maintained prompts. A chat fallback carries the same method, while stating which execution-dependent steps remain unperformed. Suggested tests, commands, commits, or file writes are not evidence that those actions happened.

## Context sources

Use the source explicitly supplied in the conversation first, then existing project instructions or clearly identified material. Ask only when a necessary source remains unclear. A supplied ticket or spec takes precedence over assumptions about repository-root filenames. Do not introduce a mandatory project context file. Preserve bundled resources and resolve their references relative to the skill package.

## Outputs

Save results when the environment supports it, using a supplied destination or an established project convention. Otherwise provide the result directly in chat and make clear that it has not been saved. Durable state remains useful where supported; an inline fallback does not establish persistence across sessions.

## Installation

Offer native modular installation where supported and a portable chat edition elsewhere. Installation adds skills without editing global assistant instructions. General rules are optional. The existing repository and its history remain available; new packaging must account for existing copied skills so users can avoid duplicate installations. *(Superseded by [ADR 0003](adr/0003-clean-and-reset-the-source-repository.md): this repository was cleaned and its history reset on 2026-11-28.)*

## Verification requirement

Before claiming compatibility, compare every migrated skill with its original, verify bundled references and package contents, and exercise representative tool-backed and tool-limited scenarios. Preserve execution requirements for coding skills, including actual test results. Packaging checks and scenario review cannot prove identical model behavior; report any remaining runtime verification limits.
