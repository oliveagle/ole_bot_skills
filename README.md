# Agents Skills Hub

Centralized skills repository for all AI coding agents. All skills are stored here as the source of truth, with symbolic links to individual agent skill directories.

## Architecture

```
~/.agents/
└── skills/              # Source directory (master copies)
    ├── agent-skills-manager/    # Skill management toolkit
    ├── notion-knowledge-capture/
    ├── notion-meeting-intelligence/
    └── ...

~/.claude/skills/        # Agent directories (symlinks → ../.agents/skills/)
~/.cursor/skills/        # All agents link to the same source
~/.gemini/skills/
~/.kilocode/skills/
~/.kiro/skills/
~/.qoder/skills/
~/.trae/skills/
~/.config/goose/skills/
~/.config/opencode/skills/
```

## Philosophy

**Single Source of Truth:** Store skills once in `~/.agents/skills/`, reference everywhere via symlinks.

Benefits:
- **Effortless updates:** Edit once, all agents see changes instantly
- **Consistency:** All agents have identical skill versions
- **Easy onboarding:** New agent? Just create symlinks to existing skills
- **Disk efficient:** No duplicate copies across agents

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

## Usage

### Adding a New Skill

**Method 1: Using npx skills (recommended for GitHub skills)**

```bash
# Directly install from GitHub to all agents
npx skills add https://github.com/vercel-labs/agent-skills --skill vercel-react-best-practices

# Install multiple skills at once
npx skills add https://github.com/user/repo --skill skill-name
```

The `npx skills` command automatically installs the skill to all available agents on your system.

**Method 2: Manual installation**

```bash
# 1. Copy skill to source directory
cp -r /path/to/skill ~/.agents/skills/

# 2. Install to all agents (creates symlinks)
~/.agents/skills/agent-skills-manager/scripts/install-skill.sh skill-name
```

### Managing Skills

```bash
# List all skills and their status
~/.agents/skills/agent-skills-manager/scripts/list-skills.sh

# Update a skill
~/.agents/skills/agent-skills-manager/scripts/update-skill.sh skill-name /path/to/new-version

# Remove a skill
~/.agents/skills/agent-skills-manager/scripts/remove-skill.sh skill-name

# Sync/repair all symlinks
~/.agents/skills/agent-skills-manager/scripts/sync-all.sh
```

### Adding a New Agent

When adding support for a new AI coding agent:

1. Add to `~/.agents/skills/agent-skills-manager/scripts/agents-config.sh`:

```bash
AGENTS=(
    "Existing Agent|$HOME/.existing/skills"
    "New Agent|$HOME/.new-agent/skills"  # Add this line
)
```

2. Run sync to create symlinks:

```bash
~/.agents/skills/agent-skills-manager/scripts/sync-all.sh
```

## Skill Structure

Each skill is a self-contained directory with:

```
skill-name/
├── SKILL.md          # Required: skill metadata and instructions
├── scripts/          # Optional: executable scripts
├── references/       # Optional: documentation for loading as needed
└── assets/           # Optional: templates, images, output files
```

See `agent-skills-manager` for a complete example.

## Best Practices

1. **Always edit in source:** Make changes in `~/.agents/skills/`, never in agent directories
2. **Test before syncing:** Verify skill works in at least one agent before running sync-all
3. **Version control:** Consider putting `~/.agents/skills/` under git
4. **Document dependencies:** If a skill requires external tools, note it in SKILL.md

## Why This Works

Traditional approach (copies):
```
Edit skill → Copy to 9 agent directories → 9x disk space → Updates are painful
```

Symlink approach (this):
```
Edit skill in ~/.agents/skills/ → All 9 agents see it instantly → Zero duplication
```

---

**Made with** ❤️ **for the AI coding agent ecosystem**
