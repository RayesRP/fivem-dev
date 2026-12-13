# FIVEM-OX_TARGET.md — ox_target

Docs: https://overextended.dev/docs

## Init
```lua
-- fxmanifest
client_scripts { "@ox_target/init.lua" }
```

## Box Zone
```lua
exports.ox_target:addBoxZone({
    coords = vec3(x, y, z),
    size = vec3(1, 1, 1),
    rotation = 0,
    debug = false,
    options = {
        { label = "Open", icon = "fa-solid fa-door-open", onSelect = function() end },
    }
})
```

## Bone Zones (vehicles)
```lua
exports.ox_target:addBoxZone({
    coords = vector3(x, y, z),
    size = vector3(1.5, 1.5, 1.5),
    rotation = 0,
    bones = { "seat_r" },
    options = {
        { label = "Enter", event = "resource:enterVehicle", icon = "fa-solid fa-car" },
    }
})
```

## Global Target
```lua
exports.ox_target:addGlobalPlayer({
    { label = "Check", icon = "fa-solid fa-search", onSelect = function(data) end }
})

exports.ox_target:addGlobalVehicle({
    { label = "Repair", icon = "fa-solid fa-wrench",
      canInteract = function(entity, distance, coords)
        return distance < 2.0 and not IsPedInAnyVehicle(PlayerPedId())
      end,
      onSelect = function(data) end }
})
```

## Options Format
```lua
{
    label = "Display Text",          -- required
    icon = "fa-solid fa-icon-name",  -- optional
    event = "eventName",             -- triggers client event
    serverEvent = "eventName",       -- triggers server event
    onSelect = function(data) end,   -- callback alternative to event
    canInteract = function(entity, distance, coords) return true end,
    distance = 1.5,
    groups = { police = 0 },         -- job/grade restrictions
}
```

## Remove Zones
```lua
local zone = exports.ox_target:addBoxZone({...})
exports.ox_target:removeZone(zone)
```
