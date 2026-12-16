#!/usr/bin/env bash
# Copies skills from skills/beta/ into your agent's skills directory. Safe to re-run.
# Usage: scripts/install.sh [--target antigravity|claude] [skill ...]
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
BETA_DIR="$ROOT_DIR/skills/beta"
DEST="${SKILLS_DIR:-$HOME/.gemini/antigravity/skills}"

skills=()
while [ $# -gt 0 ]; do
  case "$1" in
    --target)
      shift
      [ $# -gt 0 ] || { echo "missing value for --target (use: antigravity | claude)"; exit 1; }
      case "$1" in
        antigravity) DEST="$HOME/.gemini/antigravity/skills" ;;
        claude)      DEST="$HOME/.claude/skills" ;;
        *)           echo "unknown target: $1 (use: antigravity | claude)"; exit 1 ;;
      esac
      ;;
    -h|--help)
      echo "Usage: scripts/install.sh [--target antigravity|claude] [skill ...]"
      echo "Default destination: \$SKILLS_DIR or ~/.gemini/antigravity/skills"
      exit 0
      ;;
    *)
      skills+=("$1")
      ;;
  esac
  shift
done

if [ ${#skills[@]} -eq 0 ]; then
  for dir in "$BETA_DIR"/*/; do
    [ -d "$dir" ] && skills+=("$(basename "$dir")")
  done
fi

if [ ${#skills[@]} -eq 0 ]; then
  echo "no skills found in $BETA_DIR yet"
  exit 0
fi

mkdir -p "$DEST"
for s in "${skills[@]}"; do
  [ -d "$BETA_DIR/$s" ] || { echo "no skill named $s"; exit 1; }
  rsync -a --exclude node_modules --exclude .git "$BETA_DIR/$s/" "$DEST/$s/"
  echo "installed $s -> $DEST/$s"
  if [ -x "$DEST/$s/scripts/setup.sh" ]; then
    "$DEST/$s/scripts/setup.sh"
  fi
done

echo "done: skills installed to $DEST"
