# Implementation handoff

> **Status (2026-11-28): complete.** All five tickets are delivered. The maintained collection is [evanscastonguay/skills](https://github.com/evanscastonguay/skills). This repository was then cleaned and its history reset ([cleanup report](docs/cleanup-report.md)). This handoff is kept as the planning record. The sections below describe the state at publication, before implementation. Files it names under `skills/`, `docs/research/portability-draft.patch`, `docs/research/source-baseline.json` and `docs/agents/` were removed; their reviewed successors live in the collection.

The owner wants another person to implement this work. This repository contains the full preparation context; this conversation and the preparer's local machine are not prerequisites.

## Start here

1. Read the [spec](SPEC-skills-collection.md), then the five tickets below.
2. Read [the portability contract](docs/skill-portability.md) and [the ADRs](docs/adr/).
3. Use the [skill audit](docs/research/matt-skill-design-and-portability.md) for per-skill recommendations and scenario coverage; use the [packaging/lifecycle audit](docs/research/matt-packaging-and-lifecycle.md) for primary-source links and tooling recommendations.
4. Begin the skill-refinement ticket. Complete its compatibility review before packaging.

## Published work

| Work | Published issue | Blocked by |
| --- | --- | --- |
| Spec | [Spec: lean personal conversation skills, modular delivery and repository cleanup](https://github.com/evanscastonguay/agentic-problem-solving/issues/7) | Parent |
| T1 | [Refine and verify the 11 conversation skills without regressing coding workflows](https://github.com/evanscastonguay/agentic-problem-solving/issues/8) | None |
| T2 | [Deliver a lean native-installable skills repository for coding agents](https://github.com/evanscastonguay/agentic-problem-solving/issues/9) | [T1](https://github.com/evanscastonguay/agentic-problem-solving/issues/8) |
| T3 | [Generate usable upload and chat editions from the reviewed skill sources](https://github.com/evanscastonguay/agentic-problem-solving/issues/10) | [T1](https://github.com/evanscastonguay/agentic-problem-solving/issues/8) |
| T4 | [Ship validated versioned releases and the complete installation lifecycle](https://github.com/evanscastonguay/agentic-problem-solving/issues/11) | [T2](https://github.com/evanscastonguay/agentic-problem-solving/issues/9), [T3](https://github.com/evanscastonguay/agentic-problem-solving/issues/10) |
| T5 | [Remove source-repository noise and reset history so fresh clones are small](https://github.com/evanscastonguay/agentic-problem-solving/issues/12) | [T4](https://github.com/evanscastonguay/agentic-problem-solving/issues/11) |

Dependencies: **T1 → T2 and T3; T2 + T3 → T4; T4 → T5.** Only T1 is initially startable. The ready-for-agent label means specified, not unblocked; respect native dependency edges.

## Product decisions

- These are the owner's eleven existing skills: s1-explore, s2-clarify, s2-grill-me, s3-define, s4-solutions, s5-plan, s6-implement, tdd, fog, handoff and ubiquitous-language.
- The six-step method supports coding and non-code research, writing, strategy and decisions. TDD stays coding-specific.
- Preserve names, core methods and native coding behavior. In particular, retain feature-branch creation, observed test results, review, commit/push/PR steps for appropriate authorized coding work; retain red-green-refactor and one-question grilling.
- Keep existing implicit discovery and explicit invocation. Skills are independent; no compulsory chain, router or project setup.
- Resolve explicit supplied sources first, then existing instructions/conventions, then ask only for necessary missing/ambiguous context.
- Distinguish source location, output destination and package-internal resources. Use supplied/conventional output locations; retain existing sensible native defaults when there is no convention.
- Use available capabilities action by action. Missing tools lead to a useful, honest fallback for the affected step, not abandonment of useful available work. Suggested tests/commits/PRs/file writes are not completed actions. Unsaved chat output is not durable memory.
- One authoritative source per skill. Additional distribution formats are derived artifacts, not separately maintained prompts.
- Install only optional skills. Do not automatically change global instructions, remove unrelated/private skills or alter personal installations. The setup in this repository is maintainer configuration explicitly requested by the owner, not a requirement imposed on users of the future collection.
- Matt's repository informs patterns, structure, authoring, installation, packaging and lifecycle only. Do not import his skills, workflow policies, issue triage stack or marketing site.
- The approved delivery destination remains a separate `evanscastonguay/skills` repository. The additional cleanup ticket applies to this current repository. A rename has not been selected.
- The owner explicitly does not require old history or teaching assets to be preserved. After delivery, remove large/unnecessary source-repository files and reset history under T5. Do not preserve old large blobs through archive branches or tags.

## What exists, and what does not

The original eleven skill sources and all seven bundled supporting files in this repository are unchanged from baseline `b0c82df48a643ca1a37563e2f1c286741e38726a`. The project-local tracker configuration, spec, decisions, research and this handoff are preparation artifacts.

A local sibling repository was initialized but has never been published. It contains eight unreviewed draft skill edits. Everything useful from those edits is captured in portability-draft.patch (removed; the reviewed result is the collection's [compatibility review](https://github.com/evanscastonguay/skills/blob/main/docs/compatibility-review.md)); treat it as a review aid that may be revised or discarded, not an approved implementation. It contains changes to exploration, grilling, planning, implementation, TDD, fog, handoff and glossary instructions. The three already-generic conversation skills and all helpers/reference files are untouched.

The draft patch applies cleanly to the original sources as of publication. [source-baseline.json](https://github.com/evanscastonguay/skills/blob/main/docs/decisions/source-baseline.json) records all eighteen source/resource checksums. No model-behavior tests have run on the draft. No new GitHub collection repository, package manifests, exporters, release automation or generated distributions exist. No installed skills or global user instructions were changed. No history rewrite or large-file removal has been performed.

## Evidence and implementation guidance

Matt's reviewed commit is `bbadaa631c37af594e5a05c9cefacd9956136b18`, package 1.3.2. The reports use pinned upstream links. Recheck temporally sensitive client/platform facts before publishing support claims.

Recommended packaging, subject to verification: a flat promoted-only collection; modern portable plugin metadata plus generated Claude compatibility metadata; one metadata/version source; a small self-hosted marketplace; an editable skills-CLI alternative; derived upload and paste editions; private development tooling, Changesets-style releases and a changelog. No npm publication or runtime service is needed. Use the smallest implementation meeting the spec rather than copying all of Matt's machinery.

Important research findings:

- Matt's original Codex skill-array limitation was superseded; do not duplicate skill bodies to work around it.
- Matt's official marketplace acceptance and default auto-update behavior are not inherited by this collection. Custom sources and uploaded snapshots have different update semantics.
- Current browser-native support depends on surface/account permissions. Do not promise universal consumer installation or public-directory approval.
- Keep release/artifact creation together; do not depend on a token-created Git tag triggering another workflow.
- Bundle all five TDD references and fog's Python/template siblings. Preserve applicable upstream notices; investigate existing borrowed-text provenance before history reset.
- The current custom installer generates extra commands/workflows and edits global instructions. Plan explicit legacy cleanup; never silently replace all installed skills.

## Verification and review

The spec defines the detailed matrix. At minimum, verify exact eleven-skill inventory, valid metadata and references, source-relative resources after relocation, native discovery, explicit context precedence, non-code behavior, partial capabilities, unsaved outputs, real fog render/extract, archive contents, version consistency and additive installation/removal.

Review source changes against the baseline and retain a concise result in the new collection. Exercise representative native and tool-limited use; record client/model/version, actual checks and limitations. Structural checks alone do not prove identical instruction-following. Use a disposable target for installation testing, not the owner's active installed environment.

## Cleanup/reset requirements

The original tracked presentation PDF is 31,060,562 bytes and PPTX 16,199,113 bytes; together they account for 99.73% of the originally tracked bytes. The original Git pack was about 44.67 MiB. Ordinary deletion leaves these historical blobs.

T5 follows delivery so the new collection and required context survive. Produce an explicit keep/remove inventory; reduce this repository to concise useful records and a pointer to the maintained collection, remove stale installers/site/training/source duplication, preserve applicable notices, and replace default-branch history with a clean root. Audit branches/tags that would keep discarded history reachable. Coordinate collaborators' old clones and verify a fresh normal clone is small; use a target budget below 5 MiB for Git storage and below 1 MiB for checked-out tracked text unless an essential retained asset justifies a documented exception. Do not equate a small working tree with successful history cleanup.

GitHub can retain old pull-request/cached objects despite branch rewriting. Report that distinction, remediate reachable ordinary refs and do not promise purging every server-side object. Do not delete this repository or its issues to achieve a smaller clone. Maintain useful spec/ticket links after file moves or repository changes.

## Authority and unresolved engineering details

The owner approved the product decisions, requested publication before implementation and added the cleanup/reset task. Earlier history-preservation statements are superseded by ADR 0003. Research recommendations are not competing requirements. There are no remaining broad product-interview blockers; detailed tooling choices can be made by the implementer within this scope. Platform permissions or unavailable capabilities must be reported where they prevent a promised validation.

Work was tracked in this repository's GitHub Issues. Publish progress through the configured tracker. Do not close or rewrite the parent spec when completing child tickets.
