-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
cRP = {}
Tunnel.bindInterface("propertys",cRP)
vSERVER = Tunnel.getInterface("propertys")
-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIAVEIS
-----------------------------------------------------------------------------------------------------------------------------------------
local interiorTemp = nil
local homes = {
	["list"] = {},
	["interiors"] = {},
	["open"] = "",
	["theft"] = "",
	["vault"] = "",
	["garage"] = 0,
	["shell"] = nil,
	["intern"] = {},
	["current"] = {},
	["locker"] = nil,
	["blips"] = false,
	["called"] = false,
	["theftCoords"] = {},
	["blipsCoords"] = {},
	["police"] = GetGameTimer(),
	["pressButton"] = GetGameTimer()
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- LOCALPLAYER
-----------------------------------------------------------------------------------------------------------------------------------------
LocalPlayer["state"]["homeName"] = 0
LocalPlayer["state"]["Theft"] = false
TriggerEvent("cd_easytime:PauseSync",false, 0)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:UPDATECALLED
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("homes:UpdateCalled")
AddEventHandler("homes:UpdateCalled",function()
	homes["called"] = true
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- GRIDCHUNK
-----------------------------------------------------------------------------------------------------------------------------------------
function gridChunk(x)
	return math.floor((x + 8192) / 128)
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- TOCHANNEL
-----------------------------------------------------------------------------------------------------------------------------------------
function toChannel(v)
	return (v["x"] << 8) | v["y"]
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- GETGRIDZONE
-----------------------------------------------------------------------------------------------------------------------------------------
function getGridzone(x,y)
	local gridChunk = vector2(gridChunk(x),gridChunk(y))
	return toChannel(gridChunk)
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- LOCKERCOORDS
-----------------------------------------------------------------------------------------------------------------------------------------
local lockerCoords = {
	["Bronze"] = { 257.32,-998.03,-99.01,93.55 },--
	["Silver"] = { -3.9,3.72,999.6,7.09 },
	["Gold"] = { -4.19,4.59,999.5,93.55 },--
	["Platinium"] = { 349.48,-1007.45,-99.19,272.13 },--
	["Diamond"] = { 3.76,7.3,999.63,5.67 },--
	["Emerald"] = { -625.64,52.71,-182.99,90.71 },--
	["Amethyst"] = { 116.31,569.78,176.69,5.67 },--
	["Ruby"] = { 335.04,433.75,141.77,124.73 }
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- THEFTCOORDS
-----------------------------------------------------------------------------------------------------------------------------------------
local theftCoords = {
	["Bronze"] = { --
		["MOBILE01"] = { 263.99,-995.44,-99.01,0.0 },
		["MOBILE02"] = { 259.64,-1003.74,-99.01,184.26 },
		["MOBILE03"] = { 262.91,-1002.94,-99.01,269.3 },
		["MOBILE04"] = { 261.63,-1002.6,-99.01,2.84 },
		["MOBILE05"] = { 262.65,-1002.52,-99.01,340.16 },
		["MOBILE06"] = { 257.2,-995.64,-99.01,45.36 },
		["LOCKER"] = { 257.32,-998.03,-99.01,93.55 }
	},
	["Silver"] = {
		["MOBILE01"] = { -1.67,2.77,999.6,291.97 },
		["MOBILE02"] = { -8.13,3.01,999.6,14.18 },
		["MOBILE03"] = { -5.15,-3.28,999.58,189.93 },
		["MOBILE04"] = { -2.07,-3.11,999.58,269.3 },
		["MOBILE05"] = { 4.2,3.14,999.6,99.22 },
		["MOBILE06"] = { 6.59,0.94,999.6,189.93 },
		["MOBILE07"] = { 3.37,-3.15,999.58,184.26 },
		["MOBILE08"] = { 7.72,-1.09,999.58,328.82 },
		["MOBILE09"] = { 8.41,-3.01,999.58,172.92 },
		["LOCKER"] = { -3.9,3.72,999.6,7.09 }
	},
	["Gold"] = {
		["MOBILE01"] = { -4.91,-5.86,999.5,68.04 },
		["MOBILE02"] = { -3.16,-5.38,999.5,260.79 },
		["MOBILE03"] = { 4.5,-6.47,999.5,212.6 },
		["MOBILE04"] = { 1.42,-1.59,999.5,79.38 },
		["MOBILE05"] = { 5.07,-0.19,999.5,192.76 },
		["MOBILE06"] = { 3.82,5.5,999.5,272.13 },
		["MOBILE07"] = { 1.98,6.82,999.5,2.84 },
		["MOBILE08"] = { -3.94,2.72,999.5,357.17 },
		["MOBILE09"] = { -2.7,0.08,999.5,187.09 },
		["LOCKER"] = { -4.19,4.59,999.5,93.55 }
	},
	["Platinium"] = { --
		["MOBILE01"] = { 349.48,-1007.45,-99.19,272.13 },
		["MOBILE02"] = { 350.71,-993.59,-99.19,0.0 },
		["MOBILE03"] = { 347.23,-994.14,-99.19,85.04 },
		["MOBILE04"] = { 350.33,-999.33,-99.19,198.43 },
		["MOBILE05"] = { 345.3,-995.72,-99.19,269.3 },
		["MOBILE06"] = { 344.15,-1002.03,-99.19,269.3 },
		["MOBILE07"] = { 340.98,-1003.55,-99.19,170.08 },
		["MOBILE08"] = { 338.14,-994.97,-99.19,99.22 },
		["MOBILE09"] = { 339.31,-1003.38,-99.19,175.75 },
		["MOBILE10"] = { 349.28,-994.81,-99.19,87.88 },
		["MOBILE11"] = { 338.13,-997.25,-99.19,90.71 },
		["LOCKER"] = { 351.88,-999.0,-99.19,272.13 }
	},
	["Diamond"] = { --
		["MOBILE01"] = { -0.92,4.92,999.63,172.92 },
		["MOBILE02"] = { -1.46,6.68,999.63,2.84 },
		["MOBILE03"] = { 0.77,6.66,999.63,5.67 },
		["MOBILE04"] = { -0.01,2.75,999.63,79.38 },
		["MOBILE05"] = { 3.21,-2.09,999.63,167.25 },
		["MOBILE06"] = { -1.05,-0.18,999.63,357.17 },
		["LOCKER"] = { 3.76,7.3,999.63,5.67 }
	},
	["Emerald"] = { --
		["MOBILE01"] = { -601.79,44.95,-183.19,266.46 },
		["MOBILE02"] = { -606.34,41.78,-183.19,184.26 },
		["MOBILE03"] = { -606.97,49.11,-183.19,0.0 },
		["MOBILE04"] = { -617.9,45.01,-182.99,249.45 },
		["MOBILE05"] = { -595.66,56.02,-183.58,85.04 },
		["MOBILE06"] = { -593.64,50.3,-183.58,257.96 },
		["MOBILE07"] = { -598.23,48.47,-183.55,65.2 },
		["MOBILE08"] = { -597.52,51.97,-183.58,0.0 },
		["MOBILE09"] = { -589.8,52.37,-183.58,0.0 },
		["MOBILE10"] = { -624.75,49.82,-182.99,147.41 },
		["MOBILE11"] = { -625.22,55.51,-182.99,0.0 },
		["MOBILE12"] = { -617.12,60.91,-182.38,36.86 },
		["MOBILE13"] = { -617.61,47.42,-182.99,28.35 },
		["LOCKER"] = { -625.64,52.71,-182.99,90.71 }
	},
	["Amethyst"] = { --
		["MOBILE01"] = { 123.82,555.6,184.29,195.6 },
		["MOBILE02"] = { 121.56,554.89,184.29,104.89 },
		["MOBILE03"] = { 118.33,543.74,183.9,79.38 },
		["MOBILE04"] = { 126.27,543.43,183.9,266.46 },
		["MOBILE05"] = { 124.57,546.44,183.9,357.17 },
		["MOBILE06"] = { 118.03,548.13,184.1,90.71 },
		["MOBILE07"] = { 116.39,561.7,180.5,51.03 },
		["MOBILE08"] = { 118.42,543.6,180.5,102.05 },
		["MOBILE09"] = { 124.28,556.49,180.51,0.0 },
		["MOBILE10"] = { 122.62,549.2,180.5,331.66 },
		["MOBILE11"] = { 113.94,562.24,176.69,90.71 },
		["MOBILE12"] = { 118.19,564.23,176.69,8.51 },
		["MOBILE13"] = { 113.86,569.35,176.69,65.2 },
		["MOBILE14"] = { 119.5,569.9,176.69,272.13 },
		["LOCKER"] = { 116.31,569.78,176.69,5.67 }
	},
	["Ruby"] = { --
		["MOBILE01"] = { 341.21,429.29,149.37,121.89 },
		["MOBILE02"] = { 339.75,431.03,149.37,59.53 },
		["MOBILE03"] = { 342.86,430.79,149.37,297.64 },
		["MOBILE04"] = { 332.66,432.16,149.17,39.69 },
		["MOBILE05"] = { 328.4,430.26,148.97,39.69 },
		["MOBILE06"] = { 330.8,422.62,148.97,204.1 },
		["MOBILE07"] = { 333.01,425.17,148.97,311.82 },
		["MOBILE08"] = { 328.25,430.09,145.57,22.68 },
		["MOBILE09"] = { 332.76,423.7,145.6,201.26 },
		["MOBILE10"] = { 342.28,429.14,145.58,294.81 },
		["MOBILE11"] = { 334.87,428.14,145.57,272.13 },
		["MOBILE12"] = { 345.42,436.73,141.76,294.81 },
		["MOBILE13"] = { 340.08,437.46,141.77,110.56 },
		["MOBILE14"] = { 334.11,436.46,141.77,22.68 },
		["MOBILE15"] = { 336.78,431.45,141.77,167.25 },
		["LOCKER"] = { 335.04,433.75,141.77,124.73 }
	}
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- UPDATEHOMES
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.updateHomes(homesTable)
	local innerTable = {}

	for k,v in pairs(homesTable) do
		local gridZone = getGridzone(v[1],v[2])

		if homes["list"][gridZone] == nil then
			homes["list"][gridZone] = {}
		end

		homes["list"][gridZone][k] = v

		table.insert(innerTable,{ v[1],v[2],v[3],1.25,"E","Propriedade","Pressione para acessar" })
	end

	TriggerEvent("hoverfy:insertTable",innerTable)
	
	FreezeEntityPosition(ped,true)
	Wait(1000)
	FreezeEntityPosition(ped,false)
	ClearPedTasks(ped)
	DoScreenFadeIn(1000)
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- INVCLOSE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("invClose",function()
	SendNUIMessage({ action = "hideMenu" })
	SetNuiFocus(false,false)
	cb("ok")
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- TAKEITEM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("takeItem",function(data)
	if MumbleIsConnected() then
		vSERVER.takeItem(data["slot"],data["amount"],data["target"],homes["open"],homes["vault"])
		cb("ok")
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- STOREITEM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("storeItem",function(data)
	if MumbleIsConnected() then
		vSERVER.storeItem(data["item"],data["slot"],data["amount"],data["target"],homes["open"],homes["vault"])
		cb("ok")
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- UPDATECHEST
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("updateChest",function(data)
	if MumbleIsConnected() then
		vSERVER.updateChest(data["slot"],data["target"],data["amount"],homes["open"],homes["vault"])
		cb("ok")
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTCHEST
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("requestChest",function(data,cb)
	local myInventory,myChest,invPeso,invMaxpeso,chestPeso,chestMaxpeso = vSERVER.openChest(homes["open"],homes["vault"])
	if myInventory then
		cb({ myInventory = myInventory, myChest = myChest, invPeso = invPeso, invMaxpeso = invMaxpeso, chestPeso = chestPeso, chestMaxpeso = chestMaxpeso })
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:UPDATE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("homes:Update")
AddEventHandler("homes:Update",function(action)
	SendNUIMessage({ action = action })
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:UPDATEWEIGHT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("homes:UpdateWeight")
AddEventHandler("homes:UpdateWeight",function(invPeso,invMaxpeso,chestPeso,chestMaxpeso)
	SendNUIMessage({ action = "updateWeight", invPeso = invPeso, invMaxpeso = invMaxpeso, chestPeso = chestPeso, chestMaxpeso = chestMaxpeso })
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- ENTRANCEHOMES
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.entranceHomes(homeName,v,interior,theft)
	DoScreenFadeOut(0)

	homes["current"] = v
	homes["open"] = homeName
	LocalPlayer["state"]["homeName"] = homeName
	TriggerEvent("cd_easytime:PauseSync",true, 0)
	TriggerEvent("sounds:source","enterhouse",0.7)
	interiorTemp = nil
	local ped = PlayerPedId()
	if interior == "Bronze" then
		SetEntityCoords(ped,266.26,-1007.02,-100.91,11.34,1,0,0,0)
		table.insert(homes["intern"],{ 266.26,-1007.02,-100.91,"exit","Saída" })

		if not theft then
			table.insert(homes["intern"],{ 265.61,-1000.2,-99.01,"vault","Baú" })
			table.insert(homes["intern"],{ 260.51,-1003.46,-99.01,"wardrobe","Armário" })
			table.insert(homes["intern"],{ 265.43,-997.56,-99.01,"fridge","Geladeira" })
		end
	elseif interior == "Silver" then
		interiorTemp = "creative_beach"
		createShells(v[1],v[2],1000.0,"creative_beach")
		Wait(1000)
		SetEntityCoords(ped,v[1] + 0.11,v[2] - 3.68,1000.2,1,0,0,0)
		table.insert(homes["intern"],{ v[1] + 0.11,v[2] - 3.68,1000.0,"exit","Saída" })

		if not theft then
			table.insert(homes["intern"],{ v[1] + 8.26,v[2] - 3.09,1000.0,"vault","Baú" })
			table.insert(homes["intern"],{ v[1] + 1.38,v[2] - 0.09,1000.0,"wardrobe","Armário" })
			table.insert(homes["intern"],{ v[1] - 2.08,v[2] - 0.83,1000.0,"fridge","Geladeira" })
		end
	elseif interior == "Gold" then
		interiorTemp = "creative_franklin"
		createShells(v[1],v[2],1000.0,"creative_franklin")
		Wait(1000)
		SetEntityCoords(ped,v[1]-0.43,v[2]-6.01,1000.0,1,0,0,0)
		table.insert(homes["intern"],{ v[1] - 0.47,v[2] - 5.91,1000.0,"exit","Saída" })

		if not theft then
			table.insert(homes["intern"],{ v[1] - 3.19,v[2] - 5.86,1000.0,"vault","Baú" })
			table.insert(homes["intern"],{ v[1] + 3.71,v[2] + 4.66,1000.0,"fridge","Geladeira" })
			table.insert(homes["intern"],{ v[1] + 2.79,v[2] + 1.77,1000.0,"wardrobe","Armário" })
		end
	elseif interior == "Platinium" then
		SetEntityCoords(ped,346.44,-1013.14,-99.19,1,0,0,0)
		table.insert(homes["intern"],{ 346.5,-1012.66,-99.19,"exit","Saída" })

		if not theft then
			table.insert(homes["intern"],{ 351.88,-999.21,-99.19,"vault","Baú" })
			table.insert(homes["intern"],{ 350.6,-994.64,-99.14,"wardrobe","Armário" })
			table.insert(homes["intern"],{ 343.64,-1001.61,-99.19,"fridge","Geladeira" })
		end
	elseif interior == "Diamond" then
		interiorTemp = "creative_modern"
		createShells(v[1],v[2],1000.0,"creative_modern")
		Wait(1000)
		SetEntityCoords(ped,v[1]-1.51,v[2]-5.94,1000.0,1,0,0,0)
		table.insert(homes["intern"],{ v[1]-1.51,v[2]-5.94,1000.0,"exit","Saída" })

		if not theft then
			table.insert(homes["intern"],{ v[1] - 3.19,v[2] + 5.00,1000.0,"vault","Baú" })
			table.insert(homes["intern"],{ v[1] + 0.82,v[2] + 1.88,1000.0,"wardrobe","Armário" })
			table.insert(homes["intern"],{ v[1] + 2.09,v[2] + 6.68,1000.0,"fridge","Geladeira" })
		end
	elseif interior == "Emerald" then --EMERALD
		SetEntityCoords(ped,-602.95,58.96,-182.38,1,0,0,0)
		table.insert(homes["intern"],{ -602.95,58.96,-182.38,"exit","Saída" })

		if not theft then
			table.insert(homes["intern"],{ -621.61,54.12,-182.99,"vault","Baú" })
			table.insert(homes["intern"],{ -594.72,56.43,-183.58,"wardrobe","Armário" })
			table.insert(homes["intern"],{ -618.15,44.66,-182.99,"fridge","Geladeira" })
		end
	elseif interior == "Amethyst" then --AMESTHYST
		SetEntityCoords(ped,117.22,559.59,184.3,1,0,0,0)
		table.insert(homes["intern"],{ 117.22,559.59,184.3,"exit","Saída" })

		if not theft then
			table.insert(homes["intern"],{ 118.73,566.09,176.69,"vault","Baú" })
			table.insert(homes["intern"],{ 122.09,546.66,180.5,"wardrobe","Armário" })
			table.insert(homes["intern"],{ 119.87,557.04,184.29,"fridge","Geladeira" })
		end
	elseif interior == "Ruby" then --RUBY
		SetEntityCoords(ped,341.94,437.61,149.39,1,0,0,0)
		table.insert(homes["intern"],{ 341.94,437.61,149.39,"exit","Saída" })

		if not theft then
			table.insert(homes["intern"],{ 338.09,437.41,141.77,"vault","Baú" })
			table.insert(homes["intern"],{ 332.33,427.73,145.57,"wardrobe","Armário" })
			table.insert(homes["intern"],{ 341.41,433.43,149.37,"fridge","Geladeira" })
		end
	end

	FreezeEntityPosition(ped,true)
	Wait(1000)
	local cont = 0
	while not HasCollisionLoadedAroundEntity(ped) do
		if cont >= 1000 and interiorTemp ~= nil then
			createShells(v[1],v[2],1000.0,interiorTemp)
			cont = 0
		end
		cont = cont+1
		Wait(1)
	end
	FreezeEntityPosition(ped,false)
	DoScreenFadeIn(1000)

	if theft then
		homes["theft"] = interior
		LocalPlayer["state"]["Theft"] = true
		homes["police"] = GetGameTimer() + 15000

		if math.random(100) >= 75 then
			homes["called"] = true
			vSERVER.callPolice(homes["current"][1],homes["current"][2],homes["current"][3])
		end

		if math.random(100) >= 20 then
			if DoesEntityExist(homes["locker"]) then
				DeleteEntity(homes["locker"])
				homes["locker"] = nil
			end

			local mHash = GetHashKey("prop_ld_int_safe_01")

			RequestModel(mHash)
			while not HasModelLoaded(mHash) do
				Wait(1)
			end

			if HasModelLoaded(mHash) then
				if interiorTemp then
					homes["locker"] = CreateObjectNoOffset(mHash,v[1]+lockerCoords[interior][1],v[2]+lockerCoords[interior][2],lockerCoords[interior][3]-0.48,false,false,false)
				else
					homes["locker"] = CreateObjectNoOffset(mHash,lockerCoords[interior][1],lockerCoords[interior][2],lockerCoords[interior][3]-0.48,false,false,false)
				end
				Wait(1000)
				SetEntityHeading(homes["locker"],lockerCoords[interior][4])
				FreezeEntityPosition(homes["locker"],true)
			end
		else
			homes["theftCoords"]["LOCKER"] = true
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- CREATESHELLS
-----------------------------------------------------------------------------------------------------------------------------------------
function createShells(x,y,z,hash)
	if DoesEntityExist(homes["shell"]) then
		DeleteEntity(homes["shell"])
		homes["shell"] = nil
	end
	local mHash = GetHashKey(hash)

	RequestModel(mHash)
	while not HasModelLoaded(mHash) do
		Wait(1)
	end

	local newObject = CreateObjectNoOffset(mHash,x,y,z,false,false,false)
	SetModelAsNoLongerNeeded(mHash)
	RequestCollisionAtCoord(x,y,z)

	homes["shell"] = newObject
	--homes["shell"] = CreateObjectNoOffset(GetHashKey(hash),x,y,z,false,false,false)
	FreezeEntityPosition(homes["shell"],true)
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADROBBERYS
-----------------------------------------------------------------------------------------------------------------------------------------
CreateThread(function()
	SetNuiFocus(false,false)

	while true do
		local innerTable = {}
		local timeDistance = 999
		if homes["theft"] ~= "" and homes["open"] ~= "" then
			local ped = PlayerPedId()
			if not IsPedInAnyVehicle(ped) then
				local speed = GetEntitySpeed(ped)
				local coords = GetEntityCoords(ped)

				if speed > 2 and GetGameTimer() >= homes["police"] then
					homes["police"] = GetGameTimer() + 15000
					for k,v in pairs(homes["intern"]) do
						vSERVER.callPolice(homes["current"][1],homes["current"][2],homes["current"][3])
					end
				end

				if theftCoords[homes["theft"]] then
					for k,v in pairs(theftCoords[homes["theft"]]) do
						if not homes["theftCoords"][k] then
							if interiorTemp then
								local distance = #(coords - vector3(homes["current"][1] + v[1],homes["current"][2] + v[2],v[3]))

								if distance <= 3 then
									timeDistance = 1
									DrawText3D(homes["current"][1] + v[1],homes["current"][2] + v[2],v[3],"Vasculhar")
								end
								if distance <= 1.25 then
									table.insert(innerTable,{ homes["current"][1] + v[1],homes["current"][2] + v[2],v[3],1.25,"E","Vasculhar","Pressione para vasculhar" })
	
									if IsControlJustPressed(1,38) and MumbleIsConnected() then
										if k == "LOCKER" then
											local safeCracking = exports["safecrack"]:safeCraking(3)
											if safeCracking then
												vSERVER.paymentTheft("LOCKER")
											end
	
											homes["theftCoords"][k] = true
										else
											LocalPlayer["state"]["Cancel"] = true
											vRP.playAnim(false,{"anim@amb@clubhouse@tutorial@bkr_tut_ig3@","machinic_loop_mechandplayer"},true)
	
											local taskBar = exports["taskbar"]:taskThree()
											if taskBar then
												LocalPlayer["state"]["Commands"] = true
												vRP.playAnim(false,{"anim@amb@clubhouse@tutorial@bkr_tut_ig3@","machinic_loop_mechandplayer"},true)
	
												TriggerEvent("Progress",10000)
												Citizen.Wait(10000)
	
												LocalPlayer["state"]["Commands"] = false
												vSERVER.paymentTheft("MOBILE")
												homes["theftCoords"][k] = true
											end
	
											LocalPlayer["state"]["Cancel"] = false
											vRP.removeObjects()
										end
									end
								end
							else
								local distance = #(coords - vector3(v[1],v[2],v[3]))

								if distance <= 3 then
									timeDistance = 1
									DrawText3D(v[1],v[2],v[3],"Vasculhar")
								end
								if distance <= 1.25 then
									table.insert(innerTable,{ v[1],v[2],v[3],1.25,"E","Vasculhar","Pressione para vasculhar" })
	
									if IsControlJustPressed(1,38) and MumbleIsConnected() then
										if k == "LOCKER" then
											local safeCracking = exports["safecrack"]:safeCraking(3)
											if safeCracking then
												vSERVER.paymentTheft("LOCKER")
											end
	
											homes["theftCoords"][k] = true
										else
											LocalPlayer["state"]["Cancel"] = true
											vRP.playAnim(false,{"anim@amb@clubhouse@tutorial@bkr_tut_ig3@","machinic_loop_mechandplayer"},true)
	
											local taskBar = exports["taskbar"]:taskThree()
											if taskBar then
												LocalPlayer["state"]["Commands"] = true
												vRP.playAnim(false,{"anim@amb@clubhouse@tutorial@bkr_tut_ig3@","machinic_loop_mechandplayer"},true)
	
												TriggerEvent("Progress",10000)
												Citizen.Wait(10000)
	
												LocalPlayer["state"]["Commands"] = false
												vSERVER.paymentTheft("MOBILE")
												homes["theftCoords"][k] = true
											end
	
											LocalPlayer["state"]["Cancel"] = false
											vRP.removeObjects()
										end
									end
								end
							end
						end
					end
				end
			end
		end

		TriggerEvent("hoverfy:insertTable",innerTable)

		Wait(timeDistance)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADINTERN
-----------------------------------------------------------------------------------------------------------------------------------------
CreateThread(function()
	while true do
		local innerTable = {}
		local timeDistance = 999
		if homes["open"] ~= "" then
			local ped = PlayerPedId()
			if not IsPedInAnyVehicle(ped) then
				local coords = GetEntityCoords(ped)

				for k,v in pairs(homes["intern"]) do
					if coords[3] <= -1450 and v[4] == "exit" then
						SetEntityCoords(ped,v[1],v[2],v[3],1,0,0,0)
					end

					local distance = #(coords - vec3(v[1],v[2],v[3]))
					if distance <= 1.25 then
						timeDistance = 1.25
						table.insert(innerTable,{ v[1],v[2],v[3],1.25,"E",v[5],"Pressione para acessar" })

						if IsControlJustPressed(1,38) and MumbleIsConnected() then
							if v[4] == "exit" then
								if distance <= 1 then
									DoScreenFadeOut(0)

									SetEntityCoords(ped,homes["current"][1],homes["current"][2],homes["current"][3] - 0.75,1,0,0,0)

									TriggerEvent("sounds:source","outhouse",0.5)
									vSERVER.removeNetwork(homes["open"])
									TriggerEvent("cd_easytime:PauseSync",false, 0)
									LocalPlayer["state"]["Theft"] = false
									LocalPlayer["state"]["homeName"] = 0
									homes["theftCoords"] = {}
									homes["called"] = false
									homes["intern"] = {}
									homes["theft"] = ""
									homes["open"] = ""

									if DoesEntityExist(homes["locker"]) then
										DeleteEntity(homes["locker"])
										homes["locker"] = nil
									end

									FreezeEntityPosition(ped,true)
									Wait(1000)
									FreezeEntityPosition(ped,false)
									DoScreenFadeIn(1000)
								end
							elseif v[4] == "vault" or v[4] == "fridge" then
								table.insert(innerTable,{ v[1],v[2],v[3],1.25,"E",v[5],"Pressione para acessar" })

								if vSERVER.checkPermissions(homes["open"]) then
									TriggerEvent("sounds:source","chest",0.7)
									SendNUIMessage({ action = "showMenu" })
									SetNuiFocus(true,true)
									homes["vault"] = v[4]
								end
							elseif v[4] == "wardrobe" then
								table.insert(innerTable,{ v[1],v[2],v[3],1.25,"E",v[5],"Pressione para acessar" })

								exports["dynamic"]:AddButton("Shopping","Abrir a loja de vestimentas.","propertys:openShop","",false,true)
								exports["dynamic"]:openMenu()
							end
						end
					end
				end
			end
		end

		TriggerEvent("hoverfy:insertTable",innerTable)

		Wait(timeDistance)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:INVADEPOLICE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("homes:invadePolice")
AddEventHandler("homes:invadePolice",function()
	LocalPlayer["state"]["Theft"] = true
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:TOGGLEPROPERTYS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("homes:togglePropertys")
AddEventHandler("homes:togglePropertys",function()
	if homes["blips"] then
		homes["blips"] = false
		TriggerEvent("Notify","amarelo","<b>Propriedades</b> desmarcadas.",3000)

		for k,v in pairs(homes["blipsCoords"]) do
			if DoesBlipExist(v) then
				RemoveBlip(v)
			end
		end
	else
		homes["blips"] = true
		local result = vSERVER.homeBlips()

		for k,v in pairs(result) do
			homes["blipsCoords"][k] = AddBlipForRadius(v["x"],v["y"],v["z"],10.0)
			SetBlipAlpha(homes["blipsCoords"][k],200)
			SetBlipColour(homes["blipsCoords"][k],v["color"])
		end

		SetTimeout(30000,function()
			homes["blips"] = false
			TriggerEvent("Notify","amarelo","<b>Propriedades</b> desmarcadas.",3000)

			for k,v in pairs(homes["blipsCoords"]) do
				if DoesBlipExist(v) then
					RemoveBlip(v)
				end
			end
		end)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMEGARAGE
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.homeGarage(homeName,user_id)
	homes["garage"] = 0
	local homeCoords = {}
	homeCoords[homeName] = {}
	homeCoords[homeName]["1"] = {}
	if user_id then
		TriggerEvent("dynamic:closeSystem")
		TriggerEvent("Notify","amarelo","Selecione o local da garagem.",5000)

		local Hash = "prop_offroad_tyres02"
		local Application,Coords,Heading = vRP.objectCoords(Hash)
		if Application then
			if #(Coords - exports["propertys"]:Coords(homeName)) <= 25 then
				TriggerEvent("Notify","amarelo","Selecione o local do veículo.",5000)

				local Open = Coords
				local Hash = "panto"
				local Application,Coords,Heading = vRP.objectCoords(Hash)
				if Application then
					if #(Coords - exports["propertys"]:Coords(homeName)) <= 25 then
						local New = {
							["1"] = { mathLegth(Open["x"]),mathLegth(Open["y"]),mathLegth(Open["z"] + 1) },
							["2"] = { mathLegth(Coords["x"]),mathLegth(Coords["y"]),mathLegth(Coords["z"] + 1),mathLegth(Heading) }
						}

						homes[homeName] = { name = "Garage", payment = false }
						homeCoords[homeName] = { x = New["1"][1], y = New["1"][2], z = New["1"][3] }
						homeCoords[homeName]["1"] = New["2"]

						vRP.execute("propertys/Garage",{ name = homeName, garage = json.encode(New) })
						TriggerServerEvent("garages:updateGarages",homeName,homeCoords[homeName])
						TriggerEvent("Notify","verde","Garagem adicionada.",5000)
					else
						TriggerEvent("Notify","amarelo","A garagem precisa ser próximo da entrada.",5000)
					end
				end
			else
				TriggerEvent("Notify","amarelo","A garagem precisa ser próximo da entrada.",5000)
			end
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADENTER
-----------------------------------------------------------------------------------------------------------------------------------------
CreateThread(function()
	while true do
		local timeDistance = 999
		if homes["open"] == "" then
			local ped = PlayerPedId()
			if not IsPedInAnyVehicle(ped) then
				local coords = GetEntityCoords(ped)
				local gridZone = getGridzone(coords["x"],coords["y"])

				if homes["list"][gridZone] then
					for k,v in pairs(homes["list"][gridZone]) do
						local distance = #(coords - vec3(v[1],v[2],v[3]))
						if distance <= 1.25 then
							timeDistance = 1

							if IsControlJustPressed(1,38) and GetGameTimer() >= homes["pressButton"] and MumbleIsConnected() then
								if vSERVER.checkOwner(k) then
									homes["pressButton"] = GetGameTimer() + 3000
									exports["dynamic"]:AddButton("Entrar","Adentrar a propriedade.","homes:Enter",k,false,true)
									exports["dynamic"]:AddButton("Fechadura","Trancar/Destrancar a propriedade.","homes:invokeSystem","trancar",false,true)
									exports["dynamic"]:AddButton("Garagem","Adicionar/Reajustar uma garagem.","homes:invokeSystem","garagem",false,true)
									exports["dynamic"]:AddButton("Imposto","Realizar pagamento de IPTU.","homes:invokeSystem","tax",false,true)
									exports["dynamic"]:AddButton("Vender","Se desfazer da propriedade.","homes:invokeSystem","vender",false,true)
									
									exports["dynamic"]:openMenu()
								else
									homes["pressButton"] = GetGameTimer() + 3000
									for key,value in pairs(v['interiors']) do
										exports["dynamic"]:SubMenu(value,"Informações sobre o interior.",value)
										exports["dynamic"]:AddButton("Comprar","Adquirir a propriedade.","homes:buy"..value,k,value,true)
										exports["dynamic"]:AddButton("Valor","Custo de <green>$"..parseFormat(config[value.."Price"])..",00</green> dólares.","","",value,false)
										exports["dynamic"]:AddButton("Compartimento","Total de <green>"..parseFormat(config[value.."Vault"]).."Kg</green> no baú e <green>"..parseFormat(config[value.."Fridge"]).."Kg</green> na geladeira.","","",value,false)
										exports["dynamic"]:AddButton("Imposto","Valor do IPTU de <green>$"..parseFormat(config[value.."Price"] * 0.025)..",00</green> a cada 7 dia(s).","","",value,false)
										
									end
									exports["dynamic"]:openMenu()
								end
							end
						end
					end
				end
			end
		end

		Wait(timeDistance)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- TELEPORT HOTEL
-----------------------------------------------------------------------------------------------------------------------------------------
local teleportGarage = {
	["Cds"] = {
		{ 151.39,-1007.97,-99.01,"Escadaria" },
		{ 57.29,-1004.69,29.35,"Escadaria" },
		{ 37.93,-1026.81,29.55,"Escadaria" }
	},
	["SaidaGaragem"] = vector3(-1457.51,-499.12,32.07),
	["SaidaNight"] = vector3(-1515.89,-2978.7,-81.32),
}

local teleportHotel = {
["Apartamento"] = vector3(151.44,-1007.38,-99.01),
["Elevador"] = vector3(57.29,-1004.69,29.35),
["Garagem"] = vector3(37.93,-1026.81,29.55),
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADHOVERFY HOTEL
-----------------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()
local innerTable = {}

for k,v in pairs(teleportGarage["Cds"]) do
	table.insert(innerTable,{ v[1],v[2],v[3],1,"E",v[4],"Pressione para acessar" })
end

TriggerEvent("hoverfy:insertTable",innerTable)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADTELEPORT HOTEL
-----------------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()
while true do
	local timeDistance = 999
	local ped = PlayerPedId()
	if not IsPedInAnyVehicle(ped) then
		local coords = GetEntityCoords(ped)
		local distance = #(coords - teleportHotel["Elevador"])
		local distance2 = #(coords - teleportHotel["Apartamento"])
		local distance3 = #(coords - teleportHotel["Garagem"])
		if distance <= 2 then
			timeDistance = 1

			if IsControlJustPressed(1,38) then
				exports["dynamic"]:AddButton("Entrar","Entrar no quarto.","creative:Hotel","Entrada",false,false)
				exports["dynamic"]:AddButton("Estacionamento","Ir para o estacionamento.","creative:Hotel","Garage",false,false)
				exports["dynamic"]:openMenu()
			end
		elseif distance2 <= 2 then
			timeDistance = 1

			if IsControlJustPressed(1,38) then
				exports["dynamic"]:AddButton("Sair","Sair da propriedade.","creative:Hotel","Sair",false,false)
				exports["dynamic"]:AddButton("Estacionamento","Ir para o estacionamento.","creative:Hotel","Garage",false,false)
				exports["dynamic"]:openMenu()
			end
		elseif distance3 <= 2 then
			timeDistance = 1

			if IsControlJustPressed(1,38) then
				exports["dynamic"]:AddButton("Quarto","Entrar no quarto.","creative:Hotel","Entrada",false,false)
				exports["dynamic"]:openMenu()
			end
		end
	end

	Citizen.Wait(timeDistance)
end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADTELEPORT HOTEL
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("creative:Hotel")
AddEventHandler("creative:Hotel",function(Name)
local ped = PlayerPedId()
if Name == "Entrada" then
	SetEntityCoords(ped,teleportHotel["Apartamento"],1,0,0,0)
	TriggerEvent("dynamic:closeSystem",source)
	TriggerServerEvent("propertys:RouteBucket","Entrada")
elseif Name == "Sair" then
	SetEntityCoords(ped,teleportHotel["Elevador"],1,0,0,0)
	TriggerEvent("dynamic:closeSystem",source)
	TriggerServerEvent("propertys:RouteBucket","Sair")
else
	SetEntityCoords(ped,teleportHotel["Garagem"],1,0,0,0)
	TriggerEvent("dynamic:closeSystem",source)
	TriggerServerEvent("propertys:RouteBucket","Sair")
end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PROPERTYS:PROPERTYPANEL
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("propertys:propertyPanel")
AddEventHandler("propertys:propertyPanel",function()
	homes["pressButton"] = GetGameTimer() + 3000

	exports["dynamic"]:AddButton("Fechadura","Trancar/Destrancar a propriedade.","homes:doorStatus",LocalPlayer["state"]["homeName"],false,true)

	exports["dynamic"]:SubMenu("Diagrama","Informações sobre o uso.","Diagram")
	exports["dynamic"]:AddButton("Aumentar Armário","Adiciona mais <yellow>10Kg</yellow> no <yellow>Armário</yellow>.","homes:upgradeVault",LocalPlayer["state"]["homeName"],"Diagram",true)
	exports["dynamic"]:AddButton("Aumentar Geladeira","Adiciona mais <yellow>10Kg</yellow> na <yellow>Geladeira</yellow>.","homes:upgradeFridge",LocalPlayer["state"]["homeName"],"Diagram",true)

	exports["dynamic"]:SubMenu("Permissões","Gerenciar a propriedade.","Permissions")
	exports["dynamic"]:AddButton("Permissões","Checar permissões da propriedade.","homes:permissionsCheck",LocalPlayer["state"]["homeName"],"Permissions",true)
	exports["dynamic"]:AddButton("Adicionar","Adicionar morador nesta propriedade.","homes:permissionsAdd",LocalPlayer["state"]["homeName"],"Permissions",true)

	exports["dynamic"]:openMenu()
end)

-----------------------------------------------------------------------------------------------------------------------------------------
-- DRAWTEXT3D
-----------------------------------------------------------------------------------------------------------------------------------------
function DrawText3D(x,y,z,text)
	local onScreen,_x,_y = GetScreenCoordFromWorldCoord(x,y,z)

	if onScreen then
		BeginTextCommandDisplayText("STRING")
		AddTextComponentSubstringKeyboardDisplay(text)
		SetTextColour(255,255,255,150)
		SetTextScale(0.35,0.35)
		SetTextFont(4)
		SetTextCentre(1)
		EndTextCommandDisplayText(_x,_y)

		local width = string.len(text) / 160 * 0.65
		DrawRect(_x,_y + 0.0125,width,0.03,15,15,15,175)
	end
end