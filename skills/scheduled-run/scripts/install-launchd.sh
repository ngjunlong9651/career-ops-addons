#!/usr/bin/env bash
# Install (or remove) a daily macOS launchd job that runs:
#   claude -p "/scheduled-run unattended"
# inside your career-ops folder.
#
# Usage (run from the career-ops folder):
#   bash .claude/skills/scheduled-run/scripts/install-launchd.sh 09:00
#   bash .claude/skills/scheduled-run/scripts/install-launchd.sh --remove
#
# The headless run gets ONLY these tools (no browser, no sending email):
#   Read, Write, Edit, Glob, Grep, WebFetch, Skill, ToolSearch,
#   Bash(node *), Bash(python3 *), Bash(ls *), Bash(mkdir *),
#   Gmail: search_threads, get_thread, list_drafts, create_draft
#   Calendar: list_events, search_events, get_event, create_event (confirmed interviews only)
set -euo pipefail

LABEL="com.career-ops.scheduled-run"
PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"

if [[ "${1:-}" == "--remove" ]]; then
  launchctl bootout "gui/$(id -u)" "$PLIST" 2>/dev/null || true
  rm -f "$PLIST"
  echo "Removed $LABEL"
  exit 0
fi

TIME="${1:-09:00}"
if ! [[ "$TIME" =~ ^([01][0-9]|2[0-3]):([0-5][0-9])$ ]]; then
  echo "Give a time as HH:MM, for example 09:00" >&2
  exit 1
fi
HOUR=$((10#${TIME%%:*}))
MIN=$((10#${TIME##*:}))

REPO="$(pwd)"
if [[ ! -f "$REPO/cv.md" || ! -d "$REPO/modes" ]]; then
  echo "Run this from your career-ops folder (cv.md and modes/ not found here)." >&2
  exit 1
fi

CLAUDE_BIN="$(command -v claude || true)"
if [[ -z "$CLAUDE_BIN" ]]; then
  echo "claude not found on PATH." >&2
  exit 1
fi

mkdir -p "$REPO/batch/nightly" "$HOME/Library/LaunchAgents"

ALLOWED='Read Write Edit Glob Grep WebFetch Skill ToolSearch Bash(node *) Bash(python3 *) Bash(ls *) Bash(mkdir *) mcp__claude_ai_Gmail__search_threads mcp__claude_ai_Gmail__get_thread mcp__claude_ai_Gmail__list_drafts mcp__claude_ai_Gmail__create_draft mcp__claude_ai_Google_Calendar__list_events mcp__claude_ai_Google_Calendar__search_events mcp__claude_ai_Google_Calendar__get_event mcp__claude_ai_Google_Calendar__create_event'

xml_escape() { sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g'; }
REPO_X="$(printf '%s' "$REPO" | xml_escape)"
CLAUDE_X="$(printf '%s' "$CLAUDE_BIN" | xml_escape)"
ALLOWED_X="$(printf '%s' "$ALLOWED" | xml_escape)"

cat > "$PLIST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>$LABEL</string>
  <key>WorkingDirectory</key><string>$REPO_X</string>
  <key>ProgramArguments</key>
  <array>
    <string>$CLAUDE_X</string>
    <string>-p</string>
    <string>/scheduled-run unattended</string>
    <string>--allowedTools</string>
    <string>$ALLOWED_X</string>
  </array>
  <key>EnvironmentVariables</key>
  <dict><key>PATH</key><string>/usr/local/bin:/opt/homebrew/bin:$HOME/.local/bin:/usr/bin:/bin</string></dict>
  <key>StartCalendarInterval</key>
  <dict><key>Hour</key><integer>$HOUR</integer><key>Minute</key><integer>$MIN</integer></dict>
  <key>StandardOutPath</key><string>$REPO_X/batch/nightly/launchd-out.log</string>
  <key>StandardErrorPath</key><string>$REPO_X/batch/nightly/launchd-err.log</string>
</dict>
</plist>
EOF

launchctl bootout "gui/$(id -u)" "$PLIST" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$PLIST"
echo "Installed $LABEL: daily at $TIME in $REPO"
echo "Logs: $REPO/batch/nightly/launchd-out.log"
