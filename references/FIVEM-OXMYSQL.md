# FIVEM-OXMYSQL.md — oxmysql

Docs: https://overextended.dev/docs

## Init
```lua
-- fxmanifest
server_scripts { "@oxmysql/lib/MySQL.lua" }
```

## Queries
```lua
-- Select (array of rows)
local result = MySQL.query.await("SELECT * FROM users WHERE citizenid = ?", { citizenId })

-- Single row (nil if not found)
local user = MySQL.single.await("SELECT * FROM users WHERE citizenid = ?", { citizenId })

-- Scalar (first column of first row)
local count = MySQL.scalar.await("SELECT COUNT(*) FROM users")

-- Insert / Update (no return, use for mutations)
MySQL.insert.await("INSERT INTO users (citizenid, money) VALUES (?, ?)", { citizenId, 0 })
MySQL.update.await("UPDATE users SET money = ? WHERE citizenid = ?", { newMoney, citizenId })
```

## Transactions
```lua
MySQL.transaction.await({
    "UPDATE users SET money = money - ? WHERE citizenid = ?",
    { 100, citizenId },
    "UPDATE users SET money = money + ? WHERE citizenid = ?",
    { 100, targetCitizenId },
})
```

## Prepared Statements
Always use ? placeholders. Never concatenate values into SQL strings.
