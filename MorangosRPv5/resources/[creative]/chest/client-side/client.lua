-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp", "lib/Tunnel")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
vSERVER = Tunnel.getInterface("chest")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHESTCOORDS
-----------------------------------------------------------------------------------------------------------------------------------------
local chestCoords = {{"State", 360.43, -1600.48, 25.83, "1"}, {"Lspd", -947.88, -2040.44, 9.4, "1"},
                     {"Lspd", -944.29, -2040.06, 9.4, "1"}, {"Sheriff", 1861.92, 3688.10, 34.66, "1"},
                     {"Sheriff", -445.38, 6019.65, 37.38, "1"}, {"Paramedic", 306.17, -601.98, 43.25, "1"},
                     {"Paramedic", 1828.78, 3675.18, 34.40, "1"}, {"Paramedic", -258.00, 6332.62, 32.72, "1"},
                     {"Mechanic", 901.26, -2054.33, 34.88, "1"}, {"trayShot", -1195.20, -893.13, 14.41, "2"},
                     {"trayPops", 1586.68, 6457.04, 26.21, "2"}, {"trayPrision", 1840.58, 2584.25, 46.02, "2"},
                     {"trayPrision", -955.46, -2053.47, 9.4, "2"}, {"Personal", 151.24, -1003.12, -99.01, "3"},
----------------ILEGAL-------------------------
                     {"Callisto", 388.71, -8.0, 86.68, "1"}, {"Anonymous", -1522.66, 117.75, 50.04, "1"},
-- { "Marabunta",806.34,-2319.52,30.46,"1" },
                     {"Favela01", 1382.14, -177.82, 161.75, "1"}, {"Favela02", 1712.84, 447.74, 232.83, "1"},
                     {"Favela03", 2248.81, 50.33, 251.42, "1"}, {"Favela04", 2995.72, 3030.62, 105.73, "1"},
                     {"Cassino", 1108.73, 250.05, -45.85, "1"}, {"Lider.Tokyo", -1525.08, 148.94, 60.79, "1"},
                     {"Tokyo", -1554.24, 80.56, 53.87, "1"}}
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHESTINFOS
-----------------------------------------------------------------------------------------------------------------------------------------
local chestInfos = {
    ["1"] = {{
        event = "chest:openSystem",
        label = "Abrir",
        tunnel = "shop"
    }, {
        event = "chest:Upgrade",
        label = "Aumentar",
        tunnel = "shopserver"
    }},
    ["2"] = {{
        event = "chest:openSystem",
        label = "Bandeja",
        tunnel = "shop"
    }},
    ["3"] = {{
        event = "chest:openSystemPersonal",
        label = "Compartimento Pessoal",
        tunnel = "shop"
    }}
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADTARGET
-----------------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()
    SetNuiFocus(false, false)

    for k, v in pairs(chestCoords) do
        exports["target"]:AddCircleZone("Chest:" .. k, vector3(v[2], v[3], v[4]), 0.5, {
            name = "Chest:" .. k,
            heading = 3374176
            -- useZ = true,
            -- debugPoly = true
        }, {
            shop = k,
            distance = 2,
            options = chestInfos[v[5]]
        })
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHEST:OPENSYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("chest:openSystem", function(Id)
    if LocalPlayer["state"]["Route"] < 900000 then
        if vSERVER.Permissions(chestCoords[Id][1], "Chest") and MumbleIsConnected() then
            SetNuiFocus(true, true)
            SendNUIMessage({
                action = "showMenu"
            })
            TriggerScreenblurFadeIn(500)
        end
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHEST:OPENSYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("chest:openSystemPersonal", function(Id)
    if vSERVER.Permissions(chestCoords[Id][1], "Personal") and MumbleIsConnected() then
        SetNuiFocus(true, true)
        SendNUIMessage({
            action = "showMenu"
        })
        TriggerScreenblurFadeIn(500)
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHEST:OPENSYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("chest:openSystemDynamic", function(Name)
    if vSERVER.Permissions(Name, "Chest") and MumbleIsConnected() then
        SetNuiFocus(true, true)
        SendNUIMessage({
            action = "showMenu"
        })
        TriggerEvent("dynamic:closeSystem", source)
        TriggerScreenblurFadeIn(500)
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHESTCLOSE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("invClose", function()
    SendNUIMessage({
        action = "hideMenu"
    })
    SetNuiFocus(false, false)
    TriggerScreenblurFadeOut(500)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- TAKEITEM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("takeItem", function(data)
    if MumbleIsConnected() then
        vSERVER.takeItem(data["item"], data["slot"], data["amount"], data["target"])
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- STOREITEM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("storeItem", function(data)
    if MumbleIsConnected() then
        vSERVER.storeItem(data["item"], data["slot"], data["amount"], data["target"])
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- UPDATESLOT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("updateChest", function(data)
    if MumbleIsConnected() then
        vSERVER.updateChest(data["slot"], data["target"], data["amount"])
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTCHEST
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("requestChest", function(data, cb)
    local myInventory, myChest, invPeso, invMaxpeso, chestPeso, chestMaxpeso = vSERVER.openChest()
    if myInventory then
        cb({
            myInventory = myInventory,
            myChest = myChest,
            invPeso = invPeso,
            invMaxpeso = invMaxpeso,
            chestPeso = chestPeso,
            chestMaxpeso = chestMaxpeso
        })
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHEST:UPDATE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("chest:Update")
AddEventHandler("chest:Update", function(action)
    SendNUIMessage({
        action = action
    })
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHEST:UPDATEWEIGHT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("chest:UpdateWeight")
AddEventHandler("chest:UpdateWeight", function(invPeso, invMaxpeso, chestPeso, chestMaxpeso)
    SendNUIMessage({
        action = "updateWeight",
        invPeso = invPeso,
        invMaxpeso = invMaxpeso,
        chestPeso = chestPeso,
        chestMaxpeso = chestMaxpeso
    })
end)
