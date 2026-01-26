#!/bin/bash
# Install a skill to all agents by creating symbolic links

set -e

SKILLS_SOURCE="$HOME/.agents/skills"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Source the agents configuration
source "$SCRIPT_DIR/agents-config.sh"

if [ -z "$1" ]; then
    echo "Usage: $0 <skill-name>"
    echo "Example: $0 notion-knowledge-capture"
    exit 1
fi

SKILL_NAME="$1"
SKILL_PATH="$SKILLS_SOURCE/$SKILL_NAME"

# Check if skill exists in source
if [ ! -d "$SKILL_PATH" ]; then
    echo "Error: Skill '$SKILL_NAME' not found in $SKILLS_SOURCE"
    echo "Available skills:"
    ls -1 "$SKILLS_SOURCE" 2>/dev/null || echo "  (none)"
    exit 1
fi

echo "Installing '$SKILL_NAME' to all agents..."
echo

# Create symlinks for each agent
for agent_entry in "${AGENTS[@]}"; do
    IFS='|' read -r agent_name agent_dir <<< "$agent_entry"

    # Create agent directory if it doesn't exist
    mkdir -p "$agent_dir"

    link_path="$agent_dir/$SKILL_NAME"

    # Calculate relative path for symlink based on agent directory location
    case "$agent_dir" in
        */.claude/*|*/.cursor/*) relative_path="../../.agents/skills/$SKILL_NAME" ;;
        */.config/*) relative_path="../../../.agents/skills/$SKILL_NAME" ;;
        *) relative_path="../../.agents/skills/$SKILL_NAME" ;;
    esac

    # Remove existing link or directory if present
    if [ -e "$link_path" ] || [ -L "$link_path" ]; then
        rm -rf "$link_path"
    fi

    # Create symbolic link
    ln -s "$relative_path" "$link_path"
    echo "  ✓ $agent_name: $link_path -> $relative_path"
done

echo
echo "Installation complete!"
