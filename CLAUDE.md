# CLAUDE.md

Project memory for Claude Code sessions inside `agent-skills/`. Read this before making changes.

## What this repo is

A monorepo of agent-agnostic skills for AI coding assistants. Every skill in `skills/<name>/` ships via the universal [`skills`](https://github.com/vercel-labs/skills) CLI to Claude Code, Cursor, Codex, OpenCode, Continue, Windsurf, and 40+ other agents.

Public URL: https://github.com/satya-janghu/agent-skills

## Layout

```
agent-skills/
├── README.md                index of skills + install commands
├── LICENSE                  MIT
├── CONTRIBUTING.md          how to add or modify a skill
├── CHANGELOG.md             append-only history of skill changes
├── CLAUDE.md                this file
├── Makefile                 thin wrappers around scripts/
├── scripts/
│   ├── new-skill.sh         scaffold a new skill from templates
│   ├── validate.sh          check every skill is well-formed
│   └── sync-live.sh         copy a skill into ~/.agents/skills/ for testing
├── templates/
│   ├── SKILL.template.md    starter SKILL.md
│   ├── README.template.md   starter per-skill README
│   └── guide.template.md    starter long-form guide
├── guides/                  long-form, tutorial-style per-skill walkthroughs
│   ├── README.md            index
│   └── <skill>.md           one per skill
└── skills/
    └── <skill>/
        ├── SKILL.md         the skill (YAML frontmatter + instructions)
        └── README.md        install + brief usage
```

## Conventions

### SKILL.md frontmatter

Required fields:

```yaml
---
name: <kebab-case-name>           # must match the skill's directory name
description: <one paragraph>      # leads with "Use when…", includes trigger keywords
---
```

The `description` is what an agent reads to decide whether to invoke. Lead with intent, list trigger phrases, and end with the domains it covers. Keep it under ~250 chars where possible, but readability beats brevity.

### What goes in SKILL.md vs. README.md vs. guide

- **SKILL.md** — instructions the *agent* reads. No marketing, no install commands. Speak to the agent in second person ("Your job is to…", "Ask one question at a time"). This file is loaded into the agent's context every time the skill activates, so keep it lean.
- **skills/`<name>`/README.md** — instructions the *human* reads while installing. Install command, brief usage, design notes. Stays close to the skill so it gets cloned with it.
- **guides/`<name>`.md** — long-form walkthrough. Real examples, multiple use cases, pitfalls, when not to use the skill. Optional but recommended.

### No author/creator references

Skills in this repo are not attributed to any individual in their content. Discuss what the skill does, not who wrote it.

### No emoji in skill content

Unless the skill itself is about something requiring emoji (e.g., a chat-message-formatting skill). Default: no emoji in `SKILL.md`, `README.md`, or guides.

## Common workflows

### Add a new skill

```bash
make new SKILL=my-skill DESC="Use when... <description>"
```

This scaffolds:
- `skills/my-skill/SKILL.md` (frontmatter pre-filled)
- `skills/my-skill/README.md`
- `guides/my-skill.md`

Edit the three files, then:

```bash
make validate           # confirms frontmatter is correct
make sync SKILL=my-skill  # copies to ~/.agents/skills/ for live testing in Claude Code
```

When happy, commit and push. The skill is immediately installable via `npx skills@latest add satya-janghu/agent-skills/skills/my-skill`.

### Modify an existing skill

1. Edit `skills/<name>/SKILL.md`.
2. `make sync SKILL=<name>` to test the new version live in your current Claude Code session (you may need to start a fresh session for skill changes to take effect).
3. Update `guides/<name>.md` if behavior changed.
4. Add an entry to `CHANGELOG.md`.
5. Commit.

### Remove a skill

```bash
git rm -r skills/<name> guides/<name>.md
```

Then update the table in `README.md` and add a `Removed` entry to `CHANGELOG.md`.

## Validation rules

`scripts/validate.sh` enforces:

1. Every directory under `skills/` has a `SKILL.md`.
2. Every `SKILL.md` has YAML frontmatter with non-empty `name` and `description`.
3. The `name` field matches the directory name.
4. No `SKILL.md` mentions "Claude" by name as the only supported agent (skills should be agent-agnostic; mention multiple agents or none).

CI is wired to run `make validate` on every push.

## Publishing

There is no separate publish step. The repo *is* the registry.

- Pushing to `main` makes the latest version of every skill installable via `npx skills@latest add ...`.
- End-users get updates by running `npx skills update <skill>`.
- For breaking changes, add a note to `CHANGELOG.md` so users know what to re-read before pulling.

## What NOT to do

- **Don't add CI/build dependencies.** Skills are markdown; the harness is bash. Keep it dependency-free.
- **Don't make skills agent-specific** unless absolutely necessary. If you must, document the limitation prominently in the skill's `README.md`.
- **Don't write a SKILL.md that exceeds ~200 lines.** If you need more content, move it into `guides/<name>.md` and have the skill reference the guide.
- **Don't commit `.grill/` directories** or other agent-generated artifacts (already in `.gitignore`).
