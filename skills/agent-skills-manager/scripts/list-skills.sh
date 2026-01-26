#!/bin/bash
# List all skills and their symlink status across agents

SKILLS_SOURCE="$HOME/.agents/skills"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Source the agents configuration
source "$SCRIPT_DIR/agents-config.sh"

echo "=== Skills in $SKILLS_SOURCE ==="
echo

# Get all skills
for skill_path in "$SKILLS_SOURCE"/*; do
    if [ -d "$skill_path" ]; then
        skill_name=$(basename "$skill_path")
        echo "📦 $skill_name"

        # Check status in each agent
        for agent_entry in "${AGENTS[@]}"; do
            IFS='|' read -r agent_name agent_dir <<< "$agent_entry"
            link_path="$agent_dir/$skill_name"

            if [ -L "$link_path" ]; then
                # Check if link is valid
                if [ -e "$link_path" ]; then
                    echo "  ✓ $agent_name"
                else
                    echo "  ⚠ $agent_name (broken link)"
                fi
            elif [ -d "$link_path" ]; then
                echo "  ⚠ $agent_name (directory, not symlink)"
            else
                echo "  ✗ $agent_name (not installed)"
            fi
        done
        echo
    fi
done
