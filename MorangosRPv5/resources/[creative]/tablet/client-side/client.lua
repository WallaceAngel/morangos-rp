-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp", "lib/Tunnel")
local Proxy = module("vrp", "lib/Proxy")
vRP = Proxy.getInterface("vRP")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
vSERVER = Tunnel.getInterface("tablet")
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADFOCUS
-----------------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()
    SetNuiFocus(false, false)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- TABLET
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("tablet", function(source, args)
    TriggerEvent("tablet:enterTabletNotConce")
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- ENTERTABLET
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("tablet:setNui")
AddEventHandler("tablet:setNui", function(toggle)
    SetNuiFocus(toggle, toggle)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- ENTERTABLET
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("tablet:enterTablet")
AddEventHandler("tablet:enterTablet", function()
    if LocalPlayer["state"]["Route"] < 900000 then
        local ped = PlayerPedId()
        if not LocalPlayer["state"]["Buttons"] and not LocalPlayer["state"]["Commands"] and
            not LocalPlayer["state"]["Handcuff"] and GetEntityHealth(ped) > 101 then
            SetNuiFocus(true, true)
            SetCursorLocation(0.5, 0.5)
            SendNUIMessage({
                action = "openSystem"
            })
            if not IsPedInAnyVehicle(PlayerPedId()) then
                vRP.removeObjects()
                vRP.createObjects("amb@code_human_in_bus_passenger_idles@female@tablet@idle_a", "idle_b", "prop_cs_tablet",
                    49, 60309)
            end
        end
    end
end)

-----------------------------------------------------------------------------------------------------------------------------------------
-- ENTERTABLETNOTCONCE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("tablet:enterTabletNotConce")
AddEventHandler("tablet:enterTabletNotConce", function()
    local ped = PlayerPedId()
    if not LocalPlayer["state"]["Buttons"] and not LocalPlayer["state"]["Commands"] and
        not LocalPlayer["state"]["Handcuff"] and GetEntityHealth(ped) > 101 and vSERVER.checkTablet() and
        not IsEntityInWater(ped) and MumbleIsConnected() then
        SetNuiFocus(true, true)
        SetCursorLocation(0.5, 0.5)
        SendNUIMessage({
            action = "openSystem"
        })
        if not IsPedInAnyVehicle(PlayerPedId()) then
            vRP.removeObjects()
            vRP.createObjects("amb@code_human_in_bus_passenger_idles@female@tablet@idle_a", "idle_b", "prop_cs_tablet",
                49, 60309)
        end
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- CLOSESYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("closeSystem", function()
    vRP.removeObjects()
    SetNuiFocus(false, false)
    SetCursorLocation(0.5, 0.5)
    SendNUIMessage({
        action = "closeSystem"
    })
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTCARROS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("requestCarros", function(data, cb)
    cb({
        result = GlobalState["Cars"]
    })
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTMOTOS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("requestMotos", function(data, cb)
    cb({
        result = GlobalState["Bikes"]
    })
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTALUGUEL
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("requestAluguel", function(data, cb)
    cb({
        result = GlobalState["Rental"]
    })
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTPOSSUIDOS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("requestPossuidos", function(data, cb)
    cb({
        result = vSERVER.requestPossuidos()
    })
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTBUY
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("requestBuy", function(data)
    if MumbleIsConnected() then
        vSERVER.requestBuy(data["name"])
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTRENTAL
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("requestRental", function(data)
    if MumbleIsConnected() then
        vSERVER.requestRental(data["name"])
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- RENTALMONEY
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("rentalMoney", function(data)
    if MumbleIsConnected() then
        vSERVER.rentalMoney(data["name"])
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTTAX
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("requestTax", function(data)
    if MumbleIsConnected() then
        vSERVER.requestTax(data["name"])
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTTRANSF
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("requestTransf", function(data)
    if MumbleIsConnected() then
        SetNuiFocus(false, false)
        SetCursorLocation(0.5, 0.5)
        SendNUIMessage({
            action = "closeSystem"
        })

        vSERVER.requestTransf(data["name"])
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTSELL
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("requestSell", function(data)
    if MumbleIsConnected() then
        vSERVER.requestSell(data["name"])
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- TABLET:UPDATE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("tablet:Update")
AddEventHandler("tablet:Update", function(action)
    SendNUIMessage({
        action = action
    })
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- DRIVEABLES
-----------------------------------------------------------------------------------------------------------------------------------------
local vehDrive = nil
local benDrive = false
local benCoords = {{-45.73, -1096.32, 26.42, -10.41, -1083.5, 26.03, 127.04}, {1227.71, 2735.81, 38.01, 1208.91, 2710.99, 38.0, 181.42}}
local proxCoordsRet = {}
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTDRIVE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("requestDrive", function(data)
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local proxConce = false
    for k, v in pairs(benCoords) do
        local distance = #(coords - vector3(v[1], v[2], v[3]))
        if distance <= 15 then
            local driveIn, vehPlate = vSERVER.startDrive()
            if driveIn then
                SetNuiFocus(false, false)
                vRP.removeObjects()
                SetCursorLocation(0.5, 0.5)
                SendNUIMessage({
                    action = "closeSystem"
                })

                local ped = PlayerPedId()
                local coords = GetEntityCoords(ped)
                proxCoordsRet = {coords["x"], coords["y"], coords["z"]}

                TriggerEvent("races:insertList", true)
                LocalPlayer["state"]["Commands"] = true
                TriggerEvent("Notify", "azul", "Teste iniciado, para finalizar saia do veículo.", 5000)

                Citizen.Wait(1000)

                vehCreate(data["name"], vehPlate, k)

                Citizen.Wait(1000)

                SetPedIntoVehicle(ped, vehDrive, -1)
                benDrive = true
            else
                SetNuiFocus(true, true)
            end
        end
    end
    if not proxConce then
        SetNuiFocus(false, false)
        vRP.removeObjects()
        SendNUIMessage({
            action = "closeSystem"
        })
        TriggerEvent("Notify", "amarelo", "Dirija-se até a <b>Concessionária</b> para efetuar o teste.", 2000)
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- VEHCREATE
-----------------------------------------------------------------------------------------------------------------------------------------
function vehCreate(vehName, vehPlate, k)
    local mHash = GetHashKey(vehName)

    RequestModel(mHash)
    while not HasModelLoaded(mHash) do
        Citizen.Wait(1)
    end

    if HasModelLoaded(mHash) then
        vehDrive = CreateVehicle(mHash, benCoords[k][4], benCoords[k][5], benCoords[k][6], benCoords[k][7], false, false)

        SetEntityInvincible(vehDrive, true)
        SetVehicleNumberPlateText(vehDrive, vehPlate)
    end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADDRIVE
-----------------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()
    while true do
        local timeDistance = 999
        if benDrive then
            timeDistance = 1
            DisableControlAction(1, 69, false)

            local ped = PlayerPedId()
            if not IsPedInAnyVehicle(ped) then
                Citizen.Wait(1000)

                benDrive = false
                vSERVER.removeDrive()
                TriggerEvent("races:insertList", false)
                LocalPlayer["state"]["Commands"] = false
                SetEntityCoords(ped, proxCoordsRet[1], proxCoordsRet[2], proxCoordsRet[3], 1, 0, 0, 0)
                DeleteEntity(vehDrive)
            end
        end

        Citizen.Wait(timeDistance)
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIABLES
-----------------------------------------------------------------------------------------------------------------------------------------
local initVehicles = {}
-----------------------------------------------------------------------------------------------------------------------------------------
-- VEHICLES
-----------------------------------------------------------------------------------------------------------------------------------------
local Vehicles = { {
    ["coords"] = vector3(1221.37, 2732.91, 38.03),
    ["heading"] = 226.78,
    ["model"] = "golfgti",
    ["distance"] = 30
}}
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADVEHICLES
-----------------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()
    while true do
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)

        for k, v in pairs(Vehicles) do
            local distance = #(coords - v["coords"])
            if distance <= v["distance"] then
                if initVehicles[k] == nil then
                    local mHash = GetHashKey(v["model"])

                    RequestModel(mHash)
                    while not HasModelLoaded(mHash) do
                        Citizen.Wait(1)
                    end

                    if HasModelLoaded(mHash) then
                        initVehicles[k] = CreateVehicle(mHash, v["coords"], v["heading"], false, false)
                        SetVehicleNumberPlateText(initVehicles[k], "MORANGOS")
                        FreezeEntityPosition(initVehicles[k], true)
                        SetVehicleDoorsLocked(initVehicles[k], 2)
                        SetModelAsNoLongerNeeded(mHash)
                    end
                end
            else
                if initVehicles[k] then
                    if DoesEntityExist(initVehicles[k]) then
                        DeleteEntity(initVehicles[k])
                        initVehicles[k] = nil
                    end
                end
            end
        end

        Citizen.Wait(1000)
    end
end)

-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADHOVERFY BENEFACTOR
-----------------------------------------------------------------------------------------------------------------------------------------
local ben ={{-56.47,-1096.97,26.42},{1229.32,2733.72,37.92}}
Citizen.CreateThread(function()
    local innerTable = {}
    
    for k,v in pairs(ben) do
        table.insert(innerTable,{ v[1],v[2],v[3],1,"E","Concessionária","Pressione para acessar" })
    end
    
    TriggerEvent("hoverfy:insertTable",innerTable)
end)

CreateThread(function()
	while true do
		local timeDistance = 999
			local ped = PlayerPedId()
			if not IsPedInAnyVehicle(ped) then
				local coords = GetEntityCoords(ped)
					for k,v in pairs(ben) do
						local distance = #(coords - vec3(v[1],v[2],v[3]))
						if distance <= 1.25 then
							timeDistance = 1
							if IsControlJustPressed(1,38) and MumbleIsConnected() then
                                TriggerEvent("tablet:enterTablet")
							end
						end
					end
				end

		Wait(timeDistance)
	end
end)
