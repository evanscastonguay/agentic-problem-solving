# A lean personal conversation-skill collection

> **Status (2026-11-28): implemented** in [evanscastonguay/skills](https://github.com/evanscastonguay/skills); see the [cleanup report](docs/cleanup-report.md). This spec is kept as the decision record.

## Problem Statement

The current `agentic-problem-solving` repository combines eleven useful skills with presentation files, teaching material and a custom deployment script. Its name describes the six-step method but not the whole personal skill collection. Its history contains large presentation assets, and deployment mixes skill installation with generated commands and global instruction changes.

The owner wants to retain the essence and performance of their own skills in Codex and Claude Code while also making them useful in Cursor, ChatGPT, Claude.ai and other agentic conversations. Several skills assume particular local artifact locations, a repository, a terminal or tools that another environment may not provide. Simply repackaging those assumptions would produce confusing failures; replacing the methods with generic chat instructions would risk regressions.

The owner also wants this source repository cleaned and its history reset after the migration. Previous history and teaching assets have no retention requirement. Removing large files without resetting reachable history does not meet that goal.

Matt Pocock's repository is the reference for structure, authoring practices, modular distribution and installation lifecycle. Importing Matt's actual skill content or replacing the owner's workflows is not the goal.

## Solution

Create `evanscastonguay/skills` as a fresh, lean repository with one maintained source for each of the eleven existing conversation skills. Preserve their names and problem-solving methods. Refine the owner's skills first, then package the reviewed collection for the intended environments.

The six-step method will explicitly support software and non-code work. When a coding agent has the required tools, retain the current coding workflow and its evidence requirements. When a specific action cannot run, provide the closest useful conversational result and clearly identify what remains unperformed. TDD remains specialized for coding. Each skill stays independently usable through explicit invocation and relevant native automatic discovery; progression through all six steps is optional.

Supply native modular installation where supported, editable-file installation where appropriate, and derived upload/paste editions for other conversations. Installation adds skills without automatically changing global assistant instructions or unrelated settings. Explain ownership, versioning, updates, removal and legacy migration for each route. Browser delivery must describe actual account and tool requirements rather than promise universal native support.

Publish the complete context and tickets in the current remote repository before implementation by another person. After delivery of the new collection, a dedicated cleanup ticket will remove large/unnecessary content and reset this repository's history, preserving only useful handoff records and a concise pointer to the maintained collection. The already-approved separate repository remains the destination; no rename is assumed.

Success means:

- All eleven existing skills and their required resources remain available.
- The current fully capable Codex and Claude Code workflows survive, with minimal, reviewable changes.
- Non-code conversations can use the six-step method without unnecessary Git or testing ceremony.
- Supplied context and existing project conventions take precedence over assumed locations.
- Tool-limited usage produces useful results without inventing execution, saved files or durable state.
- Every delivery format derives from the same maintained sources and identifies its version.
- Install, update and removal instructions distinguish managed subscriptions from editable or uploaded snapshots.
- The new repository contains neither the old presentation history nor the legacy installer's automatic global-rule edits.
- The source repository has a dedicated final cleanup/reset task with fresh-clone size verification and no retained branch/tag solely preserving discarded large-file history.

## User Stories

1. As the collection owner, I want a clearly named personal skill repository, so that the collection can grow beyond the six-step method without misleading users.
2. As the collection owner, I want fresh repository history, so that presentation assets do not make a lightweight skill collection expensive to clone.
3. As the collection owner, I want the source repository reduced to useful records and a clear pointer to the maintained collection, so that old teaching assets and duplicate sources do not remain unnecessary noise.
4. As the collection owner, I want my own eleven skills reviewed before packaging, so that distribution serves the methods I actually use.
5. As the collection owner, I want Matt's structural and lifecycle patterns evaluated explicitly, so that useful practices are adopted without importing unrelated complexity or workflows.
6. As a maintainer, I want one authoritative source per skill, so that fixes do not diverge between coding-agent and browser editions.
7. As an existing user, I want the eleven skill names preserved, so that my established invocation habits still work.
8. As a Codex user, I want relevant automatic skill discovery and explicit invocation, so that existing usage remains familiar.
9. As a Claude Code user, I want the existing software workflow retained, so that portability work does not remove practical execution steps.
10. As a Cursor user, I want a documented supported installation route, so that I can use the same collection without a bespoke deployment system.
11. As a ChatGPT user, I want native skill or plugin packaging where my surface supports it, so that the collection can fit my existing environment.
12. As a Claude.ai user, I want supported native or upload packaging, so that I can use the collection in browser conversations.
13. As a user of another chat assistant, I want a self-contained pasteable edition, so that a native plugin system is not a prerequisite for following a method.
14. As a user, I want clear capability and account requirements, so that I understand which actions my environment can perform.
15. As a user, I want each skill usable independently, so that a small task does not force a six-step process.
16. As a software practitioner, I want exploration to retain code reading and call-flow analysis, so that the assistant understands the system before changing it.
17. As a non-code practitioner, I want exploration to work from supplied documents, evidence and processes, so that the method applies to my actual subject.
18. As a user, I want clarification and grilling to reuse known facts and answers, so that I am asked only useful unresolved questions.
19. As an existing grilling user, I want one question at a time with a recommendation, so that my current interview cadence remains intact.
20. As a user, I want definition to retain problem, impact, constraints, success criteria and unknowns, so that work has a clear target.
21. As a user, I want solution comparison to retain three distinct approaches and a reasoned simplest-effective recommendation, so that I can make an informed choice.
22. As a user, I want planning to use my supplied ticket, spec or document before unrelated local material, so that the plan follows the intended scope.
23. As a user, I want skills to follow existing project conventions, so that they fit the project without requiring a new mandatory setup file.
24. As a user, I want missing necessary context identified precisely, so that the assistant asks for the actual missing input instead of inventing requirements.
25. As a coding user, I want implementation to retain feature-branch creation, real tests, review, commit, push and PR steps when available and authorized, so that the existing development lifecycle survives.
26. As a non-code user, I want implementation to produce and verify the agreed deliverable, so that execution is meaningful without pretending Git or code tests apply.
27. As a TDD user, I want vertical red-green-refactor cycles and real observed test results preserved, so that portability does not weaken evidence of correctness.
28. As a tool-limited user, I want proposed patches and test procedures distinguished from executed work, so that I can trust completion claims.
29. As a user, I want file-producing skills to honor a supplied destination or existing convention, so that artifacts are saved where I expect.
30. As a user without file-writing tools, I want the complete useful result in chat, clearly marked unsaved, so that the skill still helps without false persistence claims.
31. As a fog user, I want the existing report generation, saved state and exhaustive task coverage retained where supported, so that I can reliably resume long sessions.
32. As a fog user in ordinary chat, I want an equivalent orientation and complete known task status inline, so that I can recover context without Python or HTML rendering.
33. As a handoff user, I want a useful, redacted handoff with accessible references, so that a later conversation can continue without unnecessary duplication.
34. As a glossary user, I want existing terminology and location conventions respected, so that the skill updates the intended glossary rather than creating a conflicting one.
35. As a user, I want required helper and reference files bundled with their owning skill, so that moving or installing the package does not break them.
36. As a plugin user, I want a clear managed update route, so that I can receive versioned improvements without editing installed cache files.
37. As an editable-skill user, I want manual update and ownership guidance, so that I can preserve intentional local changes.
38. As an upload or paste user, I want visible version information and replacement instructions, so that I know when my snapshot is stale.
39. As a user, I want plugin and editable-file routes presented as alternatives for the same collection, so that duplicate installations do not create ambiguous behavior.
40. As an existing user, I want explicit legacy migration guidance that preserves unrelated and private skills, so that adopting the new collection does not damage my environment.
41. As a user, I want installation to leave my global instructions unchanged, so that adding an optional skill does not alter unrelated conversations.
42. As a user, I want removal instructions for my chosen route, so that I can stop using the collection cleanly.
43. As a maintainer, I want release versions, manifests, artifacts and changelog kept consistent, so that published updates are identifiable and reproducible.
44. As a maintainer, I want meaningful distribution and compatibility checks, so that broken references, omitted resources and changed native behavior are caught before release.
45. As a maintainer, I want upstream attribution retained where material was adapted, so that redistributed sources and generated editions preserve their provenance.
46. As a user, I want verification limits stated honestly, so that source checks are not presented as proof of identical behavior in every model and client.
47. As the collection owner, I want a dedicated task to remove large and unnecessary files and reset this repository's history, so that ordinary fresh clones are small rather than retaining discarded binaries.
48. As the next implementer, I want the spec, decisions, research, draft status and dependencies published remotely before work begins, so that I do not need the original conversation or another person's local workspace.

## Implementation Decisions

- Separate the work into two ordered workstreams: refine and review the owner's skills first; package the reviewed collection and its installation lifecycle second. Research supports both.
- Preserve the eleven existing skill names, core methods, supporting resources and completion requirements. Small portability edits and non-code branches are permitted; wholesale workflow replacement is not.
- Preserve native coding behavior as the compatibility baseline. Adapt only steps whose required capabilities or context are unavailable. Capability decisions are action-specific rather than based on a blanket browser-versus-agent distinction.
- Retain model discovery and explicit invocation. Keep precise trigger descriptions and independent skills; add no mandatory chain, router or setup workflow.
- Resolve context from explicit supplied references first, then existing project instructions or clearly identified relevant material. Ask only when a required source remains unclear. A referenced ticket or document does not need to be copied into a prescribed local location.
- Distinguish input sources, output destinations and package-internal resources. Resolve bundled resources from their owning package. Save outputs through supplied or established destinations; preserve sensible existing local defaults where no convention exists.
- Provide complete inline output when saving is unavailable, state that it is unsaved, and describe any resulting persistence limits. Execution-dependent work remains pending until actual evidence is available.
- Keep the six-step method applicable to code and non-code work. Preserve the coding implementation and red-green-refactor branches, while non-code work uses deliverable-appropriate acceptance checks.
- Preserve the existing one-question grilling cadence and the fog report's exhaustive known-task coverage. Optional helper capabilities do not become mandatory prerequisites for conversation-only work.
- Maintain a single authoritative skill collection. Native adapters, upload packages and chat editions consume or derive from that collection rather than becoming separately maintained prompt copies.
- Use a fresh repository named `evanscastonguay/skills` without presentation binaries or historical blobs. After the collection is delivered, clean this source repository and replace its default-branch history with a clean root. Retain only useful handoff records and a concise pointer to the maintained collection, with no competing maintained skill source. Old history and teaching assets need not be archived.
- Follow Matt's useful structural patterns: standard skill packages, concise discovery pointers, bundled supporting references, clear curation, hard-versus-soft dependency distinctions, versioned releases and explicit installation ownership.
- Use supported interoperable plugin formats and only the compatibility adapters needed by the intended clients. Native metadata must not silently change invocation policy.
- Offer a managed native route where supported and an editable-file route as an alternative. Offer upload and paste snapshots where appropriate. Exact update timing and browser eligibility follow verified client behavior and documented account access.
- Keep installation additive. Omit automatic global instruction edits, runtime services, hooks, connectors and custom installer behavior that the collection does not need. General conversation rules may be documented separately as an optional resource.
- Give every published delivery format a consistent version and release identity. Validate manifest consistency, source selection and generated contents before release; include a changelog and an understandable update/removal lifecycle.
- Provide legacy migration instructions rather than automatically removing existing personal installations. Identify the risk of duplicate native and copied skill entries.
- Preserve applicable attribution and license notices in native and derived distributions. Do not introduce dependencies on Matt's installed skills.
- Treat history reset as a separate, dependent implementation task. Inventory reachable branches/tags, retain necessary current handoff context, coordinate old clones and verify fresh-clone size. Document GitHub-retained PR/cached objects separately from ordinary Git history. Do not create archive refs that defeat the cleanup objective.

## Testing Decisions

Test the collection at its delivery-and-use boundary: the skill selected from a native installation, an upload package or a pasted edition, with the capabilities actually available in that environment. Supporting structural checks establish that these delivery routes expose the intended sources and resources. This favors externally visible behavior over tests mirroring implementation details. The owner approved proceeding with publication of this implementation context; representative runtime evidence must still be gathered by the implementer.

The modules under test are the authoritative skill packages, the distribution adapters/artifact generator and the release metadata/lifecycle. There is no application service or existing test suite to extend. Existing prior art consists of the original native skill instructions, TDD's bundled examples and the fog helper's public render/extract operations. Matt's frontmatter parser and version check provide packaging-check patterns, not proof of this collection's runtime compatibility.

Validation should cover:

| Boundary | Observable acceptance evidence |
| --- | --- |
| Collection inventory | All eleven intended names are present in each applicable route, with no drafts, unrelated private material or duplicate maintained skill bodies. |
| Native package discovery | The selected target recognizes the package and intended skills; explicit invocation and relevant implicit discovery remain available. Record which client/version was actually exercised. |
| Supporting resources | Every bundled reference resolves after relocation; fog's renderer and template remain together; TDD's five references are included. |
| Context resolution | An explicitly supplied spec or ticket wins over an unrelated root plan; established project conventions work without mandatory setup. |
| Fully capable coding workflow | Representative implementation retains feature-branch, actual test evidence, review and authorized remote steps. TDD retains vertical red-green-refactor. |
| Non-code execution | A representative research or writing task produces the agreed deliverable and acceptance evidence without unnecessary coding ceremony. |
| Partial capabilities | Available local work proceeds; unavailable test, write, push, PR or publishing actions are individually identified as unperformed. |
| Chat-only artifacts | Plan, handoff and glossary outputs are complete and marked unsaved; no invented file or cross-session persistence claims. |
| Fog state | The actual helper can render and extract state; reruns retain known status/coverage and actual artifact identity. Chat fallback preserves orientation and complete known-task coverage without claiming saved state. |
| Conversation-only methods | Clarify, define and compare solutions retain their current outputs; grilling retains one-question cadence and avoids asking already discoverable facts. |
| Generated distributions | Archives contain the expected source/resources and no source-control internals or unrelated files; chat editions include needed prose references and a consistent version. |
| Additive lifecycle | Installation/removal affects the chosen collection through the documented route; global instructions and unrelated skills are not changed by collection-owned tooling. |
| Version and release | Metadata and downloadable artifacts agree on version; documented update paths distinguish managed updates from manual snapshot replacement. |
| Negative cases | Invalid metadata, missing resources, stale generated manifests and unsafe archive entries fail validation clearly. |
| Source-repository cleanup | Before/after inventory and sizes; a fresh ordinary clone after reset contains no discarded presentation binaries, defaults to clean-root history and stays within the documented small-repository budget. Remaining server-retained objects are stated accurately. |

Actual model behavior requires representative runtime observation. A source diff, parser check or successful archive build alone does not prove behavioral equivalence. External account eligibility and routes not exercised must be reported as unverified rather than assumed to pass. Tests should focus on these public outcomes rather than every wording choice or internal helper.

## Out of Scope

- Importing Matt's actual skills, methods, wrappers, tracker automation or workflow replacements.
- Adding new skills, renaming the existing eleven, or redesigning their substantive methods.
- A compulsory six-step pipeline, mandatory context file or installation-time project setup.
- Automatic modification of global assistant rules or removal of personal installations.
- Carrying presentations, teaching-site assets or the old repository history into the new repository.
- Performing the history rewrite during this planning/publication session, or retaining an archive ref solely to preserve the history the owner has chosen to discard.
- Custom MCP services, hooks, OAuth, remote infrastructure or an updater daemon for this content collection.
- Official marketplace admission, organization-wide rollout, procurement or guaranteed availability on every account.
- Identical results across models, simulated execution evidence or invented cross-session persistence.
- Turning TDD into a general non-code method or removing the established coding workflow to simplify browser delivery.

## Further Notes

- Published parent: [spec issue #7](https://github.com/evanscastonguay/agentic-problem-solving/issues/7). The five implementation tickets and native blocking relationships are indexed in the [handoff](IMPLEMENTATION-HANDOFF.md).

- The interview settled repository naming, fresh history, preservation of all eleven names/methods, non-intrusive installation, capability-aware fallbacks, generic context discovery, output handling, non-code applicability and current discovery behavior.
- Baselines inspected: the owner's source at commit `b0c82df48a643ca1a37563e2f1c286741e38726a` and Matt's reference at `bbadaa631c37af594e5a05c9cefacd9956136b18`.
- Research: [structural and portability audit](docs/research/matt-skill-design-and-portability.md), [packaging and lifecycle audit](docs/research/matt-packaging-and-lifecycle.md). These are dated investigations, not authorization to copy Matt's skill content or proof that every route has been runtime-tested.
- Accepted decisions: [collection glossary](GLOSSARY.md), [fresh repository](docs/adr/0001-create-a-fresh-personal-skills-repository.md), [additive installation](docs/adr/0002-keep-skill-installation-additive.md), [portability contract](docs/skill-portability.md).
- Work already performed includes research/design documents and a fresh local sibling repository containing the eleven skill packages. Eight sibling skill instructions have initial draft portability edits; those drafts are unreviewed and untested. The reviewable patch (since removed; reviewed in the collection's [compatibility review](https://github.com/evanscastonguay/skills/blob/main/docs/compatibility-review.md)) and [original source checksums](https://github.com/evanscastonguay/skills/blob/main/docs/decisions/source-baseline.json) are published so no local sibling checkout is required. The original repository's skill sources and bundled resources remain unchanged. The future GitHub repository has not been created, and installed skills have not been modified.
- The owner selected GitHub Issues in `evanscastonguay/agentic-problem-solving`, approved the default five triage labels and the project-local setup draft, and authorized publication of all artifacts and tickets before another person implements the work.
- The latest cleanup/reset instruction supersedes the earlier history-retention requirement. See [ADR 0003](docs/adr/0003-clean-and-reset-the-source-repository.md). Four delivery tickets are followed by a dedicated fifth cleanup/reset ticket. The [implementation handoff](IMPLEMENTATION-HANDOFF.md) is the starting point for current state, execution order and verification limits.
