# fivem-dev

Agent skill for FiveM resource development. `SKILL.md` is canonical; this file is the short form
for sessions that only load project memory.

## When to use it

Any task that writes, edits, debugs or reviews FiveM Lua — `fxmanifest.lua`, `client.lua`,
`server.lua`, `shared.lua` — or integrates qbx_core, ox_lib, oxmysql, ox_inventory, ox_target,
ox_doorlock, QBCore or ESX.

## Install

```
git clone https://github.com/RayesRP/fivem-dev.git ~/.claude/skills/fivem-dev
```

Claude Code reads the `name` and `description` frontmatter in `SKILL.md` and loads the skill when a
task matches. For a single project, clone into `.claude/skills/fivem-dev` instead.

## Non-negotiable rules

1. **No informational comments.** Only LuaDoc above the function, event, callback or table it
   documents: `---@param`, `---@return`, `---@type`, `---@class`, `---@field`,
   `---@diagnostic`, plus a `---` description line inside that block. No banners, no `-- TODO`,
   no notes, no commented-out code. Grep for `--` before finishing and delete every hit that is not
   LuaDoc. Decisions go in the reply to the user, not in the file.
2. **No emoji in UI.** Font Awesome or inline SVG only; pictograph characters are banned in NUI
   markup, labels, table cells and notify text.

## Workflow

Write the minimal correct code, then re-read the final file top to bottom: definition order, dead
code, reference-before-definition, non-LuaDoc comments. Fix and check once more, then report.

Reference index and quick patterns: [SKILL.md](SKILL.md).
