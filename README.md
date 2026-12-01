# skillagen

Reusable agent skills, shared across projects. Every skill is a plain [Agent Skills](https://agentskills.io) folder (`SKILL.md` plus supporting files), so it works in Claude Code, Codex, Gemini CLI, Cursor and any other agent that reads the format. Nothing here is tied to one agent.

## Skills

| Skill | What it does |
| --- | --- |
| [`mini-spec`](skills/mini-spec/SKILL.md) | One-file Spec + Plan + Tasks document for focused features, fixes and refactors. |

## Install

### Any agent: `skills` CLI

```bash
npx skills add eserlan/skillagen
```

### Any agent: copy into a repository

```bash
git clone https://github.com/eserlan/skillagen.git
skillagen/scripts/sync.sh path/to/your-repo mini-spec
```

This copies the skill to `.agent/skills/mini-spec/` (set `SKILLAGEN_DEST` to change it, for example `.claude/skills` or `.agents/skills`) and records the source commit in `.skillagen/lock`. Commit the copy so CI, worktrees and other agents see the same version. Re-run to update; to pin a version, check out a tag or commit in your `skillagen` clone first.

Or copy `skills/<name>/` by hand into wherever your agent looks for skills.

### Claude Code: plugin marketplace

```text
/plugin marketplace add eserlan/skillagen
/plugin install mini-spec@skillagen
```

`.claude-plugin/marketplace.json` is only an adapter that points at `skills/`; the skill files are the same ones every other agent uses.

## Project overlays

Skills here are generic. Project-specific rules (test commands, review gates, UI conventions, language) go in the consuming repository at `.skillagen/<skill>.md`. Each skill reads its overlay first, and the overlay wins on conflict. The sync script never touches overlays.

## Layout

```text
skills/<name>/SKILL.md            # the skill (Agent Skills format)
skills/<name>/...                 # templates, scripts, references
scripts/sync.sh                   # copy skills into a project
.claude-plugin/marketplace.json   # optional Claude Code adapter
```

## Adding a skill

1. Create `skills/<name>/SKILL.md` with `name` and `description` frontmatter. The folder name must match `name`.
2. Keep project details out; describe what the overlay should supply instead.
3. Add it to the table above and as a plugin entry in `.claude-plugin/marketplace.json`.
4. Run `claude plugin validate .` before pushing.

## Licence

MIT. See [LICENSE](LICENSE).
