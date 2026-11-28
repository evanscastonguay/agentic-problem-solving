# Source repository cleanup and history reset

This is ticket [#12](https://github.com/evanscastonguay/agentic-problem-solving/issues/12) under spec [#7](https://github.com/evanscastonguay/agentic-problem-solving/issues/7). The owner authorized it in [ADR 0003](adr/0003-clean-and-reset-the-source-repository.md), which supersedes the history-retention line in [skill-portability.md](skill-portability.md).

The cleanup happened only after delivery. By then the maintained collection [evanscastonguay/skills](https://github.com/evanscastonguay/skills) was published and released, and tickets #8–#11 were closed.

## Keep / remove inventory

| Path | Decision | Reason |
| --- | --- | --- |
| `README.md` | keep, rewritten | Points to the collection, explains legacy migration and how to reset an old clone |
| `LICENSE` | keep | MIT notice for the retained text |
| `docs/index.html` | keep, rewritten | GitHub Pages serves `main:/docs`, so the old site URL now shows a short pointer page |
| `SPEC-skills-collection.md`, `IMPLEMENTATION-HANDOFF.md` | keep, status banner added | The decision record. Issues #7–#12 link to them by `blob/main` URL |
| `GLOSSARY.md`, `docs/adr/*`, `docs/skill-portability.md` | keep | Accepted decisions referenced by the spec and issues |
| `docs/research/matt-*.md` | keep | Dated research reports linked from every ticket |
| `docs/cleanup-report.md` | new | This report |
| `docs/presentation/*.pdf`, `*.pptx`, `README.md` | remove | The two binaries made up 99.7% of tracked bytes. The owner does not need them kept |
| `docs/training/*`, `docs/talk.md`, `docs/method.md` | remove | Old teaching and talk material, replaced by the collection's skills and README |
| `release.sh`, `global-rules.md` | remove | Old installer. Replaced by native plugins, the skills CLI and releases. The optional rules text is now the collection's [`docs/optional-global-rules.md`](https://github.com/evanscastonguay/skills/blob/main/docs/optional-global-rules.md) |
| `skills/**` | remove | A duplicate source. The maintained, reviewed copy is in the collection |
| `THIRD_PARTY_NOTICES.md` | remove | No borrowed skill text is left here. The notices travel with the skills in the collection |
| `docs/compatibility-review.md`, `docs/runtime-scenarios.md`, `docs/scenario-kit/*` | remove | Migrated to the collection's `docs/` |
| `docs/research/portability-draft.patch`, `docs/research/source-baseline.json` | remove | The draft was reviewed and replaced by the compatibility review. The baseline is now the collection's `docs/decisions/source-baseline.json` |
| `PLAN-skills-repository.md` | remove | Superseded roadmap |
| `CLAUDE.md`, `docs/agents/*`, `.gitignore` | remove | Agent and tooling configuration used only while this repository was being worked on |

## Refs

| Ref | Before | Action |
| --- | --- | --- |
| `refs/heads/main` | history containing the PDF and PPTX | Replaced with a clean root commit. Pushed with `--force-with-lease` against the reviewed tip |
| `refs/heads/docs/french-talk` | talk-material branch | Deleted |
| `refs/heads/t1/refine-skills` | merged ticket branch | Deleted |
| tags | none | none |
| `refs/pull/{1..6,13}/head` | managed by GitHub; `refs/pull/6/head` (`2f3ca8c`) also holds the `docs/french-talk` content | Read-only. See [Server-retained objects](#server-retained-objects) |

No archive branch or tag was created.

## Before (fresh `git clone --no-local`, `main` = `4d8a9e0`, the reviewed tip)

| Measure | Value |
| --- | --- |
| Git pack (`count-objects -vH` size-pack) | 44.76 MiB (291 objects) |
| `.git` on disk | 46 MiB |
| Checked-out working tree | 46,612 KiB |
| Tracked bytes at `HEAD` | 47,589,803 |
| Reachable blobs > 1 MB | PDF 31,060,562 (`bd59ebd`); PPTX 16,199,113 (`e1d91fe`) |
| Remote branches | `main`, `docs/french-talk`, `t1/refine-skills` |

## After (fresh `git clone --no-local`, 2026-11-28)

The clean root is **`c0ccd21b8fa6732019c5f0ffcfe99dce2fe58939`**. It was pushed with `git push --force-with-lease=main:4d8a9e0…`. The branch deletions used leases on `2f3ca8c` and `564b45d`.

| Measure | Before | After |
| --- | --- | --- |
| Git pack (size-pack) | 44.76 MiB (291 objects) | 47.02 KiB (18 objects) |
| `.git` on disk | 46 MiB | 156 KiB |
| Checked-out working tree | 46,612 KiB | 148 KiB |
| Tracked bytes | 47,589,803 | 120,958 (this report's own commit adds about 1 KB) |
| Reachable blobs > 1 MB | 2 | 0 (largest: `docs/research/matt-skill-design-and-portability.md`, 37,468 bytes) |
| Commits reachable | 26 on `main` | 1 (the root itself, before this report commit) |
| Remote branches | 3 | `main` only; no tags |

Further checks on the fresh clone:
- `git rev-list --max-parents=0 --all` printed only `c0ccd21`.
- `git cat-file -e` failed for the PDF blob `bd59ebd`, the PPTX blob `e1d91fe` and the old tip `4d8a9e0`, so none of them is in the clone.
- Both budgets are met (under 5 MiB of Git storage, under 1 MiB of tracked text) without exceptions.

The old-clone reset steps in the [README](../README.md) were tested on a clone made before the reset. That clone held an extra local branch and remote-tracking refs for the deleted branches, and its `main` had diverged from the new one. After the steps, size-pack was 47.02 KiB, the only root was `c0ccd21`, and the PDF blob was gone.

## Server-retained objects

GitHub keeps `refs/pull/<n>/head` for every pull request ever opened, and these refs cannot be deleted by the repository owner. A plain `git clone` fetches only branches and tags, so those objects are not part of an ordinary clone. Someone who explicitly fetches `refs/pull/*`, or opens an old commit URL, may still reach the old objects until GitHub's own garbage collection removes them. Removing them sooner requires a GitHub Support request. This report does not claim that every object has been deleted from GitHub's servers.
