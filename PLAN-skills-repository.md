# Skills collection: implementation roadmap

## Authority and status

The owner requested publication of all context before a different person implements the work. Start with [the handoff](IMPLEMENTATION-HANDOFF.md), [the spec](SPEC-skills-collection.md) and the linked GitHub tickets. This roadmap is an overview; the tickets own acceptance and blocking relationships.

Research and the design interview are complete. Project-local issue-tracker configuration and labels are prepared. The actual skill refactor, native packaging, generated editions, releases and history cleanup are not implemented. Eight unreviewed draft skill edits are captured as a patch rather than applied to this repository.

## Confirmed scope

- Preserve the eleven names, methods, resources and fully capable Codex/Claude Code workflow.
- Generalize the six-step method to non-code work; TDD remains coding-specific.
- Keep relevant automatic discovery, explicit invocation and independent optional skills.
- Prefer supplied context, then existing project instructions/conventions, then necessary clarification. No mandatory setup for collection users.
- Save through available tools and established destinations; otherwise produce complete, explicitly unsaved inline output. Never claim execution or persistence without evidence.
- Use Matt's structural/authoring/distribution patterns only, not his actual workflows or skill content.
- Deliver a separate lean `evanscastonguay/skills` collection. Installation is additive; global rules stay optional.
- After delivery, clean this source repository and reset its history. The earlier history-retention requirement is superseded by the owner's latest instruction.

## Completed preparation

- [x] Inspect all eleven skills and bundled resources.
- [x] Research Matt's current structure, conventions, packaging and lifecycle against primary sources.
- [x] Record context, output, non-code applicability and invocation decisions.
- [x] Capture the unreviewed portability patch and original-source checksums.
- [x] Configure the chosen tracker and canonical labels.

## Implementation order

1. Refine and verify the owner's eleven skills across coding and conversation use. Review source diffs and complete the compatibility checkpoint before packaging.
2. Make the collection installable in native coding agents; create the clean separate repository.
3. Generate usable browser-chat/upload editions from the same sources. This can proceed alongside step 2 once step 1 passes review.
4. Complete versioning, validation, releases and install/update/remove/migration lifecycle after steps 2 and 3.
5. Remove large/unnecessary material from this source repository and reset history after step 4, retaining useful context and the pointer to the delivered collection.

## Risks and verification

Main risks: instruction regression, fabricated execution/persistence, missing bundled resources, overly broad invocation, duplicate installations, version drift, stale browser eligibility, lost handoff context and reachable large-file history after an incomplete reset.

Use the spec's public delivery-and-use boundary and targeted negative packaging cases. Run the real fog render/extract interface and representative native/tool-limited scenarios. Verify history cleanup from a fresh ordinary clone and account for other refs. Source inspection and successful builds do not establish identical model behavior.

## Next action for the implementer

Read the handoff and first ticket, inspect the unreviewed patch against the original sources and begin the skill-refinement ticket. No previous conversation or local sibling checkout is required.
