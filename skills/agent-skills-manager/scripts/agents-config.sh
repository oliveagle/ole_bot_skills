#!/bin/bash
# Agent configuration - defines all supported agents and their skill directories

# Format: "Agent Name|/path/to/skills/directory"
AGENTS=(
    "Claude Code|$HOME/.claude/skills"
    "Cursor|$HOME/.cursor/skills"
    "Gemini CLI|$HOME/.gemini/skills"
    "Goose|$HOME/.config/goose/skills"
    "Kilo Code|$HOME/.kilocode/skills"
    "Kiro CLI|$HOME/.kiro/skills"
    "OpenCode|$HOME/.config/opencode/skills"
    "Qoder|$HOME/.qoder/skills"
    "Trae|$HOME/.trae/skills"
)

# Get agent directory by name
get_agent_dir() {
    local agent_name="$1"
    for agent_entry in "${AGENTS[@]}"; do
        IFS='|' read -r name dir <<< "$agent_entry"
        if [ "$name" = "$agent_name" ]; then
            echo "$dir"
            return 0
        fi
    done
    return 1
}

# List all agent names
list_agent_names() {
    for agent_entry in "${AGENTS[@]}"; do
        IFS='|' read -r name dir <<< "$agent_entry"
        echo "$name"
    done
}
