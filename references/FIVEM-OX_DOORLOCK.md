# FIVEM-OX_DOORLOCK.md — ox_doorlock

Docs: https://overextended.dev/docs

## Config (config.lua)
```lua
return {
    {
        coords = vec3(x, y, z),
        model = `model_hash`,    -- or use GetHashKey("model_name")
        locked = true,
        doorType = "door",       -- "door", "garage", "gate"
        autoLock = 30,           -- seconds, false to disable
        holdOpen = false,
        pickable = true,
        pickLevel = 1,
        maxHealth = 100,
        groups = {
            ["police"] = 0,      -- grade 0+
            ["ambulance"] = 0,
        },
        items = { "lockpick" },  -- items that can unlock
    }
}
```

## Exports
```lua
exports.ox_doorlock:toggleDoor(coords, model)
exports.ox_doorlock:setDoorLock(coords, model, true)   -- lock
exports.ox_doorlock:setDoorLock(coords, model, false)  -- unlock
local isLocked = exports.ox_doorlock:getDoorState(coords, model)
```

## Events
```lua
RegisterNetEvent("ox_doorlock:onLockStateChange", function(coords, model, locked, doorId)
end)
```
