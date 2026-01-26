---
name: agent-skills-manager
description: Manages and synchronizes skills across multiple AI coding agents (Claude Code, Cursor, Gemini, Goose, Kilo Code, Kiro, OpenCode, Qoder, Trae, etc.). Uses a centralized source directory at ~/.agents/skills/ with symbolic links to all agents for unified skill management. Use when installing, updating, or removing skills across multiple agents, or when setting up a new agent environment.
---

# Agent Skills Manager

Centralized skill management system for multiple AI coding agents. All skills are stored in `~/.agents/skills/` as the source of truth, with symbolic links to individual agent skill directories.

## Quick Start

```bash
# Install a skill to all agents
scripts/install-skill.sh /path/to/skill

# Update a skill across all agents
scripts/update-skill.sh skill-name

# Remove a skill from all agents
scripts/remove-skill.sh skill-name

# List all installed skills
scripts/list-skills.sh

# Sync all agents (repair/restore symlinks)
scripts/sync-all.sh
```

## Architecture

```
~/.agents/skills/           # Source directory (master copies)
├── skill-1/
├── skill-2/
└── skill-3/

~/.claude/skills/           # Agent directories (symlinks)
├── skill-1 -> ../../../.agents/skills/skill-1
├── skill-2 -> ../../../.agents/skills/skill-2
└── skill-3 -> ../../../.agents/skills/skill-3

~/.cursor/skills/           # Other agents follow same pattern
~/.gemini/skills/
~/.kilocode/skills/
~/.kiro/skills/
~/.qoder/skills/
~/.trae/skills/
~/.config/goose/skills/
~/.config/opencode/skills/
```

## Supported Agents

| Agent | Skills Directory |
|-------|------------------|
| Claude Code | `~/.claude/skills/` |
| Cursor | `~/.cursor/skills/` |
| Gemini CLI | `~/.gemini/skills/` |
| Goose | `~/.config/goose/skills/` |
| Kilo Code | `~/.kilocode/skills/` |
| Kiro CLI | `~/.kiro/skills/` |
| OpenCode | `~/.config/opencode/skills/` |
| Qoder | `~/.qoder/skills/` |
| Trae | `~/.trae/skills/` |

## Installation Workflow

When adding a new skill:

1. **Copy to source**: `cp -r /path/to/skill ~/.agents/skills/`
2. **Create symlinks**: Run `scripts/install-skill.sh skill-name`
3. **Verify**: Check that symlink exists in each agent's skills directory

## Script Usage

### install-skill.sh

Creates symbolic links for a skill across all agents:

```bash
scripts/install-skill.sh <skill-name>
```

Example:
```bash
scripts/install-skill.sh notion-knowledge-capture
```

### update-skill.sh

Updates a skill by replacing it in the source directory (symlinks auto-update):

```bash
scripts/update-skill.sh <skill-name> <path-to-new-skill>
```

### remove-skill.sh

Removes a skill from all agents:

```bash
scripts/remove-skill.sh <skill-name>
```

### list-skills.sh

Lists all skills in the source directory and their agent symlink status:

```bash
scripts/list-skills.sh
```

### sync-all.sh

Repairs broken symlinks and ensures all agents have links to source skills:

```bash
scripts/sync-all.sh
```

## Adding New Agents

To add support for a new agent:

1. Add agent to `AGENTS` array in scripts
2. Specify the agent's skills directory path
3. Run `scripts/sync-all.sh` to create symlinks

## Best Practices

1. **Always edit in source**: Make changes to skills in `~/.agents/skills/`, never in agent directories
2. **Use symlinks, not copies**: Symlinks ensure single source of truth
3. **Test after changes**: Verify skill loads correctly in each agent
4. **Version control**: Consider putting `~/.agents/skills/` under git
5. **Backup before bulk operations**: Use `scripts/backup-skills.sh` before major changes

## Troubleshooting

**Broken symlinks**: Run `scripts/sync-all.sh` to repair

**Skill not loading**: Check symlink exists and points to valid directory

**Permission issues**: Ensure source directory is readable

**Agent-specific issues**: Some agents may require skill format adjustments
