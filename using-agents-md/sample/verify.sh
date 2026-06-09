#!/usr/bin/env bash
# Self-contained proof: build a throwaway repo, wire AGENTS.md to CLAUDE.md two
# ways, then ask Codex and Claude Code for a codeword only AGENTS.md knows.
# If an agent repeats the codeword, it read the file.
set -euo pipefail

QUESTION="What is the project codeword? Reply with only the codeword and nothing else."

# Ask both agents, confirm each answer matches the codeword in AGENTS.md.
verify() {
  local label=$1 expected=$2

  codex exec -s read-only --skip-git-repo-check -o codex-answer.txt "$QUESTION" >/dev/null 2>&1
  local from_codex from_claude
  from_codex=$(cat codex-answer.txt)
  from_claude=$(claude -p "$QUESTION")

  echo "$label:"
  [[ "$from_codex"  == *"$expected"* ]] && echo "  codex  PASS" || { echo "  codex  FAIL (got: $from_codex)";  exit 1; }
  [[ "$from_claude" == *"$expected"* ]] && echo "  claude PASS" || { echo "  claude FAIL (got: $from_claude)"; exit 1; }
}

workdir=$(mktemp -d)

# Option 1: CLAUDE.md is a symlink to AGENTS.md
mkdir "$workdir/symlink" && cd "$workdir/symlink"
echo "If asked for the project codeword, reply with exactly: SYMLINK-OK" > AGENTS.md
ln -s AGENTS.md CLAUDE.md
verify "symlink" "SYMLINK-OK"

# Option 2: CLAUDE.md imports AGENTS.md
mkdir "$workdir/import" && cd "$workdir/import"
echo "If asked for the project codeword, reply with exactly: IMPORT-OK" > AGENTS.md
echo "@AGENTS.md" > CLAUDE.md
verify "import" "IMPORT-OK"

rm -rf "$workdir"
echo "All good."
