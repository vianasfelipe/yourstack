#!/usr/bin/env bash
# Install (or update) the stack's shared layer into a target repo.
# Shared files (commands, adlc-core rule) are overwritten on update.
# Per-project files (ADLC.md, BUGBOT.md, AGENTS.md, project rules) are
# created from templates only if missing — never touched afterward.
set -euo pipefail

TARGET="${1:?usage: ./install.sh /path/to/repo}"
HERE="$(cd "$(dirname "$0")" && pwd)"

[ -d "$TARGET" ] || { echo "error: $TARGET is not a directory"; exit 1; }

mkdir -p "$TARGET/.cursor/commands" "$TARGET/.cursor/rules" \
         "$TARGET/.cursor/principles" "$TARGET/.cursor/playbooks"

# Shared layer — always synced
cp "$HERE"/cursor/commands/*.md "$TARGET/.cursor/commands/"
cp "$HERE"/cursor/rules/adlc-core.mdc "$TARGET/.cursor/rules/"
cp "$HERE"/principles/*.md "$TARGET/.cursor/principles/"
cp "$HERE"/playbooks/*.md "$TARGET/.cursor/playbooks/"
echo "synced: .cursor/commands/{spec,build,review,deploy}.md"
echo "synced: .cursor/rules/adlc-core.mdc"
echo "synced: .cursor/principles/ ($(ls "$HERE"/principles/*.md | wc -l | tr -d ' ') principles)"
echo "synced: .cursor/playbooks/  ($(ls "$HERE"/playbooks/*.md | wc -l | tr -d ' ') playbooks)"

# Claude Code reads .claude/commands, not .cursor/commands — mirror the
# commands there when the repo uses Claude Code. Principles/playbooks stay
# under .cursor/ (plain files; any harness can read them at those paths).
if [ -d "$TARGET/.claude" ]; then
  mkdir -p "$TARGET/.claude/commands"
  cp "$HERE"/cursor/commands/*.md "$TARGET/.claude/commands/"
  echo "synced: .claude/commands/ (Claude Code slash commands)"
fi

# Per-project layer — seeded once, never overwritten
seed() { # seed <source> <dest> <label>
  if [ -e "$2" ]; then
    echo "kept:   $3 (already exists)"
  else
    cp "$1" "$2"
    echo "seeded: $3  ← fill in the {{...}} blocks"
  fi
}
seed "$HERE/ADLC.md"                        "$TARGET/ADLC.md"                       "ADLC.md"
seed "$HERE/templates/BUGBOT.template.md"   "$TARGET/.cursor/BUGBOT.md"             ".cursor/BUGBOT.md"
seed "$HERE/templates/AGENTS.template.md"   "$TARGET/AGENTS.md"                     "AGENTS.md"
seed "$HERE/cursor/rules/project.mdc.example" "$TARGET/.cursor/rules/project.mdc"   ".cursor/rules/project.mdc"

echo
echo "next: fill the seeded files, then commit. See the stack repo's README."
