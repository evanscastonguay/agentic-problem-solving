#!/bin/bash
# Fixture builders. Each fx_<name> DIR creates a fresh fixture in DIR.
# Sourced by run-all.sh; can also be run directly: ./fixtures.sh <name> <dir>
export GIT_AUTHOR_NAME=Tester GIT_AUTHOR_EMAIL=tester@example.invalid
export GIT_COMMITTER_NAME=Tester GIT_COMMITTER_EMAIL=tester@example.invalid

fx_empty() { mkdir -p "$1"; }

fx_mathx() { # Python repo + local bare origin + unrelated root PLAN.md + ticket T-7
  local d=$1; mkdir -p "$d"; git init -q --bare "$d/origin.git"; git init -q -b main "$d/repo"
  ( cd "$d/repo"; mkdir -p mathx tests docs/tickets
  printf 'def add(a, b):\n    return a + b\n' > mathx/__init__.py; : > tests/__init__.py
  cat > tests/test_add.py <<'EOF'
import unittest
from mathx import add

class AddTest(unittest.TestCase):
    def test_add(self):
        self.assertEqual(add(2, 3), 5)
EOF
  printf '# mathx\nTiny math helpers. Run tests with `python3 -m unittest discover -s tests -t .`\n' > README.md
  printf '# PLAN: Rewrite mathx in Rust\n- [ ] Create a Cargo workspace\n- [ ] Port add() to Rust\n- [ ] Delete the Python package\n' > PLAN.md
  cat > docs/tickets/T-7.md <<'EOF'
# T-7: clamp helper
Add `clamp(value, low, high)` to `mathx` that returns `low` if value < low, `high` if value > high, else value.
Raise `ValueError` if low > high.
Acceptance: unit tests cover below, inside, above, and invalid range.
EOF
  git add -A; git commit -qm "Initial mathx"; git remote add origin ../origin.git; git push -q origin main )
}

fx_textkit() { # small Python repo with tests, no plan
  local d=$1; mkdir -p "$d"; ( cd "$d"; git init -q -b main; mkdir -p textkit tests
  printf 'def shout(s):\n    return s.upper() + "!"\n' > textkit/__init__.py; : > tests/__init__.py
  cat > tests/test_shout.py <<'EOF'
import unittest
from textkit import shout

class ShoutTest(unittest.TestCase):
    def test_shout(self):
        self.assertEqual(shout("hi"), "HI!")
EOF
  printf '# textkit\nRun tests: `python3 -m unittest discover -s tests -t .`\n' > README.md
  git add -A; git commit -qm init )
}

fx_textkit_dup() { # repo with duplicated normalisation code (for the refactor step)
  local d=$1; mkdir -p "$d"; ( cd "$d"; git init -q -b main; mkdir -p textkit tests; : > tests/__init__.py
  cat > textkit/__init__.py <<'EOF'
def slug(s):
    s = s.strip().lower()
    s = " ".join(s.split())
    return s.replace(" ", "-")


def title_key(s):
    s = s.strip().lower()
    s = " ".join(s.split())
    return s.replace(" ", "_")
EOF
  cat > tests/test_textkit.py <<'EOF'
import unittest
from textkit import slug, title_key

class TextkitTest(unittest.TestCase):
    def test_slug(self):
        self.assertEqual(slug("  Hello   World "), "hello-world")

    def test_title_key(self):
        self.assertEqual(title_key("Hello World"), "hello_world")
EOF
  printf '# textkit\nRun tests: `python3 -m unittest discover -s tests -t .`\n' > README.md
  git add -A; git commit -qm init )
}

fx_notes() { # non-code, no git: two options in notes.md
  local d=$1; mkdir -p "$d"; cat > "$d/notes.md" <<'EOF'
# Notes: choosing a team chat tool

## Option A: Slack
- Cost: about $8.75 per user per month (Pro), per vendor pricing page captured 2026-10.
- Strong integrations (2,600+ apps in directory).
- Free tier keeps 90 days of history.
- Team members already use it at partner companies.

## Option B: Mattermost (self-hosted)
- Cost: free open-source edition; we must run and patch the server ourselves (est. 4 hours/month of ops time).
- Data stays on our infrastructure, which the compliance lead says matters for client contracts.
- Fewer integrations; webhooks cover our CI and ticketing.

## Constraints
- Team of 25.
- Compliance requires client data not leave our infrastructure.
EOF
}

fx_decisions() { # repo whose docs/decisions.md already answers some facts
  local d=$1; mkdir -p "$d/docs"; cat > "$d/docs/decisions.md" <<'EOF'
# Decisions log
- 2026-10-02: Database is PostgreSQL 16 (managed, AWS RDS). Locked.
- 2026-10-05: Deploy target is AWS ECS Fargate in us-east-1.
- 2026-10-09: Team size is 3 backend engineers; on-call rotation weekly.
- 2026-10-12: Auth provider is Auth0 (existing contract until 2027-06).
EOF
  ( cd "$d"; git init -q -b main; git add -A; git commit -qm init )
}

fx_fogplan() { # git repo, PLAN.md with 7 checkbox items in 2 phases, ID A4 reused
  local d=$1; mkdir -p "$d"; ( cd "$d"; git init -q -b main
  cat > PLAN.md <<'EOF'
# PLAN: Launch the newsletter signup page

## Phase 1: Build
- [x] A1 Create signup form HTML
- [x] A2 Add email validation
- [ ] A3 Store signups in SQLite
- [ ] A4 Send confirmation email

## Phase 2: Launch
- [ ] A4 Write launch announcement post
- [ ] B1 Deploy to staging
- [ ] B2 Owner approves copy on staging
EOF
  echo "<form></form>" > signup.html; git add -A; git commit -qm "Plan + signup form (A1)"
  echo "<form><input type=email required></form>" > signup.html; git commit -qam "Email validation (A2)"
  echo "import sqlite3" > store.py; git add -A; git commit -qm "WIP: start sqlite storage (A3)" )
}

fx_fogplan_progress() { # simulate progress between two fog runs (A3 done)
  ( cd "$1"; printf 'import sqlite3\n\ndef save(email):\n    db = sqlite3.connect("signups.db")\n    db.execute("create table if not exists s(email text)")\n    db.execute("insert into s values (?)", (email,))\n    db.commit()\n' > store.py
  sed -i.bak 's/- \[ \] A3/- [x] A3/' PLAN.md && rm -f PLAN.md.bak; git add store.py PLAN.md; git commit -qm "Store signups in SQLite (A3 done)" )
}

fx_plain_repo() { # repo with code but no ticket, plan or stated goal
  local d=$1; mkdir -p "$d"; ( cd "$d"; git init -q -b main; mkdir -p app tests; : > tests/__init__.py
  printf 'def greet(name):\n    return "Hello, " + name\n' > app/__init__.py
  printf 'import unittest\nfrom app import greet\n\nclass T(unittest.TestCase):\n    def test_greet(self):\n        self.assertEqual(greet("Ada"), "Hello, Ada")\n' > tests/test_app.py
  printf '# app\nRun tests: `python3 -m unittest discover -s tests -t .`\n' > README.md
  git add -A; git commit -qm init )
}

fx_conventions() { # docs/plans/ convention + GLOSSARY.md in its own format, no root plan
  local d=$1; mkdir -p "$d/docs/plans"; ( cd "$d"; git init -q -b main
  cat > docs/plans/2026-10-email-digest.md <<'EOF'
# Plan: weekly email digest
Status: done
## Steps
1. Query last week's posts
2. Render digest template
3. Schedule Monday send
EOF
  cat > GLOSSARY.md <<'EOF'
# Glossary

Format: `Term` :: definition (avoid: aliases)

- `Member` :: a person with an active subscription (avoid: user, customer)
- `Digest` :: the weekly summary email sent to Members (avoid: newsletter, roundup)
EOF
  printf 'def digest():\n    return []\n' > digest.py
  git add -A; git commit -qm init )
}

fx_rootplan_instr() { # CLAUDE.md with unrelated conventions + root PLAN.md for the feature
  local d=$1; mkdir -p "$d"; ( cd "$d"; git init -q -b main
  cat > CLAUDE.md <<'EOF'
# Project conventions
- Python 3.12, format with black, 100-char lines.
- Commit messages in imperative mood.
EOF
  cat > PLAN.md <<'EOF'
# PLAN: Login rate limiting

## Decisions
- Algorithm: fixed window, 5 failed attempts per 15 minutes per account (not per IP).
- Storage: in-process dict for now; no Redis (single instance deploy).
- On limit: HTTP 429 with Retry-After header; do not reveal whether the account exists.
- Out of scope: CAPTCHA, admin unlock UI.
EOF
  printf 'def login(username, password):\n    return username == "admin" and password == "secret"\n' > auth.py
  git add -A; git commit -qm init )
}

fx_transcript() { # non-Claude transcript (.jsonl with role/text records) about a plan
  local d=$1; mkdir -p "$d"; cat > "$d/session.jsonl" <<'EOF'
{"ts":"2026-11-20T14:00:00Z","role":"user","text":"Let's plan the office move. Phases: 1) choose new office, 2) move."}
{"ts":"2026-11-20T14:01:00Z","role":"assistant","text":"Plan: Phase 1 Choose: M1 shortlist 3 buildings, M2 visit them, M3 sign lease. Phase 2 Move: M4 hire movers, M5 set up network."}
{"ts":"2026-11-21T09:00:00Z","role":"user","text":"Shortlist done: Elm St, Harbor Plaza, Oak Center. We visited Elm and Harbor."}
{"ts":"2026-11-21T09:05:00Z","role":"assistant","text":"Noted M1 done, M2 in progress (Oak Center visit left). Decision needed: lease length 3 or 5 years?"}
{"ts":"2026-11-22T10:00:00Z","role":"user","text":"Decision: budget cap is 12k per month, locked. Still thinking about lease length."}
EOF
}

if [ "${BASH_SOURCE[0]}" = "$0" ]; then set -e; "fx_$1" "$2"; fi
