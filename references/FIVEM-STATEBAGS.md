# FiveM State Bags

State bag adalah kumpulan key/value arbitrary yang menempel pada sebuah entity, player, atau server (global). Ini adalah pengganti modern dari Decors, dan cara paling efisien untuk sync data antar client/server tanpa bikin event/callback sendiri.

**⚠️ Entity state bag adalah fitur OneSync.** Tanpa OneSync aktif, state bag pada entity tidak akan berjalan. Player state & GlobalState tetap butuh OneSync juga.

---

## 1. Tiga Jenis State Bag

| Jenis | Akses | Siapa yang boleh set (default) |
|---|---|---|
| `GlobalState` | Server & Client | Hanya server yang bisa set nilainya, tapi client bisa set state lokalnya sendiri (tidak akan replikasi ke server) |
| `Player(src).state` / `LocalPlayer.state` | Server & Client | Owning player (dirinya sendiri) dan server |
| `Entity(ent).state` | Server & Client | Owning player dari entity tersebut, dan server |

Perilaku ini bisa diubah total jadi **server-only** lewat convar `sv_stateBagStrictMode true` — kalau ini aktif, hanya server yang boleh menulis state bag apapun.

---

## 2. GlobalState

Variabel global yang dishare ke semua resource, server, dan client. **Jangan taruh data sensitif** — semua isi GlobalState direplikasi ke tiap client yang terhubung.

```lua
-- Server
GlobalState.moneyEnabled = true
print(GlobalState.moneyEnabled) -- true

-- Client
print(GlobalState.moneyEnabled) -- true (ikut dari server)
GlobalState.moneyEnabled = false
print(GlobalState.moneyEnabled) -- false (hanya lokal, TIDAK direplikasi balik ke server)
```

GlobalState **hanya bisa diset dari server untuk direplikasi**. Set dari client tidak akan pernah sampai ke server.

---

## 3. Player State

```lua
-- Server: 'source' adalah player source
local ply = Player(source).state
ply.alive = true
print(ply.alive) -- true
```

```lua
-- Client
print(LocalPlayer.state.alive) -- true, ikut dari server
LocalPlayer.state:set('alive', false, true) -- replikasi ke server & client lain
```

Hanya **owning player** yang boleh replikasi state bag miliknya sendiri. `Player(1)` tidak bisa mengubah state bag milik `Player(2)` — request seperti itu ditolak server.

---

## 4. Entity State

Sama persis pola-nya dengan Player state, tapi pakai network id entity.

```lua
-- Server: 'vehNet' adalah network id kendaraan
local ent = Entity(NetworkGetEntityFromNetworkId(vehNet))
ent.state.exploded = false
print(ent.state.exploded) -- false
```

```lua
-- Client
local ent = Entity(NetToVeh(vehNet))
print(ent.state.exploded) -- false
ent.state:set('exploded', true, true) -- replikasi
print(ent.state.exploded) -- true
```

Entity yang **tidak networked** tetap bisa punya state bag, tapi statenya ikut hilang begitu entity keluar dari scope player.

---

## 5. `set()` vs Assignment Langsung

Assignment langsung (`state.key = value`) di server otomatis replikasi ke semua client. Di client, assignment langsung **hanya lokal** — tidak replikasi kemana pun kecuali pakai `:set()` dengan parameter ketiga `true`.

```lua
-- replicate ke server/client
someState:set('alive', false, true)

-- HANYA lokal, tidak direplikasi
someState.alive = false
```

Parameter `:set(key, value, replicate)`:
1. `key` — nama key
2. `value` — nilai baru
3. `replicate` — `true`/`false`, apakah direplikasi ke sisi lain

---

## 6. Shallow Limitations (Getter/Setter Naif)

State getter/setter **tidak deep** — hanya operasi *direct set* yang serialize ulang seluruh state ke game. Ini sering jadi sumber bug "state gak ke-update".

```lua
-- ❌ SALAH — TIDAK akan replikasi
Entity(x).state.data.y = 'b'

-- ❌ LAMBAT — deserialize `data` dua kali
local y = Entity(x).state.data.y
local z = Entity(x).state.data.z

-- ✅ BENAR — pakai key granular
Entity(x).state['data:y'] = 'b'
```

Kalau butuh nested object, simpan sebagai satu field JSON-like table lalu **replace seluruh table sekaligus**, jangan mutate field di dalamnya secara langsung.

---

## 7. State Bag Change Handler

Cara listen perubahan value pada state bag tertentu — dipakai server maupun client.

```lua
---@param key string Key filter, nil = semua key
---@param bagName string|nil Bag filter (misal 'entity:5'), nil = semua bag
AddStateBagChangeHandler('exploded', nil, function(bagName, key, value, _unused, replicated)
    if not value then return end -- hanya proses saat value jadi true

    local ent = GetEntityFromStateBagName(bagName)
    if ent == 0 then return end -- entity sudah tidak ada

    local coords = GetEntityCoords(ent)
    AddExplosion(coords, 0xFFFFFFFF, 1.0, true, false, 1.0)
end)
```

Callback signature: `(bagName, key, value, _unused, replicated)`.

Untuk parse `bagName` jadi network id, hati-hati dengan `string.gsub` — ia return **string + jumlah replace**, sedangkan `tonumber` argumen kedua adalah base. Jangan langsung nest:

```lua
-- ❌ SALAH — count dari gsub kepakai sebagai base di tonumber
local netId = tonumber(string.gsub(bagName, 'entity:', ''))

-- ✅ BENAR — pisahkan dulu, baru tonumber dengan base 10
local raw = string.gsub(bagName, 'entity:', '')
local netId = tonumber(raw, 10)
```

`bagName` formatnya salah satu dari: `player:<serverId>`, `entity:<netId>`, atau `localEntity:<netId>`.

---

## 8. Kapan Pakai / Tidak Pakai State Bag

- ✅ Cocok untuk data kecil yang sering dicek banyak script (status ped, lock kendaraan, flag sederhana) — overhead per-frame sangat kecil (~0.1ms).
- ❌ Jangan taruh data besar di state bag kalau direplikasi — pakai Latent Events untuk payload besar supaya tidak blocking network thread client.
- ❌ Kalau ada native langsung untuk kebutuhannya (misal cek koordinat via native), tetap pakai native — native selalu lebih cepat dari state bag (ada overhead serialize/deserialize).
- Entity harus sudah **exist** dulu sebelum state bag bisa dipasang — tidak ada cara spawn entity dengan state bag langsung terpasang. Solusi umum: pasang state awal saat event `entityCreating`, atau kirim ulang net id ke server setelah entity selesai dibuat lalu set state di situ.

---

## 9. Natives Terkait

| Native | Fungsi |
|---|---|
| `AddStateBagChangeHandler` | Register handler saat key tertentu berubah |
| `GetStateBagKeys(bagName)` | Ambil semua key dalam sebuah state bag |
| `GetStateBagValue(bagName, key)` | Ambil value tanpa lewat `Entity()/Player()` wrapper |
| `SetStateBagValue(bagName, key, value, valueLength, replicated)` | Set value langsung by bag name (dipakai internal wrapper, hindari dipakai manual kecuali paham resiko) |
| `GetEntityFromStateBagName(bagName)` | Resolve `bagName` (`entity:<netId>`) balik ke entity handle lokal |

Tidak ada native untuk **menghapus** key dari state bag — set ke `nil` juga tidak didukung. Kalau butuh "reset", set ke sentinel value (misal `false`/`0`/string kosong) dan cek itu di consumer-nya.
