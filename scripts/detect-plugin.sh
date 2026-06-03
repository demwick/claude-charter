#!/usr/bin/env bash
#
# Detect whether the software-engineer engine is installed alongside
# this claude-charter workspace. Prints a single line:
#
#   plugin=se version=<version>   (if detected via .se/state.json)
#   plugin=se version=unknown     (if .se/ exists without state)
#   plugin=none                   (if no engine signature found)
#
# Exit code:
#   0 — engine detected
#   1 — no engine detected

set -u

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ -f "$REPO_ROOT/.se/state.json" ]]; then
  if command -v jq >/dev/null 2>&1; then
    version=$(jq -r '.schema_version // "unknown"' "$REPO_ROOT/.se/state.json" 2>/dev/null)
  else
    version="unknown"
  fi
  printf 'plugin=se version=%s\n' "$version"
  exit 0
fi

if [[ -d "$REPO_ROOT/.se" ]]; then
  printf 'plugin=se version=unknown\n'
  exit 0
fi

printf 'plugin=none\n'
exit 1
