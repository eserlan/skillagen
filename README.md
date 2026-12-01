# skillagen

Reusable agent skills, shared across projects. Each skill is a plain `SKILL.md` folder, so it works in Claude Code, Codex, Gemini CLI and other agents that read the Agent Skills format.

## Skills

| Plugin | Skill | What it does |
| --- | --- | --- |
| `mini-spec` | `mini-spec` | One-file Spec + Plan + Tasks document for focused features, fixes and refactors. |

## Install

### Claude Code (plugin marketplace)

```text
/plugin marketplace add eserlan/skillagen
/plugin install mini-spec@skillagen
```

### Any agent (copy into a repository)

```bash
git clone https://github.com/eserlan/skillagen.git
skillagen/scripts/sync.sh path/to/your-repo mini-spec
```

This copies the skill to `.agent/skills/mini-spec/` (set `SKILLAGEN_DEST` to change it) and records the source commit in `.skillagen/lock`. Commit the copy in your repository so CI, worktrees and other agents see the same version. Link it into other agent folders (`.claude/skills`, `.agents/skills`) as your project already does.

Re-run the script to update. To pin a version, check out a tag or commit in your `skillagen` clone first.

## Project overlays

Skills here are generic. Project-specific rules (test commands, review gates, UI conventions, language) go in the consuming repository at `.skillagen/<skill>.md`. Each skill reads its overlay first, and the overlay wins on conflict. The sync script never touches overlays.

## Layout

```text
.claude-plugin/marketplace.json     # Claude Code marketplace manifest
plugins/<plugin>/.claude-plugin/plugin.json
plugins/<plugin>/skills/<skill>/SKILL.md
scripts/sync.sh                     # copy skills into a project
```

## Adding a skill

1. Create `plugins/<name>/.claude-plugin/plugin.json` and `plugins/<name>/skills/<name>/SKILL.md`.
2. Keep project details out; describe what the overlay should supply instead.
3. Add the plugin to `.claude-plugin/marketplace.json` and the table above.
4. Run `claude plugin validate .` before pushing.

## Licence

MIT. See [LICENSE](LICENSE).
