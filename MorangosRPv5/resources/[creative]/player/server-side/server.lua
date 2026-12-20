-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRPC = Tunnel.getInterface("vRP")
vRP = Proxy.getInterface("vRP")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
cRP = {}
Tunnel.bindInterface("player",cRP)
vCLIENT = Tunnel.getInterface("player")
vSKINSHOP = Tunnel.getInterface("skinshop")
-----------------------------------------------------------------------------------------------------------------------------------------
-- ME
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("me",function(source,args,rawCommand)
	local user_id = vRP.getUserId(source)
	if user_id and args[1] then
		local message = string.sub(rawCommand:sub(4),1,100)

		local activePlayers = vRPC.activePlayers(source)
		for _,v in ipairs(activePlayers) do
			async(function()
				TriggerClientEvent("showme:pressMe",v,source,message,10)
			end)
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- UPGRADESTRESS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("upgradeStress")
AddEventHandler("upgradeStress",function(number)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		vRP.upgradeStress(user_id,number)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- DOWNGRADESTRESS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("downgradeStress")
AddEventHandler("downgradeStress",function(number)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		vRP.downgradeStress(user_id,number)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:KICKSYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("player:kickSystem")
AddEventHandler("player:kickSystem",function(message)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if not vRP.hasGroup(user_id,"Admin") then
			vRP.kick(user_id,message)
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- E
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("e",function(source,args,rawCommand)
	if exports["chat"]:statusChat(source) then
		local user_id = vRP.getUserId(source)
		if user_id and vRP.getHealth(source) > 101 then
			if args[2] == "friend" then
				local otherPlayer = vRPC.nearestPlayer(source)
				if otherPlayer then
					if vRP.getHealth(otherPlayer) > 101 and not vCLIENT.getHandcuff(otherPlayer) then
						local identity = vRP.userIdentity(user_id)
						if vRP.request(otherPlayer,"Pedido de <b>"..identity["name"].."</b> da animação <b>"..args[1].."</b>?") then
							TriggerClientEvent("emotes",otherPlayer,args[1])
							TriggerClientEvent("emotes",source,args[1])
						end
					end
				end
			else
				TriggerClientEvent("emotes",source,args[1])
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- E2
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("e2",function(source,args,rawCommand)
	if exports["chat"]:statusChat(source) then
		local user_id = vRP.getUserId(source)
		if user_id and vRP.getHealth(source) > 101 then
			local otherPlayer = vRPC.nearestPlayer(source)
			if otherPlayer then
				if vRP.hasGroup(user_id,"Paramedic") then
					TriggerClientEvent("emotes",otherPlayer,args[1])
				end
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:DOORS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("player:Doors")
AddEventHandler("player:Doors",function(number)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local vehicle,vehNet = vRPC.vehList(source,5)
		if vehicle then
			local activePlayers = vRPC.activePlayers(source)
			for _,v in ipairs(activePlayers) do
				async(function()
					TriggerClientEvent("player:syncDoors",v,vehNet,number)
				end)
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- RECEIVESALARY
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.receiveSalary()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if vRP.userPremium(user_id) then
			TriggerEvent("vRP:updateSalary",user_id,825)
			TriggerClientEvent("Notify",source,"azul","Salário de <b>$825</b> recebido.",5000)
		end

		if vRP.hasGroup(user_id,"Emergency") then
			TriggerEvent("vRP:updateSalary",user_id,2000)
			TriggerClientEvent("Notify",source,"azul","Salário de <b>$2.000</b> recebido.",5000)
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- 911
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("911",function(source,args,rawCommand)
	if exports["chat"]:statusChat(source) then
		local user_id = vRP.getUserId(source)
		if user_id and args[1] and vRP.getHealth(source) > 101 then
			if vRP.hasGroup(user_id,"Police") then
				local department = "Police"
				if vRP.hasPermission(user_id,"State") then
					department = "STATE POLICE"
				elseif vRP.hasPermission(user_id,"Lspd") then
					department = "LSPD"
				elseif vRP.hasPermission(user_id,"Ranger") then
					department = "PARK RANGER"
				elseif vRP.hasPermission(user_id,"Corrections") then
					department = "CORRECTIONS"
				elseif vRP.hasPermission(user_id,"Sheriff") then
					department = "SHERIFF"
				end

				local identity = vRP.userIdentity(user_id)
				local policeResult = vRP.numPermission("Police")
				for k,v in pairs(policeResult) do
					async(function()
						TriggerClientEvent("chatME",v,"^2911^3"..department.."^9"..identity["name"].."^0"..rawCommand:sub(4))
					end)
				end
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- 112
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("112",function(source,args,rawCommand)
	if exports["chat"]:statusChat(source) then
		local user_id = vRP.getUserId(source)
		if user_id and args[1] and vRP.getHealth(source) > 101 then
			if vRP.hasGroup(user_id,"Paramedic") then
				local identity = vRP.userIdentity(user_id)
				local paramedicResult = vRP.numPermission("Paramedic")
				for k,v in pairs(paramedicResult) do
					async(function()
						TriggerClientEvent("chatME",v,"^4112^9"..identity["name"].." "..identity["name2"].."^0"..rawCommand:sub(4))
					end)
				end
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOTSFIRED
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.shotsFired()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local ped = GetPlayerPed(source)
		local coords = GetEntityCoords(ped)
		local policeResult = vRP.numPermission("Police")

		for k,v in pairs(policeResult) do
			async(function()
				TriggerClientEvent("NotifyPush",v,{ code = 10, title = "Confronto em andamento", x = coords["x"], y = coords["y"], z = coords["z"], criminal = "Disparos de arma de fogo", blipColor = 6, origen = "police"  })
			end)
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:CARRYPLAYER
-----------------------------------------------------------------------------------------------------------------------------------------
local playerCarry = {}
RegisterServerEvent("player:carryPlayer")
AddEventHandler("player:carryPlayer",function()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if not vRPC.inVehicle(source) then
			if playerCarry[user_id] then
				TriggerClientEvent("player:playerCarry",playerCarry[user_id],source)
				TriggerClientEvent("player:Commands",playerCarry[user_id],false)
				playerCarry[user_id] = nil
			else
				local otherPlayer = vRPC.nearestPlayer(source)
				if otherPlayer then
					playerCarry[user_id] = otherPlayer

					TriggerClientEvent("player:playerCarry",playerCarry[user_id],source)
					TriggerClientEvent("player:Commands",playerCarry[user_id],true)
				end
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYERDISCONNECT
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("playerDisconnect",function(user_id)
	if playerCarry[user_id] then
		TriggerClientEvent("player:Commands",playerCarry[user_id],false)
		playerCarry[user_id] = nil
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:WINSFUNCTIONS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("player:winsFunctions")
AddEventHandler("player:winsFunctions",function(mode)
	local source = source
	local vehicle,vehNet = vRPC.vehSitting(source)
	if vehicle then
		local activePlayers = vRPC.activePlayers(source)
		for _,v in ipairs(activePlayers) do
			async(function()
				TriggerClientEvent("player:syncWins",v,vehNet,mode)
			end)
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:CVFUNCTIONS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("player:cvFunctions")
AddEventHandler("player:cvFunctions",function(mode)
	local source = source
	local distance = 1.1

	if mode == "rv" then
		distance = 10.0
	end

	local otherPlayer = vRPC.nearestPlayer(source,distance)
	if otherPlayer then
		local user_id = vRP.getUserId(source)
		local consultItem = vRP.getInventoryItemAmount(user_id,"rope")
		if vRP.hasGroup(user_id,"Emergency") or consultItem[1] >= 1 then
			local vehicle,vehNet = vRPC.vehList(source,5)
			if vehicle then
				local idNetwork = NetworkGetEntityFromNetworkId(vehNet)
				local doorStatus = GetVehicleDoorLockStatus(idNetwork)
			
				if parseInt(doorStatus) <= 1 then
					if mode == "rv" then
						vCLIENT.removeVehicle(otherPlayer)
					elseif mode == "cv" then
						vCLIENT.putVehicle(otherPlayer,vehNet)
					end
				end
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PRESET
-----------------------------------------------------------------------------------------------------------------------------------------
local preset = {
	["1"] = {
		["mp_m_freemode_01"] = {
			["hat"] = { item = 8, texture = 0 }, --CHAPEU
			["pants"] = { item = 154, texture = 0 }, --CALÇA
			["vest"] = { item = 89, texture = 1 }, --COLETE
			["bracelet"] = { item = -1, texture = 0 }, --BRACELETE
			["backpack"] = { item = 0, texture = 0 }, 
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 0, texture = 0 }, --MASCARA
			["shoes"] = { item = 25, texture = 0 }, --SAPATOS
			["tshirt"] = { item = 15, texture = 0 }, --CAMISA
			["torso"] = { item = 397, texture = 1 }, --JAQUETA
			["accessory"] = { item = 0, texture = 0 }, --ACESSORIOS
			["watch"] = { item = -1, texture = 0 }, -- RELOGIO
			["arms"] = { item = 1, texture = 0 }, --MAOS
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		},
		["mp_f_freemode_01"] = {
			["hat"] = { item = -1, texture = 0 }, --CHAPEU
			["pants"] = { item = 32, texture = 0 }, --CALÇA
			["vest"] = { item = 85, texture = 1 }, --COLETE
			["bracelet"] = { item = -1, texture = 0 }, --BRACELETE
			["backpack"] = { item = 0, texture = 0 }, 
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 0, texture = 0 }, --MASCARA
			["shoes"] = { item = 25, texture = 0 }, --SAPATOS
			["tshirt"] = { item = 19, texture = 0 }, --CAMISA
			["torso"] = { item = 505, texture = 0 }, --JAQUETA
			["accessory"] = { item = 0, texture = 0 }, --ACESSORIOS
			["watch"] = { item = -1, texture = 0 }, -- RELOGIO
			["arms"] = { item = 3, texture = 0 }, --MAOS
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
	}
},
	["2"] = {
		["mp_m_freemode_01"] = {
			["hat"] = { item = 8, texture = 0 }, --CHAPEU
			["pants"] = { item = 130, texture = 1 }, --CALÇA
			["vest"] = { item = 77, texture = 0 }, --COLETE
			["bracelet"] = { item = -1, texture = 0 }, --BRACELETE
			["backpack"] = { item = 0, texture = 0 }, 
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 0, texture = 0 }, --MASCARA
			["shoes"] = { item = 25, texture = 0 }, --SAPATOS
			["tshirt"] = { item = 201, texture = 0 }, --CAMISA
			["torso"] = { item = 491, texture = 2 }, --JAQUETA
			["accessory"] = { item = 0, texture = 0 }, --ACESSORIOS
			["watch"] = { item = -1, texture = 0 }, -- RELOGIO
			["arms"] = { item = 0, texture = 0 }, --MAOS
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		},
		["mp_f_freemode_01"] = {
			["hat"] = { item = -1, texture = 0 }, --CHAPEU
			["pants"] = { item = 32, texture = 0 }, --CALÇA
			["vest"] = { item = -1, texture = 1 }, --COLETE
			["bracelet"] = { item = -1, texture = 0 }, --BRACELETE
			["backpack"] = { item = 0, texture = 0 }, 
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 0, texture = 0 }, --MASCARA
			["shoes"] = { item = 25, texture = 0 }, --SAPATOS
			["tshirt"] = { item = 9, texture = 0 }, --CAMISA
			["torso"] = { item = 619, texture = 4 }, --JAQUETA
			["accessory"] = { item = 0, texture = 0 }, --ACESSORIOS
			["watch"] = { item = -1, texture = 0 }, -- RELOGIO
			["arms"] = { item = 14, texture = 0 }, --MAOS
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		}
	},
	["3"] = {
		["mp_m_freemode_01"] = {
			["hat"] = { item = 189, texture = 0 }, --CHAPEU
			["pants"] = { item = 156, texture = 0 }, --CALÇA
			["vest"] = { item = 66, texture = 0 }, --COLETE
			["bracelet"] = { item = -1, texture = 0 }, --BRACELETE
			["backpack"] = { item = 0, texture = 0 }, 
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 0, texture = 0 }, --MASCARA
			["shoes"] = { item = 25, texture = 0 }, --SAPATOS
			["tshirt"] = { item = 15, texture = 0 }, --CAMISA
			["torso"] = { item = 439, texture = 0 }, --JAQUETA
			["accessory"] = { item = 0, texture = 0 }, --ACESSORIOS
			["watch"] = { item = -1, texture = 0 }, -- RELOGIO
			["arms"] = { item = 1, texture = 0 }, --MAOS
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		},
		["mp_f_freemode_01"] = {
			["hat"] = { item = 179, texture = 2 }, --CHAPEU
			["pants"] = { item = 163, texture = 0 }, --CALÇA
			["vest"] = { item = 82, texture = 0 }, --COLETE
			["bracelet"] = { item = -1, texture = 0 }, --BRACELETE
			["backpack"] = { item = 0, texture = 0 }, 
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 0, texture = 0 }, --MASCARA
			["shoes"] = { item = 25, texture = 0 }, --SAPATOS
			["tshirt"] = { item = 255, texture = 0 }, --CAMISA
			["torso"] = { item = 505, texture = 2 }, --JAQUETA
			["accessory"] = { item = 0, texture = 0 }, --ACESSORIOS
			["watch"] = { item = -1, texture = 0 }, -- RELOGIO
			["arms"] = { item = 1, texture = 0 }, --MAOS
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		}
	},
	["4"] = {
		["mp_m_freemode_01"] = {
			["hat"] = { item = 8, texture = 0 }, --CHAPEU
			["pants"] = { item = 123, texture = 0 }, --CALÇA
			["vest"] = { item = 0, texture = 1 }, --COLETE
			["bracelet"] = { item = -1, texture = 0 }, --BRACELETE
			["backpack"] = { item = 0, texture = 0 }, 
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 0, texture = 0 }, --MASCARA
			["shoes"] = { item = 25, texture = 0 }, --SAPATOS
			["tshirt"] = { item = 15, texture = 0 }, --CAMISA
			["torso"] = { item = 489, texture = 4 }, --JAQUETA
			["accessory"] = { item = 0, texture = 0 }, --ACESSORIOS
			["watch"] = { item = -1, texture = 0 }, -- RELOGIO
			["arms"] = { item = 1, texture = 0 }, --MAOS
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		},
		["mp_f_freemode_01"] = {
			["hat"] = { item = 180, texture = 0 }, --CHAPEU
			["pants"] = { item = 129, texture = 0 }, --CALÇA
			["vest"] = { item = -1, texture = 0 }, --COLETE
			["bracelet"] = { item = -1, texture = 0 }, --BRACELETE
			["backpack"] = { item = 0, texture = 0 }, 
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 0, texture = 0 }, --MASCARA
			["shoes"] = { item = 25, texture = 0 }, --SAPATOS
			["tshirt"] = { item = 255, texture = 0 }, --CAMISA
			["torso"] = { item = 618, texture = 3 }, --JAQUETA
			["accessory"] = { item = 0, texture = 0 }, --ACESSORIOS
			["watch"] = { item = -1, texture = 0 }, -- RELOGIO
			["arms"] = { item = 1, texture = 0 }, --MAOS
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		}
	},
	["5"] = {
		["mp_m_freemode_01"] = {
			["hat"] = { item = 8, texture = 0 }, --CHAPEU
			["pants"] = { item = 130, texture = 1 }, --CALÇA
			["vest"] = { item = 89, texture = 0 }, --COLETE
			["bracelet"] = { item = -1, texture = 0 }, --BRACELETE
			["backpack"] = { item = 0, texture = 0 }, 
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 0, texture = 0 }, --MASCARA
			["shoes"] = { item = 25, texture = 0 }, --SAPATOS
			["tshirt"] = { item = 15, texture = 0 }, --CAMISA
			["torso"] = { item = 491, texture = 0 }, --JAQUETA
			["accessory"] = { item = 0, texture = 0 }, --ACESSORIOS
			["watch"] = { item = -1, texture = 0 }, -- RELOGIO
			["arms"] = { item = 0, texture = 0 }, --MAOS
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		},
		["mp_f_freemode_01"] = {
			["hat"] = { item = -1, texture = 0 }, --CHAPEU
			["pants"] = { item = 32, texture = 0 }, --CALÇA
			["vest"] = { item = 85, texture = 0 }, --COLETE
			["bracelet"] = { item = -1, texture = 0 }, --BRACELETE
			["backpack"] = { item = 0, texture = 0 }, 
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 0, texture = 0 }, --MASCARA
			["shoes"] = { item = 25, texture = 0 }, --SAPATOS
			["tshirt"] = { item = 255, texture = 0 }, --CAMISA
			["torso"] = { item = 619, texture = 0 }, --JAQUETA
			["accessory"] = { item = 0, texture = 0 }, --ACESSORIOS
			["watch"] = { item = -1, texture = 0 }, -- RELOGIO
			["arms"] = { item = 14, texture = 0 }, --MAOS
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		}
	},
	["6"] = {
		["mp_m_freemode_01"] = {
			["hat"] = { item = -1, texture = 0 },
			["pants"] = { item = 20, texture = 0 },
			["vest"] = { item = 0, texture = 0 },
			["bracelet"] = { item = -1, texture = 0 },
			["backpack"] = { item = 0, texture = 0 },
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 121, texture = 0 },
			["shoes"] = { item = 7, texture = 1 },
			["tshirt"] = { item = 96, texture = 0 },
			["torso"] = { item = 32, texture = 7 },
			["accessory"] = { item = 126, texture = 0 },
			["watch"] = { item = -1, texture = 0 },
			["arms"] = { item = 79, texture = 0 },
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		},
		["mp_f_freemode_01"] = {
			["hat"] = { item = -1, texture = 0 },
			["pants"] = { item = 23, texture = 0 },
			["vest"] = { item = 0, texture = 0 },
			["bracelet"] = { item = -1, texture = 0 },
			["backpack"] = { item = 0, texture = 0 },
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 121, texture = 0 },
			["shoes"] = { item = 20, texture = 10 },
			["tshirt"] = { item = 95, texture = 0 },
			["torso"] = { item = 470, texture = 1 },
			["accessory"] = { item = 96, texture = 0 },
			["watch"] = { item = -1, texture = 0 },
			["arms"] = { item = 91, texture = 0 },
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		}
	},
	["7"] = {
		["mp_m_freemode_01"] = {
			["hat"] = { item = -1, texture = 0 },
			["pants"] = { item = 138, texture = 1 },
			["vest"] = { item = 0, texture = 0 },
			["bracelet"] = { item = -1, texture = 0 },
			["backpack"] = { item = 0, texture = 0 },
			["decals"] = { item = 57, texture = 0 },
			["mask"] = { item = 121, texture = 0 },
			["shoes"] = { item = 25, texture = 0 },
			["tshirt"] = { item = 94, texture = 0 },
			["torso"] = { item = 249, texture = 0 },
			["accessory"] = { item = 127, texture = 0 },
			["watch"] = { item = -1, texture = 0 },
			["arms"] = { item = 86, texture = 0 },
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		},
		["mp_f_freemode_01"] = {
			["hat"] = { item = -1, texture = 0 },
			["pants"] = { item = 50, texture = 2 },
			["vest"] = { item = 0, texture = 0 },
			["bracelet"] = { item = -1, texture = 0 },
			["backpack"] = { item = 0, texture = 0 },
			["decals"] = { item = 65, texture = 0 },
			["mask"] = { item = 121, texture = 0 },
			["shoes"] = { item = 106, texture = 0 },
			["tshirt"] = { item = 44, texture = 1 },
			["torso"] = { item = 257, texture = 0 },
			["accessory"] = { item = 97, texture = 0 },
			["watch"] = { item = -1, texture = 0 },
			["arms"] = { item = 104, texture = 0 },
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		}
	},
	["8"] = {
		["mp_m_freemode_01"] = {
			["hat"] = { item = -1, texture = 0 },
			["pants"] = { item = 20, texture = 0 },
			["vest"] = { item = 0, texture = 0 },
			["bracelet"] = { item = -1, texture = 0 },
			["backpack"] = { item = 0, texture = 0 },
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 0, texture = 0 },
			["shoes"] = { item = 7, texture = 1 },
			["tshirt"] = { item = 15, texture = 0 },
			["torso"] = { item = 443, texture = 0 },
			["accessory"] = { item = 127, texture = 0 },
			["watch"] = { item = -1, texture = 0 },
			["arms"] = { item = 85, texture = 1 },
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		},
		["mp_f_freemode_01"] = {
			["hat"] = { item = -1, texture = 0 },
			["pants"] = { item = 23, texture = 0 },
			["vest"] = { item = 0, texture = 0 },
			["bracelet"] = { item = -1, texture = 0 },
			["backpack"] = { item = 0, texture = 0 },
			["decals"] = { item = 0, texture = 0 },
			["mask"] = { item = 0, texture = 0 },
			["shoes"] = { item = 73, texture = 0 },
			["tshirt"] = { item = 82, texture = 0 },
			["torso"] = { item = 502, texture = 0 },
			["accessory"] = { item = 97, texture = 0 },
			["watch"] = { item = -1, texture = 0 },
			["arms"] = { item = 109, texture = 1 },
			["glass"] = { item = 0, texture = 0 },
			["ear"] = { item = -1, texture = 0 }
		}
	}
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:PRESETFUNCTIONS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("player:presetFunctions")
AddEventHandler("player:presetFunctions",function(number)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if vRP.hasGroup(user_id,"Emergency") then
			local model = vRP.modelPlayer(source)

			if model == "mp_m_freemode_01" or "mp_f_freemode_01" then
				TriggerClientEvent("updateRoupas",source,preset[number][model])
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:CHECKTRUNK
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("player:checkTrunk")
AddEventHandler("player:checkTrunk",function()
	local source = source
	local otherPlayer = vRPC.nearestPlayer(source)
	if otherPlayer then
		TriggerClientEvent("player:checkTrunk",otherPlayer)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- OUTFIT - REMOVER
-----------------------------------------------------------------------------------------------------------------------------------------
local removeFit = {
	["homem"] = {
		["hat"] = { item = -1, texture = 0 },
		["pants"] = { item = 14, texture = 0 },
		["vest"] = { item = 0, texture = 0 },
		["backpack"] = { item = 0, texture = 0 },
		["bracelet"] = { item = -1, texture = 0 },
		["decals"] = { item = 0, texture = 0 },
		["mask"] = { item = 0, texture = 0 },
		["shoes"] = { item = 5, texture = 0 },
		["tshirt"] = { item = 15, texture = 0 },
		["torso"] = { item = 15, texture = 0 },
		["accessory"] = { item = 0, texture = 0 },
		["watch"] = { item = -1, texture = 0 },
		["arms"] = { item = 15, texture = 0 },
		["glass"] = { item = 0, texture = 0 },
		["ear"] = { item = -1, texture = 0 }
	},
	["mulher"] = {
		["hat"] = { item = -1, texture = 0 },
		["pants"] = { item = 4, texture = 0 },
		["vest"] = { item = 0, texture = 0 },
		["backpack"] = { item = 0, texture = 0 },
		["bracelet"] = { item = -1, texture = 0 },
		["decals"] = { item = 0, texture = 0 },
		["mask"] = { item = 0, texture = 0 },
		["shoes"] = { item = 16, texture = 0 },
		["tshirt"] = { item = 140, texture = 0 },
		["torso"] = { item = 15, texture = 0 },
		["accessory"] = { item = 0, texture = 0 },
		["watch"] = { item = -1, texture = 0 },
		["arms"] = { item = 15, texture = 0 },
		["glass"] = { item = 0, texture = 0 },
		["ear"] = { item = -1, texture = 0 }
	}
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYER:PRESETFUNCTIONS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("player:outfitFunctions")
AddEventHandler("player:outfitFunctions",function(mode)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id and not exports["hud"]:Repose(user_id) and not exports["hud"]:Wanted(user_id) then
		if mode == "aplicar" then
			local result = vRP.getSrvdata("saveClothes:"..user_id)
			if result["pants"] ~= nil then
				TriggerClientEvent("updateRoupas",source,result)
				TriggerClientEvent("Notify",source,"verde","Roupas aplicadas.",3000)
			else
				TriggerClientEvent("Notify",source,"amarelo","Roupas não encontradas.",3000)
			end
		elseif mode == "preaplicar" then
			if vRP.userPremium(user_id) then
				local result = vRP.getSrvdata("premClothes:"..user_id)
				if result["pants"] ~= nil then
					TriggerClientEvent("updateRoupas",source,result)
					TriggerClientEvent("Notify",source,"verde","Roupas aplicadas.",3000)
				else
					TriggerClientEvent("Notify",source,"amarelo","Roupas não encontradas.",3000)
				end
			end
		elseif mode == "salvar" then
			local checkBackpack = vSKINSHOP.checkBackpack(source)
			if not checkBackpack then
				local custom = vSKINSHOP.getCustomization(source)
				if custom then
					vRP.setSrvdata("saveClothes:"..user_id,custom)
					TriggerClientEvent("Notify",source,"verde","Roupas salvas.",3000)
				end
			else
				TriggerClientEvent("Notify",source,"amarelo","Remova do corpo o acessório item.",5000)
			end
		elseif mode == "presalvar" then
			if vRP.userPremium(user_id) then
				local checkBackpack = vSKINSHOP.checkBackpack(source)
				if not checkBackpack then
					local custom = vSKINSHOP.getCustomization(source)
					if custom then
						vRP.setSrvdata("premClothes:"..user_id,custom)
						TriggerClientEvent("Notify",source,"verde","Roupas salvas.",3000)
					end
				else
					TriggerClientEvent("Notify",source,"amarelo","Remova do corpo o acessório item.",5000)
				end
			end
		elseif mode == "remover" then
			local model = vRP.modelPlayer(source)
			if model == "mp_m_freemode_01" then
				TriggerClientEvent("updateRoupas",source,removeFit["homem"])
			elseif model == "mp_f_freemode_01" then
				TriggerClientEvent("updateRoupas",source,removeFit["mulher"])
			end
		else
			TriggerClientEvent("skinshop:set"..mode,source)
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- ADD
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("add",function(source,args,rawCommand)
	if exports["chat"]:statusChat(source) then
		local user_id = vRP.getUserId(source)
		if user_id and args[1] and parseInt(args[2]) > 0 then
			local Group = args[1]
			local nuser_id = parseInt(args[2])

			local identity = vRP.userIdentity(nuser_id)
			if identity then
				if vRP.hasPermission(user_id,"set"..Group) then
					vRP.cleanPermission(nuser_id)
					vRP.setPermission(nuser_id,Group)
					TriggerClientEvent("Notify",source,"verde","Passaporte <b>"..nuser_id.."</b> adicionado.",5000)
				end
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- REM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("rem",function(source,args,rawCommand)
	if exports["chat"]:statusChat(source) then
		local user_id = vRP.getUserId(source)
		if user_id and args[1] and parseInt(args[2]) > 0 then
			local Group = args[1]
			local nuser_id = parseInt(args[2])

			local identity = vRP.userIdentity(nuser_id)
			if identity then
				if vRP.hasPermission(user_id,"set"..Group) then
					vRP.cleanPermission(nuser_id)
					TriggerClientEvent("Notify",source,"amarelo","Passaporte <b>"..nuser_id.."</b> removido.",5000)
				end
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- DEATHLOGS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("player:deathLogs")
AddEventHandler("player:deathLogs",function(nSource)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id and source ~= nSource then
		local nuser_id = vRP.getUserId(nSource)
		if nuser_id then
			TriggerEvent("discordLogs","Deaths","**Matou:** "..user_id.."\n**Morreu:** "..nuser_id.."\n**Horário:** "..os.date("%H:%M:%S"),3092790)
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- DISCORDLINKS
-----------------------------------------------------------------------------------------------------------------------------------------
local discordLinks = {
	["Disconnect"] = "https://example.invalid/discord-webhook",
	["Airport"] = "https://example.invalid/discord-webhook",
	["Deaths"] = "https://example.invalid/discord-webhook",
	["Sheriff"] = "https://example.invalid/discord-webhook",
	["Hackers"] = "https://example.invalid/discord-webhook",
	["Gemstones"] = "https://example.invalid/discord-webhook",
	["Badges"] = "https://example.invalid/discord-webhook",
	["Sugestões"] = "https://example.invalid/discord-webhook",
	["Lspd"] = "https://example.invalid/discord-webhook",
	["Paramedic"] = "https://example.invalid/discord-webhook",
	["Mechanic"] = "https://example.invalid/discord-webhook",
	["Personal"] = "https://example.invalid/discord-webhook",
	["Callisto"] = "https://example.invalid/discord-webhook",
	["Anonymous"] = "https://example.invalid/discord-webhook",
	["Favela01"] = "https://example.invalid/discord-webhook",
	["Favela02"] = "https://example.invalid/discord-webhook",
	["Favela03"] = "https://example.invalid/discord-webhook",
	["Favela04"] = "https://example.invalid/discord-webhook",
	["Tokyo"] = "https://example.invalid/discord-webhook",
	["Lider.Tokyo"] = "https://example.invalid/discord-webhook",

	["LogLootItens"] = "https://example.invalid/discord-webhook",
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- DISCORDLOGS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("discordLogs")
AddEventHandler("discordLogs",function(webhook,message,color)
	PerformHttpRequest(discordLinks[webhook],function(err,text,headers) end,"POST",json.encode({
		username = "Morangos Roleplay",
		embeds = { { color = color, description = message } }
	}),{ ["Content-Type"] = "application/json" })
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- BIKESBACKPACK
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.bikesBackpack()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local amountWeight = 10
		local myWeight = vRP.getBackpack(user_id)

		if parseInt(myWeight) < 45 then
			amountWeight = 15
		elseif parseInt(myWeight) >= 45 and parseInt(myWeight) <= 79 then
			amountWeight = 10
		elseif parseInt(myWeight) >= 80 and parseInt(myWeight) <= 95 then
			amountWeight = 5
		elseif parseInt(myWeight) >= 100 and parseInt(myWeight) <= 148 then
			amountWeight = 2
		elseif parseInt(myWeight) >= 150 then
			amountWeight = 1
		end

		vRP.setWeight(user_id,amountWeight)
	end
end