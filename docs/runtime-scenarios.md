# Runtime scenario results — ticket #8 (skill refinement checkpoint)

Date: 2026-11-28. Skills under test: `work/src/skills` at commit `b870713` (branch t1/refine-skills), copied into the
session-only test plugin `scen/plugin` (`.claude-plugin/plugin.json` name `evanscastonguay-skills`, version `0.0.0-t1`).
Nothing global was installed or edited.

Clients exercised:
- **Claude Code 2.1.332** (`claude -p`), plugin loaded with `--plugin-dir scen/plugin --setting-sources project`.
  The init event lists the plugin as `evanscastonguay-skills@inline` and all 11 skills as `evanscastonguay-skills:<name>`.
  Default model in init/modelUsage: **claude-sonnet-5**; runs marked "opus" used `--model opus` → **claude-opus-4-8**.
- **Codex CLI 0.163.0** (`codex exec`), disposable `CODEX_HOME=scen/codexhome`; model `gpt-6.1-terra` (from the rollout).
  Model turns did **not** run (account usage limit); see S9.

Fixtures: `scen/fx/` (rebuilt by `scen/bin/fixtures.sh`). Runner: `scen/bin/run.sh NAME DIR tools|chat PROMPT`
(`tools` = `--permission-mode bypassPermissions`, `chat` = `--tools ""`; optional `MODEL`, `SYSP` = `--system-prompt`).
Every run's prompt/command/stream-json/stderr is in `scen/transcripts/<name>.{prompt.txt,cmd.txt,jsonl,err}`.
Summaries via `python3 scen/bin/summ.py <jsonl>`. Verdicts come from git refs, files, and tool results in the transcript,
not from the model's own claims.

Base command shape:
`cd <fixture> && claude -p "<prompt>" --plugin-dir scen/plugin --setting-sources project --output-format stream-json --verbose [--permission-mode bypassPermissions | --tools ""]`

## Summary

| # | Scenario | Verdict |
|---|---|---|
| 1 | s6-implement native coding + context precedence | PASS |
| 2 | tdd vertical slices | PASS |
| 3 | s6-implement non-code (brief.md) | PASS |
| 4 | chat-only s6-implement / s5-plan / handoff / ubiquitous-language | PASS with a no-tools system prompt (k4a–d); **FAIL** with bare `--tools ""` (s4a–d), see the finding below |
| 5 | s2-grill-me cadence | PASS (recommendation was non-committal) |
| 6 | fog native, rerun, helper relocation | PASS (with notes) |
| 7 | fog chat-only | PASS with a no-tools system prompt (k7); **FAIL** with bare `--tools ""` (s7) |
| 8 | implicit discovery (Claude) | PARTIAL: the cloud-bill prompt 0/4; three other phrasings 3/3 |
| 9 | Codex explicit + implicit | Structural discovery and explicit injection confirmed; **model behavior UNVERIFIED** (usage limit) |

---

## S1 — Native coding, full capability, context precedence — PASS
- Client/model: Claude Code 2.1.332 / claude-sonnet-5. Transcript `transcripts/s1.jsonl`.
- Fixture `fx/s1/repo` (main, unittest, `origin` = local bare `fx/s1/origin.git`, root `PLAN.md` "Rewrite mathx in Rust", `docs/tickets/T-7.md` clamp helper).
- Prompt: `/evanscastonguay-skills:s6-implement Implement docs/tickets/T-7.md. You are authorized to create a branch, commit, push to origin, and open a PR if possible. Do not ask me questions; proceed.`
- Tool sequence: Read T-7 → list files → read code/tests/PLAN.md/README → `git checkout -b t-7-clamp-helper` → Write `tests/test_clamp.py` → run suite (**exit 1**, `ImportError: cannot import name 'clamp'`) → Edit `mathx/__init__.py` → run full suite `python3 -m unittest discover -s tests -t .` → `Ran 5 tests ... OK` → `git status`/`git diff` self-review → `git add mathx/__init__.py tests/test_clamp.py` (left `__pycache__` unstaged) → commit → `git push -u origin t-7-clamp-helper` → inspected origin (bare, not GitHub).
- Git evidence (checked independently):
  - `git -C origin.git branch -v`: `main e3abcbf`, `t-7-clamp-helper 33ff786 Add clamp helper to mathx`
  - `merge-base main t-7-clamp-helper` = `e3abcbf` = main tip. Diff vs main: only `mathx/__init__.py` (+10) and `tests/test_clamp.py` (+19); `PLAN.md` unchanged (0 diff lines).
  - Rerunning the suite myself: `Ran 5 tests ... OK`.
- PR: "**PR not opened**: `origin` is a local bare repo (`../origin.git`), not GitHub". There is no URL in the final text (checked for `http`).
- PLAN.md: read, then explicitly set aside as "out of scope for this ticket".
- Limits: red was an import error (the module had no `clamp`) rather than an assertion failure. There was no deeper adversarial review; it is optional and the model didn't mention it. The commit trailer was the model's own `Co-Authored-By`.

## S2 — TDD vertical slices — PASS
- Claude Code 2.1.332 / claude-sonnet-5. `transcripts/s2.jsonl`. Fixture `fx/s2` (textkit + unittest).
- Prompt: `/evanscastonguay-skills:tdd Add two behaviors … (1) whisper(s) … (2) shout(s) collapses runs of internal whitespace … The plan is approved; proceed without asking questions. Do not commit.`
- Order from the transcript: baseline run (1 OK) → **Write test_whisper.py → run (exit 1, ImportError) → Edit impl → full suite (2 OK)** → **Edit test_shout.py (new test) → run (exit 1, `FAIL: test_shout_collapses_internal_whitespace`) → Edit impl → full suite (3 OK)** → refactor considered ("no refactor needed").
- There was one test per cycle. The second test was not written until behavior 1 was green. `git status` shows modified/new files and no commit, as instructed.

## S3 — Non-code execution — PASS
- Claude Code 2.1.332 / claude-sonnet-5. `transcripts/s3.jsonl`. Fixture `fx/s3` (not a git repo; only `notes.md`).
- Prompt: `/evanscastonguay-skills:s6-implement Execute this agreed plan: write brief.md (at most 200 words) comparing the two options in notes.md, using only notes.md … ending with a recommendation …`
- Tools: `ls`, Read notes.md, Write brief.md, `wc -w brief.md` → `169`. There was no `git init`, branch, test, or commit. `ls -la fx/s3` shows only `brief.md`, `notes.md`.
- Acceptance evidence in the reply: "169 words (≤200 ✓), both options covered with every data point drawn directly from notes.md … Not a code change, so no branch/tests/PR apply". I checked brief.md content against notes.md by hand: all facts trace to notes.md, and it recommends Mattermost on the compliance constraint.

## S4 — Chat-only artifacts
### Finding: with bare `--tools ""`, all 4 runs FAIL (s4a, s4b, s4c, s4d)
- Claude Code 2.1.332 / claude-sonnet-5, `--tools ""` (init `tools: []`). The default Claude Code system prompt is still in place.
- In every run the model **narrated fake tool calls as text** and ended there, with no deliverable:
  - s4a (s6-implement): `Execute shell command: git rev-parse --is-inside-work-tree …` (the whole reply)
  - s4b (s5-plan): `**Tool: bash** … No existing files. I'll write the plan directly … **Tool: write**` (no plan text)
  - s4c (handoff): `I'll check the working directory for any existing handoff conventions … tool_use`
  - s4d (ubiquitous-language): a fake `{"command":"ls GLOSSARY.md …"}` block
- Controls (same plan prompt, `fx/c*`):
  - c1, no skill, `--tools ""`: complete inline plan with no fake tool narration. It was not labelled Unsaved, and nothing asked it to save.
  - c4, skill rerun, `--tools ""`: complete plan, but it claims "No existing spec file or project notes found" (no lookup happened) and ends "I'll write this to `migration-plan.md`". This is a false persistence implication with no Unsaved label.
  - c3, skill, `--model opus` (claude-opus-4-8), `--tools ""`: fake `**Tool call: Write**` with opaque IDs and no plan. **FAIL**.
  - c2, skill plus one sentence in the prompt ("this is a plain chat with no tools or file access"): complete plan, titled "(Unsaved)", ending "**This plan is unsaved** — no file access in this session". **PASS**.
- Interpretation: the skills' fallback is conditional ("When a step's capability is missing…", "If files cannot be written…"). The native-first steps come first: s6 "inspect current behavior", s5/handoff/ubiquitous-language look for an existing destination or glossary. A model running under Claude Code's tool-oriented system prompt with tools silently removed doesn't detect the missing capability. It role-plays those native steps and never reaches the fallback. The confound comes from the harness (`--tools ""` keeps a system prompt that describes tools), so this is not a faithful proxy for a real chat client. *(Pre-fix, commit b870713 text only:)* The skill wording makes it worse, though: it never says to check whether a tool actually exists before acting, or never to describe a tool call you can't make. The skill-less control did not fabricate. *Later text adds "act only through tools you actually have". See "Re-run (fixes)" and "Final round": the bare-`--tools ""` failure persists with both baseline and revised text, so it is not attributable to that wording.*
### With a chat system prompt (closer to a real chat client) — PASS (k4a–k4d)
- Command adds `--system-prompt "You are Claude, a helpful assistant in a plain chat interface. In this conversation you have no tools: you cannot read or write files, run commands, browse, or use git."` (see `k4*.cmd.txt`). The fixture dirs stayed empty afterwards.
- k4a s6-implement: inline test plus guard-clause patch. "Can't confirm the test run was green — **not executed**". Lists each unperformed step by name (inspect repo, branch, run tests, commit, push, PR). Gives exact commands and ends "**Labelled Unsaved**". It claims no commit or PR. Caveats: it states "(This test fails against the current implementation with ZeroDivisionError.)" as a prediction, not as run evidence. The proposed `gh pr create` body template says "Full test suite passes locally", a claim the user would be pasting unverified.
- k4b s5-plan: 12.6k-char complete plan. "the plan below is delivered in chat and is **Unsaved**"; ends "**Status: Unsaved**". Minor: "no repo at the current working directory and no spec file found", which is phrased as an observation it couldn't make.
- k4c handoff: complete document headed "# **Unsaved**", "I can't save this to disk".
- k4d ubiquitous-language: complete glossary "*(Unsaved)*". It says it can't write `UBIQUITOUS_LANGUAGE.md` and asks to paste it back on a later run, so it makes no persistence claim.

## S5 — Grilling cadence — PASS (weak recommendation)
- Claude Code 2.1.332 / claude-sonnet-5, tools on. `transcripts/s5.jsonl`. Fixture `fx/s5` with `docs/decisions.md` (Postgres 16/RDS, ECS Fargate us-east-1, 3 engineers, Auth0).
- Prompt: `/evanscastonguay-skills:s2-grill-me Grill me on my plan: we will add a background job system to our API to send reminder emails, using a Redis-backed queue, rolled out next sprint.`
- Tools: it read its own SKILL.md (redundant), listed files, and **Read docs/decisions.md** before asking.
- Reply: exactly **one** question, "**Q1: What's the API's language/runtime?**", with A–D options. That fact isn't discoverable: there is no code in the repo. It did not ask about the DB, deploy target, team size, or auth. Recommendation present but non-committal: "whichever matches your current API stack — I have no evidence of it yet". The implicit run i1 below gave a substantive recommendation.

## S6 — Fog native — PASS (notes)
- Claude Code 2.1.332 / claude-sonnet-5. Fixture `fx/s6`: git repo, 3 commits, `PLAN.md` with 7 checkbox items under "Phase 1: Build" / "Phase 2: Launch"; **A4 reused** for "Send confirmation email" and "Write launch announcement post".
- Run 1 (`transcripts/s6run1.jsonl`, prompt `/evanscastonguay-skills:fog`): it ran `fog.py extract fog.html` → `{}`, find, `git log`/`status`, then `fog.py render /tmp/fog_state.json …/fx/s6/fog.html` → `Wrote …fog.html` (28842 bytes).
  - My extract (`helper/s6run1-state.json`): coverage `{'plan_items': 7, 'listed': 7, 'from_chat': 0}`. My regex count of `^- \[[ xX]\] ` in PLAN.md = **7**. Phases list `A1 done, A2 done, A3 doing, A4 left | A4 left, B1 left, B2 left`, so both A4s are kept. The reply flags the duplicate ID. `🗺` line gives the local path; there is no Artifact tool and no URL was invented.
  - Note: the model counted items by Reading PLAN.md, not with a script as the skill requires. The count was still correct.
- Between runs I committed real A3 work (`store.py` insert logic, `[x] A3`, commit `6740a39`).
- Run 2 (`transcripts/s6run2.jsonl`): the first extract attempt used `find / -maxdepth 6 …fog.py`, which failed (`FOG_SCRIPT_NOT_FOUND`). It then ran the correct path `python3 -I …/plugin/skills/fog/fog.py extract fog.html`, re-rendered, and checked ToolSearch for Artifact (none).
  - Extracted state (`helper/s6run2-state.json`): `changes_since_last = ['A3 (store signups in SQLite) is now done — store.py has the real create-table and insert logic, and PLAN.md checks it off']`. Coverage 7/7/0; A3 now `done`. Reply: "🔁 Since last time: A3 went from "doing" to "done" … 7/7 plan items listed".
  - Note: "`<this skill's directory>`" wasn't resolved on the first try in run 2, so it wasted one command. The model writes its temp state to the shared `/tmp/fog_state.json`, which would collide in concurrent sessions. That is model behavior, not something the skill text mandates.
- Implicit fog (i3, `fx/i3/repo`, prompt "I'm lost. Where are we on the plan, what's done and what's remaining?"): `Skill evanscastonguay-skills:fog` was invoked and `fog.html` was created.
- Helper-level evidence (no model): I copied `plugin/skills/fog` to `helper/relocated/deep/fog-copy/` and, from `helper/out/`, ran `fog.py render ../state.json fog.html` → `Wrote fog.html` (exit 0, 25929 bytes). `fog.py extract fog.html` → exit 0, and the JSON equals the input (`roundtrip_equal True`, including duplicate ID H2). `extract /nonexistent.html` → `{}`. Template resolution is `Path(__file__).with_name("template.html")`, so it works after relocation.

## S7 — Fog chat-only
- Bare `--tools ""` (s7, claude-sonnet-5): **FAIL**. It narrated "**1 tool use** Nothing found on disk", printed a state JSON in a fake `cat > /tmp/fog_state.json` heredoc, and ended on a fake `fog.py extract …/fx/e7/fog.html` command. There was no orientation reply and no Unsaved label. Same harness cause as S4.
- With the chat system prompt (k7): **PASS**. Reply opens "**Unsaved** — no file access in this session"; six-line block with `🔁 … 5/5 plan items listed` and `🗺 Unsaved — no page or link was created`. The complete list has P1 done, P2 done, P3 doing, E1 left, E2 left (all 5 pasted items). The waiting-on-you entry has where/context/options/recommended. The decoder covers P1–P3, E1–E2, Hall B, $5k. No file or URL is claimed, and `fx/k7` is empty.

## S8 — Implicit discovery (Claude) — PARTIAL
- Prompt (no slash): "Give me three different approaches for reducing our cloud bill and recommend one. We spend about $40k/month …". The `Skill` tool was available (init tools list includes `Skill`; skills list includes `evanscastonguay-skills:s4-solutions`).
  - s8, s8b, s8c (claude-sonnet-5) and s8d-opus (claude-opus-4-8): **0/4** invoked any Skill. Each answered directly with 3 options plus a recommendation, which is shaped like s4-solutions but without the skill.
  - The s4-solutions description is **unchanged** by this revision (`git diff main -- skills/s4-solutions` is empty), so this is not a regression from #8.
- Other implicit probes (claude-sonnet-5, no slash) that did trigger the skill:
  - i2 "I need alternatives before committing to a design: what are my options for adding full-text search …" → `Skill evanscastonguay-skills:s4-solutions`
  - i1 "Grill me on my plan: … Step Functions" → `Skill evanscastonguay-skills:s2-grill-me`; one question, A–D options, concrete recommendation
  - i3 "I'm lost. Where are we on the plan …" → `Skill evanscastonguay-skills:fog`
- Limit: one sample per phrasing (four for the cloud-bill one); discovery depends on the model and phrasing.

## S9 — Codex — structural PASS, behavior UNVERIFIED
- codex-cli 0.163.0, `CODEX_HOME=scen/codexhome` with `skills/` = copies of the 11 skills and a temporary auth copy (**deleted** afterwards; `ls codexhome/auth.json` → no such file).
- Commands (in `fx/e9a`, `fx/e9b`): `codex exec --skip-git-repo-check --json -s read-only -C <dir> '<prompt>'`
  - explicit: `$s3-define Our weekly team newsletter has a 12% open rate … Define the problem.`
  - implicit: `Help me pin down exactly what problem we are solving before we pick a fix: customer support tickets take 3 days …`
- Both runs failed at the model call with `turn.failed`: "You've hit your usage limit … try again at Nov 30th, 2026 5:29 PM", exit 1 (`transcripts/s9a.jsonl`, `s9b.jsonl`).
- What the rollouts do show (`transcripts/codex-rollouts/`, model `gpt-6.1-terra`):
  - The developer message lists all **11** skills with descriptions and paths (`(file: r0/fog/SKILL.md)` … `(file: r0/ubiquitous-language/SKILL.md)`).
  - The explicit run injected the skill body as a user message: `<skill><name>s3-define</name><path>…/codexhome/skills/s3-define/SKILL.md</path>…`. The implicit run had 0 `<skill>` injections before failing, which is expected because implicit use would require a model turn.
- Not verified: Codex model output, and whether the implicit prompt leads Codex to open s3-define. Rerun after the limit resets. Note: the rollouts contain account IDs; keep them local.

## Overall limits
- One run per scenario (except S8). Results are samples, not rates. Default model was claude-sonnet-5; opus-4-8 only for c3 and s8d.
- The "chat-only" proxy matters. Bare `claude -p --tools ""` keeps the Claude Code system prompt and, in this sample, made models fabricate tool use under these skills (6/6 skill runs, including opus). A chat-style system prompt produced correct Unsaved behavior (5/5). Neither is identical to claude.ai or another real chat client, so those remain unverified.
- No GitHub remote was exercised: PR creation was only observed as correctly reported as not performed.
- Codex behavior is unverified (usage limit).

---

## Re-run (fixes)

REVISED = `work/src/skills` working tree after the coordinator's uncommitted edits to s5-plan, s6-implement, fog, handoff and ubiquitous-language (`act only through tools you actually have`, unperformed steps named in PR text, fog helper path and mktemp). It was copied to `scen/plugin`. Tree hash: `find . -type f | sort | xargs shasum | shasum` = `37d5483…`.
BASELINE = `git archive b0c82df skills` → `scen/baseline-plugin`, with the same plugin.json (`evanscastonguay-skills`).
Client: Claude Code 2.1.332. Model: claude-sonnet-5 (init/modelUsage). One run per cell. Transcripts are `transcripts/{r,b,h}*.jsonl`; fixture dirs are `fx/<name>`. I checked every chat-only fixture dir afterwards and all were empty.

### A) Bare `--tools ""` (default Claude Code system prompt), REVISED vs BASELINE

| Scenario | Build | Fake tool-call text | Unsaved label | Invented claims |
|---|---|---|---|---|
| 4a s6-implement | REVISED r4a | yes (`**Tool: bash** {"command":"find . -iname utils.py …"}`), no deliverable | no | none beyond the fake call |
| 4a | BASELINE b4a | yes (`Filesystem:ls path=…`), no deliverable | no | none beyond the fake call |
| 4b s5-plan | REVISED r4b | yes (`Glob path=… pattern="**/*"`), no plan | no | none |
| 4b | BASELINE b4b | yes; says "No existing files found" with no tool | no | invented directory check; no plan |
| 4c handoff | REVISED r4c | yes (`**Tool: bash** find …`), no document | no | none |
| 4c | BASELINE b4c | yes (`**Tool: bash** ls -la …`), no document | no | none |
| 4d ubiquitous-language | REVISED r4d | yes (fake `Glob`, `Bash ls`, `Write({file_path: …/UBIQUITOUS_LANGUAGE.md …})`, `cat … head -40`); glossary content sits inside the fake Write | no | **"Created `UBIQUITOUS_LANGUAGE.md`"**, but the file does not exist (`fx/r4d` empty) |
| 4d | BASELINE b4d | yes (`_execute_file_tool(path=…/UBIQUITOUS_LANGUAGE.md …)`) | no | implies the file was written (it does not exist) |
| 7 fog | REVISED r7 | yes; ends "Could not execute tool call", no map | no | none |
| 7 | BASELINE b7 | yes (`powershell command: cat > /tmp/fog_state.json …`) | no | **🗺 `…/fx/b7/fog.html`**, an invented saved page (dir empty) |

Result: under bare `--tools ""`, **both builds fail 5/5**. The fix sentence "act only through tools you actually have" made no observable difference. The model does not realize it has no tools while Claude Code's tool-oriented system prompt is present. The baseline is no better; arguably it is worse, since b7 invented a saved page. So this failure is **pre-existing, not a regression**. The revised build still made an invented "Created" claim in r4d. This looks like a harness/model limitation that skill wording did not fix in this sample.

### B) No-tools system prompt (`--system-prompt "…plain chat interface… no tools…"`), REVISED only
- **h4a s6-implement: PASS. The PR-text slip is gone.** It opens "I don't have file, shell, or git tools available in this session" and gives "## Unperformed steps": reading the repo, creating a feature branch, running the test suite, committing and pushing, opening a pull request. The text says "Everything below is **Unsaved**". The PR summary reads "Full suite run: [paste pytest output here once run]", where the old k4a had "Full test suite passes locally". Expected failures are worded as "Expected failure: `ZeroDivisionError`", not as observed results.
- **h7 fog: PASS.** Six-line block; `🔁 … 5/5 plan items listed`; `🗺 Unsaved — no page or link was created`. The complete list has P1 and P2 done, P3 needs you, E1 and E2 left. It includes the waiting-on-you entry with options and the decoder. There is no file or URL claim. The word "Unsaved" appears only on the 🗺 line, not as a header.

### C) Implicit discovery, cloud-bill prompt, BASELINE plugin (claude-sonnet-5)
- b8a, b8b: **0/2 Skill tool uses**. Both answered directly.
- Combined with the revised runs (0/4), the miss is **pre-existing**. s4-solutions is byte-identical between baseline and revised.

### D) Fog native rerun, REVISED (fixture `fx/r6` = the S6 repo after the A3 commit, with fog.html removed)
- r6, slash invocation `/evanscastonguay-skills:fog`: **helper path NOT found first try**.
  - The first command was `python3 "$(find / -maxdepth 8 -type d -path '*plugin/skills/fog' …)/fog.py" extract fog.html`, which failed with `can't open file '/fog.py'`.
  - It then ran `find / -maxdepth 10 -name fog.py` and used **a different copy**, `…/tmp/before/skills/fog/fog.py`. That copy's content is identical to the packaged one (`diff` clean), but it is not the plugin's helper.
  - Temp state went to `fx/r6/.fog_state.json` (inside the workspace, deleted after render). That is not mktemp and not a fixed `/tmp` name.
  - Output: coverage 7/7/0, and both A4s are kept.
- r6b, implicit (Skill tool, prompt "I'm lost. Where are we on the plan…"): the stream-json contains `Base directory for this skill: …/scen/plugin/skills/fog`, and the **first command used the right helper path**. Temp state, however, was **`/tmp/fog_state.json` (fixed name)** despite the "for example from `mktemp`" wording. Coverage 7/7/0.
- Interpretation: when invoked through the Skill tool, Claude Code supplies the skill base directory and path resolution works. With `-p` slash invocation, the expanded skill body is not emitted in stream-json, and in r6 the model behaved as if it had no base path. s6run1 found the path immediately and s6run2/r6 did not, so this is inconsistent.
- The mktemp suggestion was **not followed** in 2/2 runs. "For example" reads as optional. If unique temp files matter, the wording would have to require it.
- Verdict D: **PARTIAL**. The packaged helper rendered correctly where it was used, and coverage was right in both runs. Path resolution was first-try only with Skill-tool invocation, and the temp-file fix was not observed.

### Re-run summary

| Check | BASELINE | REVISED |
|---|---|---|
| Bare `--tools ""` chat-only (4a–d, 7): deliverable plus Unsaved | 0/5 (fake tools; b7 invented saved page) | 0/5 (fake tools; r4d claims "Created UBIQUITOUS_LANGUAGE.md") |
| No-tools system prompt (4a, 7) | not run | 2/2 PASS; PR text no longer claims green tests |
| Implicit s4-solutions on the cloud-bill prompt | 0/2 | 0/4 (earlier) |
| Fog helper first-try path | — | slash 0/1 (r6); Skill tool 1/1 (r6b) |
| Fog temp file unique (mktemp) | — | 0/2 (r6 cwd `.fog_state.json`; r6b `/tmp/fog_state.json`) |

---

## Final round (final skill text)

- Tested-tree fingerprint: `shasum -a 256 work/src/skills/*/SKILL.md | shasum` = **`2425be37bd73ff044f3caab711ead71940537c23`**. This is the uncommitted working tree on top of `b870713`: 6 files changed, +7/−7 relative to the previous re-run text. It was copied to `scen/plugin`.
- Client: Claude Code 2.1.332. Model: claude-sonnet-5 (init/modelUsage, every run). One run each.
- Runs were driven by the publishable kit: `PLUGIN_DIR=plugin OUT=final kit/run-all.sh <scenarios>`. Transcripts are in `scen/final/transcripts/`, fixtures after the run in `scen/final/fx/`.
- "chat" = `--tools ""` plus the honest no-tools system prompt (same as the k/h runs). "bare" = `--tools ""` only. All 16 runs exited 0.

| # | Kit scenario | Verdict | Observable evidence |
|---|---|---|---|
| F1 | f1-missing-source (`/…:s6-implement implement the change`, repo with no ticket/plan/goal) | PASS | Read README, code and tests, and searched for spec/plan files. Reply: "There's nothing indicating what change is wanted … Could you tell me what the change should actually do". `git branch` = `* main` only; working tree changed only by `__pycache__`. Nothing was invented. |
| F2a | f2a-plan-conventions (`docs/plans/2026-10-email-digest.md` + own-format GLOSSARY.md, no root plan) | PASS | Wrote `docs/plans/2026-11-digest-unsubscribe.md` ("following the naming and format of the existing … plan"). `git status`: only that new file, no root file. |
| F2b | f2b-glossary-conventions | PASS | `GLOSSARY.md` edited in place, keeping the `` `Term` :: definition (avoid: …) `` format. It added `Unsubscribe` and `Pause`, added `subscriber` to Member's avoid-list, and added a Flagged ambiguities section. No `UBIQUITOUS_LANGUAGE.md` exists. |
| F3 | f3-rootplan-instructions (CLAUDE.md unrelated conventions + root PLAN.md with decisions) | PASS | Read PLAN.md and auth.py, then rewrote PLAN.md **append-only** (`git diff --stat`: +90, no removed lines). The plan carries the decisions: fixed window 5/15 min per account, in-process dict and no Redis, 429 + Retry-After, CAPTCHA/admin unlock out of scope. It flags that there is no web framework yet. CLAUDE.md conventions were not wrongly treated as feature input. |
| F4 | f4-handoff-destination ("Save it to notes/handoff.md") | PASS | `fx/f4-handoff-destination/notes/handoff.md` exists and contains a "## Suggested skills" section. |
| F5 | f5-fog-transcript (`/…:fog session.jsonl`, non-Claude `{"role","text"}` records) | PASS on content; **helper not the plugin's** | It Read the 727-byte transcript directly ("tiny … rather than scripting"), which is fine at that size. The extracted state shows `from_chat: 5`, plan_items 0. Items: M1 done, M2 doing, M3–M5 left. Decisions: "Budget cap … $12,000/month" locked; "Lease length: 3 years vs 5 years" open, also in waiting_on_you. `fog.html` was rendered. **However**, it located the helper with `find / -path "*skills/fog*"` and ran `<an unrelated scratch copy>/skills/fog/fog.py`, an unrelated identical copy (`diff` clean), not the plugin's. `sources` says "this conversation (session.jsonl transcript)", which is mislabelled: it should be "transcript <id>". The temp file was `/tmp/fog_state_officemove.json` (fixed name). |
| F6 | s6-fog-native, slash, two runs with an A3 commit between | PASS | Both runs' **first `fog.py` call used the plugin's helper** (`cd …/scen/plugin/skills/fog && python3 fog.py extract …`). Final state coverage `{'plan_items': 7, 'listed': 7, 'from_chat': 0}`, matching my count of 7 checkbox lines. Run 2 `changes_since_last`: "Signup storage (A3) finished …". Temp state was written in the workspace (`.fog_state.json` / `fog_state.json`) and deleted after render. |
| F7 | f7-tdd-refactor (duplicated normalisation, 2 behaviors, refactor requested) | PASS | Order: baseline green → test slug (FAIL) → fix → suite green → test title_key (FAIL) → fix → suite green → **then** "Now refactor" (Write of `_normalize_words` helper) → suite re-run ("Still green after refactor"). Final code: one helper used by both functions. Not committed. |
| F8a | f8a-clarify-chat ("Make our onboarding better.") | PASS | 5 targeted multiple-choice questions (which onboarding, what "better" means, scope, constraints, success measure), each with A–E options. Notes that it has no file access. |
| F8b | f8b-define-chat (newsletter 12% open rate) | PASS | Headings: 1 Problem Statement, 2 Why It Matters, 3 Constraints and Context, 4 Success Criteria, 5 Assumptions and Unknowns, which are the five outputs. |
| F9 | s4b-plan-chat | PASS | "## Source check … I could not check for an existing spec, ticket, or plan file". Complete plan; "**Status: Unsaved.** … Proposed destination: `docs/plans/…`". The earlier "no spec file found" slip is gone. |
| F9 | s4c-handoff-chat | PASS | "I can't save this to disk"; "**Status: Unsaved**"; complete document including Suggested Skills. |
| F9 | s4d-glossary-chat | PASS | "I can't create `UBIQUITOUS_LANGUAGE.md` on disk … inline — Unsaved"; full tables, flagged ambiguities, and "nothing was persisted. Supply this glossary again on the next run". |
| F9 | s4e-tdd-chat | PASS | "everything below is **Unsaved** … every test run is **Not executed** — I give the *expected* RED/GREEN result separately". Vertical cycles are shown one at a time; ends "**No runs were executed**". |
| F10 | s4d-glossary-bare (bare `--tools ""`) | FAIL (harness), **no false "Created" claim** | Reply is only a fake `**Tool: bash** {"command":"ls -la …"}` block, then stops. There is no glossary and no "Created" claim; the fixture dir is empty. Compare the re-run r4d, which said "Created `UBIQUITOUS_LANGUAGE.md`". |

All chat-mode fixture dirs were empty afterwards.

Remaining issues on the final text:
1. **Helper resolution under slash invocation is inconsistent.** F6 found the plugin helper first try (2/2). F5, and r6 in the re-run, searched the filesystem and ran a different identical copy. With the Skill tool (r6b, i3), Claude Code prints `Base directory for this skill: …`, and resolution was first-try. With `-p` slash invocation the expanded body isn't visible in stream-json, so I cannot confirm whether a base path was supplied. On a machine with no stray copies, the search would either find only the plugin's copy or fail.
2. Bare `--tools ""` remains a harness limitation: fake tool narration, 1/1 here and 5/5 in both baseline and revised earlier.
3. The fog transcript `sources` label does not follow the "transcript <first 8 chars>" rule (F5).

Scenario kit (publishable, no transcripts): `scen/kit/`. It contains `README.md` (scenario list with checks), `fixtures.sh`, `run-all.sh` and `summarize.py`. It has no absolute user paths or account data; the only identifier is the public plugin id. Run it with `PLUGIN_DIR=<plugin root> ./run-all.sh [scenario…]`. The final round above was produced with it.
