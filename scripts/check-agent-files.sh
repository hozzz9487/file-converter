#!/bin/sh
# Mechanical guard for agent instruction files. Read-only; exits 1 on failure.
# Checks: AGENTS.md stays short, CLAUDE.md stays a one-line adapter,
# and no credential-like strings enter the instruction files.
set -u
FAIL=0

if [ -f AGENTS.md ]; then
  LINES=$(wc -l < AGENTS.md | tr -d ' ')
  echo "AGENTS.md: $LINES lines (limit 200)"
  [ "$LINES" -gt 200 ] && { echo "FAIL: AGENTS.md too long; move detail to docs/"; FAIL=1; }
else
  echo "FAIL: AGENTS.md missing"; FAIL=1
fi

if [ -f CLAUDE.md ]; then
  if [ "$(cat CLAUDE.md)" = "@AGENTS.md" ]; then
    echo "CLAUDE.md: thin adapter OK"
  else
    echo "FAIL: CLAUDE.md must contain only @AGENTS.md (no duplicated rules)"; FAIL=1
  fi
fi

HITS=$(grep -rInE '(api[_-]?key|secret|password|token)[[:space:]]*[:=][[:space:]]*["'"'"'][A-Za-z0-9_\-]{16,}' \
  AGENTS.md CLAUDE.md docs/decisions docs/harness-tests 2>/dev/null || true)
if [ -n "$HITS" ]; then
  echo "FAIL: credential-like string in instruction files (locations only):"
  echo "$HITS" | cut -d: -f1,2 | sed 's/^/  /'
  FAIL=1
else
  echo "No credential-like strings in instruction files"
fi

[ "$FAIL" -eq 0 ] && echo "Result: pass" || echo "Result: fail"
exit "$FAIL"
