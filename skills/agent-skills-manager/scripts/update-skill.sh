#!/bin/bash
# Update a skill by replacing it in the source directory

set -e

SKILLS_SOURCE="$HOME/.agents/skills"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Source the agents configuration
source "$SCRIPT_DIR/agents-config.sh"

if [ -z "$1" ]; then
    echo "Usage: $0 <skill-name> [path-to-new-skill]"
    echo ""
    echo "Examples:"
    echo "  $0 notion-knowledge-capture ~/Downloads/notion-knowledge-capture"
    echo "  $0 notion-knowledge-capture  # (opens editor for manual update)"
    exit 1
fi

SKILL_NAME="$1"
SKILL_PATH="$SKILLS_SOURCE/$SKILL_NAME"

# Check if skill exists
if [ ! -d "$SKILL_PATH" ]; then
    echo "Error: Skill '$SKILL_NAME' not found in $SKILLS_SOURCE"
    exit 1
fi

if [ -n "$2" ]; then
    # Replace skill from provided path
    NEW_SKILL_PATH="$2"

    if [ ! -d "$NEW_SKILL_PATH" ]; then
        echo "Error: Source path '$NEW_SKILL_PATH' not found"
        exit 1
    fi

    echo "Updating '$SKILL_NAME' from '$NEW_SKILL_PATH'..."
    rm -rf "$SKILL_PATH"
    cp -r "$NEW_SKILL_PATH" "$SKILL_PATH"
    echo "  ✓ Skill updated in source directory"
    echo
    echo "All agent symlinks will automatically reflect the update!"
else
    # Open editor for manual update
    echo "Opening skill for manual editing: $SKILL_PATH"
    echo "Press Ctrl+D when done"
    ${EDITOR:-vi} -R "$SKILL_PATH/SKILL.md"
fi
