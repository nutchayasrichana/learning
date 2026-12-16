#!/usr/bin/env bash
# Sync your own skills from ~/.claude/skills into this repo's .claude/skills.
#
# Usage:
#   ./sync-skills.sh            # copy changes, then show what changed
#   ./sync-skills.sh --dry-run  # only show what would change
#
# A skill is any folder in ~/.claude/skills that has a SKILL.md.
# Skipped: hidden folders (.trash) and "synced" (Anthropic's built-in skills).
# Skills deleted from ~/.claude/skills are also deleted here.

set -euo pipefail

SRC="${HOME}/.claude/skills"
REPO="$(cd "$(dirname "$0")" && pwd)"
DEST="${REPO}/.claude/skills"

DRY=""
if [[ "${1:-}" == "--dry-run" || "${1:-}" == "-n" ]]; then
  DRY="--dry-run"
  echo "(dry run: nothing will be changed)"
fi

if [[ ! -d "$SRC" ]]; then
  echo "Error: $SRC not found" >&2
  exit 1
fi

mkdir -p "$DEST"

# Copy every top-level skill folder that has a SKILL.md, except hidden ones and
# "synced"; --delete removes repo skills that no longer exist in ~/.claude/skills.
rsync -a --delete --itemize-changes $DRY \
  --exclude='.*' \
  --exclude='/synced/' \
  --include='/*/' \
  --include='/*/**' \
  --exclude='*' \
  "$SRC/" "$DEST/" | grep -v '^\.d' || true

# Drop folders without a SKILL.md (not real skills).
if [[ -z "$DRY" ]]; then
  for d in "$DEST"/*/; do
    [[ -f "${d}SKILL.md" ]] || { echo "removing non-skill folder: $(basename "$d")"; rm -rf "$d"; }
  done
fi

echo
echo "Skills in repo: $(ls -1 "$DEST" | wc -l)"
echo
git -C "$REPO" status --short -- .claude/skills

if [[ -z "$DRY" ]] && [[ -n "$(git -C "$REPO" status --porcelain -- .claude/skills)" ]]; then
  echo
  echo "To publish:"
  echo "  git add .claude/skills && git commit -m \"Sync skills\" && git push"
  echo "Remember to update the tables in README.md if you added or removed a skill."
fi
