# FIVEM-QBCORE.md — QBCore Framework

Docs: https://docs.qbcore.org/qbcore-documentation

## Player Object
```lua
local Player = QBCore.Functions.GetPlayer(source)
-- Player.PlayerData.citizenid
-- Player.PlayerData.charinfo.firstname / .lastname
-- Player.PlayerData.job.name / .grade
-- Player.PlayerData.money.bank / .cash
```

## Exports / Functions
| Function | Use |
|----------|-----|
| QBCore.Functions.GetPlayer(source) | Get player by source |
| QBCore.Functions.GetPlayerByCitizenId(id) | Get by citizenid |
| QBCore.Functions.GetPlayers() | All players array |
| QBCore.Functions.AddItem(src, item, amount, slot, info) | Give item |
| QBCore.Functions.RemoveItem(src, item, amount, slot) | Remove item |
| QBCore.Functions.Kick(source, reason, msg) | Kick player |
| QBCore.Shared.Items | All registered items table |
| QBCore.Shared.Vehicles | Vehicle metadata |
| QBCore.Shared.Jobs | Jobs table |

## Notify
```lua
TriggerClientEvent("QBCore:Notify", source, "Message", "success", 3000)
-- types: "success", "error", "info", "warning", "primary"
```

## Events
```lua
-- Client
RegisterNetEvent("QBCore:Client:OnPlayerLoaded", function() end)
RegisterNetEvent("QBCore:Client:OnInventoryUpdate", function(inventory) end)

-- Server
RegisterNetEvent("QBCore:Server:PlayerConnected", function(player) end)
```

## Usable Items
```lua
QBCore.Functions.CreateUseableItem("bread", function(source, item)
    local Player = QBCore.Functions.GetPlayer(source)
    Player.Functions.RemoveItem("bread", 1)
    Player.Functions.AddItem("money", 5, false, { description = "ate bread" })
end)
```
