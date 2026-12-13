# FiveM Dev — agent bridge

This repository is an agent skill for FiveM resource development. `SKILL.md` is the source of
truth; `references/` holds the per-topic detail.

Read `SKILL.md` before writing or reviewing FiveM Lua. Load only the reference that matches the
task:

| Task | Reference |
|---|---|
| Code style, guard clauses, LuaDoc, naming | `references/FIVEM-CLEANCODE.md` |
| Natives, events, player handling | `references/FIVEM-CORE.md`, `references/FIVEM-NATIVE.md` |
| State bags (global, player, entity) | `references/FIVEM-STATEBAGS.md` |
| QBox / qbx_core / qbx_lib | `references/FIVEM-QBOX.md`, `references/FIVEM-QBOX_LIB.md` |
| QBCore | `references/FIVEM-QBCORE.md` |
| ESX | `references/FIVEM-ESX.md` |
| ox_lib | `references/FIVEM-OXLIB.md` |
| oxmysql | `references/FIVEM-OXMYSQL.md` |
| ox_inventory | `references/FIVEM-OX_INVENTORY.md` |
| ox_target | `references/FIVEM-OX_TARGET.md` |
| ox_doorlock | `references/FIVEM-OX_DOORLOCK.md` |
| nsbridge (NUI ↔ Lua) | `references/FIVEM-NSBRIDGE.md` |
| 3D UI | `references/FIVEM-UI3D.md` |

## Non-negotiable rules

1. Never write informational `--` comments. Only LuaDoc above the function, event, callback or
   table it documents: `---@param`, `---@return`, `---@type`, `---@class`, `---@field`,
   `---@diagnostic`, and a `---` description line inside that block. No banners, no `-- TODO`,
   no notes, no commented-out code. Before finishing, grep the edited files for `--` and delete
   every hit that is not LuaDoc.
2. Never put emoji in NUI markup, labels, table cells or notify text. Font Awesome
   (`<i class="fa-solid fa-trophy"></i>`) or inline SVG only. Plain typography is fine.

## Workflow

Write minimal correct code, then re-read the whole file: definition order (locals before globals,
helpers before callers, events at the bottom), no dead code, no reference-before-definition, no
non-LuaDoc comments. Fix, check once more, report.

## Working on this repository

`SKILL.md` is canonical. `AGENTS.md` and `CLAUDE.md` are thin bridges — do not duplicate full
instructions into them. When adding a reference file, add its row to the table above and to the
reference index in `SKILL.md`.
