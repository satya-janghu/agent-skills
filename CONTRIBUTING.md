# Contributing

Thanks for considering a contribution. This repo is a personal collection of skills, but PRs that fit the spirit of the repo are welcome.

## What belongs here

Skills that are:

- **Agent-agnostic.** Works on Claude Code, Cursor, Codex, etc. without modification.
- **Cross-domain or universally useful.** Skills tied to a single niche project belong in that project's `.claude/skills/`, not here.
- **Well-described.** The `description` frontmatter is the most important field — it determines whether the agent ever invokes the skill. Generic descriptions (`"a helpful assistant"`) get rejected.

Skills that don't:

- Marketing copy disguised as a skill.
- Skills that just wrap a single CLI command (use a slash command instead).
- Skills that depend on undocumented APIs or unstable third-party services.

## Adding a skill

```bash
make new SKILL=my-skill DESC="Use when... <one-paragraph description>"
```

This scaffolds three files from `templates/`:

- `skills/my-skill/SKILL.md` — agent-facing instructions
- `skills/my-skill/README.md` — human-facing install/usage docs
- `guides/my-skill.md` — long-form walkthrough (optional but recommended)

Edit each, then validate and test:

```bash
make validate
make sync SKILL=my-skill   # copies to ~/.agents/skills/ for live testing
```

When happy, update the skills table in the root `README.md`, add an entry to `CHANGELOG.md`, and open a PR.

## Modifying an existing skill

1. Edit `skills/<name>/SKILL.md`.
2. Run `make sync SKILL=<name>` and test in a fresh Claude Code session.
3. Update `guides/<name>.md` if user-facing behavior changed.
4. Add a `## Changed` entry to `CHANGELOG.md`.
5. Open a PR.

## Style

- **No author/creator references** in skill files. Skills speak as instructions to the agent, not as authored documents.
- **No emoji** in SKILL.md, README.md, or guides unless the skill itself requires them.
- **No marketing.** "This skill is amazing" is not a description. "Use when X to do Y" is.
- **Markdown formatting is loose.** GitHub-flavored markdown, no enforced heading levels beyond what `validate.sh` checks.
- **Plain bash for scripts.** No Node, no Python, no frameworks in the harness layer. The harness exists so a human (or agent) can scaffold and test a skill in 30 seconds.

## Review criteria

A skill PR is mergeable if:

- `make validate` passes.
- The `description` makes the trigger condition obvious.
- The `SKILL.md` body is under ~200 lines (long content moves to `guides/`).
- The skill works in at least Claude Code and one other agent (Cursor, Codex, OpenCode).
- It's not redundant with an existing skill in the repo.
