# FIVEM-UI3D.md — 3D UI Patterns

## 3D Marker with Interactive Prompt
```lua
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        local ped = PlayerPedId()
        local pedCoords = GetEntityCoords(ped)
        local dist = #(pedCoords - vec3(targetX, targetY, targetZ))

        if dist < 5.0 then
            DrawMarker(1, targetX, targetY, targetZ - 0.98,
                0, 0, 0, 0, 0, 0, 1.0, 1.0, 0.5,
                255, 255, 255, 155, false, false, 2,
                false, nil, nil, false)

            if dist < 1.5 then
                DrawText3D(targetX, targetY, targetZ + 0.2,
                    "Press ~g~[E]~w~ to interact")
                if IsControlJustPressed(0, 38) then  -- E key
                    -- action
                end
            end
        else
            Citizen.Wait(500)
        end
    end
end)
```

## NUI (Browser-based)
```lua
-- Client: Show NUI
SetNuiFocus(true, true)
SendNUIMessage({ type = "openUI", data = {} })

-- Client: Receive from NUI
RegisterNUICallback("submitData", function(body, result)
    SetNuiFocus(false, false)
    result({ ok = true })
end)

-- HTML/JS side:
-- POST to: "https://cfx-nui-" + GetParentResourceName() + "/submitData"
```

## 3D Tilted UI
- Uses NUI with CSS: transform: rotateX(60deg) perspective(500px)
- Position updates via SendNUIMessage in client loop
- SetNuiFocus must stay false for 3D overlay
