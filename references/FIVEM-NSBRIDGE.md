---
name: fivem-nsbridge
description: Framework bridge for QBCore + ESX via ns_bridge. Use when the server uses ns_bridge. Covers NSBridge client API (global-style + exports), NSBridgeServer exports (server), SafeEvent anti-cheat pattern, and Discord logging with optional video/screenshot capture. Trigger on: ns_bridge, framework bridge, cross-framework.
metadata:
  author: user
  version: "1.0"
compatibility: ns_bridge, ox_lib, oxmysql, ox_inventory, ox_target, ESX, QBCore, QBox
---

# ns_bridge — Framework Bridge Reference

`ns_bridge` detects and bridges QBCore / ESX / QBox. Client uses `NSBridge.*` global-style; server uses `exports.ns_bridge:*`.

## fxmanifest Setup

```lua
client_scripts {
    '@ox_lib/init.lua',
    '@ns_bridge/init.lua',  -- required on every resource using ns_bridge
}
```

## Client API — `NSBridge.*` (global-style)

```lua
-- Load @ns_bridge/init.lua first → available everywhere
local name = NSBridge.GetName()          -- string|nil
local job  = NSBridge.GetJob()           -- {name, grade, gradeLabel, label, onduty}|nil
local gang = NSBridge.GetGang()          -- {name, grade, gradeLabel, label}|nil
local money = NSBridge.GetMoney()        -- {cash, bank}|nil
local pd    = NSBridge.PlayerData        -- always fresh via event broadcast

NSBridge.IsOnDuty()                      -- boolean
NSBridge.SetPlayerDuty(onDuty)           -- void
NSBridge.ToggleDuty()

-- Inventory
NSBridge.GetItemCount(itemName)          -- number
NSBridge.GetPlayerWeight()               -- number
NSBridge.GetPlayerMaxWeight()           -- number
NSBridge.GetSlotWithItem(itemName)       -- table|nil
NSBridge.GetSlotsWithItem(itemName)      -- table[]
```

### Server exports (client-side usage)

```lua
exports.ns_bridge:GetPlayerData()    -- table|nil
exports.ns_bridge:IsPlayerLoaded()   -- boolean
exports.ns_bridge:GetIdentifier()    -- string|nil
exports.ns_bridge:GetName()          -- string|nil
exports.ns_bridge:GetJob()           -- {name, grade, ...}|nil
exports.ns_bridge:GetMoney()         -- {cash, bank}|nil
exports.ns_bridge:GetGang()          -- {name, grade, ...}|nil
exports.ns_bridge:IsOnDuty()        -- boolean
exports.ns_bridge:SetPlayerDuty(onDuty)
exports.ns_bridge:ToggleDuty()
exports.ns_bridge:GetItemCount(itemName)
exports.ns_bridge:GetPlayerWeight()
exports.ns_bridge:GetPlayerMaxWeight()
exports.ns_bridge:GetSlotWithItem(itemName)
exports.ns_bridge:GetSlotsWithItem(itemName)
```

## Server API — `exports.ns_bridge:*`

```lua
-- Player
exports.ns_bridge:GetPlayer(source)      -- table|nil
exports.ns_bridge:GetPlayers()          -- table[]
exports.ns_bridge:GetIdentifier(source)  -- string|nil
exports.ns_bridge:GetPermission(source)  -- string|nil
exports.ns_bridge:GetName(source)        -- string|nil
exports.ns_bridge:GetJob(source)         -- {name, grade, gradeLabel, label, onduty}|nil
exports.ns_bridge:GetMoney(source)       -- {cash, bank}|nil
exports.ns_bridge:GetGang(source)        -- {name, grade, gradeLabel, label}|nil
exports.ns_bridge:IsOnDuty(source)       -- boolean
exports.ns_bridge:SetPlayerDuty(source, onDuty)
exports.ns_bridge:ToggleDuty(source)
exports.ns_bridge:GetJobs()              -- table<string>

-- Money
exports.ns_bridge:RemoveMoney(source, moneyType?, amount, reason?)  -- boolean
exports.ns_bridge:AddMoney(source, moneyType?, amount, reason?)     -- boolean
-- moneyType: 'cash' | 'bank'. RemoveMoney default: 'cash', AddMoney default: 'bank'

-- Inventory
exports.ns_bridge:GetItem(inv, item)              -- table|nil
exports.ns_bridge:GetItemCount(inv, itemName)     -- number
exports.ns_bridge:AddItem(inv, item, count)       -- boolean
exports.ns_bridge:RemoveItem(inv, item, count)   -- boolean
exports.ns_bridge:CanCarryItem(inv, item, count)  -- boolean
exports.ns_bridge:GetInventory(inv)               -- table|nil
exports.ns_bridge:GetInventoryItems(inv)          -- table[]
exports.ns_bridge:GetSlot(inv, slot)              -- table|nil
exports.ns_bridge:ClearInventory(inv, keep?)      -- void
exports.ns_bridge:RegisterStash(id, label, slots, maxWeight)  -- void
```

## Return format

```lua
-- Job
{ name = 'police', grade = 1, gradeLabel = 'Cadet', label = 'Police', onduty = true }

-- Gang
{ name = 'ballas', grade = 3, gradeLabel = 'OG', label = 'Ballas' }
```

## SafeEvent — Token Anti-Cheat

### Client: use `TriggerSafeEvent` instead of `TriggerServerEvent`

```lua
-- fxmanifest of the calling resource
shared_scripts {
    '@ox_lib/init.lua',
    '@ns_bridge/init.lua',
    '@ns_bridge/safeevent.lua',  -- add this
}

-- usage
TriggerSafeEvent('myres:doAction', playerId, amount)
```

### Server: validate with `CekToken`

```lua
RegisterNetEvent('myres:doAction', function(token, playerId, amount)
    if not exports.ns_bridge:CekToken(source, token, 'myres:doAction') then return end
    -- logic
end)
```

## Logging — Discord Webhook + Optional Capture

### Setup

```lua
-- ns_videocapture/config.lua (optional — for screenshot/video capture)
Config.ApiKey = 'your-fivemanage-api-key'
Config.FPS = 30
Config.VideoDuration = 15
Config.Encoding = 'webp'
Config.ReplayTime = 5
```

### Server: Send log

```lua
exports.ns_bridge:SendLog(source, {
    message = 'Player triggered event',
    webhook = 'https://discord.com/api/webhooks/...',  -- nil = use default
    tageveryone = true,
    screencapture = true,              -- screenshot
    videocapture = true,               -- record forward
    videocapture = 'instantreplay',     -- replay past N seconds
    color = 'red',                     -- 'blue'|'red'|'green'
})
```

## Reactive Update — No Polling

```lua
-- Listen for player data changes (login, job change, duty change)
AddEventHandler('ns_bridge:playerDataUpdated', function(playerData)
    -- playerData = nil/{} saat logout
    local job = playerData and playerData.job
end)
```

## Nearby Players

```lua
-- Client
exports.ns_bridge:GetNearbyPlayerServerIds(coords?, radius?, includePlayer?)  -- number[]
exports.ns_bridge:GetClosestPlayerServerId(coords?, radius?, includePlayer?)  -- number|nil

-- Server
exports.ns_bridge:GetNearbyPlayerServerIds(source, radius?, includeSource?)  -- number[]
exports.ns_bridge:GetClosestPlayerServerId(source, radius?, includeSource?)  -- number|nil
```

## Target Zones

```lua
exports.ns_bridge:AddBoxZone('shop', vec3(x,y,z), vec3(2,2,2), 0.0, {
    { name = 'open', label = 'Open', icon = 'fa-solid fa-store',
      onSelect = function() end },
})
exports.ns_bridge:AddSphereZone('pump', vec3(x,y,z), 1.5, options)
exports.ns_bridge:AddModel('prop_atm_01', options)
exports.ns_bridge:AddEntity(entityHandle, options)
exports.ns_bridge:RemoveZone('shop')
```

## Ped

```lua
exports.ns_bridge:CreatePed({
    model = 's_f_y_shop_mid',
    coords = vec3(25.0, -1345.0, 29.0),
    heading = 90.0, distance = 15.0, static = true,
    anim = { scenario = 'WORLD_HUMAN_STAND_IMPATIENT' },
    target = {
        { name = 'open', label = 'Open', icon = 'fa-solid fa-store',
          onSelect = function() end },
    },
})
exports.ns_bridge:RemovePed(pedId)
exports.ns_bridge:GetAllPeds()
```

## Blips

```lua
-- shared/blip.lua in ns_bridge
ConfigBlips.enabled = true
ConfigBlips.BlipsSettings = {
    ['police'] = {
        blip = { sprite = 1, color = 38 },
        siren = true,
        canSee = { ['police'] = true },
    },
}
```

## Loop Manager

```lua
local loop = exports.ns_bridge:getLoop()
loop:create('myLoop', function() print('tick') end, 1000)
loop:start('myLoop')
loop:stop('myLoop')
loop:toggle('myLoop')
loop:remove('myLoop')
loop:state('myLoop')
loop:edit('myLoop', 'tick', 500)
```
