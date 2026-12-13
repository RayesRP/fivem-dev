# FIVEM-NATIVE.md — Commonly Used FiveM Natives

Full reference: https://docs.fivem.net/natives/

## Player / Ped
| Native | Params | Returns |
|--------|--------|---------|
| GetPlayerPed(playerId) | playerId (int) | ped (int) |
| GetPlayerServerId(player) | player (int) | serverId (int) |
| GetPlayerFromServerId(serverId) | serverId (int) | player (int) |
| GetPlayerName(playerId) | playerId (int) | name (string) |
| NetworkIsPlayerActive(playerId) | playerId (int) | bool |
| GetEntityCoords(entity) | entity (int) | vector3 |
| GetEntityHeading(entity) | entity (int) | float |
| IsPedInAnyVehicle(ped, atGetIn) | ped (int), bool | bool |
| GetVehiclePedIsIn(ped, lastVehicle) | ped (int), bool | vehicle (int) |
| SetEntityCoords(entity, x, y, z, ...) | entity, coords, boolx4 | |

## Streaming
| Native | Use |
|--------|-----|
| RequestModel(hash) | Load model |
| HasModelLoaded(hash) | Check loaded |
| RequestAnimDict(dict) | Load animation dict |
| HasAnimDictLoaded(dict) | Check loaded |
| RequestNamedPtfxAsset(asset) | Load particle effect |

## Control / Input
| Native | Use |
|--------|-----|
| IsControlPressed(index, control) | Hold check |
| IsControlJustPressed(index, control) | Single press |
| IsDisabledControlPressed(index, control) | Hold even when UI open |

## World / Objects
| Native | Params |
|--------|--------|
| CreateObject(hash, x, y, z, isNetwork, netMissionEntity, doorFlag) | hash, coords, boolx3 |
| DeleteEntity(entity) | entity (int) |
| DoesEntityExist(entity) | entity (int) -> bool |
| GetClosestObjectOfType(x, y, z, radius, hash, isMission, p6, p7) | coords, radius, hash, bool |

## Blips
| Native | Use |
|--------|-----|
| AddBlipForCoord(x, y, z) | Create blip -> returns blip (int) |
| SetBlipSprite(blip, spriteId) | Set icon |
| SetBlipColour(blip, colorId) | Set color |
| SetBlipScale(blip, scale) | Set size |
| RemoveBlip(blip) | Delete blip |

## Timers
| Native | Use |
|--------|-----|
| Wait(ms) | Pause execution |
| SetTimeout(fn, ms) | Run after delay |
| Citizen.CreateThread(fn) | Start coroutine |

## Markers
DrawMarker(type, x, y, z, dirX, dirY, dirZ, rotX, rotY, rotZ, scaleX, scaleY, scaleZ, r, g, b, a, bobUpAndDown, faceCamera, p19, rotate, textureDict, textureName, drawOnEnts)
Common types: 1 (cylinder), 2 (cone), 21 (checkpoint), 25 (cube), 27 (horiz circle), 28 (vert circle).

## Network
| Native | Use |
|--------|-----|
| NetworkGetNetworkIdFromEntity(entity) | Get net ID |
| NetworkGetEntityFromNetworkId(netId) | Get entity from net ID |
| NetworkRequestControlOfEntity(entity) | Take network ownership |
