#!/usr/bin/env bash
# Copy the add-on skills into a career-ops checkout.
# Usage: bash install.sh /path/to/career-ops
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)/skills"
DEST="${1:-.}"
if [[ ! -d "$DEST/modes" ]]; then
  echo "Not a career-ops folder: $DEST (no modes/ directory)" >&2
  exit 1
fi
mkdir -p "$DEST/.claude/skills"
for s in "$SRC"/*/; do
  name="$(basename "$s")"
  rm -rf "$DEST/.claude/skills/$name"
  cp -R "$s" "$DEST/.claude/skills/$name"
  echo "Installed /$name"
done
chmod +x "$DEST/.claude/skills/scheduled-run/scripts/"*.sh 2>/dev/null || true
echo "Done. Restart Claude Code in $DEST to pick up the skills."
