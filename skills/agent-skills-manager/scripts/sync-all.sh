#!/bin/bash
# Sync all skills to all agents (repair broken symlinks, create missing ones)

set -e

SKILLS_SOURCE="$HOME/.agents/skills"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Source the agents configuration
source "$SCRIPT_DIR/agents-config.sh"

echo "=== Syncing skills to all agents ==="
echo

# Get all skills in source
for skill_path in "$SKILLS_SOURCE"/*; do
    if [ -d "$skill_path" ]; then
        skill_name=$(basename "$skill_path")
        echo "Syncing: $skill_name"

        # Create/update symlink for each agent
        for agent_entry in "${AGENTS[@]}"; do
            IFS='|' read -r agent_name agent_dir <<< "$agent_entry"

            # Create agent directory if it doesn't exist
            mkdir -p "$agent_dir"

            link_path="$agent_dir/$skill_name"

            # Calculate relative path for symlink based on agent directory location
            case "$agent_dir" in
                */.claude/*|*/.cursor/*) relative_path="../../.agents/skills/$skill_name" ;;
                */.config/*) relative_path="../../../.agents/skills/$skill_name" ;;
                *) relative_path="../../.agents/skills/$skill_name" ;;
            esac

            # Remove broken or existing link
            if [ -L "$link_path" ] && [ ! -e "$link_path" ]; then
                echo "  ⚠ $agent_name: removing broken link"
                rm -f "$link_path"
            fi

            # Create symlink if it doesn't exist
            if [ ! -e "$link_path" ]; then
                ln -s "$relative_path" "$link_path"
                echo "  ✓ $agent_name: created link"
            elif [ -L "$link_path" ]; then
                echo "  ✓ $agent_name: already linked"
            fi
        done
        echo
    fi
done

echo "Sync complete!"
