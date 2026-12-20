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
Tunnel.bindInterface("shops",cRP)
vCLIENT = Tunnel.getInterface("shops")
-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIABLES
-----------------------------------------------------------------------------------------------------------------------------------------
local shops = {
	["weedShop"] = {
		["name"] = "Loja medicinal",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["silk"] = 3
		}
	},
	["imoveisShop"] = {
		["name"] = "Imóbiliaria",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["contract1"] = 125000,
			["contract2"] = 300000,
			["contract3"] = 75000,
			["contract4"] = 175000,
			["contract5"] = 125000,
			["contract6"] = 250000,
			["contract7"] = 75000,
			["contract8"] = 250000,
			["contract9"] = 175000,
			["contract10"] = 100000
		}
	},
	["identityStore"] = {
		["name"] = "Prefeitura",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["identity"] = 3200
		}
	},
	["fidentityStore"] = {
		["name"] = "Identidade falsa",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["fidentity"] = 4500
		}
	},
	["animalStore"] = {
		["name"] = "Petshop",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["rottweiler"] = 25000,
			["husky"] = 25000,
			["shepherd"] = 25000,
			["retriever"] = 25000,
			["poodle"] = 25000,
			["pug"] = 25000,
			["westy"] = 25000,
			["cat"] = 25000
		}
	},
	["departamentStore"] = {
		["name"] = "Loja de departamento",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["sugar"] = 5,
			["cheese"] = 9,
			["postit"] = 18,
			["notepad"] = 9,
			["energetic"] = 11,
			["hamburger"] = 18,
			["pizza"] = 18,
			["pizza2"] = 25,
			["emptybottle"] = 11,
			["cigarette"] = 8,
			["lighter"] = 13,
			["chocolate"] = 12,
			["sandwich"] = 11,
			["chandon"] = 18,
			["dewars"] = 17,
			["hennessy"] = 16,
			["absolut"] = 19,
			["tacos"] = 22,
			["cola"] = 14,
			["soda"] = 12,
			["coffee"] = 14,
			["bread"] = 6
		}
	},
	["fishdepartamentStore"] = {
		["name"] = "Loja de pesca",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["bait"] = 6,
			["chocolate"] = 12,
			["fishingrod"] = 420
		}
	},
	["mercadoCentral"] = {
		["name"] = "Mercado central",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["rose"] = 50,
			["firecracker"] = 250,
			["binoculars"] = 1250,
			["camera"] = 1000,
			["vape"] = 3200,
			["scanner"] = 2500,
			["chair01"] = 650,
			["tablet"] = 439,
			["backpack"] = 2200
		}
	},
	["digitalDen"] = {
		["name"] = "Digital DEN",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["radio"] = 1050,
			["cellphone"] = 1120,
			["cellphone.6"] = 1439,
			["cellphone.x"] = 1650,
			["cellphone.11pro"] = 3210,
			["cellphone.12prom"] = 4300,
			["cellphone.13pro"] = 4900,
			["cellphone.13prom"] = 5850,
		}
	},
	["Clothes"] = {
		["name"] = "Loja de roupas",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["teddy"] = 75,
			["WEAPON_BRICK"] = 25,
			["WEAPON_SHOES"] = 25,
			["rope"] = 875
		}
	},
	["mechanicTools"] = {
		["name"] = "Mecânica",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["tyres"] = 198,
			["toolbox"] = 504,
			["advtoolbox"] = 819,
			["WEAPON_CROWBAR"] = 674,
			["WEAPON_WRENCH"] = 519
		}
	},
	--[[["mechanicBuy"] = {
		["mode"] = "Buy",
		["type"] = "Cash",
		["perm"] = "Mechanic",
		["list"] = {
			["tyres"] = 52,
			["toolbox"] = 235,
			["advtoolbox"] = 275
		}
	},]]
	["weaponsStore"] = {
		["mode"] = "Sell",
		["type"] = "Cash",
		["list"] = {
			["pistolbody"] = 840,
			["smgbody"] = 1120,
			["riflebody"] = 1430
		}
	},
	["pharmacyStore"] = {
		["name"] = "Farmácia",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["gauze"] = 68,
			["sinkalmy"] = 172,
			["analgesic"] = 114,
			["ritmoneury"] = 169,
			["adrenaline"] = 289
		}
	},
	["pharmacyParamedic"] = {
		["name"] = "Farmácia do HP",
		["mode"] = "Buy",
		["type"] = "Cash",
		["perm"] = "Emergency",
		["list"] = {
			["badge04"] = 11,
			["syringe"] = 2,
			["gauze"] = 52,
			["medkit"] = 515,
			["sinkalmy"] = 152,
			["analgesic"] = 90,
			["ritmoneury"] = 124,
			["wheelchair"] = 2620,
			["defibrillator"] = 289,
			["medicbag"] = 410
		}
	},
	["ammunationStore"] = {
		["name"] = "Loja de armas",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["GADGET_PARACHUTE"] = 475,
			["WEAPON_HATCHET"] = 975,
			["WEAPON_BAT"] = 975,
			["WEAPON_BATTLEAXE"] = 975,
			["WEAPON_GOLFCLUB"] = 975,
			["WEAPON_HAMMER"] = 725,
			["WEAPON_MACHETE"] = 975,
			["WEAPON_KATANA"] = 975,
			["WEAPON_KARAMBIT"] = 975,
			["WEAPON_POOLCUE"] = 975,
			["WEAPON_STONE_HATCHET"] = 975,
			["WEAPON_KNUCKLE"] = 975,
			["WEAPON_FLASHLIGHT"] = 675
		}
	},
	["premiumStore"] = {
		["name"] = "Loja da cidade",
		["mode"] = "Buy",
		["type"] = "Premium",
		["list"] = {
			["chip"] = 15,
			["premium"] = 40,
			["premiumplate"] = 20,
			["newgarage"] = 20,
			["newchars"] = 30,
			["gemstone"] = 1,
			["namechange"] = 20
		}
	},
	["huntingSell"] = {
		["mode"] = "Sell",
		["type"] = "Cash",
		["list"] = {
			["meat"] = 22,
			["animalpelt"] = 28,
			["tomato"] = 10,
			["banana"] = 9,
			["passion"] = 8,
			["grape"] = 8,
			["tange"] = 9,
			["orange"] = 8,
			["apple"] = 11,
			["strawberry"] = 8,
			["coffee2"] = 7,
			["animalfat"] = 12,
			["leather"] = 26,
			["milkbottle"] = 51
		}
	},
	["fishingSell"] = {
		["mode"] = "Sell",
		["type"] = "Cash",
		["list"] = {
			["octopus"] = 20,
			["shrimp"] = 20,
			["carp"] = 18,
			["horsefish"] = 18,
			["tilapia"] = 20,
			["codfish"] = 22,
			["catfish"] = 22,
			["goldenfish"] = 24,
			["pirarucu"] = 24,
			["pacu"] = 24,
			["tambaqui"] = 24
		}
	},
	["huntingStore"] = {
		["name"] = "Cabana do caçador",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["switchblade"] = 525,
			["WEAPON_MUSKET"] = 2250,
			["WEAPON_SNIPERRIFLE"] = 7250,
			["WEAPON_MUSKET_AMMO"] = 7
		}
	},
	["recyclingSell"] = {
		["mode"] = "Sell",
		["type"] = "Cash",
		["list"] = {
			["key"] = 45,
			["bucket"] = 50,
			["notepad"] = 5,
			["plastic"] = 12,
			["glass"] = 14,
			["rubber"] = 14,
			["aluminum"] = 18,
			["copper"] = 21,
			["radio"] = 485,
			["rope"] = 435,
			["cellphone"] = 285,
			["binoculars"] = 135,
			["emptybottle"] = 15,
			["switchblade"] = 215,
			["camera"] = 135,
			["vape"] = 2375,
			["rose"] = 15,
			["lighter"] = 75,
			["teddy"] = 35,
			["tyres"] = 50,
			["bait"] = 2,
			["firecracker"] = 50,
			["fishingrod"] = 365,
			["divingsuit"] = 485,
			["newspaper"] = 15,
			["silvercoin"] = 25,
			["goldcoin"] = 30
		}
	},
	["minerShop"] = {
		["mode"] = "Sell",
		["type"] = "Cash",
		["list"] = {
			["emerald"] = 78,
			["diamond"] = 62,
			["ruby"] = 55,
			["sapphire"] = 48,
			["amethyst"] = 39,
			["amber"] = 32,
			["turquoise"] = 23
		}
	},
	["coffeeMachine"] = {
		["name"] = "Maquina de café",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["coffee"] = 15
		}
	},
	["sodaMachine"] = {
		["name"] = "Maquina de refrigerante",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["cola"] = 16,
			["soda"] = 14
		}
	},
	["donutMachine"] = {
		["name"] = "Maquina de doces",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["donut"] = 14,
			["chocolate"] = 14
		}
	},
	["burgerMachine"] = {
		["name"] = "Maquina de hamburger",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["hamburger"] = 19
		}
	},
	["Burguershot"] = {
		["name"] = "Burguershot",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["hamburger2"] = 43,
			["pizza2"] = 28,
			["orangejuice"] = 17,
			["tangejuice"] = 19,
			["grapejuice"] = 20,
			["strawberryjuice"] = 20,
			["bananajuice"] = 16,
			["passionjuice"] = 20
			
		}
	},
	["hotdogMachine"] = {
		["name"] = "Maquina de cachorro-quente",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["hotdog"] = 12
		}
	},
	["Chihuahua"] = {
		["name"] = "Chihuahua",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["hotdog"] = 9,
			["hamburger"] = 17,
			["pizza"] = 18,
			["coffee"] = 17,
			["cola"] = 13,
			["soda"] = 12
		}
	},
	["waterMachine"] = {
		["name"] = "Maquina de água",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["water"] = 28
		}
	},
	["policeStore"] = {
		["name"] = "Loja de segurança",
		["mode"] = "Buy",
		["type"] = "Cash",
		["perm"] = "Police",
		["list"] = {
			["vest"] = 200,
			["gsrkit"] = 35,
			["gdtkit"] = 35,
			["barrier"] = 125,
			["handcuff"] = 200,
			["WEAPON_SMG"] = 1500,
			["WEAPON_PUMPSHOTGUN"] = 2100,
			["WEAPON_CARBINERIFLE"] = 2300,
			["WEAPON_CARBINERIFLE_MK2"] = 2300,
			["WEAPON_416D"] = 2300,
			["WEAPON_STUNGUN"] = 2100,
			["WEAPON_COMBATPISTOL"] = 1000,
			["WEAPON_HEAVYPISTOL"] = 1000,
			["WEAPON_NIGHTSTICK"] = 425,
			["WEAPON_PISTOL_AMMO"] = 8,
			["WEAPON_SMG_AMMO"] = 10,
			["WEAPON_RIFLE_AMMO"] = 12,
			["WEAPON_SHOTGUN_AMMO"] = 15,
			["attachsFlashlight"] = 2000,
			["attachsBarrel"] = 2000,
			["attachsCrosshair"] = 2000,
			["attachsCrosshair2"] = 2000,
			["attachsCrosshair3"] = 2000,
			["attachsMuzzleHeavy"] = 2000,
			["attachsSilencer"] = 2000,
			["attachsGrip"] = 2000,
			["attachsMuzzleFat"] = 2000,
			["badge01"] = 10,
			["badge02"] = 10,
			["badge03"] = 10,
			["badge05"] = 10,
			["badge06"] = 10,
			["badge07"] = 10,
			["badge08"] = 10,
			["badge09"] = 10,
			["badge10"] = 10
		}
	},
	["ilegalHouse"] = {
		["mode"] = "Sell",
		["type"] = "Cash",
		["list"] = {
			["keyboard"] = 90,
			["mouse"] = 76,
			["playstation"] = 240,
			["xbox"] = 180,
			["brick"] = 36,
			["dish"] = 44,
			["pan"] = 120,
			["fan"] = 104,
			["blender"] = 90,
			["switch"] = 40,
			["cup"] = 130,
			["lampshade"] = 120
		}
	},
	["ilegalCosmetics"] = {
		["mode"] = "Sell",
		["type"] = "Cash",
		["list"] = {
			["silverring"] = 140,
			["goldring"] = 220,
			["watch"] = 180,
			["bracelet"] = 100,
			["dildo"] = 90,
			["spray01"] = 104,
			["spray02"] = 102,
			["spray03"] = 76,
			["spray04"] = 110,
			["sneakers"] = 150,
			["slipper"] = 84,
			["rimel"] = 110,
			["brush"] = 90,
			["soap"] = 70
		}
	},
	["ilegalToys"] = {
		["mode"] = "Sell",
		["type"] = "Cash",
		["list"] = {
			["eraser"] = 84,
			["legos"] = 100,
			["ominitrix"] = 164,
			["dices"] = 44,
			["domino"] = 76,
			["floppy"] = 64,
			["horseshoe"] = 84,
			["deck"] = 80
		}
	},
	["ilegalCriminal"] = {
		["mode"] = "Sell",
		["type"] = "Cash",
		["list"] = {
			["goldbar"] = 870,
			["brokenpick"] = 120,
			["pliers"] = 185,
			["pager"] = 185,
			["card01"] = 365,
			["card02"] = 460,
			["card03"] = 510,
			["card04"] = 560,
			["card05"] = 680,
			["pendrive"] = 305
		}
	},
	["mcFridge"] = {
		["name"] = "MCFridge",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["dewars"] = 10,
			["chandon"] = 15,
			["hennessy"] = 13,
			["absolut"] = 11,
			["energetic"] = 15,
			["soda"] = 14,
			["cola"] = 12,
			["sandwich"] = 15,
			["fries"] = 15,
			["donut"] = 15
		}
	},
	["ilegalCars"] = {
		["name"] = "Hayes Auto",
		["mode"] = "Buy",
		["type"] = "Cash",
		["list"] = {
			["credential"] = 170,
			["plate"] = 460,
			["lockpick"] = 550,
			["lockpick2"] = 520
		}
	}
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- NAMES
-----------------------------------------------------------------------------------------------------------------------------------------
local nameMale = { "James","John","Robert","Michael","William","David","Richard","Charles","Joseph","Thomas","Christopher","Daniel","Paul","Mark","Donald","George","Kenneth","Steven","Edward","Brian","Ronald","Anthony","Kevin","Jason","Matthew","Gary","Timothy","Jose","Larry","Jeffrey","Frank","Scott","Eric","Stephen","Andrew","Raymond","Gregory","Joshua","Jerry","Dennis","Walter","Patrick","Peter","Harold","Douglas","Henry","Carl","Arthur","Ryan","Roger","Joe","Juan","Jack","Albert","Jonathan","Justin","Terry","Gerald","Keith","Samuel","Willie","Ralph","Lawrence","Nicholas","Roy","Benjamin","Bruce","Brandon","Adam","Harry","Fred","Wayne","Billy","Steve","Louis","Jeremy","Aaron","Randy","Howard","Eugene","Carlos","Russell","Bobby","Victor","Martin","Ernest","Phillip","Todd","Jesse","Craig","Alan","Shawn","Clarence","Sean","Philip","Chris","Johnny","Earl","Jimmy","Antonio" }
local nameFemale = { "Mary","Patricia","Linda","Barbara","Elizabeth","Jennifer","Maria","Susan","Margaret","Dorothy","Lisa","Nancy","Karen","Betty","Helen","Sandra","Donna","Carol","Ruth","Sharon","Michelle","Laura","Sarah","Kimberly","Deborah","Jessica","Shirley","Cynthia","Angela","Melissa","Brenda","Amy","Anna","Rebecca","Virginia","Kathleen","Pamela","Martha","Debra","Amanda","Stephanie","Carolyn","Christine","Marie","Janet","Catherine","Frances","Ann","Joyce","Diane","Alice","Julie","Heather","Teresa","Doris","Gloria","Evelyn","Jean","Cheryl","Mildred","Katherine","Joan","Ashley","Judith","Rose","Janice","Kelly","Nicole","Judy","Christina","Kathy","Theresa","Beverly","Denise","Tammy","Irene","Jane","Lori","Rachel","Marilyn","Andrea","Kathryn","Louise","Sara","Anne","Jacqueline","Wanda","Bonnie","Julia","Ruby","Lois","Tina","Phyllis","Norma","Paula","Diana","Annie","Lillian","Emily","Robin" }
local userName2 = { "Smith","Johnson","Williams","Jones","Brown","Davis","Miller","Wilson","Moore","Taylor","Anderson","Thomas","Jackson","White","Harris","Martin","Thompson","Garcia","Martinez","Robinson","Clark","Rodriguez","Lewis","Lee","Walker","Hall","Allen","Young","Hernandez","King","Wright","Lopez","Hill","Scott","Green","Adams","Baker","Gonzalez","Nelson","Carter","Mitchell","Perez","Roberts","Turner","Phillips","Campbell","Parker","Evans","Edwards","Collins","Stewart","Sanchez","Morris","Rogers","Reed","Cook","Morgan","Bell","Murphy","Bailey","Rivera","Cooper","Richardson","Cox","Howard","Ward","Torres","Peterson","Gray","Ramirez","James","Watson","Brooks","Kelly","Sanders","Price","Bennett","Wood","Barnes","Ross","Henderson","Coleman","Jenkins","Perry","Powell","Long","Patterson","Hughes","Flores","Washington","Butler","Simmons","Foster","Gonzales","Bryant","Alexander","Russell","Griffin","Diaz","Hayes" }
local userLocate = { "Sul","Norte" }
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTPERM
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.requestPerm(shopType)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if vRP.getFines(user_id) > 0 then
			TriggerClientEvent("Notify",source,"amarelo","Multas pendentes encontradas.",3000)
			return false
		end

		if exports["hud"]:Wanted(user_id,source) then
			return false
		end

		if shops[shopType]["perm"] ~= nil then
			if not vRP.hasGroup(user_id,shops[shopType]["perm"]) then
				return false
			end
		end
		return true
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- REQUESTSHOP
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.requestShop(name)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local shopSlots = 20
		local inventoryShop = {}
		for k,v in pairs(shops[name]["list"]) do
			table.insert(inventoryShop,{ key = k, price = parseInt(v), name = itemName(k), index = itemIndex(k), peso = itemWeight(k), type = itemType(k), max = itemMaxAmount(k), desc = itemDescription(k) })
		end

		local inventoryUser = {}
		local inventory = vRP.userInventory(user_id)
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

			inventoryUser[k] = v
		end

		if parseInt(#inventoryShop) > 20 then
			shopSlots = parseInt(#inventoryShop)
		end

		return inventoryShop,inventoryUser,vRP.inventoryWeight(user_id),vRP.getBackpack(user_id),shopSlots
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- GETSHOPTYPE
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.getShopType(name)
    return shops[name]["mode"]
end---------------------------------------------------------------------------------------------------------------------------------
-- FUNCTIONSHOP
-----------------------------------------------------------------------------------------------------------------------------------------
function cRP.functionShops(shopType,shopItem,shopAmount,slot)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if shops[shopType] then
			if shopAmount == nil then shopAmount = 1 end
			if shopAmount <= 0 then shopAmount = 1 end

			local inventory = vRP.userInventory(user_id)
			if (inventory[tostring(slot)] and inventory[tostring(slot)]["item"] == shopItem) or inventory[tostring(slot)] == nil then
				if shops[shopType]["mode"] == "Buy" then
					if vRP.checkMaxItens(user_id,shopItem,shopAmount) then
						TriggerClientEvent("Notify",source,"amarelo","Limite atingido.",3000)
						vCLIENT.updateShops(source,"requestShop")
						return
					end

					if (vRP.inventoryWeight(user_id) + (itemWeight(shopItem) * parseInt(shopAmount))) <= vRP.getBackpack(user_id) then
						if shops[shopType]["type"] == "Cash" then
							if shops[shopType]["list"][shopItem] then
								if vRP.paymentFull(user_id,shops[shopType]["list"][shopItem] * shopAmount,shops[shopType]["name"]) then
									if shopItem == "identity" or string.sub(shopItem,1,5) == "badge" then
										vRP.generateItem(user_id,shopItem.."-"..user_id,parseInt(shopAmount),false,slot)
									elseif shopItem == "fidentity" then
										local identity = vRP.userIdentity(user_id)
										if identity then
											if identity["sex"] == "M" then
												vRP.execute("fidentity/newIdentity",{ name = nameMale[math.random(#nameMale)], name2 = userName2[math.random(#userName2)], locate = userLocate[math.random(#userLocate)], blood = math.random(4) })
											else
												vRP.execute("fidentity/newIdentity",{ name = nameFemale[math.random(#nameFemale)], name2 = userName2[math.random(#userName2)], locate = userLocate[math.random(#userLocate)], blood = math.random(4) })
											end

											local identity = vRP.userIdentity(user_id)
											local consult = vRP.query("fidentity/lastIdentity")
											if consult[1] then
												vRP.generateItem(user_id,shopItem.."-"..consult[1]["id"],parseInt(shopAmount),false,slot)
											end
										end
									else
										vRP.generateItem(user_id,shopItem,parseInt(shopAmount),false,slot)
									end

									TriggerClientEvent("sounds:source",source,"cash",0.1)
								else
									TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
								end
							end
						elseif shops[shopType]["type"] == "Consume" then
							if vRP.tryGetInventoryItem(user_id,shops[shopType]["item"],parseInt(shops[shopType]["list"][shopItem] * shopAmount)) then
								vRP.generateItem(user_id,shopItem,parseInt(shopAmount),false,slot)
								TriggerClientEvent("sounds:source",source,"cash",0.1)
							else
								TriggerClientEvent("Notify",source,"vermelho","<b>"..itemName(shops[shopType]["item"]).."</b> insuficiente.",5000)
							end
						elseif shops[shopType]["type"] == "Premium" then
							if vRP.paymentGems(user_id,shops[shopType]["list"][shopItem] * shopAmount) then
								TriggerClientEvent("sounds:source",source,"cash",0.1)
								vRP.generateItem(user_id,shopItem,parseInt(shopAmount),false,slot)
								TriggerClientEvent("Notify",source,"verde","Comprou <b>"..parseFormat(shopAmount).."x "..itemName(shopItem).."</b> por <b>"..parseFormat(shops[shopType]["list"][shopItem] * shopAmount).." Gemas</b>.",5000)
							else
								TriggerClientEvent("Notify",source,"vermelho","<b>Gemas</b> insuficientes.",5000)
							end
						end
					else
						TriggerClientEvent("Notify",source,"vermelho","Mochila cheia.",5000)
					end
				elseif shops[shopType]["mode"] == "Sell" then
					local splitName = splitString(shopItem,"-")

					if shops[shopType]["list"][splitName[1]] then
						local itemPrice = shops[shopType]["list"][splitName[1]]

						if itemPrice > 0 then
							if vRP.checkBroken(shopItem) then
								TriggerClientEvent("Notify",source,"vermelho","Itens quebrados não podem ser vendidos.",5000)
								vCLIENT.updateShops(source,"requestShop")
								return
							end
						end

						if shops[shopType]["type"] == "Cash" then
							if vRP.tryGetInventoryItem(user_id,shopItem,parseInt(shopAmount),true,slot) then
								if itemPrice > 0 then
									vRP.generateItem(user_id,"dollars",parseInt(itemPrice * shopAmount),false)
									TriggerClientEvent("sounds:source",source,"cash",0.1)
								end
							end
						elseif shops[shopType]["type"] == "Consume" then
							if vRP.tryGetInventoryItem(user_id,shopItem,parseInt(shopAmount),true,slot) then
								if itemPrice > 0 then
									vRP.generateItem(user_id,shops[shopType]["item"],parseInt(itemPrice * shopAmount),false)
									TriggerClientEvent("sounds:source",source,"cash",0.1)
								end
							end
						end
					end
				end
			end
		end

		vCLIENT.updateShops(source,"requestShop")
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- POPULATESLOT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("shops:populateSlot")
AddEventHandler("shops:populateSlot",function(nameItem,slot,target,amount)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if amount == nil then amount = 1 end
		if amount <= 0 then amount = 1 end

		if vRP.tryGetInventoryItem(user_id,nameItem,amount,false,slot) then
			vRP.giveInventoryItem(user_id,nameItem,amount,false,target)
			vCLIENT.updateShops(source,"requestShop")
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- POPULATESLOT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("shops:updateSlot")
AddEventHandler("shops:updateSlot",function(nameItem,slot,target,amount)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if amount == nil then amount = 1 end
		if amount <= 0 then amount = 1 end

		local inventory = vRP.userInventory(user_id)
		if inventory[tostring(slot)] and inventory[tostring(target)] and inventory[tostring(slot)]["item"] == inventory[tostring(target)]["item"] then
			if vRP.tryGetInventoryItem(user_id,nameItem,amount,false,slot) then
				vRP.giveInventoryItem(user_id,nameItem,amount,false,target)
			end
		else
			vRP.swapSlot(user_id,slot,target)
		end

		vCLIENT.updateShops(source,"requestShop")
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SHOPS:DIVINGSUIT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("shops:divingSuit")
AddEventHandler("shops:divingSuit",function()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if vRP.request(source,"Comprar <b>Roupa de Mergulho</b> por <b>$975</b>?") then
			if vRP.paymentFull(user_id,975,"Roupa de mergulho") then
				vRP.generateItem(user_id,"divingsuit",1,true)
			else
				TriggerClientEvent("Notify",source,"vermelho","<b>Dólares</b> insuficientes.",5000)
			end
		end
	end
end)