#!/bin/bash

# Claude Docs Toolkit Installer
# Usage: ./install.sh [target-directory]

set -e

TARGET_DIR="${1:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "╔══════════════════════════════════════════════════════════════════╗"
echo "║  Claude Docs Toolkit Installer                                    ║"
echo "╚══════════════════════════════════════════════════════════════════╝"
echo ""

# Validate target directory
if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: Target directory '$TARGET_DIR' does not exist."
    exit 1
fi

TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"
echo "Target: $TARGET_DIR"
echo ""

# Create .claude/commands directory
COMMANDS_DIR="$TARGET_DIR/.claude/commands"
if [ -d "$COMMANDS_DIR" ]; then
    echo "⚠️  .claude/commands already exists. Backing up to .claude/commands.bak"
    mv "$COMMANDS_DIR" "$COMMANDS_DIR.bak.$(date +%s)"
fi

mkdir -p "$COMMANDS_DIR"

# Copy all skills
echo "Installing documentation skills..."
cp "$SCRIPT_DIR/.claude/commands/"*.md "$COMMANDS_DIR/"

# Count installed skills
SKILL_COUNT=$(ls -1 "$COMMANDS_DIR"/*.md 2>/dev/null | wc -l | tr -d ' ')

echo ""
echo "╔══════════════════════════════════════════════════════════════════╗"
echo "║  Installation Complete                                            ║"
echo "╠══════════════════════════════════════════════════════════════════╣"
echo "║  Installed: $SKILL_COUNT skills                                            ║"
echo "║  Location: .claude/commands/                                      ║"
echo "╠══════════════════════════════════════════════════════════════════╣"
echo "║  Next Steps:                                                      ║"
echo "║  1. cd $TARGET_DIR"
echo "║  2. claude /init-docs                                             ║"
echo "╚══════════════════════════════════════════════════════════════════╝"
