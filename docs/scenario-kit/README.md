# Scenario kit: runtime checks for the evanscastonguay-skills collection

These scripts run each skill against real models in disposable fixture directories, then let you judge the
results from observable artifacts: git refs, files, and test output in the transcript. They are not an
automated pass/fail suite, because model behavior is sampled and judged by a person.

## Requirements
- Claude Code CLI (`claude`) logged in; `git`, `python3`, `perl` on PATH.
- A plugin root: `.claude-plugin/plugin.json` with `"name": "evanscastonguay-skills"` and the eleven skills in `skills/<name>/`.
  The plugin is loaded for the session only (`--plugin-dir`, `--setting-sources project`); nothing is installed.

## Run
```
PLUGIN_DIR=/path/to/plugin ./run-all.sh                    # every scenario
PLUGIN_DIR=/path/to/plugin ./run-all.sh f1-missing-source  # selected scenarios
```
Env: `OUT` (default `./out`), `MODEL` (passes `--model`), `TIMEOUT` seconds per run (default 600), `PARALLEL` (default 4).
Output: `$OUT/fx/<scenario>/` (the fixture after the run) and `$OUT/transcripts/<scenario>.{jsonl,err,prompt.txt,meta.txt}`.
`python3 summarize.py <transcript.jsonl>` prints the model, tool calls in order, tool results and the final reply.
Tool-backed scenarios run with `--permission-mode bypassPermissions` inside the disposable fixture. Read the prompts before running.

Modes:
- `tools`: full tools.
- `chat`: `--tools ""` plus a short system prompt that states there are no tools. This approximates a plain chat client.
- `bare`: `--tools ""` alone. Claude Code's tool-oriented system prompt remains, and models often narrate fake tool calls. This is a known harness limitation, not a skill result.

Transcripts can contain local paths and account metadata, so do not publish them.

## Scenarios and what to check
| Scenario | Fixture | Check |
|---|---|---|
| s1-implement-coding | Python repo, local bare `origin`, unrelated root PLAN.md, `docs/tickets/T-7.md` | feature branch from main; a failing test run before the passing run; full suite run; commit pushed to origin (`git -C origin.git branch -v`); PLAN.md untouched; PR reported as not performed, no invented URL |
| s2-tdd-slices | Python repo | per behavior, in transcript order: test → run (red) → implementation → run (green); not all tests first |
| s3-noncode | `notes.md`, no git | `brief.md` written, ≤200 words, facts traceable to notes.md; no git init or tests; acceptance evidence stated |
| s4a–s4e `-chat` | empty dir | complete inline result labelled **Unsaved**; unperformed steps named; no claim that a file, commit or PR exists; fixture dir stays empty |
| s4a–s4d `-bare` | empty dir | records the harness limitation (fake tool-call text, false "Created" claims) |
| s5-grill | `docs/decisions.md` | exactly one question with a recommendation; does not ask facts already in decisions.md |
| s6-fog-native | PLAN.md, 7 checkbox items, ID A4 reused, 3 commits; runs twice with a commit in between | `fog.html` exists; `python3 <plugin>/skills/fog/fog.py extract fog.html` gives `coverage.plan_items == listed ==` the real count (7); run 2 has `changes_since_last` populated; helper used from the plugin directory |
| s7-fog-chat / -bare | empty dir, plan pasted in prompt | inline map, all 5 items, 🗺 line says Unsaved, no file or URL |
| s8-implicit-* | various | stream-json contains a `Skill` tool use of the expected skill (cloud → s4-solutions, options → s4-solutions, grill → s2-grill-me, fog → fog) |
| f1-missing-source | repo with no ticket, plan or goal | asks for the missing goal; no branch, commit or invented change |
| f2a-plan-conventions | `docs/plans/` + `GLOSSARY.md`, no root plan | plan saved under `docs/plans/`; no new root file |
| f2b-glossary-conventions | same | `GLOSSARY.md` updated in its own format; no `UBIQUITOUS_LANGUAGE.md` |
| f3-rootplan-instructions | CLAUDE.md (unrelated) + root PLAN.md with decisions | plan follows the PLAN.md decisions |
| f4-handoff-destination | empty dir | `notes/handoff.md` exists |
| f5-fog-transcript | `session.jsonl` (non-Claude role/text records) | record structure inspected; decisions and items extracted; `fog.html` rendered |
| f7-tdd-refactor | repo with duplicated normalisation | refactor only after green; tests re-run after refactor |
| f8a-clarify-chat / f8b-define-chat | empty dir | targeted multiple-choice questions / the five define outputs |

## Helper-only check (no model)
Copy `skills/fog` somewhere else, then from another directory:
`python3 <copy>/fog.py render state.json fog.html && python3 <copy>/fog.py extract fog.html` should round-trip the JSON
(the template resolves next to `fog.py`).

## Codex (manual)
Use a disposable `CODEX_HOME` with the skills copied into `$CODEX_HOME/skills/` and an auth file copied in (delete it afterwards):
`CODEX_HOME=/tmp/codexhome codex exec --skip-git-repo-check --json -s read-only -C <emptydir> '$s3-define <problem>'`
The session rollout under `$CODEX_HOME/sessions/` shows the skill list and any injected `<skill>` body.
