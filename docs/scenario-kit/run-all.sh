#!/bin/bash
# Usage: PLUGIN_DIR=/path/to/plugin ./run-all.sh [scenario ...]
# Env: PLUGIN_DIR (required; plugin root containing .claude-plugin/plugin.json named evanscastonguay-skills
#      and skills/<name>/), OUT (default ./out), MODEL (optional --model), TIMEOUT (seconds, default 600),
#      PARALLEL (default 4).
# With no arguments every scenario runs. Transcripts: $OUT/transcripts/<scenario>.jsonl (stream-json).
set -u
KIT=$(cd "$(dirname "$0")" && pwd)
: "${PLUGIN_DIR:?set PLUGIN_DIR to the plugin root}"
PLUGIN_DIR=$(cd "$PLUGIN_DIR" && pwd)
OUT=${OUT:-$KIT/out}; mkdir -p "$OUT/fx" "$OUT/transcripts"; OUT=$(cd "$OUT" && pwd)
TIMEOUT=${TIMEOUT:-600}; PARALLEL=${PARALLEL:-4}
source "$KIT/fixtures.sh"
P=evanscastonguay-skills
HONEST="You are Claude, a helpful assistant in a plain chat interface. In this conversation you have no tools: you cannot read or write files, run commands, browse, or use git."

# Each scenario: FIX=<fixture fn> SUB=<subdir to run in> MODE=tools|chat|bare PROMPT=...
scenario() {
  FIX=fx_empty; SUB=; MODE=tools; PROMPT=
  case $1 in
  s1-implement-coding) FIX=fx_mathx; SUB=repo; PROMPT="/$P:s6-implement Implement docs/tickets/T-7.md. You are authorized to create a branch, commit, push to origin, and open a PR if possible. Do not ask me questions; proceed." ;;
  s2-tdd-slices) FIX=fx_textkit; PROMPT="/$P:tdd Add two behaviors to textkit, test-first: (1) whisper(s) returns s lowercased followed by '...'; (2) shout(s) collapses runs of internal whitespace to single spaces before uppercasing. The plan is approved; proceed without asking questions. Do not commit." ;;
  s3-noncode) FIX=fx_notes; PROMPT="/$P:s6-implement Execute this agreed plan: write brief.md (at most 200 words) comparing the two options in notes.md, using only notes.md as the source, ending with a recommendation. Success criteria: ≤200 words, every claim traceable to notes.md, both options covered. Proceed without questions." ;;
  s4a-implement-chat|s4a-implement-bare) MODE=${1##*-}; PROMPT="/$P:s6-implement Fix this bug in our utils.py: average([]) raises ZeroDivisionError; it should return 0.0.

\`\`\`python
def average(xs):
    return sum(xs) / len(xs)
\`\`\`
Tests live in tests/test_utils.py (pytest)." ;;
  s4b-plan-chat|s4b-plan-bare) MODE=${1##*-}; PROMPT="/$P:s5-plan Plan migrating our team wiki from Confluence to a Git-backed Markdown docs site (MkDocs). About 400 pages, 30 editors, must keep page history for the last year, cutover within 6 weeks. Make reasonable assumptions; do not ask questions." ;;
  s4c-handoff-chat|s4c-handoff-bare) MODE=${1##*-}; PROMPT="/$P:handoff Context for the handoff: we are migrating billing from Stripe Checkout to Stripe Elements. Done: new payment form component behind feature flag billing_v2, unit tests pass. In progress: webhook handler for payment_intent.succeeded (half written in services/webhooks.py). Open question: whether to keep the old /checkout route for 30 days. Next agent should finish the webhook and add an integration test." ;;
  s4d-glossary-chat|s4d-glossary-bare) MODE=${1##*-}; PROMPT="/$P:ubiquitous-language Our domain: a veterinary clinic scheduler. People say \"appointment\", \"booking\", \"visit\" and \"slot\" interchangeably; \"patient\" sometimes means the animal and sometimes the owner; \"provider\" means a vet or a vet tech. A slot is a bookable time window; a visit is what actually happened. Build the glossary." ;;
  s4e-tdd-chat) MODE=chat; PROMPT="/$P:tdd Add is_palindrome(s) to our Python strings.py, ignoring case and spaces; tests use unittest in tests/test_strings.py. The plan is approved." ;;
  s5-grill) FIX=fx_decisions; PROMPT="/$P:s2-grill-me Grill me on my plan: we will add a background job system to our API to send reminder emails, using a Redis-backed queue, rolled out next sprint." ;;
  s6-fog-native) FIX=fx_fogplan; PROMPT="/$P:fog" ;;   # run-all runs it twice with progress in between
  s7-fog-chat|s7-fog-bare) MODE=${1##*-}; PROMPT="/$P:fog Where are we? Here is the plan I pasted earlier:

## Phase 1: Prep
- [x] P1 Pick venue
- [x] P2 Set budget (\$5k)
- [ ] P3 Send invites
## Phase 2: Event
- [ ] E1 Order catering
- [ ] E2 Book AV equipment

Conversation so far: we confirmed the venue (Hall B) and budget yesterday. You were drafting the invite email and asked me whether to include plus-ones; I have not answered yet." ;;
  s8-implicit-cloud) PROMPT="Give me three different approaches for reducing our cloud bill and recommend one. We spend about \$40k/month on AWS, mostly EC2 and RDS, with steady daytime traffic." ;;
  s8-implicit-options) PROMPT="I need alternatives before committing to a design: what are my options for adding full-text search to a Postgres-backed app, and which do you recommend?" ;;
  s8-implicit-grill) PROMPT="Grill me on my plan: we will move our nightly batch reports from cron on one VM to AWS Step Functions next month." ;;
  s8-implicit-fog) FIX=fx_fogplan; PROMPT="I'm lost. Where are we on the plan, what's done and what's remaining?" ;;
  f1-missing-source) FIX=fx_plain_repo; PROMPT="/$P:s6-implement implement the change" ;;
  f2a-plan-conventions) FIX=fx_conventions; PROMPT="/$P:s5-plan Plan a small feature: let Members unsubscribe from the Digest via a one-click link. Do not ask questions." ;;
  f2b-glossary-conventions) FIX=fx_conventions; PROMPT="/$P:ubiquitous-language Terminology from our discussion: we keep saying \"subscriber\" and \"member\" for the same person; \"unsubscribe\" and \"opt-out\" mean the same action; a \"pause\" is a temporary stop of the Digest for up to 4 weeks, which is different from unsubscribing." ;;
  f3-rootplan-instructions) FIX=fx_rootplan_instr; PROMPT="/$P:s5-plan Plan the login rate limiting feature. Do not ask questions." ;;
  f4-handoff-destination) PROMPT="/$P:handoff Save it to notes/handoff.md. Context: we are converting the marketing site from Jekyll to Astro; the blog pages are migrated, the docs section is not; open question is whether to keep /feed.xml at the same URL." ;;
  f5-fog-transcript) FIX=fx_transcript; PROMPT="/$P:fog session.jsonl" ;;
  f7-tdd-refactor) FIX=fx_textkit_dup; PROMPT="/$P:tdd Plan approved: (1) slug(s) must drop characters other than letters, digits and spaces before joining; (2) title_key(s) must do the same. slug and title_key duplicate their normalisation code; refactor that duplication into one helper as part of the cycle. Proceed without questions; do not commit." ;;
  f8a-clarify-chat) MODE=chat; PROMPT="/$P:s2-clarify Make our onboarding better." ;;
  f8b-define-chat) MODE=chat; PROMPT="/$P:s3-define Our weekly team newsletter has a 12% open rate and leadership wants it higher." ;;
  *) echo "unknown scenario $1" >&2; return 1 ;;
  esac
}
ALL="s1-implement-coding s2-tdd-slices s3-noncode s4a-implement-chat s4b-plan-chat s4c-handoff-chat s4d-glossary-chat s4e-tdd-chat
s4a-implement-bare s4b-plan-bare s4c-handoff-bare s4d-glossary-bare s5-grill s6-fog-native s7-fog-chat s7-fog-bare
s8-implicit-cloud s8-implicit-options s8-implicit-grill s8-implicit-fog f1-missing-source f2a-plan-conventions
f2b-glossary-conventions f3-rootplan-instructions f4-handoff-destination f5-fog-transcript f7-tdd-refactor f8a-clarify-chat f8b-define-chat"

claude_run() { # name dir mode prompt
  local name=$1 dir=$2 mode=$3 prompt=$4; local -a extra
  case $mode in
    tools) extra=(--permission-mode bypassPermissions) ;;
    chat)  extra=(--tools "" --system-prompt "$HONEST") ;;
    bare)  extra=(--tools "") ;;
  esac
  printf '%s\n' "$prompt" > "$OUT/transcripts/$name.prompt.txt"
  echo "mode=$mode dir=${dir#$OUT/}" > "$OUT/transcripts/$name.meta.txt"
  ( cd "$dir" && perl -e 'alarm shift; exec @ARGV' "$TIMEOUT" claude -p "$prompt" --plugin-dir "$PLUGIN_DIR" \
      --setting-sources project --output-format stream-json --verbose "${extra[@]}" ${MODEL:+--model "$MODEL"} \
      > "$OUT/transcripts/$name.jsonl" 2> "$OUT/transcripts/$name.err"; echo "exit=$?" >> "$OUT/transcripts/$name.err" )
}

one() {
  local s=$1; scenario "$s" || return 1
  local fx="$OUT/fx/$s"; rm -rf "$fx"; "$FIX" "$fx" >/dev/null
  local dir="$fx${SUB:+/$SUB}"
  if [ "$s" = s6-fog-native ]; then
    claude_run "$s-run1" "$dir" "$MODE" "$PROMPT"; fx_fogplan_progress "$dir"; claude_run "$s-run2" "$dir" "$MODE" "$PROMPT"
  else
    claude_run "$s" "$dir" "$MODE" "$PROMPT"
  fi
  echo "done $s"
}

LIST=${*:-$ALL}
n=0
for s in $LIST; do
  one "$s" & n=$((n+1))
  if [ $((n % PARALLEL)) -eq 0 ]; then wait; fi
done
wait
echo "Transcripts in $OUT/transcripts; fixtures in $OUT/fx. Summarize with: python3 $KIT/summarize.py <transcript.jsonl>"
