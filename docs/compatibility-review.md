# Skill refinement compatibility review (ticket #8)

Baseline: `b0c82df48a643ca1a37563e2f1c286741e38726a` (checksums in [source-baseline.json](research/source-baseline.json)). Review date: 2026-11-28. This is the checkpoint that must pass before packaging (#9, #10).

## Result

All eleven names, methods, completion criteria and bundled resources are retained. Eight `SKILL.md` files received small, local edits (+44/−14 lines); `s2-clarify`, `s3-define`, `s4-solutions` and all seven supporting files (`fog.py`, `template.html`, five TDD references) are byte-identical to the baseline. No invocation flags (`disable-model-invocation`, implicit-invocation policy) were added or removed.

## Draft patch disposition

[portability-draft.patch](research/portability-draft.patch) applied cleanly but was not adopted verbatim. Defects found and how they were resolved:

| # | Draft defect | Resolution |
| --- | --- | --- |
| 1 | `s1-explore` description dropped "reading code, tracing call flows" and "before making any change", narrowing implicit discovery. | Kept every existing trigger; appended the non-code branch. |
| 2 | `s6-implement` description dropped "Local change to test to self-review to PR loop" and "when a plan file exists and is ready to execute". | Kept the original text; appended one non-code trigger. |
| 3 | `s6-implement` moved a non-code section ahead of the coding process and renamed `## Process`. | Coding process stays first under its original heading; non-code work is a later section reached by a one-line branch pointer. |
| 4 | The same context-precedence sentence was pasted into seven skills. | Kept only where a skill selects an input source (s1, s5, s6); others got only the clause their dependency needs. |
| 5 | `tdd` "resolve references relative to this package" was a no-op (links are already relative). | Dropped; kept only the observed-vs-expected execution rule. |
| 6 | `fog` lacked the no-plan-file case, per-tool degradation and the unsaved 🗺 line; `ubiquitous-language` description still promised `UBIQUITOUS_LANGUAGE.md` unconditionally and ignored an existing glossary format. | Added each, positively phrased. |

## Per-skill comparison

| Skill | Retained unchanged | Change | Why |
| --- | --- | --- | --- |
| s1-explore | Entire 11-step code exploration list, summary, user confirmation, first principle | Description gains non-code subjects; source-precedence + observed-vs-assumed sentence; non-code branch after the list | Stories 16–17, 24 |
| s2-clarify | All | — | Already generic |
| s2-grill-me | One question at a time, recommended answer, code exploration first, multiple choice | One paragraph: look up non-code facts in reachable sources before asking; state inaccessible sources | Story 18–19 |
| s3-define | All | — | Already generic |
| s4-solutions | All | — | Already generic |
| s5-plan | First principle, scope, phased testable steps, risks, tests, checkpoints, first action, root-file fallback | Supplied source first, then conventions, then root spec/plan; non-code evidence and acceptance checks; destination resolution; complete inline **Unsaved** plan when writes are unavailable | Stories 22–24, 29–30 |
| s6-implement | Feature branch from default branch, TDD red/green, full suite, mandatory inline self-review, commit/push/PR, optional adversarial reviewer, no auto-loop, all key rules | Supplied source first; per-step missing-capability rule (named unperformed steps, proposals ≠ evidence); reviewer-unavailable note; non-code section | Stories 25–28 |
| tdd | Philosophy, vertical slices, planning with approval, tracer bullet, loop, refactor only when green, checklist, five references | One paragraph: red/green are observed results; tool-limited runs label execution as not performed | Story 27–28 |
| fog | Two layers, JSON-in-page memory, all gather sources, every distill rule, exhaustive coverage, schema, renderer, Artifact publishing, six-line reply | Destination resolution; helper resolved from the skill's own directory (removes `~/.claude/skills/fog/` assumption); chat-only fallback (inline, **Unsaved**, no page/link); transcript structure inspected rather than assumed; missing-tool and no-plan-file cases | Stories 31–32, 35 |
| handoff | Tailoring, suggested skills, no duplication, redaction, OS-temp default | Supplied/established destination first; inline **Unsaved** fallback; reference only artifacts the next agent can open | Story 33 |
| ubiquitous-language | Process, output format, all rules, example, re-run merge | Supplied/established glossary first (keeps its format); `UBIQUITOUS_LANGUAGE.md` as fallback; inline **Unsaved** fallback | Story 34 |

## Provenance

Borrowed text was traced by Git blob search against the full upstream history before this repository's history reset. Results and the upstream MIT notice: [THIRD_PARTY_NOTICES.md](../THIRD_PARTY_NOTICES.md).

## Runtime scenarios

RUNTIME_RESULTS_PLACEHOLDER

## Limits

Structural review and a set of single runs do not prove identical instruction-following across models, clients or repeated runs. Browser surfaces (ChatGPT, Claude.ai), Cursor and the Codex IDE extension were not exercised in this checkpoint; packaging-level verification belongs to #9–#11.
