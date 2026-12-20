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
Tunnel.bindInterface("chest",cRP)
-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIABLES
-----------------------------------------------------------------------------------------------------------------------------------------
local Open = {}
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHECKINTPERMISSIONS
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.Permissions(Name,Mode)
	local source = source
	local Passport = vRP.getUserId(source)
	if Passport and not exports["hud"]:Wanted(Passport) then
		if Mode == "Personal" then
			Open[Passport] = { ["Name"] = Passport, ["Weight"] = 10, ["Logs"] = false }
			return true
		else
			if Name == "trayShot" or Name == "trayDesserts" or Name == "trayPops" or Name == "trayPizza" or Name == "trayPrision" then
				Open[Passport] = { ["Name"] = Name, ["Weight"] = 15, ["Logs"] = false }
				return true
			end

			local Consult = vRP.query("chests/getChests",{ name = Name })
			if Consult[1] then
				if vRP.hasGroup(Passport,Consult[1]["perm"]) or vRP.hasGroup(Passport,"Police") or vRP.hasGroup(Passport,"Admin") then
					Open[Passport] = { ["Name"] = Name, ["Weight"] = Consult[1]["weight"], ["Logs"] = Consult[1]["logs"] }
					return true
				end
			end
		end
	end

	return false
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- UPGRADESYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("chest:Upgrade")
AddEventHandler("chest:Upgrade",function()
	local source = source
	local Passport = vRP.getUserId(source)
	if Passport then
		local upgradePrice = 25000
		if vRP.hasGroup(Passport,Open[Passport]["Name"]) then
			if vRP.request(source,"Aumentar <b>25Kg</b> por <b>$"..parseFormat(upgradePrice).."</b> dólares?","Comprar") then
				if vRP.paymentFull(Passport,upgradePrice,"Baú") then
					vRP.execute("chests/upgradeChests",{ name = Open[Passport]["Name"] })
					TriggerClientEvent("Notify",source,"verde","Compra concluída.",3000)
				else
					TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
				end
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- BLOCKITEM
-----------------------------------------------------------------------------------------------------------------------------------------
local BlockItem = {
	["mushroomteaplus"] = true,
	["mushroomtea"] = true,
	["nigirizushi"] = true,
	["sushi"] = true,
	["cupcake"] = true,
	["milkshake"] = true,
	["cappuccino"] = true,
	["applelove"] = true,
	["cheese"] = true,
	["burgershot1"] = true,
	["burgershot2"] = true,
	["burgershot3"] = true,
	["burgershot4"] = true,
	["pizzathis1"] = true,
	["pizzathis2"] = true,
	["pizzathis3"] = true,
	["pizzathis4"] = true,
	["uwucoffee1"] = true,
	["uwucoffee2"] = true,
	["uwucoffee3"] = true,
	["uwucoffee4"] = true,
	["beanmachine1"] = true,
	["beanmachine2"] = true,
	["beanmachine3"] = true,
	["beanmachine4"] = true,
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
	["guarananatural"] = true,
	["water"] = true,
	["coffee"] = true,
	["coffeemilk"] = true,
	["cola"] = true,
	["tacos"] = true,
	["fries"] = true,
	["soda"] = true,
	["apple"] = true,
	["orange"] = true,
	["strawberry"] = true,
	["coffee2"] = true,
	["grape"] = true,
	["tange"] = true,
	["banana"] = true,
	["guarana"] = true,
	["acerola"] = true,
	["passion"] = true,
	["tomato"] = true,
	["mushroom"] = true,
	["sugar"] = true,
	["cookies"] = true,
	["orangejuice"] = true,
	["tangejuice"] = true,
	["grapejuice"] = true,
	["strawberryjuice"] = true,
	["bananajuice"] = true,
	["acerolajuice"] = true,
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
	["onionrings"] = true,
	["chickenfries"] = true,
	["pizzamozzarella"] = true,
	["pizzamushroom"] = true,
	["pizzabanana"] = true,
	["pizzachocolate"] = true,
	["calzone"] = true,
	["hotdog"] = true,
	["donut"] = true,
	["chocolate"] = true,
	["sandwich"] = true,
	["absolut"] = true,
	["chandon"] = true,
	["dewars"] = true,
	["hennessy"] = true
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- BLOCKCHEST
-----------------------------------------------------------------------------------------------------------------------------------------
function BlockChest(Item)
	local Split = splitString(Item,"-")
	local Item = Split[1]

	if BlockItem[Item] then
		return true
	end

	return false
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- OPENCHEST
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.openChest()
	local source = source
	local Passport = vRP.getUserId(source)
	if Passport and Open[Passport] then
		local myInventory = {}
		local inventory = vRP.userInventory(Passport)
		for k,v in pairs(inventory) do
			v["amount"] = parseInt(v["amount"])
			v["name"] = itemName(v["item"])
			v["peso"] = itemWeight(v["item"])
			v["index"] = itemIndex(v["item"])
			v["max"] = itemMaxAmount(v["item"])
			v["type"] = itemType(v["item"])
			v["desc"] = itemDescription(v["item"])
			v["key"] = v["item"]
			v["slot"] = k

			local Split = splitString(v["item"],"-")
			if Split[2] ~= nil then
				if itemDurability(v["item"]) then
					v["durability"] = parseInt(os.time() - Split[2])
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
		local Result = vRP.getSrvdata("stackChest:"..Open[Passport]["Name"])
		for k,v in pairs(Result) do
			v["amount"] = parseInt(v["amount"])
			v["name"] = itemName(v["item"])
			v["peso"] = itemWeight(v["item"])
			v["index"] = itemIndex(v["item"])
			v["max"] = itemMaxAmount(v["item"])
			v["type"] = itemType(v["item"])
			v["desc"] = itemDescription(v["item"])
			v["key"] = v["item"]
			v["slot"] = k

			local Split = splitString(v["item"],"-")
			if Split[2] ~= nil then
				if itemDurability(v["item"]) then
					v["durability"] = parseInt(os.time() - Split[2])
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

		return myInventory,myChest,vRP.inventoryWeight(Passport),vRP.getBackpack(Passport),vRP.chestWeight(Result),Open[Passport]["Weight"]
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- STOREITEM
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.storeItem(Item,Slot,Amount,Target)
	local source = source
	local Passport = vRP.getUserId(source)
	if Passport and Open[Passport] then
		if Amount <= 0 then Amount = 1 end

		if BlockChest(Item) then
			TriggerClientEvent("chest:Update",source,"requestChest")
			TriggerClientEvent("Notify",source,"amarelo","Armazenamento proibido.",5000)
			return true
		end

		if vRP.storeChest(Passport,"stackChest:"..Open[Passport]["Name"],Amount,Open[Passport]["Weight"],Slot,Target) then
			TriggerClientEvent("chest:Update",source,"requestChest")
		else
			local Result = vRP.getSrvdata("stackChest:"..Open[Passport]["Name"])
			TriggerClientEvent("chest:UpdateWeight",source,vRP.inventoryWeight(Passport),vRP.getBackpack(Passport),vRP.chestWeight(Result),Open[Passport]["Weight"])

			if Open[Passport]["Logs"] then
				TriggerEvent("discordLogs",Open[Passport]["Name"],"**Passaporte:** "..parseFormat(Passport).."\n**Guardou:** "..parseFormat(Amount).."x "..itemName(Item).."\n**Horário:** "..os.date("%H:%M:%S"),3042892)
			end
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- TAKEITEM
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.takeItem(Item,Slot,Amount,Target)
	local source = source
	local Amount = parseInt(Amount)
	local Passport = vRP.getUserId(source)
	if Passport and Open[Passport] then
		if Amount <= 0 then Amount = 1 end

		if vRP.tryChest(Passport,"stackChest:"..Open[Passport]["Name"],Amount,Slot,Target) then
			TriggerClientEvent("chest:Update",source,"requestChest")
		else
			local result = vRP.getSrvdata("stackChest:"..Open[Passport]["Name"])
			TriggerClientEvent("chest:UpdateWeight",source,vRP.inventoryWeight(Passport),vRP.getBackpack(Passport),vRP.chestWeight(result),Open[Passport]["Weight"])
			
			if Open[Passport]["Logs"] then
				TriggerEvent("discordLogs",Open[Passport]["Name"],"**Passaporte:** "..Passport.."\n**Retirou:** "..Amount.."x "..itemName(Item).."\n**Horário:** "..os.date("%H:%M:%S"),9317187)
			end
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- UPDATECHEST
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.updateChest(Slot,Target,Amount)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id and Open[Passport] then
		if Amount <= 0 then Amount = 1 end

		if vRP.updateChest(user_id,"stackChest:"..Open[Passport]["Name"],Slot,Target,Amount) then
			TriggerClientEvent("chest:Update",source,"requestChest")
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- DISCONNECT
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("playerDisconnect",function(Passport)
	if Open[Passport] then
		Open[Passport] = nil
	end
end)