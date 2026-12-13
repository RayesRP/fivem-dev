# FIVEM-OXLIB.md — ox_lib

Docs: https://overextended.dev/docs

## Init
```lua
-- fxmanifest
shared_scripts { "@ox_lib/init.lua" }
```

## Notifications
```lua
lib.showNotification({ description = "Message" })
lib.showNotification({ description = "Success!", type = "success" })
-- types: "success", "error", "info", "warning"

-- Server -> Client
TriggerClientEvent("ox_lib:showNotification", source, { description = "msg" })
```

## Progress Bar
```lua
if lib.progressBar({
    duration = 3000,
    label = "Processing...",
    useWhileDead = false,
    canCancel = true,
}) then
    -- completed (returns true)
end
-- returns false if cancelled
```

## Menu
```lua
local menu = lib.registerMenu({
    id = "my_menu",
    title = "Title",
    position = "center",
    options = {
        { label = "Option 1", value = "opt1", icon = "fa-solid fa-plus" },
        { label = "Option 2", value = "opt2" },
    },
    onSelected = function(selected, secondary, option)
        -- selected = index, option = the option table
    end,
    onClose = function() end,
})
menu:open()
```

## Input Dialog
```lua
local input = lib.inputDialog("Title", {
    { type = "input", label = "Name", required = true },
    { type = "number", label = "Amount", default = 1, min = 1, max = 100 },
    { type = "select", label = "Category", options = {
        { value = "a", label = "Category A" },
        { value = "b", label = "Category B" },
    }},
})
if input then
    local name, amount, cat = input[1], input[2], input[3]
end
```

## Zones
```lua
-- Box
lib.zones.box({
    coords = vec3(x, y, z),
    size = vec3(width, depth, height),
    rotation = 0,
    debug = false,
    onEnter = function() end,
    onExit = function() end,
    inside = function(self) end,
})
-- Sphere
lib.zones.sphere({ coords = vec3(x, y, z), radius = 5.0, onEnter = fn, onExit = fn })
```

## Points
```lua
lib.points.new({
    coords = vec3(x, y, z),
    distance = 5.0,
    onEnter = function(self) end,
    onExit = function(self) end,
    inside = function(self)
        if self.currentDistance < 2.0 then
            lib.showTextUI("[E] - Interact")
            if IsControlJustPressed(0, 38) then lib.hideTextUI(); return end
        end
    end,
})
```

## Text UI
```lua
lib.showTextUI("[E] - Open", { position = "right-center", icon = "hand" })
lib.hideTextUI()
-- Server -> Client
TriggerClientEvent("ox_lib:showTextUI", source, "[E] - Open")
```

## Context Menu
```lua
lib.registerContext({
    id = "ctx_menu",
    title = "Actions",
    options = {
        { title = "Option 1", icon = "fa-solid fa-check", onSelect = function() end },
        { title = "Option 2", description = "Desc", disabled = true },
    },
})
lib.showContext("ctx_menu")
```
