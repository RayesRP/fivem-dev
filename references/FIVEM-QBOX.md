# FIVEM-QBOX.md — QBox (qbx_core) API

Docs: https://docs.qbox.re/resources/qbx_core/convars

## Player Object
```lua
local Player = QBX.PlayerData
-- Player.PlayerData.citizenid
-- Player.PlayerData.charinfo.firstname / .lastname
-- Player.PlayerData.job.name / .grade
-- Player.PlayerData.money.bank / .cash
```

## Exports
```lua
local player = exports.qbx_core:GetPlayer(source)
local PlayerData = exports.qbx_core:GetPlayerByCitizenId(citizenId)
exports.qbx_core:CreatePlayer(source, data)
exports.qbx_core:DeletePlayer(source, citizenId)
```

## Events
| Event | Direction | Notes |
|-------|-----------|-------|
| qbx_core:server:onPlayerLoaded | S->S | player data on load |
| QBCore:Server:PlayerConnected | S->S | player source on join |
