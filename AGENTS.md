# Agent instructions

This repository is a Claude Code plugin marketplace of shared skills for Dialog
DB. Read `README.md` for the layout.

## Where things go

- Each skill lives at `plugins/dialog-db/skills/<skill-name>/SKILL.md`.
- Start a new skill from `templates/SKILL.md`. Do not put drafts or examples
  under `plugins/`. Everything in there ships to every user of the plugin.
- Supporting files for a skill (reference docs, scripts, examples) go next to
  its `SKILL.md`, in the same directory.
- Files that more than one skill reads go in `plugins/dialog-db/shared/`. A
  skill reads them through `${CLAUDE_PLUGIN_ROOT}/shared/`. A script that other
  skills run stays with the skill that owns it, and they run it through
  `${CLAUDE_PLUGIN_ROOT}/skills/<skill-name>/`.

## Skill conventions

- `name` in the frontmatter matches the directory name, in kebab-case.
- `description` decides when the skill loads, so write it for that. Say what
  the skill does, then the requests and situations that should trigger it. Name
  the crates, files, and commands it touches.
- Keep `SKILL.md` short. Move long reference material into sibling files and
  link to them, so it loads only when needed.
- Skills here serve all Dialog DB contributors. Do not hard-code paths,
  usernames, or tools from one person's machine.

## Manifests

- Do not add a `version` field to `plugin.json` or to the marketplace entry.
  Without one, Claude Code detects updates by commit SHA. With one, users get
  no changes until someone bumps it.
- If you add a second plugin, add an entry for it under `plugins` in
  `.claude-plugin/marketplace.json`.

## Before you finish

Run both, and fix any errors or warnings:

```sh
claude plugin validate .
claude plugin validate plugins/dialog-db
```

The `No version specified` warning is expected (see Manifests). Do not fix it.
Ignore the plugin-directory checks (README, icon) printed under `--strict`.
They apply only to plugins submitted to Anthropic's public directory.
