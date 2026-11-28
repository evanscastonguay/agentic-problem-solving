# Agentic Problem-Solving: moved

The skills now live in **[evanscastonguay/skills](https://github.com/evanscastonguay/skills)**:

- the six-step method (`s1-explore` … `s6-implement`)
- `s2-grill-me`, `tdd`, `fog`, `handoff` and `ubiquitous-language`

That repository is installable as a Claude Code or Codex plugin, through the skills CLI, as upload ZIPs, or as paste-in chat editions. Get the install commands from its [README](https://github.com/evanscastonguay/skills#readme) and versioned assets from its [releases](https://github.com/evanscastonguay/skills/releases).

This repository is kept for its issues and the decision record behind the move. Its Git history was reset to a single clean root on 2026-11-28 ([cleanup report](docs/cleanup-report.md)).

## If you installed with the old `release.sh`

The old installer did three things:
- copied the skills into `~/.claude/skills` and `~/.codex/skills`
- generated commands and workflows for Codex, Cursor and Windsurf
- inserted a rules block into `~/.claude/CLAUDE.md` and `~/.codex/AGENTS.md`

Follow the collection's [migration guide](https://github.com/evanscastonguay/skills/blob/main/docs/migration.md). It walks you through three steps:
1. Run its read-only inventory.
2. Remove the old copies yourself.
3. Install one new route, so you never end up with two copies of the same skill.

## If you have an old clone

Old history was rewritten. The new `main` begins at a single root commit, recorded in the [cleanup report](docs/cleanup-report.md) and printed by `git rev-list --max-parents=0 origin/main`. An old clone still holds the removed history. Pushing any of its branches, even under a new name, would publish that history again. The easiest fix is to replace the clone:

```bash
rm -rf agentic-problem-solving
git clone https://github.com/evanscastonguay/agentic-problem-solving.git
```

To keep an existing checkout instead, follow these steps. `reset --hard` discards uncommitted changes, so save anything you need first.

```bash
git fetch --prune origin                 # drops the deleted remote branches
git checkout main
git reset --hard origin/main
git branch | grep -v '^\* main$' | xargs git branch -D   # old local branches still hold the large files
git tag -l | xargs git tag -d                            # the repository has no tags
git reflog expire --expire=now --all && git gc --prune=now
git count-objects -vH                    # size-pack should now be well under 5 MiB
```

Push only branches whose history starts at the new root commit.

## Records kept here

| File | Purpose |
| --- | --- |
| [SPEC-skills-collection.md](SPEC-skills-collection.md) | The spec behind [issue #7](https://github.com/evanscastonguay/agentic-problem-solving/issues/7) |
| [IMPLEMENTATION-HANDOFF.md](IMPLEMENTATION-HANDOFF.md) | Ticket plan and accepted decisions (#8–#12) |
| [GLOSSARY.md](GLOSSARY.md), [docs/adr/](docs/adr/), [docs/skill-portability.md](docs/skill-portability.md) | Decisions referenced by the issues |
| [docs/research/](docs/research/) | Dated research reports linked from the tickets |
| [docs/cleanup-report.md](docs/cleanup-report.md) | What was removed, and the evidence that the history reset worked |

MIT licensed; see [LICENSE](LICENSE).
