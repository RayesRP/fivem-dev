# FIVEM-OX_INVENTORY.md — ox_inventory

Docs: https://overextended.dev/docs

## Exports
```lua
-- Count item in player inventory
local count = exports.ox_inventory:GetItemCount(source, "item_name")

-- Add / Remove
exports.ox_inventory:AddItem(source, "item_name", count, metadata)
exports.ox_inventory:RemoveItem(source, "item_name", count, metadata)

-- Search by metadata
local slot = exports.ox_inventory:Search(source, "slots", "item_name", metadata)

-- Open containers
exports.ox_inventory:openInventory(source, "stash", { id = "stash_id" })
exports.ox_inventory:openInventory(source, "shop", { id = "shop_id" })
exports.ox_inventory:openInventory(source, "trunk", { plate = plate })
exports.ox_inventory:openInventory(source, "glovebox", { plate = plate })
exports.ox_inventory:openInventory(source, "drop", { id = dropId })
```

## Usable Items
```lua
-- Server: item use event
RegisterNetEvent("ox_inventory:server:useItem", function(slot, metadata)
    -- item was used from slot
end)
```

## Items Config (data/items.lua)
```lua
return {
    ["item_name"] = {
        label = "Display Name",
        weight = 100,  -- grams
        stack = true,
        close = false,
        description = "Description"
    },
    ["weapon_"] = {
        label = "Weapon",
        weight = 1000,
        stack = false,
        type = "weapon",
        throwable = false,
        ammo = false,
    }
}
```
