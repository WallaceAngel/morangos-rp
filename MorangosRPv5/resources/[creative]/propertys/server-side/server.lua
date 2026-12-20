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
Tunnel.bindInterface("propertys",cRP)
vCLIENT = Tunnel.getInterface("propertys")
vSKINSHOP = Tunnel.getInterface("skinshop")
vKEYBOARD = Tunnel.getInterface("keyboard")
-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIABLES
-----------------------------------------------------------------------------------------------------------------------------------------
local actived = {}
local homeLock = {}
local homeEnter = {}
local homeBlips = {}
local Newspapers = {}
local routeHomes = {}
local theftTimers = {}
local homeInterior = {}
-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIABLES
-----------------------------------------------------------------------------------------------------------------------------------------
local infoInterior = {
	[1] = { ["interior"] = "Bronze", ["price"] = config.BronzePrice, ["residents"] = config.BronzeResidents, ["vault"] = config.BronzeVault, ["fridge"] = config.BronzeFridge, ["codename"] = "Bronze" },
	[2] = { ["interior"] = "Silver", ["price"] = config.SilverPrice, ["residents"] = config.SilverResidents, ["vault"] = config.SilverVault, ["fridge"] = config.SilverFridge, ["codename"] = "Silver" },
	[3] = { ["interior"] = "Gold", ["price"] = config.GoldPrice, ["residents"] = config.GoldResidents, ["vault"] = config.GoldVault, ["fridge"] = config.GoldFridge, ["codename"] = "Gold" },
	[4] = { ["interior"] = "Platinium", ["price"] = config.PlatiniumPrice, ["residents"] = config.PlatiniumResidents, ["vault"] = config.PlatiniumVault, ["fridge"] = config.PlatiniumFridge, ["codename"] = "Platinium" },
	[5] = { ["interior"] = "Diamond", ["price"] = config.DiamondPrice, ["residents"] = config.DiamondResidents, ["vault"] = config.DiamondVault, ["fridge"] = config.DiamondFridge, ["codename"] = "Diamond" },
	[6] = { ["interior"] = "Emerald", ["price"] = config.EmeraldPrice, ["residents"] = config.EmeraldResidents, ["vault"] = config.EmeraldVault, ["fridge"] = config.EmeraldFridge, ["codename"] = "Emerald" },
	[7] = { ["interior"] = "Amethyst", ["price"] = config.AmethystPrice, ["residents"] = config.AmethystResidents, ["vault"] = config.AmethystVault, ["fridge"] = config.AmethystFridge, ["codename"] = "Amethyst" },
	[8] = { ["interior"] = "Ruby", ["price"] = config.RubyPrice, ["residents"] = config.RubyResidents, ["vault"] = config.RubyVault, ["fridge"] = config.RubyFridge, ["codename"] = "Ruby" }
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- NEARESTHOMES
-----------------------------------------------------------------------------------------------------------------------------------------
function nearestHomes(source)
	local ped = GetPlayerPed(source)
	local coords = GetEntityCoords(ped)

	for k,v in pairs(homes) do
		local distance = #(coords - vec3(v[1],v[2],v[3]))
		if distance <= 1.5 then
			return k
		end
	end

	return false
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:ENTER
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("homes:Enter")
AddEventHandler("homes:Enter",function(homeName)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		TriggerClientEvent("dynamic:closeSystem",source)
		
		if not exports["hud"]:Wanted(user_id) then
			local ownerConsult = vRP.query("propertys/userOwnermissions",{ name = homeName })
			if ownerConsult[1] then
				local consult = vRP.query("propertys/userPermissions",{ name = homeName, user_id = user_id })
				if consult[1] then
					if ownerConsult[1]["tax"] <= os.time() then
						TriggerClientEvent("Notify",source,"amarelo","Taxas da propriedade atrasada.",10000)
						return false
					end

					TriggerClientEvent("Notify",source,"azul",completeTimers(ownerConsult[1]["tax"] - os.time()),1000)
					exports["propertys"]:enterHomes(source,user_id,homeName,false)
				else
					if not homeLock[homeName] then
						TriggerClientEvent("Notify",source,"amarelo","Propriedade trancada.",3000)
					else
						if ownerConsult[1]["tax"] <= os.time() then
							TriggerClientEvent("Notify",source,"amarelo","Taxas da propriedade atrasada.",10000)
							return false
						end

						exports["propertys"]:enterHomes(source,user_id,homeName,false)
					end
				end
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:INVADESYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("homes:invadeSystem")
AddEventHandler("homes:invadeSystem",function()
	local source = source
	local homeName = nearestHomes(source)
	if homeName then
		local user_id = vRP.getUserId(source)
		if user_id then
			if vRP.hasGroup(user_id,"Police") then
				exports["propertys"]:enterHomes(source,user_id,homeName,false)
				TriggerClientEvent("homes:invadePolice",source)
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:BUYBronze
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("homes:buyBronze")
AddEventHandler("homes:buyBronze",function(homeName)
	local source = source
	local homeName = nearestHomes(source)
	if homeName then
		TriggerClientEvent("dynamic:closeSystem",source)
		
		local user_id = vRP.getUserId(source)
		if user_id and actived[user_id] == nil then
			actived[user_id] = true
			
			local consult = vRP.query("propertys/permissions",{ name = homeName })
			if consult[1] == nil then
				local interiorSelect = infoInterior[1]
				if vRP.request(source,"Deseja comprar esta propriedade?") then
					if vRP.paymentFull(user_id,interiorSelect["price"],"Compra de propriedade") then
						local checkExist = vRP.query("propertys/permissions",{ name = homeName })
						if checkExist[1] == nil then
							local identity = vRP.userIdentity(user_id)
							vRP.execute("propertys/buying",{ name = homeName, user_id = user_id, interior = interiorSelect["interior"], price = interiorSelect["price"], residents = interiorSelect["residents"], vault = interiorSelect["vault"], fridge = interiorSelect["fridge"] })
							exports["propertys"]:enterHomes(source,user_id,homeName,false)
							homeBlips[homeName]["color"] = 6
						end
					else
						TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
					end
				end
			end
			
			actived[user_id] = nil
		end
	end
end)

-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:BUYSilver
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("homes:buySilver")
AddEventHandler("homes:buySilver",function(homeName)
	local source = source
	local homeName = nearestHomes(source)
	if homeName then
		TriggerClientEvent("dynamic:closeSystem",source)
		
		local user_id = vRP.getUserId(source)
		if user_id and actived[user_id] == nil then
			actived[user_id] = true
			
			local consult = vRP.query("propertys/permissions",{ name = homeName })
			if consult[1] == nil then
				local interiorSelect = infoInterior[2]
				if vRP.request(source,"Deseja comprar esta propriedade?") then
					if vRP.paymentFull(user_id,interiorSelect["price"],"Compra de propriedade") then
						local checkExist = vRP.query("propertys/permissions",{ name = homeName })
						if checkExist[1] == nil then
							local identity = vRP.userIdentity(user_id)
							vRP.execute("propertys/buying",{ name = homeName, user_id = user_id, interior = interiorSelect["interior"], price = interiorSelect["price"], residents = interiorSelect["residents"], vault = interiorSelect["vault"], fridge = interiorSelect["fridge"] })
							exports["propertys"]:enterHomes(source,user_id,homeName,false)
							homeBlips[homeName]["color"] = 6
						end
					else
						TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
					end
				end
			end
			
			actived[user_id] = nil
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:BUYGold
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("homes:buyGold")
AddEventHandler("homes:buyGold",function(homeName)
	local source = source
	local homeName = nearestHomes(source)
	if homeName then
		TriggerClientEvent("dynamic:closeSystem",source)
		
		local user_id = vRP.getUserId(source)
		if user_id and actived[user_id] == nil then
			actived[user_id] = true
			
			local consult = vRP.query("propertys/permissions",{ name = homeName })
			if consult[1] == nil then
				local interiorSelect = infoInterior[3]
				if vRP.request(source,"Deseja comprar esta propriedade?") then
					if vRP.paymentFull(user_id,interiorSelect["price"],"Compra de propriedade") then
						local checkExist = vRP.query("propertys/permissions",{ name = homeName })
						if checkExist[1] == nil then
							local identity = vRP.userIdentity(user_id)
							vRP.execute("propertys/buying",{ name = homeName, user_id = user_id, interior = interiorSelect["interior"], price = interiorSelect["price"], residents = interiorSelect["residents"], vault = interiorSelect["vault"], fridge = interiorSelect["fridge"] })
							exports["propertys"]:enterHomes(source,user_id,homeName,false)
							homeBlips[homeName]["color"] = 6
						end
					else
						TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
					end
				end
			end
			
			actived[user_id] = nil
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:BUYPlatinium
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("homes:buyPlatinium")
AddEventHandler("homes:buyPlatinium",function(homeName)
	local source = source
	local homeName = nearestHomes(source)
	if homeName then
		TriggerClientEvent("dynamic:closeSystem",source)
		
		local user_id = vRP.getUserId(source)
		if user_id and actived[user_id] == nil then
			actived[user_id] = true
			
			local consult = vRP.query("propertys/permissions",{ name = homeName })
			if consult[1] == nil then
				local interiorSelect = infoInterior[4]
				if vRP.request(source,"Deseja comprar esta propriedade?") then
					if vRP.paymentFull(user_id,interiorSelect["price"],"Compra de propriedade") then
						local checkExist = vRP.query("propertys/permissions",{ name = homeName })
						if checkExist[1] == nil then
							local identity = vRP.userIdentity(user_id)
							vRP.execute("propertys/buying",{ name = homeName, user_id = user_id, interior = interiorSelect["interior"], price = interiorSelect["price"], residents = interiorSelect["residents"], vault = interiorSelect["vault"], fridge = interiorSelect["fridge"] })
							exports["propertys"]:enterHomes(source,user_id,homeName,false)
							homeBlips[homeName]["color"] = 6
						end
					else
						TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
					end
				end
			end
			
			actived[user_id] = nil
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:BUYDIAMOND
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("homes:buyDiamond")
AddEventHandler("homes:buyDiamond",function(homeName)
	local source = source
	local homeName = nearestHomes(source)
	if homeName then
		TriggerClientEvent("dynamic:closeSystem",source)
		
		local user_id = vRP.getUserId(source)
		if user_id and actived[user_id] == nil then
			actived[user_id] = true
			
			local consult = vRP.query("propertys/permissions",{ name = homeName })
			if consult[1] == nil then
				local interiorSelect = infoInterior[5]
				if vRP.request(source,"Deseja comprar esta propriedade?") then
					if vRP.paymentFull(user_id,interiorSelect["price"],"Compra de propriedade") then
						local checkExist = vRP.query("propertys/permissions",{ name = homeName })
						if checkExist[1] == nil then
							local identity = vRP.userIdentity(user_id)
							vRP.execute("propertys/buying",{ name = homeName, user_id = user_id, interior = interiorSelect["interior"], price = interiorSelect["price"], residents = interiorSelect["residents"], vault = interiorSelect["vault"], fridge = interiorSelect["fridge"] })
							exports["propertys"]:enterHomes(source,user_id,homeName,false)
							homeBlips[homeName]["color"] = 6
						end
					else
						TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
					end
				end
			end
			
			actived[user_id] = nil
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:BUYEmerald
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("homes:buyEmerald")
AddEventHandler("homes:buyEmerald",function(homeName)
	local source = source
	local homeName = nearestHomes(source)
	if homeName then
		TriggerClientEvent("dynamic:closeSystem",source)
		local user_id = vRP.getUserId(source)
		if vRP.userPremium(user_id) then
			if user_id and actived[user_id] == nil then
				actived[user_id] = true
				
				local consult = vRP.query("propertys/permissions",{ name = homeName })
				if consult[1] == nil then
					local interiorSelect = infoInterior[6]
					if vRP.request(source,"Deseja comprar esta propriedade?") then
						if vRP.paymentFull(user_id,interiorSelect["price"],"Compra de propriedade") then
							local checkExist = vRP.query("propertys/permissions",{ name = homeName })
							if checkExist[1] == nil then
								local identity = vRP.userIdentity(user_id)
								vRP.execute("propertys/buying",{ name = homeName, user_id = user_id, interior = interiorSelect["interior"], price = interiorSelect["price"], residents = interiorSelect["residents"], vault = interiorSelect["vault"], fridge = interiorSelect["fridge"] })
								exports["propertys"]:enterHomes(source,user_id,homeName,false)
								homeBlips[homeName]["color"] = 6
							end
						else
							TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
						end
					end
				end
				
				actived[user_id] = nil
			end
		else
			TriggerClientEvent("Notify",source,"vermelho","Somente planos <b>VIP</b> podem comprar esse interior.",5000)
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:BUYAmethyst
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("homes:buyAmethyst")
AddEventHandler("homes:buyAmethyst",function(homeName)
	local source = source
	local homeName = nearestHomes(source)
	if homeName then
		TriggerClientEvent("dynamic:closeSystem",source)
		local user_id = vRP.getUserId(source)
		if vRP.userPremium(user_id) then
			if user_id and actived[user_id] == nil then
				actived[user_id] = true
				
				local consult = vRP.query("propertys/permissions",{ name = homeName })
				if consult[1] == nil then
					local interiorSelect = infoInterior[7]
					if vRP.request(source,"Deseja comprar esta propriedade?") then
						if vRP.paymentFull(user_id,interiorSelect["price"],"Compra de propriedade") then
							local checkExist = vRP.query("propertys/permissions",{ name = homeName })
							if checkExist[1] == nil then
								local identity = vRP.userIdentity(user_id)
								vRP.execute("propertys/buying",{ name = homeName, user_id = user_id, interior = interiorSelect["interior"], price = interiorSelect["price"], residents = interiorSelect["residents"], vault = interiorSelect["vault"], fridge = interiorSelect["fridge"] })
								exports["propertys"]:enterHomes(source,user_id,homeName,false)
								homeBlips[homeName]["color"] = 6
							end
						else
							TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
						end
					end
				end
				
				actived[user_id] = nil
			end
		else
			TriggerClientEvent("Notify",source,"vermelho","Somente planos <b>VIP</b> podem comprar esse interior.",5000)
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:BUYRUBY
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("homes:buyRuby")
AddEventHandler("homes:buyRuby",function(homeName)
	local source = source
	local homeName = nearestHomes(source)
	if homeName then
		TriggerClientEvent("dynamic:closeSystem",source)
		TriggerClientEvent("Notify",source,"vermelho","Somente pacotes <b>Moranguete</b> pode comprar esse interior.",5000)
		--[[
		local user_id = vRP.getUserId(source)
		if user_id and actived[user_id] == nil then
			actived[user_id] = true
			
			local consult = vRP.query("propertys/permissions",{ name = homeName })
			if consult[1] == nil then
				local interiorSelect = infoInterior[8]
				if vRP.request(source,"Deseja comprar esta propriedade?") then
					if vRP.paymentFull(user_id,interiorSelect["price"],"Compra de propriedade") then
						local checkExist = vRP.query("propertys/permissions",{ name = homeName })
						if checkExist[1] == nil then
							local identity = vRP.userIdentity(user_id)
							vRP.execute("propertys/buying",{ name = homeName, user_id = user_id, interior = interiorSelect["interior"], price = interiorSelect["price"], residents = interiorSelect["residents"], vault = interiorSelect["vault"], fridge = interiorSelect["fridge"] })
							exports["propertys"]:enterHomes(source,user_id,homeName,false)
							homeBlips[homeName]["color"] = 6
						end
					else
						TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
					end
				end
			end
			
			actived[user_id] = nil
		end]]
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:INVOKESYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("homes:invokeSystem")
AddEventHandler("homes:invokeSystem",function(mode)
	local source = source
	local homeName = nearestHomes(source)
	if homeName then
		local user_id = vRP.getUserId(source)
		if user_id and actived[user_id] == nil then
			actived[user_id] = true

			local consult = vRP.query("propertys/userPermissions",{ name = homeName, user_id = user_id })
			if consult[1] then
				if mode == "vender" and consult[1]["owner"] >= 1 then
					TriggerClientEvent("dynamic:closeSystem",source)

					local homesPrice = parseInt(consult[1]["price"] * 0.7)

					if vRP.request(source,"Concluir a venda por <b>$"..parseFormat(homesPrice).."</b> dólares?") then
						local userPermissions = vRP.query("propertys/userPermissions",{ name = homeName, user_id = user_id })
						if userPermissions[1] then
							TriggerClientEvent("Notify",source,"verde","Venda concluída.",5000)
							TriggerEvent("garages:removeGarages",homeName)
							vRP.execute("propertys/selling",{ name = homeName })
							vRP.addBank(user_id,homesPrice,"Private")
							vRP.remSrvdata("wardrobe:"..homeName)
							vRP.remSrvdata("fridge:"..homeName)
							vRP.remSrvdata("vault:"..homeName)
							homeBlips[homeName]["color"] = 2
						end
					end
				elseif mode == "garagem" and consult[1]["owner"] >= 1 then
					TriggerClientEvent("dynamic:closeSystem",source)

					local userPermissions = vRP.query("propertys/userPermissions",{ name = homeName, user_id = user_id })
					if userPermissions[1] then
						vCLIENT.homeGarage(source,homeName,user_id)
					end
				elseif mode == "tax" then
					TriggerClientEvent("dynamic:closeSystem",source)

					local ownerConsult = vRP.query("propertys/userOwnermissions",{ name = homeName })
					if ownerConsult[1] then
						local taxPrice = parseInt(ownerConsult[1]["price"] * 0.025)

						if vRP.request(source,"Pagar as taxas por <b>$"..parseFormat(taxPrice).."</b> dólares?") then
							local userPermissions = vRP.query("propertys/userPermissions",{ name = homeName, user_id = user_id })
							if userPermissions[1] then
								if vRP.paymentFull(user_id,taxPrice,"IPTU de propriedade") then
									vRP.execute("propertys/updateTax",{ name = homeName })
									TriggerClientEvent("Notify",source,"verde","Pagamento efetuado.",5000)
								else
									TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
								end
							end
						end
					end
				elseif mode == "trancar" then
					if homeLock[homeName] then
						homeLock[homeName] = nil
						TriggerClientEvent("Notify",source,"verde","Propriedade trancada.",3000)
					else
						homeLock[homeName] = true
						TriggerClientEvent("Notify",source,"vermelho","Propriedade destrancada.",3000)
					end
				end
			end

			actived[user_id] = nil
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:UPGRADEVAULT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("homes:upgradeVault")
AddEventHandler("homes:upgradeVault",function(homeName)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id and actived[user_id] == nil then
		actived[user_id] = true

		local consult = vRP.query("propertys/userPermissions",{ name = homeName, user_id = user_id })
		if consult[1] then
			local consultItem = vRP.getInventoryItemAmount(user_id,"diagram")
			if consultItem[1] <= 0 then
				TriggerClientEvent("Notify",source,"amarelo","Necessário possuir <b>1x Diagrama</b>.",5000)
			else
				TriggerClientEvent("dynamic:closeSystem",source)

				if vRP.request(source,"Aumentar o armário por <b>$10.000</b> dólares?") then
					local userPermissions = vRP.query("propertys/userPermissions",{ name = homeName, user_id = user_id })
					if userPermissions[1] then
						if vRP.paymentFull(user_id,10000,"Baú de propriedade") then
							vRP.execute("propertys/updateVault",{ name = homeName })
							TriggerClientEvent("Notify",source,"verde","Compra efetuada.",5000)
							vRP.removeInventoryItem(user_id,"diagram",1,false)
						else
							TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
						end
					end
				end
			end
		end

		actived[user_id] = nil
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:UPGRADEFRIDGE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("homes:upgradeFridge")
AddEventHandler("homes:upgradeFridge",function(homeName)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id and actived[user_id] == nil then
		actived[user_id] = true

		local consult = vRP.query("propertys/userPermissions",{ name = homeName, user_id = user_id })
		if consult[1] then
			local consultItem = vRP.getInventoryItemAmount(user_id,"diagram")
			if consultItem[1] <= 0 then
				TriggerClientEvent("Notify",source,"amarelo","Necessário possuir <b>1x Diagrama</b>.",5000)
			else
				TriggerClientEvent("dynamic:closeSystem",source)

				if vRP.request(source,"Aumentar a geladeira por <b>$10.000</b> dólares?") then
					local userPermissions = vRP.query("propertys/userPermissions",{ name = homeName, user_id = user_id })
					if userPermissions[1] then
						if vRP.paymentFull(user_id,10000,"Geladeira de propriedade") then
							vRP.execute("propertys/updateFridge",{ name = homeName })
							TriggerClientEvent("Notify",source,"verde","Compra efetuada.",5000)
							vRP.removeInventoryItem(user_id,"diagram",1,false)
						else
							TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
						end
					end
				end
			end
		end

		actived[user_id] = nil
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:PERMISSIONSCHECK
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("homes:permissionsCheck")
AddEventHandler("homes:permissionsCheck",function(homeName)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id and actived[user_id] == nil then
		actived[user_id] = true
			
		local consult = vRP.query("propertys/userPermissions",{ name = homeName, user_id = user_id })
		if consult[1] then
			local checkExist = vRP.query("propertys/permissions",{ name = homeName })
			if checkExist[1] then
				local permList = ""
				for k,v in pairs(checkExist) do
					local identity = vRP.userIdentity(v["user_id"])
					if identity then
						permList = permList.."<b>["..v["user_id"].."] "..identity["name"].." "..identity["name2"].."."

						if k ~= #checkExist then
							permList = permList.."<br>"
						end
					end
				end

				TriggerClientEvent("Notify",source,"azul","Lista de permissões da <b>Propriedade</b>: <br>"..permList,16000)
			end
		end
			
		actived[user_id] = nil
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:PERMISSIONSADD
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("homes:permissionsAdd")
AddEventHandler("homes:permissionsAdd",function(homeName)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id and actived[user_id] == nil then
		actived[user_id] = true
			
		local consult = vRP.query("propertys/userPermissions",{ name = homeName, user_id = user_id })
		if consult[1] then
			TriggerClientEvent("dynamic:closeSystem",source)

			local passport = vKEYBOARD.keySingle(source,"Passaporte:")
            if not passport then
                return
            end

			if parseInt(passport[1]) > 0 and consult[1]["owner"] >= 1 then
				local nuser_id = parseInt(passport[1])
				if user_id ~= nuser_id then
					local identity = vRP.userIdentity(nuser_id)
					if identity then
						local homesCount = vRP.query("propertys/countPermissions",{ name = homeName })
						if homesCount[1]["qtd"] >= consult[1]["residents"] then
							TriggerClientEvent("Notify",source,"amarelo","Atingiu o máximo de moradores.",5000)
							actived[user_id] = nil
						else
							local userPermissions = vRP.query("propertys/userPermissions",{ name = homeName, user_id = parseInt(nuser_id) })
							if userPermissions[1] then
								TriggerClientEvent("Notify",source,"amarelo","<b>"..identity["name"].." "..identity["name2"].."</b> já pertence a propriedade.",5000)
							else
								vRP.execute("propertys/newPermissions",{ user_id = parseInt(nuser_id), name = homeName, interior = consult[1]["interior"], owner = 0 })
								TriggerClientEvent("Notify",source,"verde","Permitido o acesso de <b>"..identity["name"].." "..identity["name2"].."</b>.",5000)
							end
						end
					else
						TriggerClientEvent("Notify",source,"vermelho","Passaporte inválido.",5000)
					end
				end
			end
		end
			
		actived[user_id] = nil
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:DOORSTATUS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("homes:doorStatus")
AddEventHandler("homes:doorStatus",function(homeName)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id and actived[user_id] == nil then
		actived[user_id] = true
			
		local consult = vRP.query("propertys/userPermissions",{ name = homeName, user_id = user_id })
		if consult[1] then
			if homeLock[homeName] then
				homeLock[homeName] = nil
				TriggerClientEvent("Notify",source,"verde","Propriedade trancada.",3000)
			else
				homeLock[homeName] = true
				TriggerClientEvent("Notify",source,"vermelho","Propriedade destrancada.",3000)
			end
		end
			
		actived[user_id] = nil
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- CLEANHOMES
-----------------------------------------------------------------------------------------------------------------------------------------
-- RegisterCommand("cleanhomes",function(source,args,rawCommand)
-- 	local user_id = vRP.getUserId(source)
-- 	if user_id then
-- 		if vRP.hasGroup(user_id,"Admin") then
-- 			local consult = vRP.query("propertys/totalHomes")
-- 			for k,v in pairs(consult) do
-- 				if v["tax"] <= os.time() then
-- 					vRP.execute("propertys/selling",{ name = v["name"] })
-- 					TriggerEvent("garages:removeGarages",v["name"])
-- 					vRP.remSrvdata("wardrobe:"..v["name"])
-- 					vRP.remSrvdata("fridge:"..v["name"])
-- 					vRP.remSrvdata("vault:"..v["name"])
--					homeBlips[homeName]["color"] = 2
-- 				end
-- 			end
-- 		end
-- 	end
-- end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYERCONNECT
-----------------------------------------------------------------------------------------------------------------------------------------
local myHomeList = {}
AddEventHandler("playerConnect",function(user_id,source)
	TriggerClientEvent("spawn:justSpawn",source,{},false)

	vCLIENT.updateHomes(source,homes)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHECKPERMISSIONS
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.checkPermissions(homeName)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local checkExist = vRP.query("propertys/permissions",{ name = homeName })
		if checkExist[1] then
			local userPermissions = vRP.query("propertys/userPermissions",{ name = homeName, user_id = user_id })
			if userPermissions[1] or vRP.hasGroup(user_id,"Police") then
				return true
			else
				if not homeLock[homeName] then
					TriggerClientEvent("Notify",source,"amarelo","Propriedade trancada.",3000)
				else
					return true
				end
			end
		end
	end

	return false
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHECKOWNER
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.checkOwner(homeName)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local ownerConsult = vRP.query("propertys/userOwnermissions",{ name = homeName })
		if ownerConsult[1] then
			return true
		end
	end

	return false
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- ROUPAS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("roupas",function(source,args,rawCommand)
	if exports["chat"]:statusChat(source) then
		local user_id = vRP.getUserId(source)
		if user_id and homeEnter[user_id] and not exports["hud"]:Repose(user_id) then
			local consult = vRP.getSrvdata("wardrobe:"..user_id)

			if args[1] == "salvar" and args[2] then
				local checkBackpack = vSKINSHOP.checkBackpack(source)
				if not checkBackpack then
					local custom = vSKINSHOP.getCustomization(source)
					local nameFit = sanitizeString(rawCommand:sub(14),"abcdefghijklmnopqrstuvwxyz",true)
					if consult[nameFit] == nil and string.len(nameFit) > 0 then
						consult[nameFit] = custom
						vRP.setSrvdata("wardrobe:"..user_id,consult)
						TriggerClientEvent("Notify",source,"verde","Outfit <b>"..nameFit.."</b> adicionado.",5000)
					else
						TriggerClientEvent("Notify",source,"amarelo","Outfit escolhido já existe em seu armário de roupas.",5000)
					end
				else
					TriggerClientEvent("Notify",source,"amarelo","Remova do corpo o acessório item.",5000)
				end
			elseif args[1] == "remover" and args[2] then
				local nameFit = sanitizeString(rawCommand:sub(15),"abcdefghijklmnopqrstuvwxyz",true)
				if consult[nameFit] ~= nil and string.len(nameFit) > 0 then
					consult[nameFit] = nil
					vRP.setSrvdata("wardrobe:"..user_id,consult)
					TriggerClientEvent("Notify",source,"verde","Outfit <b>"..nameFit.."</b> removido.",5000)
				else
					TriggerClientEvent("Notify",source,"amarelo","Outfit escolhido não existe em seu armário de roupas.",5000)
				end
			elseif args[1] == "aplicar" and args[2] then
				local nameFit = sanitizeString(rawCommand:sub(15),"abcdefghijklmnopqrstuvwxyz",true)
				if consult[nameFit] ~= nil and string.len(nameFit) > 0 then
					TriggerClientEvent("updateRoupas",source,consult[nameFit])
					TriggerClientEvent("Notify",source,"verde","Outfit <b>"..nameFit.."</b> aplicado.",5000)
				else
					TriggerClientEvent("Notify",source,"amarelo","Outfit escolhido não existe em seu armário de roupas.",5000)
				end
			elseif args[1] == "trocar" then
				TriggerClientEvent("skinshop:openShop",source)
			else
				for k,v in pairs(consult) do
					TriggerClientEvent("Notify",source,"azul","<b>Outfit:</b> "..k,20000)
				end
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMES:BUYRUBY
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("propertys:openShop")
AddEventHandler("propertys:openShop",function()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		TriggerClientEvent("dynamic:closeSystem",source)

		TriggerClientEvent("skinshop:openShop",source)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- OPENCHEST
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.openChest(homeName,vaultMode)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local myInventory = {}
		local inventory = vRP.userInventory(user_id)
		for k,v in pairs(inventory) do
			v["amount"] = parseInt(v["amount"])
			v["name"] = itemName(v["item"])
			v["peso"] = itemWeight(v["item"])
			v["index"] = itemIndex(v["item"])
			v["max"] = itemMaxAmount(v["item"])
			v["type"] = itemType(v["item"])
			v["desc"] = itemDescription(v["item"])
			v["economy"] = itemEconomy(v["item"])
			v["key"] = v["item"]
			v["slot"] = k

			local splitName = splitString(v["item"],"-")
			if splitName[2] ~= nil then
				if itemDurability(v["item"]) then
					v["durability"] = parseInt(os.time() - splitName[2])
					v["days"] = itemDurability(v["item"])
				else
					v["durability"] = 0
					v["days"] = 1
				end
			else
				v["durability"] = 0
				v["days"] = 1
			end

			myInventory[k] = v
		end

		local myChest = {}
		local myConsult = {}

		if homeName == "Modern" then
			myConsult = vRP.getSrvdata(vaultMode..":Hotel:"..user_id)
		else
			myConsult = vRP.getSrvdata(vaultMode..":"..homeName)
		end

		for k,v in pairs(myConsult) do
			v["amount"] = parseInt(v["amount"])
			v["name"] = itemName(v["item"])
			v["peso"] = itemWeight(v["item"])
			v["index"] = itemIndex(v["item"])
			v["max"] = itemMaxAmount(v["item"])
			v["type"] = itemType(v["item"])
			v["desc"] = itemDescription(v["item"])
			v["economy"] = itemEconomy(v["item"])
			v["key"] = v["item"]
			v["slot"] = k

			local splitName = splitString(v["item"],"-")
			if splitName[2] ~= nil then
				if itemDurability(v["item"]) then
					v["durability"] = parseInt(os.time() - splitName[2])
					v["days"] = itemDurability(v["item"])
				else
					v["durability"] = 0
					v["days"] = 1
				end
			else
				v["durability"] = 0
				v["days"] = 1
			end

			myChest[k] = v
		end

		if homeName == "Modern" then
			return myInventory,myChest,vRP.inventoryWeight(user_id),vRP.getBackpack(user_id),vRP.chestWeight(myConsult),25
		else
			local checkExist = vRP.query("propertys/permissions",{ name = homeName })
			if checkExist[1] then
				return myInventory,myChest,vRP.inventoryWeight(user_id),vRP.getBackpack(user_id),vRP.chestWeight(myConsult),checkExist[1][vaultMode]
			end
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- NOSTORE
-----------------------------------------------------------------------------------------------------------------------------------------
local noStore = {
	["cheese"] = true,
	["foodburger"] = true,
	["foodjuice"] = true,
	["foodbox"] = true,
	["octopus"] = true,
	["shrimp"] = true,
	["carp"] = true,
	["codfish"] = true,
	["catfish"] = true,
	["goldenfish"] = true,
	["horsefish"] = true,
	["tilapia"] = true,
	["pacu"] = true,
	["pirarucu"] = true,
	["tambaqui"] = true,
	["milkbottle"] = true,
	["water"] = true,
	["coffee"] = true,
	["cola"] = true,
	["tacos"] = true,
	["fries"] = true,
	["soda"] = true,
	["orange"] = true,
	["apple"] = true,
	["strawberry"] = true,
	["coffee2"] = true,
	["grape"] = true,
	["tange"] = true,
	["banana"] = true,
	["passion"] = true,
	["tomato"] = true,
	["mushroom"] = true,
	["orangejuice"] = true,
	["tangejuice"] = true,
	["grapejuice"] = true,
	["strawberryjuice"] = true,
	["bananajuice"] = true,
	["passionjuice"] = true,
	["bread"] = true,
	["ketchup"] = true,
	["cannedsoup"] = true,
	["canofbeans"] = true,
	["meat"] = true,
	["fishfillet"] = true,
	["marshmallow"] = true,
	["cookedfishfillet"] = true,
	["cookedmeat"] = true,
	["hamburger"] = true,
	["hamburger2"] = true,
	["pizza"] = true,
	["pizza2"] = true,
	["hotdog"] = true,
	["donut"] = true,
	["chocolate"] = true,
	["sandwich"] = true,
	["absolut"] = true,
	["chandon"] = true,
	["dewars"] = true,
	["hennessy"] = true,
	["nigirizushi"] = true,
	["sushi"] = true,
	["cupcake"] = true,
	["milkshake"] = true,
	["cappuccino"] = true
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- STOREITEM
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.storeItem(nameItem,slot,amount,target,homeName,vaultMode)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if homeName == "Modern" then
			if noStore[nameItem] then
				TriggerClientEvent("homes:Update",source,"requestChest")
				TriggerClientEvent("Notify",source,"amarelo","Armazenamento proibido.",5000)
				return
			end

			if vRP.storeChest(user_id,vaultMode..":Hotel:"..user_id,amount,25,slot,target) then
				TriggerClientEvent("homes:Update",source,"requestChest")
			else
				local result = vRP.getSrvdata(vaultMode..":Hotel:"..user_id)
				TriggerClientEvent("homes:UpdateWeight",source,vRP.inventoryWeight(user_id),vRP.getBackpack(user_id),vRP.chestWeight(result),25)
			end
		else
			local checkExist = vRP.query("propertys/permissions",{ name = homeName })
			if checkExist[1] then
				if vaultMode == "vault" then
					if noStore[nameItem] then
						TriggerClientEvent("homes:Update",source,"requestChest")
						TriggerClientEvent("Notify",source,"amarelo","Armazenamento proibido.",5000)
						return
					end
				else
					if not noStore[nameItem] then
						TriggerClientEvent("homes:Update",source,"requestChest")
						TriggerClientEvent("Notify",source,"amarelo","Armazenamento proibido.",5000)
						return
					end
				end

				if vRP.storeChest(user_id,vaultMode..":"..homeName,amount,checkExist[1][vaultMode],slot,target) then
					TriggerClientEvent("homes:Update",source,"requestChest")
				else
					local checkExist = vRP.query("propertys/permissions",{ name = homeName })
					if checkExist[1] then
						local result = vRP.getSrvdata(vaultMode..":"..homeName)
						TriggerClientEvent("homes:UpdateWeight",source,vRP.inventoryWeight(user_id),vRP.getBackpack(user_id),vRP.chestWeight(result),checkExist[1][vaultMode])
					end
				end
			end
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- TAKEITEM
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.takeItem(slot,amount,target,homeName,vaultMode)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if homeName == "Modern" then
			if vRP.tryChest(user_id,vaultMode..":Hotel:"..user_id,amount,slot,target) then
				TriggerClientEvent("homes:Update",source,"requestChest")
			else
				local result = vRP.getSrvdata(vaultMode..":"..homeName..":"..user_id)
				TriggerClientEvent("homes:UpdateWeight",source,vRP.inventoryWeight(user_id),vRP.getBackpack(user_id),vRP.chestWeight(result),25)
			end
		else
			if vRP.tryChest(user_id,vaultMode..":"..homeName,amount,slot,target) then
				TriggerClientEvent("homes:Update",source,"requestChest")
			else
				local checkExist = vRP.query("propertys/permissions",{ name = homeName })
				if checkExist[1] then
					local result = vRP.getSrvdata(vaultMode..":"..homeName)
					TriggerClientEvent("homes:UpdateWeight",source,vRP.inventoryWeight(user_id),vRP.getBackpack(user_id),vRP.chestWeight(result),checkExist[1][vaultMode])
				end
			end
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- UPDATECHEST
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.updateChest(slot,target,amount,homeName,vaultMode)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if vRP.updateChest(user_id,vaultMode..":"..homeName,slot,target,amount) then
			TriggerClientEvent("homes:Update",source,"requestChest")
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYERDISCONNECT
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("playerDisconnect",function(user_id)
	if homeEnter[user_id] then
		local homeName = homeEnter[user_id]
		vRP.updateHomePosition(user_id,homes[homeName][1],homes[homeName][2],homes[homeName][3])

		homeEnter[user_id] = nil
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SETNETWORK
-----------------------------------------------------------------------------------------------------------------------------------------
function setNetwork(source,user_id,homeName,status)
	homeEnter[user_id] = homeName

	SetPlayerRoutingBucket(source,routeHomes[homeName])
	TriggerClientEvent("update:Route",source,routeHomes[homeName])

	vCLIENT.entranceHomes(source,homeName,homes[homeName],homeInterior[homeName],status)
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- REMOVENETWORK
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.removeNetwork(homeName)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if homeEnter[user_id] then
			homeEnter[user_id] = nil
		end

		TriggerClientEvent("update:Route",source,0)
		SetPlayerRoutingBucket(source,0)
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- MOBILETHEFT
-----------------------------------------------------------------------------------------------------------------------------------------
local mobileTheft = {
	["MOBILE"] = {
		{ item = "notepad", min = 1, max = 20 },
		{ item = "keyboard", min = 1, max = 1 },
		{ item = "mouse", min = 1, max = 4 },
		{ item = "silverring", min = 2, max = 5 },
		{ item = "goldring", min = 2, max = 5 },
		{ item = "watch", min = 3, max = 6 },
		{ item = "playstation", min = 1, max = 1 },
		{ item = "xbox", min = 1, max = 1 },
		{ item = "legos", min = 1, max = 3 },
		{ item = "ominitrix", min = 1, max = 3 },
		{ item = "bracelet", min = 5, max = 18 },
		{ item = "dildo", min = 1, max = 1 },
		{ item = "Gold", min = 2, max = 5 },
		{ item = "amethyst", min = 2, max = 8 },
		{ item = "Silver", min = 2, max = 6 },
		{ item = "turquoise", min = 2, max = 9 },
		{ item = "spray01", min = 1, max = 2 },
		{ item = "spray02", min = 1, max = 2 },
		{ item = "spray03", min = 1, max = 2 },
		{ item = "spray04", min = 1, max = 2 },
		{ item = "brick", min = 1, max = 5 },
		{ item = "dices", min = 2, max = 5 },
		{ item = "dish", min = 1, max = 3 },
		{ item = "pan", min = 2, max = 3 },
		{ item = "sneakers", min = 1, max = 2 },
		{ item = "fan", min = 2, max = 3 },
		{ item = "rimel", min = 1, max = 3 },
		{ item = "blender", min = 1, max = 1 },
		{ item = "switch", min = 1, max = 3 },
		{ item = "brush", min = 1, max = 2 },
		{ item = "domino", min = 1, max = 3 },
		{ item = "floppy", min = 1, max = 4 },
		{ item = "horseshoe", min = 1, max = 1 },
		{ item = "cup", min = 2, max = 2 },
		{ item = "deck", min = 1, max = 2 },
		{ item = "eraser", min = 2, max = 5 },
		{ item = "pliers", min = 1, max = 2 },
		{ item = "lampshade", min = 1, max = 1 },
		{ item = "slipper", min = 1, max = 1 },
		{ item = "soap", min = 1, max = 1 }
	},
	["LOCKER"] = {
		{ item = "silvercoin", min = 55, max = 70 },
		{ item = "silvercoin", min = 65, max = 75 },
		{ item = "silvercoin", min = 75, max = 400 },
		{ item = "goldcoin", min = 25, max = 35 },
		{ item = "goldcoin", min = 30, max = 40 },
		{ item = "goldcoin", min = 35, max = 200 },
		{ item = "silverring", min = 2, max = 3 },
		{ item = "silverring", min = 3, max = 4 },
		{ item = "silverring", min = 4, max = 5 },
		{ item = "goldring", min = 2, max = 3 },
		{ item = "goldring", min = 3, max = 4 },
		{ item = "goldring", min = 4, max = 5 },
		{ item = "card01", min = 1, max = 6 },
		{ item = "card02", min = 1, max = 5 },
		{ item = "card03", min = 1, max = 4 },
		{ item = "card04", min = 1, max = 3 },
		{ item = "card05", min = 1, max = 2 },
		{ item = "pendrive", min = 1, max = 1 },
		{ item = "watch", min = 5, max = 10 }
	}
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- PAYMENTTHEFT
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.paymentTheft(mobile)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local policeResult = vRP.numPermission("Police")
		local randItem = math.random(#mobileTheft[mobile])
		local value = math.random(mobileTheft[mobile][randItem]["min"],mobileTheft[mobile][randItem]["max"])

		if (vRP.inventoryWeight(user_id) + (itemWeight(mobileTheft[mobile][randItem]["item"]) * parseInt(value))) <= vRP.getBackpack(user_id) then
			if parseInt(#policeResult) <= 2 then
				if math.random(100) <= 70 then
					vRP.generateItem(user_id,mobileTheft[mobile][randItem]["item"],parseInt(value),true)
					TriggerClientEvent("player:applyGsr",source)
				else
					TriggerClientEvent("Notify",source,"amarelo","Compartimento vazio.",5000)
				end
			else
				if math.random(100) <= 90 then
					vRP.generateItem(user_id,mobileTheft[mobile][randItem]["item"],parseInt(value),true)
					TriggerClientEvent("player:applyGsr",source)
				else
					TriggerClientEvent("Notify",source,"amarelo","Compartimento vazio.",5000)
				end
			end
		else
			TriggerClientEvent("Notify",source,"vermelho","Mochila cheia.",5000)
		end

		vRP.upgradeStress(user_id,1)

		if math.random(100) >= 95 then
			TriggerEvent("Wanted",source,user_id,300)
			TriggerClientEvent("homes:UpdateCalled",source)
			TriggerClientEvent("sounds:source",source,"alarm",1.0)

			local ped = GetPlayerPed(source)
			local coords = GetEntityCoords(ped)

			for k,v in pairs(policeResult) do
				async(function()
					TriggerClientEvent("NotifyPush",v,{ code = 90, title = "Roubo de Propriedade", x = coords["x"], y = coords["y"], z = coords["z"], criminal = "Alarme de segurança", time = "Recebido às "..os.date("%H:%M"), blipColor = 43, origen = "police" })
				end)
			end
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- CALLPOLICE
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.callPolice(disX,disY,disZ)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		TriggerEvent("Wanted",source,user_id,300)
		TriggerClientEvent("homes:UpdateCalled",source)
		TriggerClientEvent("sounds:source",source,"alarm",1.0)

		local ped = GetPlayerPed(source)

		local policeResult = vRP.numPermission("Police")
		for k,v in pairs(policeResult) do
			async(function()
				TriggerClientEvent("NotifyPush",v,{ code = 90, title = "Roubo de Propriedade", x = disX, y = disY, z = disZ, criminal = "Alarme de segurança", time = "Recebido às "..os.date("%H:%M"), blipColor = 43, origen = "police" })
			end)
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMESTHEFT
-----------------------------------------------------------------------------------------------------------------------------------------
exports("homesTheft",function(source)
	local ped = GetPlayerPed(source)
	local coords = GetEntityCoords(ped)

	for homeName,v in pairs(homes) do
		local distance = #(coords - vector3(v[1],v[2],v[3]))
		if distance <= 1.5 then
			if theftTimers[homeName] then
				if os.time() >= theftTimers[homeName] then
					theftTimers[homeName] = os.time() + 3600
					return homeName
				else
					local homeTimers = parseInt(theftTimers[homeName] - os.time())
					TriggerClientEvent("Notify",source,"amarelo","Aguarde <b>"..parseFormat(homeTimers/60).." minutos</b>.",5000)
					return false
				end
			else
				theftTimers[homeName] = os.time() + 3600
				return homeName
			end
		end
	end

	return false
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- ENTERHOMES
-----------------------------------------------------------------------------------------------------------------------------------------
exports("enterHomes",function(source,user_id,homeName,status)
	local consult = vRP.query("propertys/permissions",{ name = homeName })
	if consult[1] then
		homeInterior[homeName] = consult[1]["interior"]
	else
		if homeInterior[homeName] == nil then
			homeInterior[homeName] = homes[homeName]["interiors"][math.random(#homes[homeName]["interiors"])]
		end
	end

	setNetwork(source,user_id,homeName,status)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- ASYNCFUNCTIONS
-----------------------------------------------------------------------------------------------------------------------------------------
CreateThread(function()
	local routeSelect = 0

	for k,v in pairs(homes) do
		routeSelect = routeSelect + 1
		routeHomes[k] = routeSelect

		homeBlips[k] = { x = v[1], y = v[2], z = v[3], color = 2 }
	end

	local consult = vRP.query("propertys/totalHomes")
	if consult[1] then
		for k,v in pairs(consult) do
			homeBlips[v["name"]]["color"] = 6
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HOMEBLIPS
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.homeBlips()
	return homeBlips
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- RESETTHEFT
-----------------------------------------------------------------------------------------------------------------------------------------
exports("resetTheft",function(homeName)
	theftTimers[homeName] = nil
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- INITNEWSPAPERS
-----------------------------------------------------------------------------------------------------------------------------------------
exports("initNewspapers",function(source)
	local homeName = nearestHomes(source)
	if homeName then
		if Newspapers[homeName] == nil then
			Newspapers[homeName] = os.time() + 3600
			return true
		else
			if os.time() >= Newspapers[homeName] then
				Newspapers[homeName] = os.time() + 3600
				return true
			end

			local newspaperTime = parseInt(Newspapers[homeName] - os.time())
			TriggerClientEvent("Notify",source,"azul","Aguarde <b>"..newspaperTime.." segundos</b>.",5000)
		end
	end

	return false
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHECKINTERIOR
-----------------------------------------------------------------------------------------------------------------------------------------
exports("checkInterior", function(user_id)
    if homeEnter[user_id] then
        return true
    end
    return false
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HENSAENSUREHOMES
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("ensurehomes",function(source,args,rawCommand)
	local user_id = vRP.getUserId(source)
	if user_id then
		if vRP.hasGroup(user_id,"Admin") then
			vCLIENT.updateHomes(-1,homes)
			vCLIENT.updateHomes(source,homes)
			TriggerClientEvent("Notify",source,"verde","Casas atualizadas.",5000)
		end
	end
end)