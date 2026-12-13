# FIVEM-ESX.md — ESX Framework

Docs: https://docs.esx-framework.org/en

## Player Object
```lua
local xPlayer = ESX.GetPlayerFromId(source)
-- xPlayer.identifier
-- xPlayer.job.name / .grade
-- xPlayer.getMoney(), xPlayer.getBank()
-- xPlayer.getInventory(), xPlayer.getWeight()
```

## Exports / Functions
| Function | Use |
|----------|-----|
| ESX.GetPlayerFromId(source) | Get player by source |
| ESX.GetPlayerFromIdentifier(identifier) | Get by identifier |
| ESX.GetPlayers() | All players |
| xPlayer.addInventoryItem(item, count) | Give item |
| xPlayer.removeInventoryItem(item, count) | Remove item |
| xPlayer.addMoney(amount) | Add cash |
| xPlayer.removeMoney(amount) | Remove cash |
| xPlayer.addAccountMoney(account, amount) | Bank add |
| xPlayer.removeAccountMoney(account, amount) | Bank remove |
| xPlayer.showNotification(msg) | Show notification |
| xPlayer.kick(reason) | Kick player |

## Events
```lua
-- Client
RegisterNetEvent("esx:onPlayerLoaded", function(xPlayer) end)
RegisterNetEvent("esx:setJob", function(job) end)

-- Server
AddEventHandler("esx:getSharedObject", function(obj) ESX = obj end)
```

## Usable Items
```lua
ESX.RegisterUsableItem("bread", function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    xPlayer.removeInventoryItem("bread", 1)
    xPlayer.addMoney(5)
end)

-- Check item
local count = xPlayer.getInventoryItem("bread").count
```
