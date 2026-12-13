# FIVEM-QBOX_LIB.md — qbx_lib Utilities

Docs: https://docs.qbox.re/resources/qbx_core/convars

## Callbacks
```lua
-- Client: wait for server response
local result = qbx.callback:Await("server-event", args)
-- Server: register callback
qbx.callback:Register("server-event", function(source, args, cb)
    cb(result)
end)
```

## Notifications
```lua
-- Server
exports.qbx_core:Notify(source, "success", "Message", 3000)
-- types: "success", "error", "info", "warning"
```

## Math / Table Utils
```lua
qbx.math.clamp(value, min, max)
qbx.math.round(value, decimals)
qbx.table.filter(tbl, fn)
qbx.table.map(tbl, fn)
```
