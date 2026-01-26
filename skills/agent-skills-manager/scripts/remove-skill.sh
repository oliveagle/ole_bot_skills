#!/bin/bash
# Remove a skill from all agents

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

if [ ! -d "$SKILL_PATH" ]; then
    echo "Error: Skill '$SKILL_NAME' not found in $SKILLS_SOURCE"
    exit 1
fi

echo "Removing '$SKILL_NAME' from all agents..."
echo

# Remove symlinks from each agent
for agent_entry in "${AGENTS[@]}"; do
    IFS='|' read -r agent_name agent_dir <<< "$agent_entry"

    link_path="$agent_dir/$SKILL_NAME"

    if [ -e "$link_path" ] || [ -L "$link_path" ]; then
        rm -f "$link_path"
        echo "  ✓ $agent_name: removed symlink"
    fi
done

echo
read -p "Also remove from source directory? (y/N) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    rm -rf "$SKILL_PATH"
    echo "  ✓ Removed from source directory"
fi

echo
echo "Removal complete!"
