# Dialog DB Skills

Shared [agent skills] for people (and agents) working on [Dialog DB].

This repository shares one set of design skills across Claude Code, Codex, and BB.

## Install

### Claude Code

Install from the [plugin marketplace] and invoke a skill as
`/dialog-db:<skill>`. Agents can also load skills when a task matches their
descriptions.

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

### Codex, including Codex threads in BB

On the machine running Codex, add the existing marketplace and install the plugin:

```sh
codex plugin marketplace add dialog-db/skills
codex plugin add dialog-db@dialog-db
```

Codex lists the skills as `dialog-db:explore`, `dialog-db:specify`,
`dialog-db:explain`, `dialog-db:define`, and `dialog-db:voice`. Start a new
Codex thread to see the installed skills. To refresh the marketplace and
install its latest copy, run:

```sh
codex plugin marketplace upgrade dialog-db
codex plugin add dialog-db@dialog-db
```

### BB

To manage installation centrally in BB and share the skills across its
providers, install from Git on BB 0.52.0 or newer:

```sh
bb plugin install https://github.com/dialog-db/skills
```

The skills appear as `/explore`, `/specify`, `/explain`, `/define`, and
`/voice` in BB threads backed by a provider such as Codex. BB and Claude Code
use the same files under `plugins/dialog-db/`. BB provides
`bb dialog-db read` for shared references that live outside the active skill's
directory.

Installations track the default branch. Update from BB's Updates screen or run:

```sh
bb plugin update dialog-db-skills
```

For versioned installs, use
`bb plugin install 'git:https://github.com/dialog-db/skills.git@^0.1.0'`
once the `v0.1.0` tag is available. BB then updates within that range.

## Skills

Five skills keep the design of a project in a design corpus: one folder,
`design/` by default, that holds explorations, specifications, explainers, and
a glossary that the three share.

- `explore` works through a problem with a person, following Rich Hickey's
  [Design in Practice] ([transcript]), and records the work as an exploration.
  It grew out of the [`design` skill] that Irakli ([Gozala]) wrote for Dialog
  DB.
- `specify` writes the numbered specifications that state what an
  implementation must do.
- `explain` writes explainers that introduce the system to a newcomer.
- `define` helps a person sift the corpus's jargon and decide which words
  become terms, and keeps the glossary.
- `voice` holds the shared writing voice, and a check script that tests a draft
  against it. The other four load it.

In Claude Code, the skills read reference files from the installed plugin.
In auto mode, which interactive sessions start in by default, those
reads need no prompt. In Manual mode, the first read asks for permission once.
To skip that prompt, add this rule to your settings:

```json
{ "permissions": { "allow": ["Read(~/.claude/plugins/cache/dialog-db/**)"] } }
```

## Layout

```
.claude-plugin/marketplace.json      the marketplace manifest
plugins/dialog-db/
  .claude-plugin/plugin.json         the plugin manifest
  skills/<skill-name>/SKILL.md       one directory per skill
  shared/                            files that several skills read
templates/SKILL.md                   starting point for a new skill
bb/server.ts                         BB adapter for shared skill files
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
   bb plugin build .
   ```

4. Try it out before you push. Either load the Claude plugin straight from disk:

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
[Design in Practice]: https://www.youtube.com/watch?v=c5QF2HjHLSE
[transcript]: https://github.com/matthiasn/talk-transcripts/blob/master/Hickey_Rich/DesignInPractice.md
[`design` skill]: https://github.com/dialog-db/dialog-db/blob/main/.claude/skills/design/SKILL.md
[Gozala]: https://github.com/Gozala
