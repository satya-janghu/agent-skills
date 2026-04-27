# agent-skills

A collection of high-quality, agent-agnostic skills for AI coding assistants. Every skill in this repo follows the [open agent skills](https://github.com/vercel-labs/skills) format and can be installed into Claude Code, Cursor, Codex, OpenCode, Continue, Windsurf, and 40+ other agents using a single command.

## Available skills

| Skill | What it does |
|---|---|
| [grill-me](skills/grill-me) | Interviews the user relentlessly to expand context and surface intent, constraints, hidden assumptions, and unstated alternatives. Cross-domain: coding, marketing, personal branding, SOPs, systems thinking, process design, and tough business decisions. |

More skills will be added over time.

## Install

All skills install via the universal [`skills`](https://github.com/vercel-labs/skills) CLI:

```bash
# Install a specific skill
npx skills@latest add satya-janghu/agent-skills/skills/grill-me

# Install all skills in this repo
npx skills@latest add satya-janghu/agent-skills --skill '*'

# List available skills without installing
npx skills@latest add satya-janghu/agent-skills --list
```

The CLI prompts you for which AI agent to install into and whether to install project-locally or user-globally. See each skill's `README.md` for skill-specific options.

### Quick install for Claude Code users

```bash
# Global install of grill-me (skill available in every project)
npx skills@latest add satya-janghu/agent-skills/skills/grill-me -g -a claude-code -y
```

### Manual install

If you prefer not to use the `skills` CLI, every skill in this repo is a self-contained directory under `skills/` containing a `SKILL.md` file. Copy or symlink the directory into your agent's skill location and the agent will pick it up. See each skill's `README.md` for the per-agent path.

## Repo layout

```
agent-skills/
├── README.md                this file
├── LICENSE                  MIT
└── skills/
    └── <skill-name>/
        ├── SKILL.md         the skill itself (YAML frontmatter + instructions)
        └── README.md        per-skill docs and install instructions
```

This layout matches the convention used by [`vercel-labs/agent-skills`](https://github.com/vercel-labs/agent-skills) — meaning the `skills` CLI's `--list`, `--skill <name>`, and `--all` flags all work out of the box without any additional configuration.

## Updating

To pull the latest version of a skill you've installed:

```bash
npx skills@latest update grill-me
```

## Contributing a skill

This is a personal collection, but PRs are welcome. To add a new skill:

1. Create `skills/<skill-name>/SKILL.md` with YAML frontmatter (`name`, `description`) and the skill body.
2. Add a `skills/<skill-name>/README.md` with a one-paragraph summary, the install command, and usage notes.
3. Add a row to the table in this README.

Keep skills agent-agnostic — if your skill depends on Claude-Code-specific tooling, document it clearly so users on other agents know what to adapt.

## License

MIT — see [LICENSE](LICENSE).
