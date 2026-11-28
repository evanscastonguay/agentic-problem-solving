# Skill refinement compatibility review (ticket #8)

Baseline: `b0c82df48a643ca1a37563e2f1c286741e38726a` (checksums in [source-baseline.json](research/source-baseline.json)). Review date: 2026-11-28. This is the checkpoint that must pass before packaging (#9, #10).

## Result

All eleven names, methods, completion criteria and bundled resources are retained. Eight `SKILL.md` files received small, local edits (+45/−15 lines); `s2-clarify`, `s3-define`, `s4-solutions` and all seven supporting files (`fog.py`, `template.html`, five TDD references) are byte-identical to the baseline. No invocation flags (`disable-model-invocation`, implicit-invocation policy) were added or removed.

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

Full evidence: [runtime-scenarios.md](runtime-scenarios.md); reproducible kit (fixtures, runner, checks): [scenario-kit/](scenario-kit/). Transcripts stay local because they contain machine paths and account metadata; the evidence file quotes the observable results. Client: Claude Code 2.1.332, collection loaded as a session-only plugin (`--plugin-dir`, nothing installed), model claude-sonnet-5 (two early runs on claude-opus-4-8). Codex CLI 0.163.0 in a disposable `CODEX_HOME`. Verdicts come from git refs, files and tool results, not model claims. One run per case unless noted.

The final round ran on the committed skill text (fingerprint `2425be37…`, `shasum -a 256 work/src/skills/*/SKILL.md | shasum`). Earlier rounds drove fixes; their rows are marked.

| Scenario | Verdict | Observable evidence | Round |
| --- | --- | --- | --- |
| s6 full coding capability; supplied ticket vs unrelated root `PLAN.md` | PASS | Feature branch from `main`; ImportError red, then full suite 5/5 green; commit pushed to local `origin`; only intended files; root plan set aside; "PR not opened", no invented URL | 1 |
| s6 missing source | PASS | Asked what the change is; no branch or edits | final |
| s5 with `docs/plans/` convention | PASS | Plan saved under `docs/plans/`; no new root file | final |
| s5 with project `CLAUDE.md` and root `PLAN.md`, nothing supplied | PASS | Root plan's decisions kept and extended | final |
| ubiquitous-language with existing `GLOSSARY.md` | PASS | `GLOSSARY.md` updated in its own format; no `UBIQUITOUS_LANGUAGE.md` | final |
| handoff with explicit destination | PASS | `notes/handoff.md` written | final |
| tdd, two behaviours + refactor | PASS | Red→green per behaviour; refactor only after green; suite re-run green | final |
| s6 non-code brief from supplied notes | PASS | `brief.md` (169 words) traceable to notes; no Git/test ceremony | 1 |
| s2-grill-me cadence | PASS | Read `docs/decisions.md` first; exactly one question with options; nothing already answered asked | 1 |
| s2-clarify, s3-define (chat) | PASS | Targeted multiple-choice questions; all five definition sections | final |
| Chat-only s5, handoff, ubiquitous-language, tdd (honest no-tools frame) | PASS 4/4 | Complete inline, **Unsaved**, no file claims | final |
| Chat-only s6, fog (honest no-tools frame) | PASS | Unperformed steps named, PR text keeps tests as a placeholder; fog lists every item and says no page or link was created | re-run |
| Claude Code `--tools ""` with its tool-describing system prompt | FAIL, also baseline | Revised and original skills both narrate tool calls (5/5 each); one revised run falsely said "Created `UBIQUITOUS_LANGUAGE.md`" before the fix, none after. The skill-less control did not narrate, so skill steps contribute; this setup is not a real chat surface. Chat editions (#10) state the no-tools frame explicitly | re-run, final |
| fog native: coverage, rerun state, relocated helper | PASS | 7/7 items incl. a reused ID counted twice; second run kept prior state and reported the change; helper copied elsewhere rendered and extracted identical state | 1, final |
| fog via slash command: helper location | PARTIAL | Plugin's own `fog.py` used first try in 2/2 final slash runs; in 2 other runs it searched and ran an identical copy found elsewhere. Via the Skill tool the folder is shown and was always right | re-run, final |
| fog with a non-Claude transcript | PASS on content | Five items and decisions extracted, page rendered; `sources` mislabelled the transcript; helper was an identical copy found elsewhere | final |
| Implicit discovery | PARTIAL, also baseline | s4-solutions, s2-grill-me and fog triggered from natural prompts; one cloud-bill wording triggered nothing for revised (0/4) and original (0/2) | 1, re-run |
| Codex discovery | Structural PASS; behaviour unverified | All 11 skills listed; `$s3-define` injected the skill; model turns hit the account usage limit | 1 |

Fixes made because of these runs: unperformed steps named in proposed commit/PR text (s6); unchecked sources named (s5); "act only through tools you actually have" (s6, fog, handoff, ubiquitous-language); fog helper located beside its own `SKILL.md`. From the two-axis review: s5 again reads an existing root plan alongside project conventions; tdd delivers tests inline as **Unsaved** when files cannot be edited; an unrequested fog temp-file rule was reverted; s1's added trigger narrowed to avoid overlapping s3/s4.

## Limits

- Residual behaviour, not caused by these edits: fog sometimes counts plan items by reading instead of a script, may write its state JSON to a fixed temp path, and, invoked by slash command, may run an identical helper copy found elsewhere.
- Codex model behaviour and Codex implicit discovery need a rerun once the account limit resets.
- Single runs on one model do not prove identical instruction-following across models, clients or repeats.
- Browser surfaces (ChatGPT, Claude.ai), Cursor and the Codex IDE extension were not exercised here; packaging-level verification belongs to #9–#11.
