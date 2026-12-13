# fivem-dev

Agent skill for FiveM resource development: Lua guard clauses, LuaDoc-only comments, framework
integration (QBox / QBCore / ESX / ox_\*), native lookups and a self-check loop after every edit.

One canonical layout — `SKILL.md` + `references/` — consumed by every agent runtime below, so a
`git clone` into the right directory is all the installation any of them needs.

---

## What is in here

| Path | Purpose |
|---|---|
| `SKILL.md` | The skill itself: absolute rules, workflow, reference index, quick patterns |
| `references/` | 17 topic files (clean code, core natives, QBox, QBCore, ESX, ox_lib, oxmysql, ox_inventory, ox_target, ox_doorlock, statebags, nsbridge, 3D UI) |
| `agents/openai.yaml` | Codex agent metadata (display name, short description, default prompt) |
| `AGENTS.md` | Bridge for Codex / Cursor / Zed / any AGENTS.md-aware runtime |
| `CLAUDE.md` | Bridge for Claude Code |
| `install.ps1`, `install.sh` | Copies the skill into every agent home in one shot |

---

## Download (no git)

[fivem-dev-skill-1.0.0.zip](https://github.com/RayesRP/fivem-dev/releases/download/v1.0.0/fivem-dev-skill-1.0.0.zip) — packaged `SKILL.md` + `references/` + bridges + installers. Unzip as `fivem-dev` under `~/.agents/skills`, `~/.claude/skills` or `~/.codex/skills`.

Release page: [v1.0.0](https://github.com/RayesRP/fivem-dev/releases/tag/v1.0.0)

## Install

### One command (all runtimes)

Windows:

```powershell
git clone https://github.com/RayesRP/fivem-dev.git "$env:TEMP\fivem-dev"
& "$env:TEMP\fivem-dev\install.ps1"
```

macOS / Linux:

```sh
git clone https://github.com/RayesRP/fivem-dev.git /tmp/fivem-dev
sh /tmp/fivem-dev/install.sh
```

The installer drops the same folder into:

- `~/.agents/skills/fivem-dev` — DeepSeek Harness and other `.agents` runtimes
- `~/.claude/skills/fivem-dev` — Claude Code
- `~/.codex/skills/fivem-dev` — Codex CLI

### Per runtime

**DeepSeek Harness** — clone straight into the skills directory, it is picked up automatically:

```
git clone https://github.com/RayesRP/fivem-dev.git ~/.agents/skills/fivem-dev
```

**Claude Code** — same folder shape, so cloning is installation:

```
git clone https://github.com/RayesRP/fivem-dev.git ~/.claude/skills/fivem-dev
```

Project-scoped instead of global:

```
git clone https://github.com/RayesRP/fivem-dev.git .claude/skills/fivem-dev
```

Claude Code reads `SKILL.md` frontmatter (`name`, `description`) and loads it when a FiveM task
matches. `CLAUDE.md` in this repository carries the short form for sessions that only load project
memory.

**Codex CLI** — Codex has no skill directory, it reads `AGENTS.md`. Install the folder anywhere and
point at it once:

```
git clone https://github.com/RayesRP/fivem-dev.git ~/.codex/skills/fivem-dev
```

Then append to `~/.codex/AGENTS.md`:

```markdown
When a task involves FiveM resources or Lua files under a FiveM resource folder, read
~/.codex/skills/fivem-dev/SKILL.md before writing code, and load the matching
references/ file for the framework involved.
```

`agents/openai.yaml` supplies the display name, short description and default prompt so the skill
shows up as `$fivem-dev`.

**Any other AGENTS.md runtime** (Cursor, Zed, Gemini CLI, aider, ...) — same trick: install the
folder wherever you keep skills and add the two-line pointer above to the `AGENTS.md` that runtime
reads. `AGENTS.md` at the root of this repository is a ready-made version of that pointer with the
non-negotiable rules inlined.

---

## The rules that matter

These two are absolute and are the reason the skill exists:

1. **No informational comments.** The only permitted comment is LuaDoc above the function, event,
   callback or table it documents: `---@param`, `---@return`, `---@type`, `---@class`,
   `---@field`, `---@diagnostic`, plus a `---` description line inside that same block. No
   banners, no `-- TODO`, no notes, no commented-out code. Grep for `--` before finishing and
   delete every hit that is not LuaDoc.
2. **No emoji in UI.** Font Awesome (`<i class="fa-solid fa-trophy"></i>`) or inline SVG only.
   Plain typography (`#1`, `-`, `•`) is fine, pictograph characters are not.

Full workflow, reference index and quick patterns live in [SKILL.md](SKILL.md).

## Keeping it in sync

`SKILL.md` is the source of truth. `AGENTS.md` and `CLAUDE.md` are bridges, not copies — when a
rule changes, edit `SKILL.md` first, then update the short form in both bridges if the rule is one
of the two absolute ones.

## License

MIT.