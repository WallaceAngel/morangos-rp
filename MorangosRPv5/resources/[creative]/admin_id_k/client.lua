-----------------------------------------------------------------------------------------------------------------------------------------
-- importa os Utils do VRP
-----------------------------------------------------------------------------------------------------------------------------------------	
local Tunnel = module("vrp", "lib/Tunnel")
local Proxy = module("vrp", "lib/Proxy")

-----------------------------------------------------------------------------------------------------------------------------------------
-- Tunnel e Proxy VRP
-----------------------------------------------------------------------------------------------------------------------------------------
vRPS = Tunnel.getInterface("vRP")
vRPclient = Proxy.getInterface("vRP")

-----------------------------------------------------------------------------------------------------------------------------------------
-- Tunnel e Proxy do Resource
-----------------------------------------------------------------------------------------------------------------------------------------
vRPidd = {}
Tunnel.bindInterface("vrp_admin_ids", vRPidd)
Proxy.addInterface("vrp_admin_ids", vRPidd)
SVIDclient = Tunnel.getInterface("admin_id_k")

-----------------------------------------------------------------------------------------------------------------------------------------
-- variavels de Configuração
-----------------------------------------------------------------------------------------------------------------------------------------
local players = {}
local admin = {}
local mostrarid = false
local distancia = nil
local serverSource = nil
local blips = {}

-- [ IDS NA CABEÇA ]-----------------------------------------------------------------------------------------------------------
RegisterNetEvent('mostrarid')
AddEventHandler('mostrarid', function(dist)
    if dist ~= nil and parseInt(dist) <= 500 then
        distancia = parseInt(dist)
    else
        distancia = 300
    end
    if mostrarid then
        mostrarid = false
        for _, blip in pairs(blips) do
            RemoveBlip(blip)
        end
        blips = {}
        TriggerEvent("Notify", "vermelho", "Mostrar IDs: <b>OFF</b>.", 5000)
    else
        mostrarid = true
        Citizen.CreateThread(function()
            while mostrarid do
                players = SVIDclient.getPlayers()
                for _, pid in ipairs(GetActivePlayers()) do
                    serverSource = GetPlayerServerId(pid)
                    local player = GetPlayerPed(pid)
                    players[serverSource]['health'] = GetEntityHealth(player) - 100
                    players[serverSource]['armor'] = GetPedArmour(player)
                    players[serverSource]['pid'] = pid
                    if blips[player] == nil and pid ~= PlayerId() then
                        local new_blip = AddBlipForEntity(player)
                        blips[player] = new_blip
                        SetBlipAsFriendly(new_blip, true)
                        SetBlipScale(new_blip, 0.9)
                        SetBlipNameToPlayerName(new_blip, pid)
                        SetBlipCategory(new_blip, 2)
                    end
                end
                Wait(2000)
            end
        end)
        Wait(100)
        Citizen.CreateThread(function()
            while mostrarid do
                idle = 5
                for source, value in pairs(players) do
                    local x1, y1, z1 = table.unpack(GetEntityCoords(PlayerPedId(), true))
                    local x2, y2, z2 = table.unpack(GetEntityCoords(GetPlayerPed(value.pid), true))
                    distance = #(vector3(x1, y1, z1) - vector3(x2, y2, z2))
                    if (PlayerPedId() ~= GetPlayerPed(value.pid)) then
                        if ((distance < distancia)) then
                            DrawText3D(x2, y2, z2 + 0.4,
                                "~y~[ " .. value.id .. " ]~w~\n" .. value.name .. " " .. value.lastname .. "\n" ..
                                    "~g~Vida: " .. value.health .. " ~w~/ ~r~Colete: " .. value.armor)
                        end
                    end
                end
                Citizen.Wait(idle)
            end
        end)
        TriggerEvent("Notify", "verde", "Mostrar IDs: <b>ON</b>.", 5000)
    end
end)

local godmodeActived = false
local godmodeActivedFire = false
local flashActived = false
local superjump = false

RegisterNetEvent("admin_id:toggleGodmode", function()
    if not godmodeActived then
        godmodeActived = true
        TriggerEvent("Notify", "verde", "Imortalidade ativada", 5000, "bottom")
        SetEntityInvincible(PlayerPedId(), true) -- mqcu
        -- SetEntityProofs(PlayerPedId(), true, true, true, true, true, true, 1, true)
    else
        godmodeActived = false
        SetEntityInvincible(PlayerPedId(), false)
        -- SetEntityProofs(PlayerPedId(), false, false, false, false, false, false, 0, false)
        TriggerEvent("Notify", "verde", "Imortalidade desativada", 5000, "bottom")
    end
end)

RegisterNetEvent("admin_id:toggleFlash", function()
    if not flashActived then
        flashActived = true
        TriggerEvent("Notify", "verde", "Super velocidade ativada", 5000, "bottom")
        SetRunSprintMultiplierForPlayer(PlayerId(), 1.49)
        SetPedMoveRateOverride(PlayerId(), 10.0)
    else
        flashActived = false
        SetRunSprintMultiplierForPlayer(PlayerId(), 1.0)
        TriggerEvent("Notify", "verde", "Super velocidade desativada", 5000, "bottom")
    end
end)

RegisterNetEvent("admin_id:makeFly", function()
    local ped = PlayerPedId()
    local x, y, z = table.unpack(GetEntityCoords(ped))

    SetEntityCoords(ped, x, y, z + 500)
end)

RegisterNetEvent("admin_id:ragdoll", function()
    SetPedToRagdollWithFall(PlayerPedId(), 1500, 2000, 0, ForwardVector, 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0)
end)

RegisterNetEvent("admin_id:superjump", function()
    if not superjump then
        TriggerEvent("Notify", "verde", "Super pulo ativado", 5000, "bottom")
        superjump = true
        while superjump do
            Citizen.Wait(0)
            SetSuperJumpThisFrame(PlayerId())
        end
    else
        TriggerEvent("Notify", "vermelho", "Super pulo desativado", 5000, "bottom")
        superjump = false
    end
end)

RegisterNetEvent("admin_id:fire", function(source)
    local ped = PlayerPedId()
    if not godmodeActivedFire then
        godmodeActivedFire = true
        while godmodeActivedFire do
            StartEntityFire(ped)
            vRPclient.revivePlayer(200)
            Wait(1000)
        end
    else
        godmodeActivedFire = false
        Wait(500)
        StopEntityFire(ped)
        vRPclient.revivePlayer(200)
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- ADMIN:SPECTATE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("admin_id:spectate")
AddEventHandler("admin_id:spectate", function(numSource)
    if not NetworkIsInSpectatorMode() then
        local Pid = GetPlayerFromServerId(numSource)
        local Ped = GetPlayerPed(Pid)
        NetworkSetInSpectatorMode(true, Ped)
    else
        NetworkSetInSpectatorMode(false)
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- cria o texto 3D
-----------------------------------------------------------------------------------------------------------------------------------------
function DrawText3D(x, y, z, text)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    local px, py, pz = table.unpack(GetGameplayCamCoords())
    local dist = #(vector3(px, py, pz) - vector3(x, y, z))
    dist = dist > 10 and 10 or dist
    local scale = (1 / dist) * 2
    if onScreen then
        SetTextFont(7)
        SetTextScale(0.0, scale)
        SetTextColour(255, 255, 255, 215)
        SetTextEdge(2, 0, 0, 0, 150)
        SetTextDropShadow()
        SetTextOutline()
        SetTextEntry("STRING")
        SetTextCentre(1)
        AddTextComponentString(text)
        DrawText(_x, _y)
    end
end
