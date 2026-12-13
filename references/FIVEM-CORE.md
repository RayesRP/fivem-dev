# FIVEM-CORE.md — Core FiveM Patterns

## Basic Resource Structure
```lua
-- fxmanifest.lua
fx_version "cerulean"
game "gta5"

shared_scripts { "config.lua" }
client_scripts { "client/main.lua" }
server_scripts { "server/main.lua" }
```

## Events
| Event Direction | Function |
|---------------|----------|
| Client -> Server | TriggerServerEvent("eventName", ...) |
| Server -> Client | TriggerClientEvent("eventName", playerId, ...) |
| Server -> All | TriggerClientEvent("eventName", -1, ...) |
| Server -> Server | TriggerEvent("eventName", ...) |

## DrawText3D (community standard)
```lua
function DrawText3D(x, y, z, text)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    if not onScreen then return end
    SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 215)
    SetTextDropshadow(0, 0, 0, 0, 55)
    SetTextEdge(2, 0, 0, 0, 150)
    SetTextDropShadow()
    SetTextOutline()
    SetTextEntry("STRING")
    SetTextCentre(true)
    AddTextComponentString(text)
    DrawText(_x, _y)
end
```

## Player Identifiers
```lua
local identifiers = GetPlayerIdentifiers(src)
-- Common prefixes: "steam:", "license:", "discord:", "fivem:", "ip:"
```
