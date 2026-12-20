-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
cRP = {}
Tunnel.bindInterface("shops",cRP)
vSERVER = Tunnel.getInterface("shops")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CLOSE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("close",function(data)
	SetNuiFocus(false,false)
	SendNUIMessage({ action = "hideNUI" })
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTSHOP
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("requestShop",function(data,cb)
	local inventoryShop,inventoryUser,invPeso,invMaxpeso,shopSlots = vSERVER.requestShop(data["shop"])
	if inventoryShop then
		cb({ inventoryShop = inventoryShop, inventoryUser = inventoryUser, invPeso = invPeso, invMaxpeso = invMaxpeso, shopSlots = shopSlots })
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTBUY
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("functionShops",function(data)
	if MumbleIsConnected() then
		vSERVER.functionShops(data["shop"],data["item"],data["amount"],data["slot"])
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- POPULATESLOT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("populateSlot",function(data)
	if MumbleIsConnected() then
		TriggerServerEvent("shops:populateSlot",data["item"],data["slot"],data["target"],data["amount"])
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- UPDATESLOT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("updateSlot",function(data)
	if MumbleIsConnected() then
		TriggerServerEvent("shops:updateSlot",data["item"],data["slot"],data["target"],data["amount"])
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- TRUNKCHEST:UPDATE
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.updateShops(action)
	SendNUIMessage({ action = action })
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOPLIST
-----------------------------------------------------------------------------------------------------------------------------------------
local shopList = {
	{ -551.1,-191.07,38.22,"identityStore",false },
	{ -553.3,-192.34,38.22,"identityStore",false },
	{ -544.33,-185.59,52.2,"fidentityStore",false },
	{ 24.9,-1346.8,29.49,"departamentStore",true },
	{ 2556.74,381.24,108.61,"departamentStore",true },
	{ 1164.82,-323.65,69.2,"departamentStore",true },
	{ -706.15,-914.53,19.21,"departamentStore",true },
	{ -47.38,-1758.68,29.42,"departamentStore",true },
	{ 373.1,326.81,103.56,"departamentStore",true },
	{ -3242.75,1000.46,12.82,"departamentStore",true },
	{ 1728.47,6415.46,35.03,"departamentStore",true },
	{ 1960.2,3740.68,32.33,"departamentStore",true },
	{ 2677.8,3280.04,55.23,"departamentStore",true },
	{ 1697.31,4923.49,42.06,"departamentStore",true },
	{ -1819.52,793.48,138.08,"departamentStore",true },
	{ 1391.69,3605.97,34.98,"departamentStore",true },
	{ -2966.41,391.55,15.05,"departamentStore",true },
	{ -3039.54,584.79,7.9,"departamentStore",true },
	{ 1134.33,-983.11,46.4,"departamentStore",true },
	{ 1165.28,2710.77,38.15,"departamentStore",true },
	{ -1486.72,-377.55,40.15,"departamentStore",true },
	{ -1221.45,-907.92,12.32,"departamentStore",true },
	{ 161.2,6641.66,31.69,"departamentStore",true },
	{ -160.62,6320.93,31.58,"departamentStore",true },
	{ 548.7,2670.73,42.16,"departamentStore",true },
	{ 1692.24,3761.02,34.69,"ammunationStore",false },
	{ 253.9,-50.57,69.94,"ammunationStore",false },
	{ 842.17,-1035.4,28.19,"ammunationStore",false },
	{ -331.54,6084.99,31.46,"ammunationStore",false },
	{ -662.13,-933.57,21.82,"ammunationStore",false },
	{ -1304.1,-394.78,36.7,"ammunationStore",false },
	{ -1118.87,2699.79,18.55,"ammunationStore",false },
	{ 2567.73,292.53,108.73,"ammunationStore",false },
	{ -3173.51,1088.44,20.84,"ammunationStore",false },
	{ 22.74,-1105.51,29.79,"ammunationStore",false },
	{ 810.3,-2159.1,29.62,"ammunationStore",false },
	{ -1082.25,-247.52,37.76,"premiumStore",false },
	{ 1524.77,3783.84,34.49,"fishingSell",false },
	{ -695.56,5802.12,17.32,"huntingSell",false },
	{ -679.13,5839.52,17.32,"huntingStore",false },
	{ -172.5,6380.98,31.48,"pharmacyStore",false },
	{ 1690.07,3581.68,35.62,"pharmacyStore",false },
	{ 326.5,-1074.43,29.47,"pharmacyStore",false },
	{ 114.62,-5.3,67.82,"pharmacyStore",false },
	{ 311.97,-597.66,43.29,"pharmacyParamedic",false },
	{ 1822.70,3686.64,34.26,"pharmacyParamedic",false },
	{ -254.64,6326.95,32.82,"pharmacyParamedic",false },
	{ 46.21,-1749.45,29.64,"mercadoCentral",false },
	{ 2747.81,3472.91,55.67,"mercadoCentral",false },
	{ -428.57,-1728.35,19.78,"recyclingSell",false },
	{ 180.55,2793.45,45.65,"recyclingSell",false },
	{ -195.79,6264.95,31.49,"recyclingSell",false },
	{ 487.3,-997.08,30.68,"policeStore",false },
	{ -947.73,-2044.73,9.41,"policeStore" },
	{ 1862.95,3690.21,34.74,"policeStore",false },
	{ -447.15,6016.51,36.99,"policeStore",false },
	{ 385.5,799.94,190.49,"policeStore",false },
	{ 362.37,-1603.12,25.44,"policeStore",false },
	{ -628.41,-238.36,38.05,"minerShop",false },
	{ 475.1,3555.28,33.23,"ilegalHouse",false },
	{ 112.41,3373.68,35.25,"ilegalCosmetics",false },
	{ 2013.95,4990.88,41.21,"ilegalToys",false },
	{ 186.9,6374.75,32.33,"ilegalCriminal",false },
	{ -653.12,-1502.67,5.22,"ilegalHouse",false },
	{ 389.71,-942.61,29.42,"ilegalCosmetics",false },
	{ 154.98,-1472.47,29.35,"ilegalToys",false },
	{ 488.1,-1456.11,29.28,"ilegalCriminal",false },
	{ 169.76,-1535.88,29.25,"weaponsStore",false },
	{ 301.14,-195.75,61.57,"weaponsStore",false },
	--[[{ 881.46,-2045.53,31.42,"mechanicBuy",false },]]
	{ 883.9,-2017.35,31.42,"mechanicTools",false },
	{ 1523.69,3782.48,34.51,"fishdepartamentStore",true },
	{ 563.19,2752.92,42.87,"animalStore",false },
	{ 987.46,-95.61,74.85,"mcFridge",false },
	{ 2512.3,4098.11,38.59,"mcFridge",false },
	{ 129.71,-1284.65,29.27,"mcFridge",false },
	{ -561.75,286.7,82.18,"mcFridge",false },
	{ -1653.78,-1062.18,12.15,"mcFridge",false },
	{ 756.32,-768.02,26.34,"mcFridge",false },
	{ 73.85,-1393.29,29.37,"Clothes",false },
	{ -708.14,-152.78,37.41,"Clothes",false },
	{ -164.7,-301.92,39.73,"Clothes",false },
	{ -823.12,-1072.28,11.32,"Clothes",false },
	{ -1194.6,-767.44,17.3,"Clothes",false },
	{ -1449.74,-238.95,49.81,"Clothes",false },
	{ 5.95,6511.43,31.88,"Clothes",false },
	{ 1695.33,4823.49,42.06,"Clothes",false },
	{ 127.24,-223.3,54.56,"Clothes",false },
	{ 613.07,2761.79,42.09,"Clothes",false },
	{ 1196.31,2711.73,38.22,"Clothes",false },
	{ -3169.16,1043.93,20.86,"Clothes",false },
	{ -1102.61,2711.52,19.11,"Clothes",false },
	{ 427.07,-805.92,29.49,"Clothes",false },
	{ -1172.1,-1571.9,4.67,"weedShop",false },
	{ -1193.24,-894.07,13.99,"Burguershot",false },
	{ -658.82,-854.83,24.5,"digitalDen",true },
	{ 1137.55,-470.76,66.66,"digitalDen",true },
	{ 392.62,-831.71,29.28,"digitalDen",true },
	{ -41.39,-1036.77,28.48,"digitalDen",true },
	{ -509.45,278.8,83.32,"digitalDen",true },
	{ 471.83,-1308.64,29.23,"ilegalCars",false }
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOPINFOS
-----------------------------------------------------------------------------------------------------------------------------------------
local shopInfos = {
	["1"] = {
		{
			event = "shops:openSystem",
			label = "Abrir",
			tunnel = "shop"
		},{
			event = "crafting:Ammunation",
			label = "Criar",
			tunnel = "shop"
		}
	},
	["2"] = {
		{
			event = "shops:openSystem",
			label = "Abrir",
			tunnel = "shop"
		}
	}
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- INFORMATIONS
-----------------------------------------------------------------------------------------------------------------------------------------
function Informations(shopName)
	if shopName == "ammunationStore" then
		return shopInfos["1"]
	end

	return shopInfos["2"]
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADTARGET
-----------------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()
	SetNuiFocus(false,false)

	for k,v in pairs(shopList) do
		exports["target"]:AddCircleZone("Shops:"..k,vector3(v[1],v[2],v[3]),0.75,{
			name = "Shops:"..k,
			heading = 3374176
		},{
			shop = k,
			distance = 1.75,
			options = Informations(v[4])
		})
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOPS:OPENSYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("shops:openSystem",function(shopId)
	if LocalPlayer["state"]["Route"] < 900000 then
		if vSERVER.requestPerm(shopList[shopId][4]) and MumbleIsConnected() then
			SetNuiFocus(true,true)
			SendNUIMessage({ action = "showNUI", name = shopList[shopId][4], type = vSERVER.getShopType(shopList[shopId][4]) })

			if shopList[shopId][5] then
				TriggerEvent("sounds:source","shop",0.5)
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOPS:COFFEEMACHINE
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("shops:coffeeMachine",function()
	if MumbleIsConnected() and  LocalPlayer["state"]["Route"] < 900000 then
		SendNUIMessage({ action = "showNUI", name = "coffeeMachine", type = "Buy" })
		SetNuiFocus(true,true)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOPS:SODAMACHINE
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("shops:sodaMachine",function()
	if MumbleIsConnected() and  LocalPlayer["state"]["Route"] < 900000 then
		SendNUIMessage({ action = "showNUI", name = "sodaMachine", type = "Buy" })
		SetNuiFocus(true,true)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOPS:DONUTMACHINE
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("shops:donutMachine",function()
	if MumbleIsConnected() and  LocalPlayer["state"]["Route"] < 900000 then
		SendNUIMessage({ action = "showNUI", name = "donutMachine", type = "Buy" })
		SetNuiFocus(true,true)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOPS:BURGERMACHINE
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("shops:burgerMachine",function()
	if MumbleIsConnected() and  LocalPlayer["state"]["Route"] < 900000 then
		SendNUIMessage({ action = "showNUI", name = "burgerMachine", type = "Buy" })
		SetNuiFocus(true,true)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOPS:HOTDOGMACHINE
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("shops:hotdogMachine",function()
	if MumbleIsConnected() and  LocalPlayer["state"]["Route"] < 900000 then
		SendNUIMessage({ action = "showNUI", name = "hotdogMachine", type = "Buy" })
		SetNuiFocus(true,true)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOPS:CHIHUAHUA
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("shops:Chihuahua",function()
	if MumbleIsConnected() and  LocalPlayer["state"]["Route"] < 900000 then
		SendNUIMessage({ action = "showNUI", name = "Chihuahua", type = "Buy" })
		SetNuiFocus(true,true)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOPS:WATERMACHINE
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("shops:waterMachine",function()
	if MumbleIsConnected() and  LocalPlayer["state"]["Route"] < 900000 then
		SendNUIMessage({ action = "showNUI", name = "waterMachine", type = "Buy" })
		SetNuiFocus(true,true)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOPS:MEDICBAG
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("shops:medicBag",function()
	if vSERVER.requestPerm("pharmacyParamedic") and MumbleIsConnected() and  LocalPlayer["state"]["Route"] < 900000 then
		SetNuiFocus(true,true)
		SendNUIMessage({ action = "showNUI", name = "pharmacyParamedic", type = "Buy" })
	end
end)