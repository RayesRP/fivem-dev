---
name: fivem-dev
description: Expert FiveM resource developer for writing, editing, debugging, and reviewing Lua scripts. Use when the user asks to write or modify FiveM resources (client.lua, server.lua, shared.lua, fxmanifest.lua), debug FiveM Lua errors, review FiveM logic, integrate with qbx_core, ox_lib, oxmysql, ox_inventory, ox_target, ox_doorlock, or work with ESX/QBCore/QBox frameworks. Triggers on Lua files under FiveM resource folders, `/five-dev`, FiveM natives, Lua guard clauses, LuaDoc annotations, and deobfuscation cleanup tasks.
---

# FiveM Dev

## Comment Rule (absolute — read first, applies to every edit)

Never write informational `--` comments. Not one line, not "just this once", not for a race
condition, not for a workaround, not for something non-obvious. If it is not LuaDoc, it does not
get written.

Banned, no exceptions:
- `-- ambil kontrol dulu sebelum hapus`
- `-- snapshot dulu biar aman`
- `-- simpan netId sebelum dibersihkan`
- `-- lapor DULU sebelum hapus/FX`
- `-- ini bucket lobby = source leader`
- banners (`-- ===== SECTION =====`), `-- TODO`, `-- FIXME`, inline notes, commented-out code.

The only permitted comment is LuaDoc written directly above the function, event, callback, or table
it documents: `---@param`, `---@return`, `---@type`, `---@class`, `---@field`, `---@diagnostic`, and
a `---` description line as part of that same block.

Ask: does this line document a signature or a type? If no, delete it. Need to explain a decision?
Put it in the response to the user, not in the file.

Before finishing any task: grep the edited files for `--` and delete every hit that is not LuaDoc.

## Core Workflow

For every code-writing task, follow this sequence:

1. **Write** the minimal, correct code.
2. **Self-check** — after every edit batch, re-read the final file(s) top-to-bottom. Verify:
   - Variable/function definition order: locals before globals, helpers before callers, events at the bottom.
   - No dead code: unused locals, unreachable returns, orphaned event handlers matching no trigger, tables defined but never read.
   - No reference-before-definition errors.
   - No `--` comments: every comment is `---@` LuaDoc (see Comment Rule above).
3. **Fix** any issues found. Repeat check once. If clean, done.

## UI Rule (absolute)

Never put emoji in NUI markup, labels, table cells, or notify text. Every image or pictogram comes from Font Awesome (`<i class="fa-solid fa-trophy"></i>`, `fa-medal`, `fa-xmark`) or an inline SVG — never an emoji character such as a medal, trophy, or check mark.

Load the icon set in the NUI `index.html`:
```html
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />
```

Plain typography (`#1`, `-`, `•`) is fine; pictographs are not.

## Documentation Lookup Strategy

When uncertain about a native, function, or framework API, follow this priority:

| Topic | Primary Source |
|-------|---------------|
| FiveM natives | https://docs.fivem.net/natives/ |
| QBox (qbx_core/lib, convars) | https://docs.qbox.re/resources/qbx_core/convars |
| QBCore | https://docs.qbcore.org/qbcore-documentation |
| ESX | https://docs.esx-framework.org/en |
| ox_lib, overextended | https://overextended.dev/docs |
| ox_inventory | https://overextended.dev/docs |
| ox_target | https://overextended.dev/docs |
| ox_doorlock | https://overextended.dev/docs |
| oxmysql | https://overextended.dev/docs |

Fallback: if the web docs are unavailable or insufficient, search the actual resource files on disk. Core files lives in the server resources directory — grep for the function signature or event name directly in the `.lua` files.

## Reference Files

Load only when the specific framework/library is needed:

- **[FIVEM-CLEANCODE.md](references/FIVEM-CLEANCODE.md)** — Code style, guard clauses, LuaDoc, naming
- **[FIVEM-CORE.md](references/FIVEM-CORE.md)** — FiveM native patterns, events, player handling
- **[FIVEM-NATIVE.md](references/FIVEM-NATIVE.md)** — Commonly used FiveM natives cheat sheet
- **[FIVEM-QBOX.md](references/FIVEM-QBOX.md)** — QBox/qbx_core API, exports, callbacks
- **[FIVEM-STATEBAGS.md](references/FIVEM-STATEBAGS.md)** — State bags: GlobalState, Player state, Entity state, set() vs assignment, change handlers, shallow limitations
- **[FIVEM-QBOX_LIB.md](references/FIVEM-QBOX_LIB.md)** — qbx_lib utilities
- **[FIVEM-QBCORE.md](references/FIVEM-QBCORE.md)** — QBCore framework API
- **[FIVEM-ESX.md](references/FIVEM-ESX.md)** — ESX framework API
- **[FIVEM-OXLIB.md](references/FIVEM-OXLIB.md)** — ox_lib callbacks, menus, zones, points
- **[FIVEM-OXMYSQL.md](references/FIVEM-OXMYSQL.md)** — oxmysql queries and transactions
- **[FIVEM-OX_INVENTORY.md](references/FIVEM-OX_INVENTORY.md)** — ox_inventory exports, items, metadata
- **[FIVEM-OX_TARGET.md](references/FIVEM-OX_TARGET.md)** — ox_target zones, bones, options
- **[FIVEM-OX_DOORLOCK.md](references/FIVEM-OX_DOORLOCK.md)** — ox_doorlock API
- **[FIVEM-NSBRIDGE.md](references/FIVEM-NSBRIDGE.md)** — ns_bridge QBCore/ESX/QBox bridge: `NSBridge.*` client globals, server exports, SafeEvent anti-cheat, Discord logging
- **[FIVEM-UI3D.md](references/FIVEM-UI3D.md)** — 3D UI patterns

## Quick Patterns

### Resource Structure
```
resource-name/
├── fxmanifest.lua
├── config.lua
├── shared/
├── client/
├── server/
└── ui/
```

### Minimal Guard Clause Pattern
```lua
---@param playerId integer
---@return boolean
local function isValidPlayer(playerId)
    if not playerId or playerId <= 0 then return false end
    return true
end
```

### Event Pattern
```lua
---@param data table
RegisterNetEvent('resource:eventName', function(data)
    if not data then return end
end)
```

### Exports Pattern
```lua
---@param param string
---@return string|nil
exports('myFunction', function(param)
    return result
end)

local result = exports['resource-name']:myFunction(param)
```

## Self-Check After Writing

After completing any code edit, perform one pass through the file:
1. **Order check**: each function/event is defined before any code that calls it.
2. **Dead code check**: scan for locals never used, params shadowed but ignored, event handlers with no matching trigger, and unreachable code after `return`/`break`.
3. **Lint check**: remove unused imports from fxmanifest, missing commas in tables, type coercion via `==` instead of `===` (not applicable in Lua — but check inequality patterns).
4. **Comment check**: every comment is `---@` LuaDoc. Delete any `--` line that does not document a signature or type, including banners, TODOs, notes, and commented-out code.
5. Report fixes applied. If clean, state "Self-check passed."
