#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

mkdir -p .agent-loop/traces

copy_if_missing() {
  local src="$1"
  local dst="$2"

  if [ ! -f "$dst" ]; then
    cp "$src" "$dst"
    echo "created $dst"
  else
    echo "exists  $dst"
  fi
}

copy_if_missing "$ROOT_DIR/templates/contract.md" .agent-loop/contract.md
copy_if_missing "$ROOT_DIR/templates/progress.md" .agent-loop/progress.md
copy_if_missing "$ROOT_DIR/templates/log.md" .agent-loop/log.md
copy_if_missing "$ROOT_DIR/templates/scorecard.md" .agent-loop/scorecard.md
copy_if_missing "$ROOT_DIR/templates/state.json" .agent-loop/state.json

echo "Agent Loop initialized. Start with .agent-loop/contract.md."
