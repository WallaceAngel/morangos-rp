-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRPC = Tunnel.getInterface("vRP")
vRP = Proxy.getInterface("vRP")

local webhookskin = "https://example.invalid/discord-webhook"

function logs(webhook,message)
	if webhook ~= nil and webhook ~= "" then
		PerformHttpRequest(webhook, function(err, text, headers) end, 'POST', json.encode({content = message}), { ['Content-Type'] = 'application/json' })
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
sRP = {}
Tunnel.bindInterface("skinshop",sRP)
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHECKOPEN
-----------------------------------------------------------------------------------------------------------------------------------------
function sRP.checkShares()
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		if vRP.getFines(user_id) > 0 then
			TriggerClientEvent("Notify",source,"amarelo","Multas pendentes encontradas.",3000)
			return false
		end

		if exports["hud"]:Repose(user_id) or exports["hud"]:Wanted(user_id,source) then
			return false
		end

		return true
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- UPDATECLOTHES
-----------------------------------------------------------------------------------------------------------------------------------------
function sRP.updateClothes(clothes)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		vRP.execute("playerdata/setUserdata",{ user_id = user_id, key = "Clothings", value = json.encode(clothes) })
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- PERMS
-----------------------------------------------------------------------------------------------------------------------------------------
function sRP.perms()
	local source = source
	local user_id = vRP.getUserId(source)
	local groups = vRP.getGroupsByUser(user_id)
	return groups
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- SKIN
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterCommand("skin",function(source,args,rawCommand)
	if exports["chat"]:statusChat(source) then
		local user_id = vRP.getUserId(source)
		local identity = vRP.userIdentity(user_id)
		if user_id and args[1] then
			if vRP.hasGroup(user_id,"Paramedic") or vRP.hasGroup(user_id,"Moderator") then
				local otherPlayer = vRP.userSource(args[1])
				if otherPlayer then
					vRPC.applySkin(otherPlayer,GetHashKey(args[2]))
					vRP.updateSelectSkin(parseInt(args[1]),GetHashKey(args[2]))
					logs(webhookskin,"```[NOME]: "..identity.name.." "..identity.name2.." \n[ID]: "..user_id.." \n[USOU A SKIN]: "..args[2].." \n[NO O ID]: "..args[1].." "..os.date("\n[Data]: %d/%m/%Y [Hora]: %H:%M:%S").." \r```") 
				end
			end
		end
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- SKINSHOP:REMOVEPROPS
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("skinshop:removeProps")
AddEventHandler("skinshop:removeProps",function(mode)
	local source = source
	local user_id = vRP.getUserId(source)
	if user_id then
		local otherPlayer = vRPC.nearestPlayer(source)
		if otherPlayer then
			if vRP.hasGroup(user_id,"Police") then
				TriggerClientEvent("skinshop:set"..mode,otherPlayer)
			end
		end
	end
end)