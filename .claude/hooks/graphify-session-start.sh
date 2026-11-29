#!/usr/bin/env bash
# Keeps graphify ready at the start of every Claude Code session.
# - Cloud sessions start in a fresh container, so graphify is installed there.
#   On your own computer nothing is installed: run `pip install graphifyy` once.
# - If the knowledge graph is missing, it is rebuilt from the code (no AI cost).
export PATH="$HOME/.local/bin:$PATH"
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

if [ "$CLAUDE_CODE_REMOTE" = "true" ] && ! command -v graphify >/dev/null 2>&1; then
  if command -v uv >/dev/null 2>&1; then
    uv tool install -q graphifyy
  else
    python3 -m pip install -q --user graphifyy
  fi
fi >/dev/null 2>&1

command -v graphify >/dev/null 2>&1 || exit 0
[ -f graphify-out/graph.json ] || graphify update . >/dev/null 2>&1
exit 0
