# Dialog DB Skills

Shared [agent skills] for people (and agents) working on [Dialog DB].

This repository is a Claude Code [plugin marketplace]. It publishes one plugin,
`dialog-db`. Its skills are invoked as `/dialog-db:<skill>`, and agents can also
load them on their own when a task matches a skill's description.

## Install

In Claude Code:

```
/plugin marketplace add dialog-db/skills
/plugin install dialog-db@dialog-db
```

To have Claude Code offer the plugin to everyone who works in a repository, add
this to that repository's `.claude/settings.json`:

```json
{
  "extraKnownMarketplaces": {
    "dialog-db": {
      "source": { "source": "github", "repo": "dialog-db/skills" }
    }
  },
  "enabledPlugins": {
    "dialog-db@dialog-db": true
  }
}
```

The plugin has no pinned `version`, so Claude Code detects updates by commit.
Run `/plugin marketplace update dialog-db` to pull new skills.

## Layout

```
.claude-plugin/marketplace.json      the marketplace manifest
plugins/dialog-db/
  .claude-plugin/plugin.json         the plugin manifest
  skills/<skill-name>/SKILL.md       one directory per skill
templates/SKILL.md                   starting point for a new skill
```

## Adding a skill

1. Copy the template into a new directory under the plugin:

   ```sh
   mkdir plugins/dialog-db/skills/my-skill
   cp templates/SKILL.md plugins/dialog-db/skills/my-skill/SKILL.md
   ```

2. Set `name` to the directory name, write the `description`, and write the
   body. See [AGENTS.md](AGENTS.md) for the conventions.

3. Validate:

   ```sh
   claude plugin validate .
   claude plugin validate plugins/dialog-db
   ```

4. Try it out before you push. Either load the plugin straight from disk:

   ```sh
   claude --plugin-dir ./plugins/dialog-db
   ```

   or add your checkout as a marketplace. Claude Code then reloads the skills
   from disk at the start of each session:

   ```
   /plugin marketplace add ~/path/to/dialog-db/skills
   /plugin install dialog-db@dialog-db
   ```

## License

[MPL-2.0](LICENSE), the same as Dialog DB.

[agent skills]: https://agentskills.io/
[Dialog DB]: https://github.com/dialog-db/dialog-db
[plugin marketplace]: https://code.claude.com/docs/en/plugin-marketplaces
