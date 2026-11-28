# Matt's packaging and the minimal Evans lifecycle

Research date: 2026-11-28. Scope: read-only examination of `/Users/evans/project/mattpocock-skills`, the matching upstream repository, official vendor documentation, CLI help, and validation. This document is the only task output written. No repositories, accounts, installed skills, plugin settings, or global instructions were changed.

## Packaging recommendation and status

This is research supporting the implementation handoff, not a completed implementation. The owner's eleven skills are reviewed first; packaging follows that review. Matt is a reference for structure, maintenance, and distribution only; his methods are not replacement workflows. The final specification and handoff take precedence over recommendations in this dated report.

Keep the 11 authoritative skills under `skills/<name>/SKILL.md`, with their existing references and optional `agents/openai.yaml`. Ship a small Git-hosted plugin and the documented skills CLI route; produce upload ZIPs and chat Markdown from those sources for surfaces without native capabilities. Prefer the native skill behavior wherever it is available. Browser chat is no longer inherently a paste-only environment: current ChatGPT and Claude.ai both document native plugin mechanisms. Access, import permissions, and supported tools still depend on the surface and account.

For a new package, current OpenAI and Cursor documentation support the root **Agent Plugins 1.0** manifest. Claude Code still documents `.claude-plugin/plugin.json`. Use one metadata source, with a generated root portable manifest and generated Claude compatibility manifest if supporting all three. Do not create `.codex-plugin` or `.cursor-plugin` merely to duplicate this identity. A tiny Claude-compatible marketplace remains useful to Claude Code, Codex, and ChatGPT workspace import. These are package adapters around the same skill files, not separate skill implementations. [OpenAI packaging](https://developers.openai.com/plugins/build/plugins), [Cursor plugins](https://cursor.com/docs/plugins), [Claude manifest reference](https://code.claude.com/docs/en/plugins/manifest-reference), [ChatGPT import formats](https://learn.chatgpt.com/docs/enterprise/plugin-management).

## Evidence and applicability

The local checkout is clean and at `bbadaa631c37af594e5a05c9cefacd9956136b18`; read-only `git ls-remote origin HEAD` returned the same commit. Its package version is **1.3.2**. All Matt source links below are pinned to that commit. Local executable versions were `codex-cli 0.172.0` and Claude Code `2.1.332`. Reading CLI help proves command syntax exists in those versions, not that an install or update succeeded. No install, update, remove, symlink, or release command was executed.

Applicable instructions inspected: Matt's [CLAUDE.md](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/CLAUDE.md), and this project's [fresh-repository ADR](../adr/0001-create-a-fresh-personal-skills-repository.md) and [additive-installation ADR](../adr/0002-keep-skill-installation-additive.md). No applicable AGENTS.md was found at the receiving repository or its checked ancestor paths. Matt's instructions describe Matt's maintenance choices; they do not require importing his issue labels, router, setup flow, or personal installation script into Evans's collection.

## What Matt actually ships

Matt has one `.claude-plugin/plugin.json` and one `.claude-plugin/marketplace.json`; no separate Codex manifest is needed in his current tree. The plugin name is `mattpocock-skills`, marketplace name `mattpocock`, and marketplace entry `source` is `"./"`. Marketplace ownership, descriptions, keywords, and category are metadata, not executable setup. Plugin identity, author, version, repository, license, and an explicit `skills` array are in the plugin manifest. Marketplace version is deliberately absent, avoiding a third version to synchronize. [Plugin manifest](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/.claude-plugin/plugin.json), [marketplace](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/.claude-plugin/marketplace.json).

The curated plugin has 27 promoted skills:

| Bucket | Shipped skill names |
| --- | --- |
| Engineering (20) | ask-matt, diagnosing-bugs, grill-with-docs, triage, improve-codebase-architecture, setup-matt-pocock-skills, tdd, to-spec, to-tickets, wayfinder, implement, implement-spec, prototype, research, domain-modeling, codebase-design, code-review, pr, retro, wizard |
| Productivity (7) | grill-me, grilling, handoff, teach, to-questionnaire, wait-what, writing-for-agents |

Other buckets are `misc`, `in-progress`, and `deprecated`; they are not the promoted plugin set. Individual skill discovery by a different installer is not automatically equivalent to the plugin's curated selection. Matt maintains README entries, bucket READMEs, human-facing pages, and an `ask-matt` router alongside promoted skills. This is a documentation/routing system for a larger collection, not a packaging prerequisite for 11 skills. [Maintenance rules](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/CLAUDE.md).

Each skill also has Codex presentation metadata, for example `interface.display_name` and `interface.short_description`. Matt pairs Claude `disable-model-invocation: true` with Codex `policy.allow_implicit_invocation: false` for human-only skills, and omits both restrictions for skills the model can use autonomously. Preserve the existing Evans invocation decisions; do not accidentally turn every skill into an automatic trigger or every skill into human-only work. Metadata names use snake_case in `agents/openai.yaml`; plugin presentation metadata is a different schema. [Invocation conventions](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/.agents/invocation.md), [research metadata](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/skills/engineering/research/agents/openai.yaml).

### Scripts, npm, CI, and versions

`package.json` is private tooling, not an npm distribution: `private: true`, npm 10.9.4, Changesets CLI 2.x, the GitHub changelog adapter, and `yaml`. Its scripts run Changesets, synchronize plugin version, check that synchronization, and parse frontmatter. There is no package publish command, dependency installation hook, runtime service, or instruction-editing installer in this package. [package.json](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/package.json).

`npm run version` executes `changeset version` then `scripts/sync-plugin-version.mjs`; the script copies the package version into `.claude-plugin/plugin.json`, or checks without writing under `--check`. Changesets has `privatePackages: { version: true, tag: true }`. Its release workflow runs on `main`, installs locked dependencies with Node 22, uses `changesets/action@v1` to prepare a version PR, and uses `npx changeset tag` as its publish command. This is versioning, changelog, and Git tagging machinery, not npm publication. [Version synchronization](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/scripts/sync-plugin-version.mjs), [Changesets config](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/.changeset/config.json), [release workflow](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/.github/workflows/release.yml).

The Check workflow validates SKILL.md frontmatter on PRs and pushes to `main`. The parser rejects missing frontmatter, invalid YAML, duplicate keys, and empty/non-string `name` or `description`. It does not establish cross-platform execution, invocation correctness, manifest inventory completeness, reference containment, or archive usability. The standalone version check exists but is not called by the checked-in Check workflow. Other workflows concern issue triage and needs-info handling, not package installation. [Check workflow](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/.github/workflows/check.yml), [frontmatter checker](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/scripts/check-frontmatter.mjs).

`list-skills.sh` inventories SKILL.md paths. `link-skills.sh` is expressly a **maintainer-only, unsupported installer**: it links into `~/.claude/skills` and `~/.agents/skills`, includes in-progress skills, excludes misc/deprecated, and can recursively delete an existing non-symlink destination before replacing it. It also does not perform a complete stale-link cleanup for renamed skills. Do not adopt it as an additive user installer. [Link script](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/scripts/link-skills.sh), [inventory script](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/scripts/list-skills.sh).

### Old ADR versus current support

Read ADR 0002 through its dated amendments, not only the original decision. Initially it deferred Codex because its manifest accepted one skill path, bucket selection was awkward, and cached installs dropped symlinks. The August amendment recorded Matt's acceptance into Claude Code's official marketplace and a pinned upstream SHA, so official listing updates were not instantaneous. The October 7 amendment explicitly says the Codex array restriction no longer holds and records a successful Codex 0.161.0 install of the promoted set using Claude-compatible manifests. October 8 changes the preferred routes to managed installs. Current Codex source still contains Claude-compatible manifest tests and string/list manifest path handling. A fresh Evans package should not duplicate skills or restructure them to work around that superseded limitation. [ADR 0002](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/.agents/adr/0002-ship-as-a-claude-code-plugin.md), [Codex manifest source at reviewed upstream commit](https://github.com/openai/codex/blob/065e18b04021008e2e7d504db8dc50275f589f73/codex-rs/core-plugins/src/manifest.rs).

ADR 0001's distinction between hard and soft setup dependencies remains useful: configuration that is essential to correct work needs a clear missing-input instruction, whereas optional glossary/context should degrade gracefully. It does not justify installing global instructions or a mandatory setup skill for an otherwise independent collection. [ADR 0001](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/.agents/adr/0001-explicit-setup-pointer-only-for-hard-dependencies.md).

## Installation and ownership lifecycle

| Route | Install | Update | Remove and ownership |
| --- | --- | --- | --- |
| Claude Code native | `claude plugin marketplace add evanscastonguay/skills`, then `claude plugin install evanscastonguay-skills@evanscastonguay` | `claude plugin update evanscastonguay-skills@evanscastonguay`; custom marketplace auto-update is **off by default**, toggle in `/plugin` Marketplaces | `claude plugin uninstall evanscastonguay-skills@evanscastonguay`; cached managed package, edit upstream instead of patching cache |
| Codex native | `codex plugin marketplace add evanscastonguay/skills`, then `codex plugin add evanscastonguay-skills@evanscastonguay` | `codex plugin marketplace upgrade evanscastonguay` explicitly refreshes Git marketplace snapshots; start a new session and inspect installed version | `codex plugin remove evanscastonguay-skills@evanscastonguay`; CLI help says removes local cache |
| Editable skills via skills CLI | `npx skills@latest add evanscastonguay/skills -a cursor` (or `codex` / `claude-code`), select skills; project scope default, `-g` optional | `npx skills@latest check`, `npx skills@latest update`; rerun `add` to select newly added upstream skills; review edits before updating | `npx skills@latest remove <skill> -a cursor`; user-managed editable installed files/links, tracked by installer lock |
| Native Cursor plugin | Current docs support portable Agent Plugins root manifest through Customize/marketplace; no verified Evans installation yet | Team GitHub import supports optional Auto Refresh with GitHub App; manual Refresh otherwise; running cloud agents retain initial versions | Manage from Customize; no invented `cursor plugin install/update/remove` shell commands |
| Native Claude.ai | Customize > Plugins > Add marketplace, GitHub shorthand or URL; alternatively Upload plugin ZIP containing `.claude-plugin/plugin.json` | Check for updates; optional Sync automatically for personal github.com marketplaces; upload copies require replacement | Disable or Remove from plugin menu; account-synced plugin, separate connector lifecycle |
| Native ChatGPT | Supported Plugins UI; desktop local/repo marketplace; workspace admin GitHub marketplace import where available | Workspace GitHub sync daily by default, manual sync available; local source changes require updating source and restarting per guide | Uninstall in plugin browser when available; workspace requirements can restrict removal |
| ZIP skill upload or pasted chat edition | Download the selected version's artifact and use the surface's supported skill upload or attach/paste flow | Download and replace/re-upload/re-paste a new version yourself | Delete uploaded skill/file or stop supplying it in future chats; no managed upstream subscription |

These are **documented command examples and UI routes**, not tested installs of an uncreated repository. Native Claude/Codex shell syntax was checked against local `--help`. Claude Code's custom marketplace defaults differ from Matt's official-marketplace defaults. Do not tell Evans's users that they inherit Matt's official listing or update defaults. [Claude lifecycle](https://code.claude.com/docs/en/plugins/install), [Codex marketplace commands and packaging](https://developers.openai.com/plugins/build/plugins), [skills CLI commands](https://github.com/vercel-labs/skills/blob/main/docs/commands.md), [Cursor lifecycle](https://cursor.com/docs/plugins), [Claude.ai lifecycle](https://claude.com/docs/plugins/overview), [ChatGPT lifecycle](https://learn.chatgpt.com/docs/plugins).

The skills CLI currently supports Claude Code, Codex, and Cursor, project/global targeting, selected skills, symlink installs (recommended default) and `--copy`. Thus Matt's shorthand “copies editable files” is an ownership explanation, not a precise promise that every target receives an independent physical copy. The CLI's canonical installed copy is still separate from the upstream source. Changes do not automatically flow from GitHub into the user's editable installation. `--copy` creates independent agent copies. Current README specifies Node 22.20 or later. Review installer scope and conflicts; do not silently replace a hand-maintained same-name skill. [CLI README](https://github.com/vercel-labs/skills), [commands and scope](https://github.com/vercel-labs/skills/blob/main/docs/commands.md).

Pick one installation route for the same collection in each agent. Installing the native bundle and editable skills together can create duplicate entries or ambiguous versions. Removing a marketplace can remove all plugins from it in Claude Code; uninstall the specific plugin first if preserving another plugin is intended. None of these routes requires overwriting AGENTS.md, CLAUDE.md, Cursor rules, or unrelated global instructions. [Claude removal semantics](https://code.claude.com/docs/en/plugins/install), [Matt canonical install explanation](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/.agents/install-block.md).

Matt currently claims Codex refreshes at startup, with source references in his install block. That is a statement about the native client implementation, not a server guarantee that each push instantly reaches all installations. Current client source has background refresh machinery, but this research did not execute a controlled two-version update. For public Evans instructions, give the verified manual refresh command and say availability/timing follows the client and source; reserve an automatic-update claim for a tested client version. [Matt install block](https://github.com/mattpocock/skills/blob/bbadaa631c37af594e5a05c9cefacd9956136b18/.agents/install-block.md), [Codex manager source](https://github.com/openai/codex/blob/065e18b04021008e2e7d504db8dc50275f589f73/codex-rs/core-plugins/src/manager.rs).

## Browser platforms: native eligibility comes first

ChatGPT's public catalog, desktop local marketplace, and workspace GitHub import are separate distribution channels. Workspace import requires an admin and GitHub read access; both `.agents/plugins/marketplace.json` and `.claude-plugin/marketplace.json` are supported, as are Agent Plugins packages. Importing a source into an eligible workspace is not public-directory acceptance. A plugin with hooks is not eligible for the public directory. A skills-only collection does not need fake MCP servers, connectors, hook scripts, OAuth, or remote infrastructure. Current docs say plugins are unavailable in the Codex IDE extension, despite availability in supported ChatGPT and CLI surfaces. [Import requirements](https://learn.chatgpt.com/docs/enterprise/plugin-management), [package formats](https://developers.openai.com/plugins/build/plugins), [public submission](https://developers.openai.com/plugins/deploy/submission), [surface support](https://learn.chatgpt.com/docs/plugins).

Claude.ai now explicitly documents adding a marketplace or uploading a plugin ZIP from Customize. Its skills work in chat, Cowork, and Claude Code; agents and local programs have narrower support. Account-installed plugins synchronize to Claude Code, while a command-line-only Claude Code install stays on that machine. A personal marketplace can opt into GitHub automatic sync. Public directory submission is a separate reviewed path requiring an eligible paid plan; Matt's `claude-plugins-official` listing is not a property inherited by a new repository. [Claude.ai installation and support](https://claude.com/docs/plugins/overview), [Claude publication routes](https://code.claude.com/docs/en/plugins/publish).

Therefore, generated chat editions should begin by telling users to prefer native installation when available. When terminal, repository, agent delegation, interactive question tool, or file-writing capabilities are absent, disclose that specific limitation and provide the closest useful conversational step. Do not silently replace a functioning native workflow with a generic chat summary. Uploads/pastes are versioned snapshots, not managed installs. Do not claim that a ZIP creates subagents, approvals, tools, or durable state that the host does not provide.

## Concrete minimum package

Suggested shape (the actual 11 skill names remain unchanged):

```text
skills/
  <existing-name>/SKILL.md
  <existing-name>/agents/openai.yaml       # retain where needed
  <existing-name>/references/...           # retain real dependencies
plugin.json                               # generated portable metadata
.claude-plugin/plugin.json                 # generated Claude compatibility metadata
.claude-plugin/marketplace.json             # one plugin, root source
package.json
package-lock.json
.changeset/config.json
scripts/{validate,build,release}.mjs        # combine further if simpler
.github/workflows/{check,release}.yml
README.md
CHANGELOG.md
LICENSE
```

Minimal portable root manifest, based on current official example:

```json
{
  "$schema": "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json",
  "name": "evanscastonguay-skills",
  "version": "0.1.0",
  "description": "Reusable problem-solving skills"
}
```

The root standard discovers `skills/`; it does **not** need a Claude-style `skills` path selector. OpenAI presentation metadata, if useful later, belongs under `extensions.com.openai.interface` with keys such as `displayName` and `shortDescription`. Do not copy a broad example's capabilities, services, privacy URLs, icon paths, or onboarding hook unless those exist and have a purpose. [Portable format and OpenAI extensions](https://developers.openai.com/plugins/build/plugins#plugin-structure).

Generate `.claude-plugin/plugin.json` with the same name, version and description (and real author/repository/license fields if chosen). Its `skills` selector can be omitted for this flat standard tree; add `"skills": "./skills/"` only if desired explicitly. Do not add the portable schema or `extensions.com.openai` to that compatibility file. Generate these identity fields from `package.json` or another single metadata source and validate equality. Generate on versioning and check committed outputs in CI; do not rely on install-time scripts to create files that Git consumers need. [Claude manifest fields](https://code.claude.com/docs/en/plugins/manifest-reference).

Minimal `.claude-plugin/marketplace.json`:

```json
{
  "name": "evanscastonguay",
  "owner": { "name": "Evans Castonguay" },
  "plugins": [
    { "name": "evanscastonguay-skills", "source": "./" }
  ]
}
```

This self-hosted route requires no official listing. Use this stable marketplace/plugin identity consistently in install and removal examples. Optional branding can follow later. [Smallest Claude marketplace](https://code.claude.com/docs/en/plugins/publish#add-the-marketplace-file-to-your-repository).

## Lean release implementation

Adopt Changesets if the intended user experience is a reviewed release PR and changelog. Keep `private: true`, use private package version/tag support, and retain a lockfile. One authoritative version feeds both generated manifests and artifacts. Do not add npm publication, npm credentials, a registry package, or an updater daemon just to ship Markdown.

For the existing Changesets CLI v2 approach, use `changesets/action@v1` (or pin a reviewed v1 commit). **Do not copy current action `main` blindly**: it is now the v2 development branch for Changesets v3 and has renamed inputs. The reviewed v1 maintenance source documents custom publication using the `hasChangesets` output. [v1 action README](https://github.com/changesets/action/blob/ae5c373a18fe02dac7d40bcbc0184758c90d94d2/README.md), [v1 implementation](https://github.com/changesets/action/blob/ae5c373a18fe02dac7d40bcbc0184758c90d94d2/src/index.ts).

Recommended release workflow on pushes to main:

1. Checkout with complete tag history, install locked dependencies, validate and build.
2. Run the v1 action with `version: npm run version`; the version script runs Changesets then regenerates both metadata manifests. With changesets pending, the action opens/updates the reviewed release PR.
3. When `steps.changesets.outputs.hasChangesets == 'false'`, run a separate `npm run release` step with `GH_TOKEN` supplied. This is the documented custom-publishing pattern and makes artifact ownership explicit.
4. The release script reads the current version, builds and validates distributable artifacts, creates/recognizes its exact version tag (`changeset tag` in a single root package creates `v<version>`), pushes only that tag, and creates the GitHub release for that tag with the archives and chat editions attached. Use `gh release create --verify-tag --target <commit>` with a notes file. If the release exists, reconcile expected assets using `gh release upload --clobber`; do not skip missing assets just because the release already exists. An auth/network error must fail, not masquerade as “release missing.”
5. Set workflow concurrency, contents/pull-requests write permissions, and allow Actions-created PRs in repository settings. Keep tokens in workflow environment, never output or generated artifacts. No `NPM_TOKEN` is necessary.

The alternative `publish: npm run release` can work, but set `createGithubReleases: false` if that script creates releases itself, and push the exact tag in the script. The v1 action only pushes tags itself inside its GitHub-release creation path and derives published status by parsing Changesets output; a separate custom-release step is easier to reason about. [v1 run implementation](https://github.com/changesets/action/blob/ae5c373a18fe02dac7d40bcbc0184758c90d94d2/src/run.ts), [gh release create](https://cli.github.com/manual/gh_release_create), [gh release upload](https://cli.github.com/manual/gh_release_upload).

Create tags, release objects, and release assets **in that same workflow**. Do not expect a subsequent tag-push or release workflow to run when the first workflow used its repository `GITHUB_TOKEN`; GitHub suppresses those recursively generated runs. The documented exceptions do not include a normal tag push or release creation. A manual workflow_dispatch retry is a useful recovery route. [GitHub workflow trigger rules](https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/trigger-a-workflow).

Generated outputs can be: one complete plugin ZIP, 11 individual skill ZIPs preserving each skill's references/assets, and 11 plain Markdown chat editions with source commit/version and explicit capability fallback. Packaging a ZIP does not prove each host accepts it; distinguish a native skill upload from a generic attachment. Never hand-maintain generated prose as a competing method. Build the chat edition from the authoritative SKILL.md and resolve its required local references intentionally. Do not concatenate unrelated global rules or install instructions into every skill.

## Validation and what was actually verified

Run one validation command and one deterministic build in CI. Validate all 11 names/descriptions and YAML syntax, uniqueness of names, declared file/reference existence and containment, invocation metadata alignment, metadata version equality, and exact expected skill inventory. Check generated files match the source metadata. Inspect archive entries so each expected skill and required reference is present and there are no node_modules, credentials, stale generated copies, source-control internals, absolute paths, or path traversal entries. Check generated chat editions identify source/version and contain no unresolved relative references. A same-version repeated build should produce the same content.

Add native manifest validation where it is available. A read-only local `claude plugin validate /Users/evans/project/mattpocock-skills --strict` resolved all **27** promoted skills but **failed** on Claude Code 2.1.332 because its root CLAUDE.md creates a warning: root plugin CLAUDE.md is not loaded as project context, and strict mode treats warnings as errors. A separate missing directory-listing icon warning was reported as not affecting that result. Thus “Matt validation used to pass” is historical evidence, not proof his current tree passes the current validator. Avoid introducing root CLAUDE.md as shipped behavior; package contextual instructions within real skills. [Current validator semantics](https://code.claude.com/docs/en/plugins/manifest-reference), [publish validation guidance](https://code.claude.com/docs/en/plugins/publish).

After the new repository exists, a disposable environment can smoke-test discover/install/list/uninstall for the native routes and one selected skills CLI skill, and a two-version update test can establish actual refresh behavior. Those are future validation recommendations, not completed tests or a reason to alter the user's current installs now. Cursor marketplace listing, ChatGPT public listing, workspace import rights, and Claude.ai account eligibility were not exercised.

## Adopt / adapt / omit

| Choice | Minimum for Evans |
| --- | --- |
| Adopt | Standard SKILL.md source, references/assets alongside owner skill, clear stable identities, small marketplace, locked private tooling, one version and reviewed changelog, source-based artifact build, CI validation |
| Adapt | Modern root portable manifest plus generated Claude adapter; flat 11-skill layout; native-first install docs and explicit manual refresh; Changesets artifact release in one workflow; per-skill ZIP/chat artifacts with capability-aware fallback |
| Omit | Matt's unsupported destructive link script; global instruction edits; mandatory setup/router unless there is a real dependency; promoted/non-promoted bucket machinery; Matt issue-label workflows; duplicated Codex/Cursor manifest trees; npm publishing; fake MCP/hook setup; automatic update promises without client evidence |

The lean result is a small content repository with metadata and release automation. It adds optional capabilities while leaving each host's native instructions, permissions, and agent behavior in control.

## Interview resolution and handoff

The user confirmed the owner's skills come first; preserve the coding branch, generalize the six-step method to non-code work, retain implicit discovery and explicit invocation, and keep installation additive. Native plugins and editable skills are alternative routes; browser-native access is documented where available, with generated upload/paste fallbacks. These are accepted outcomes. The manifest and Changesets design above is the recommended implementation approach, not tooling already installed or tested. The implementer may simplify it while meeting the specification.

The owner's latest instruction requires removing large and unnecessary files and resetting history; previous advice to preserve this repository's history is superseded. Repository identity is recorded in the current spec and handoff. Read those before acting. Implementation belongs to a different person; this session publishes planning artifacts only.
