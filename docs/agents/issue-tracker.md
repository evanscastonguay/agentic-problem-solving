# Issue tracker: GitHub

Track this repository's specs and migration tickets in GitHub Issues
at evanscastonguay/agentic-problem-solving.

Use the gh CLI with an explicit
--repo evanscastonguay/agentic-problem-solving target.
Verify the target before the first write.

## Conventions

- Publishing a spec or ticket means creating a GitHub issue.
- Read the issue body and comments before implementing it.
- Use --body-file for multiline issue bodies.
- Apply ready-for-agent to approved, fully specified work.
- Link tickets to their parent using native sub-issues.
- Record blocking edges using native issue dependencies.
- If native relationships are unavailable, put parent and blocker
  references in the ticket body.
- Start only tickets whose blockers are complete.
- Do not close or rewrite a parent issue when publishing tickets.

## Pull requests as a triage surface

PRs as a request surface: no.
