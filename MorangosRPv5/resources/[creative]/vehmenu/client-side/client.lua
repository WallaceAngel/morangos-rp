-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp", "lib/Tunnel")
local Proxy = module("vrp", "lib/Proxy")
vRP = Proxy.getInterface("vRP")
vSERVER = Tunnel.getInterface("vehmenu")
-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIABLES
-----------------------------------------------------------------------------------------------------------------------------------------
local vehMenu = false
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADFOCUS
-----------------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()
    SetNuiFocus(false, false)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- VEHCONTROL
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("enterVehmenus", function(source, args, rawCommand)
    if not LocalPlayer["state"]["Commands"] and not LocalPlayer["state"]["Handcuff"] and not vehMenu and
        MumbleIsConnected() and LocalPlayer["state"]["Route"] < 900000 then
        local ped = PlayerPedId()
        if not IsEntityInWater(ped) and GetEntityHealth(ped) > 101 then
            local vehicle = vRP.vehList(7)
            if vehicle then
                SendNUIMessage({
                    show = true
                })
                SetCursorLocation(0.5, 0.8)
                SetNuiFocus(true, true)
                vehMenu = true
            end
        end
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- VEHCONTROL
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterKeyMapping("enterVehmenus", "Interação veícular.", "keyboard", "F1")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CLOSESYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("closeSystem", function()
    SendNUIMessage({
        show = false
    })
    SetCursorLocation(0.5, 0.5)
    SetNuiFocus(false, false)
    vehMenu = false
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- MENUACTIVE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("menuActive", function(data)
    local ped = PlayerPedId()
    if GetVehiclePedIsTryingToEnter(ped) <= 0 then
        if data["active"] == "chest" then
            TriggerServerEvent("trunkchest:openTrunk")

            SendNUIMessage({
                show = false
            })
            SetCursorLocation(0.5, 0.5)
            SetNuiFocus(false, false)
            vehMenu = false
        elseif data["active"] == "door1" then
            TriggerServerEvent("player:Doors", "1")
        elseif data["active"] == "door2" then
            TriggerServerEvent("player:Doors", "2")
        elseif data["active"] == "door3" then
            TriggerServerEvent("player:Doors", "3")
        elseif data["active"] == "door4" then
            TriggerServerEvent("player:Doors", "4")
        elseif data["active"] == "trunk" then
            TriggerServerEvent("player:Doors", "5")
        elseif data["active"] == "hood" then
            TriggerServerEvent("player:Doors", "6")
        elseif data["active"] == "vtuning" then
            TriggerEvent("engine:vehTuning")

            SendNUIMessage({
                show = false
            })
            SetCursorLocation(0.5, 0.5)
            SetNuiFocus(false, false)
            vehMenu = false
        end
    end
end)

local autopilotActive = false
local blipX = 0.0
local blipY = 0.0
local blipZ = 0.0
RegisterNetEvent("autopilot:start")
AddEventHandler("autopilot:start", function(source)
    local player = GetPlayerPed(source)
    local vehicle = GetVehiclePedIsIn(player, false)
    local model = GetEntityModel(vehicle)
    local displaytext = GetDisplayNameFromVehicleModel(model)
    local blip = GetFirstBlipInfoId(8)
    if (blip ~= nil and blip ~= 0) then
        local coord = GetBlipInfoIdCoord(blip)
        blipX = coord.x
        blipY = coord.y
        blipZ = coord.z
        TaskVehicleDriveToCoordLongrange(player, vehicle, blipX, blipY, blipZ, 32.00, 263103, 20.0)
        autopilotActive = true
    else
        TriggerEvent("Notify", "amarelo", "Preciso primeiro de uma rota.", 5000)
    end
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(200)
        if autopilotActive then
            local coords = GetEntityCoords(GetPlayerPed(PlayerId()))
            local blip = GetFirstBlipInfoId(8)
            local coord = GetBlipInfoIdCoord(blip)
            local dist = Vdist(coords.x, coords.y, coords.z, blipX, blipY, blipZ)
            if dist <= 50 then
                local player = GetPlayerPed(PlayerId())
                local vehicle = GetVehiclePedIsIn(player, false)
                SetVehicleForwardSpeed(vehicle, 25.0)
                Citizen.Wait(500)
                SetVehicleForwardSpeed(vehicle, 20.0)
                Citizen.Wait(500)
                SetVehicleForwardSpeed(vehicle, 15.0)
                Citizen.Wait(500)
                SetVehicleForwardSpeed(vehicle, 7.0)
                ClearPedTasks(player)
                Citizen.Wait(3000)
                SetVehicleForwardSpeed(vehicle, 0.0)
                TriggerServerEvent("inventory:Cancel")
                TriggerEvent("Notify", "verde", "Você chegou ao seu destino.", 5000)
                autopilotActive = false
            end
        end
    end
end)

RegisterCommand("autopilot", function(args, raw)
    local ped = PlayerPedId()
    if IsPedInAnyVehicle(ped) then
        local vehicle = GetVehiclePedIsUsing(ped)
        local platext = GetVehicleNumberPlateText(vehicle)
        if vSERVER.autoPilot(platext) then
            local src = PlayerId()
            TriggerEvent("autopilot:start", src)
        end
    end
end)
