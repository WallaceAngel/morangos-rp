-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp", "lib/Tunnel")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
sVRP = Tunnel.getInterface("vrp")
sGARAGES = Tunnel.getInterface("garages")
-----------------------------------------------------------------------------------------------------------------------------------------
-- VEHICLEDATA
-----------------------------------------------------------------------------------------------------------------------------------------
function vehicleData(Vehicle)
    local getRemap = sGARAGES.getRemap(GetVehicleNumberPlateText(Vehicle))
    local vehBoost = {}
    if getRemap then
        local turboActive = 0
        if IsToggleModOn(Vehicle, 18) then
            if parseInt(getRemap.cust_turbo) > 10 then
                turboActive = getRemap.cust_turbo
            else
                turboActive = 10
            end
        else
            turboActive = 0
        end
        vehBoost = {
            ori_boost = getRemap.ori_boost,
            ori_fuelMix = getRemap.ori_fuelMix,
            ori_clutchUp = getRemap.ori_clutchUp,
            ori_clutchDown = getRemap.ori_clutchDown,
            ori_controlTraction = getRemap.ori_controlTraction,
            ori_tractionFront = getRemap.ori_tractionFront,
            ori_tractionLateral = getRemap.ori_tractionLateral,
            ori_biasBrake = getRemap.ori_biasBrake,
            ori_suspensionForce = getRemap.ori_suspensionForce,
            ori_steeringLock = getRemap.ori_steeringLock,
            cust_boost = getRemap.cust_boost,
            cust_fuelMix = getRemap.cust_fuelMix,
            cust_topSpeed = getRemap.cust_topSpeed,
            cust_clutchUp = getRemap.cust_clutchUp,
            cust_clutchDown = getRemap.cust_clutchDown,
            cust_controlTraction = getRemap.cust_controlTraction,
            cust_tractionFront = getRemap.cust_tractionFront,
            cust_tractionLateral = getRemap.cust_tractionLateral,
            cust_biasBrake = getRemap.cust_biasBrake,
            cust_suspensionForce = getRemap.cust_suspensionForce,
            cust_steeringLock = getRemap.cust_steeringLock,
            cust_popsandbangs = getRemap.cust_popsandbangs,
            cust_turbo = turboActive
        }
    else
        local turboActive = 0
        if IsToggleModOn(Vehicle, 18) then
            turboActive = 10
        else
            turboActive = 0
        end
        vehBoost = {
            ori_boost = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fInitialDriveForce"),
            ori_fuelMix = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fDriveInertia"),
            cust_clutchUp = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fClutchChangeRateScaleUpShift"),
            cust_clutchDown = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fClutchChangeRateScaleDownShift"),
            ori_controlTraction = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fLowSpeedTractionLossMult"),
            ori_tractionFront = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fTractionLossMult"),
            ori_tractionLateral = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fTractionCurveLateral"),
            ori_biasBrake = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fBrakeBiasFront"),
            cust_suspensionForce = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fSuspensionForce"),
            cust_steeringLock = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fSteeringLock"),
            cust_boost = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fInitialDriveForce"),
            cust_fuelMix = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fDriveInertia"),
            cust_controlTraction = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fLowSpeedTractionLossMult"),
            cust_tractionFront = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fTractionLossMult"),
            cust_tractionLateral = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fTractionCurveLateral"),
            cust_biasBrake = GetVehicleHandlingFloat(Vehicle, "CHandlingData", "fBrakeBiasFront"),
            cust_topSpeed = 0,
            cust_popsandbangs = 0,
            cust_turbo = turboActive
        }
    end
    return vehBoost
end

function resetVehicleData(Vehicle)
    local getRemap = sGARAGES.getRemap(GetVehicleNumberPlateText(Vehicle))
    local vehBoost = {}
    if getRemap then
        local turboActive = 0
        if IsToggleModOn(Vehicle, 18) then
            turboActive = 10
        else
            turboActive = 0
        end
        vehBoost = {
            ori_boost = getRemap.ori_boost,
            ori_fuelMix = getRemap.ori_fuelMix,
            ori_clutchUp = getRemap.ori_clutchUp,
            ori_clutchDown = getRemap.ori_clutchDown,
            ori_controlTraction = getRemap.ori_controlTraction,
            ori_tractionFront = getRemap.ori_tractionFront,
            ori_tractionLateral = getRemap.ori_tractionLateral,
            ori_biasBrake = getRemap.ori_biasBrake,
            ori_suspensionForce = getRemap.ori_suspensionForce,
            ori_steeringLock = getRemap.ori_steeringLock,
            cust_boost = getRemap.ori_boost,
            cust_fuelMix = getRemap.ori_fuelMix,
            cust_topSpeed = 0,
            cust_clutchUp = getRemap.ori_clutchUp,
            cust_clutchDown = getRemap.ori_clutchDown,
            cust_controlTraction = getRemap.ori_controlTraction,
            cust_tractionFront = getRemap.ori_tractionFront,
            cust_tractionLateral = getRemap.ori_tractionLateral,
            cust_biasBrake = getRemap.ori_biasBrake,
            cust_suspensionForce = getRemap.ori_suspensionForce,
            cust_steeringLock = getRemap.ori_steeringLock,
            cust_popsandbangs = 0,
            cust_turbo = turboActive
        }
    end
    return vehBoost
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- SAVEDATA
-----------------------------------------------------------------------------------------------------------------------------------------
function saveData(Vehicle, data)
    local minusTurbo = 0
    if parseInt(data["turbo"]) >= 10 then
        minusTurbo = 10
    end
    SetVehicleHandlingFloat(Vehicle, "CHandlingData", "fInitialDriveForce", ((data["boost"] +
        ((data["turbo"] - minusTurbo) * 0.004)) - (data["topSpeed"] * 0.015)) * 1.0)
    SetVehicleHandlingFloat(Vehicle, "CHandlingData", "fDriveInertia", data["fuelMix"] * 1.0)
    SetVehicleHandlingFloat(Vehicle, "CHandlingData", "fClutchChangeRateScaleUpShift", tonumber(data["clutchUp"] * 1.00))
    SetVehicleHandlingFloat(Vehicle, "CHandlingData", "fClutchChangeRateScaleDownShift",
        tonumber(data["clutchDown"] * 1.00))
    SetVehicleHandlingFloat(Vehicle, "CHandlingData", "fLowSpeedTractionLossMult", data["controlTraction"] * 1.0)
    SetVehicleHandlingFloat(Vehicle, "CHandlingData", "fTractionCurveLateral", data["tractionLateral"] * 1.0)
    SetVehicleHandlingFloat(Vehicle, "CHandlingData", "fTractionLossMult", data["tractionFront"] * 1.0)
    SetVehicleHandlingFloat(Vehicle, "CHandlingData", "fBrakeBiasFront", data["biasBrake"] * 1.0)
    SetVehicleHandlingFloat(Vehicle, "CHandlingData", "fSuspensionForce", data["suspensionForce"] * 1.0)
    SetVehicleHandlingFloat(Vehicle, "CHandlingData", "fSteeringLock", data["steeringLock"] * 1.0)
    if data["popsandbangs"] == "0" then
        EnableVehicleExhaustPops(Vehicle, false)
    else
        EnableVehicleExhaustPops(Vehicle, true)
    end
    ModifyVehicleTopSpeed(Vehicle, data["topSpeed"] * 1.0)
    local vehSetRemap = vehicleData(Vehicle)
    vehSetRemap["cust_boost"] = data["boost"] * 1.0
    vehSetRemap["cust_fuelMix"] = data["fuelMix"] * 1.0
    vehSetRemap["cust_topSpeed"] = data["topSpeed"] * 1.0
    vehSetRemap["cust_clutchUp"] = data["clutchUp"] * 1.0
    vehSetRemap["cust_clutchDown"] = data["clutchDown"] * 1.0
    vehSetRemap["cust_controlTraction"] = data["controlTraction"] * 1.0
    vehSetRemap["cust_tractionLateral"] = data["tractionLateral"] * 1.0
    vehSetRemap["cust_tractionFront"] = data["tractionFront"] * 1.0
    vehSetRemap["cust_biasBrake"] = data["biasBrake"] * 1.0
    vehSetRemap["cust_suspensionForce"] = data["suspensionForce"] * 1.0
    vehSetRemap["cust_steeringLock"] = data["steeringLock"] * 1.0
    vehSetRemap["cust_popsandbangs"] = data["popsandbangs"]
    vehSetRemap["cust_turbo"] = data["turbo"]
    TriggerServerEvent("garages:saveRemap", GetVehicleNumberPlateText(Vehicle), json.encode(vehSetRemap))
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- TOGGLEMENU
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("togglemenu", function()
    SetNuiFocus(false, false)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SAVE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("save", function(data)
    local ped = PlayerPedId()
    if IsPedInAnyVehicle(ped) then
        local vehicle = GetVehiclePedIsIn(ped)
        if GetPedInVehicleSeat(vehicle, -1) == ped then
            TriggerEvent("Notify", "verde", "Modificações aplicadas.", 5000)
            saveData(vehicle, data)
        end
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- RESET
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("reset", function(data)
    local ped = PlayerPedId()
    if IsPedInAnyVehicle(ped) then
        local vehicle = GetVehiclePedIsIn(ped)
        if GetPedInVehicleSeat(vehicle, -1) == ped and GetVehicleClass(vehicle) <= 7 then
            SetNuiFocus(true, true)
            SendNUIMessage({
                type = "togglemenu",
                state = true,
                data = resetVehicleData(vehicle)
            })
        end
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- NOTEBOOK:OPENSYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("notebook:openSystem")
AddEventHandler("notebook:openSystem", function()
    local ped = PlayerPedId()
    if IsPedInAnyVehicle(ped) then
        local vehicle = GetVehiclePedIsIn(ped)
        if GetPedInVehicleSeat(vehicle, -1) == ped and GetVehicleClass(vehicle) <= 7 then
            SetNuiFocus(true, true)
            SendNUIMessage({
                type = "togglemenu",
                state = true,
                data = vehicleData(vehicle)
            })
        else
            TriggerEvent("Notify", "vermelho", "Este veiculo não permite remap.", 5000)
        end
    end
end)
