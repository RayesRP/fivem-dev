# FIVEM-CLEANCODE.md — FiveM Lua Clean Code

## File Organization
- `fxmanifest.lua` at root: use `shared_scripts`, `client_scripts`, `server_scripts` in dependency order.
- Shared config in `config.lua` or `shared/config.lua`.
- No logic in fxmanifest beyond metadata.

## Naming
| Element | Convention | Example |
|---------|-----------|---------|
| Local vars | camelCase | `playerId`, `itemCount` |
| Globals (avoid) | UPPER_SNAKE | `MAX_SLOTS` |
| Functions | camelCase | `getPlayerData`, `giveItem` |
| Events | resource:eventName | `inventory:giveItem` |
| Callbacks | resource:eventName | `inventory:getItemCount` |

## Guard Clauses — Always use early returns
```lua
-- Good
local function handlePlayer(playerId)
    if not playerId then return end
    local ped = GetPlayerPed(playerId)
    if ped <= 0 then return end
    -- logic
end

-- Avoid deep nesting
local function bad(playerId)
    if playerId then
        local ped = GetPlayerPed(playerId)
        if ped > 0 then
            -- logic (3 levels deep)
        end
    end
end
```

## LuaDoc Annotations
```lua
---@class ItemData
---@field name string
---@field count integer
---@field metadata table|nil

---Returns item data for a slot
---@param slot integer
---@return ItemData|nil
local function getItem(slot)
```

## Dead Code Red Flags
- Local variable assigned but never read after
- Function defined but never called (search whole resource)
- Event handler registered but no matching `TriggerEvent`/`TriggerServerEvent`/`TriggerClientEvent`
- `return` followed by statements on the same branch
- Tables constructed but only `{}` before early return
- `SetTimeout`/`Citizen.Wait` chains that never complete

## Ordering Convention (top to bottom)
1. Constants/config locals
2. Utility/helper functions
3. Core logic functions
4. Command registrations
5. Event handlers (RegisterNetEvent, AddEventHandler)
6. Threads/coroutines (Citizen.CreateThread)
7. Exports (bottom of file)
