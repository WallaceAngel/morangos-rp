-----------------------------------------------------------------------------------------------------------------------------------------
-- importa os Utils do VRP
-----------------------------------------------------------------------------------------------------------------------------------------	
local Tunnel = module("vrp", "lib/Tunnel")
local Proxy = module("vrp", "lib/Proxy")

-----------------------------------------------------------------------------------------------------------------------------------------
-- importa os Tunneis e Proxys
-----------------------------------------------------------------------------------------------------------------------------------------	
IDDclient = Tunnel.getInterface("admin_id_k")
vRPclient = Tunnel.getInterface("vRP")
vRPidd = {}
Tunnel.bindInterface("admin_id_k",vRPidd)
Proxy.addInterface("admin_id_k",vRPidd)
vRP = Proxy.getInterface("vRP")

local players = {}

Citizen.CreateThread(function()
	for id, source in pairs(vRP.userList()) do
		local identity = vRP.userIdentity(id)
		players[parseInt(source)] = {id = id, name = identity.name, lastname = identity.name2, health = 100, armor = 100}
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- Retorna a permissao pro client
-----------------------------------------------------------------------------------------------------------------------------------------	
function vRPidd.getPermissao()
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id,"Admin") then
		return true
	else
		return false
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- Retorna o ID pro Client
-----------------------------------------------------------------------------------------------------------------------------------------	
function vRPidd.getId(sourceplayer)
	local user_id = vRP.getUserId(sourceplayer)
	return user_id
end

-----------------------------------------------------------------------------------------------------------------------------------------
-- Acrescenta os dados dos players que spawnam
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("playerConnect",function(user_id,source)
	local identity = vRP.userIdentity(user_id)
	players[source] = { id = user_id, name = identity.name, lastname = identity.name2, health = 100, armor = 100}
end)

-----------------------------------------------------------------------------------------------------------------------------------------
-- Remove os dados dos players que desconectam
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("playerDropped",function(source,reason)
	players[source] = nil
end)

-----------------------------------------------------------------------------------------------------------------------------------------
-- Retorna os dados dos players
-----------------------------------------------------------------------------------------------------------------------------------------
function vRPidd.getPlayers()
	return players
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- Esconde/Mostra os ids
-----------------------------------------------------------------------------------------------------------------------------------------	
RegisterCommand('wallesp',function(source,args,rawCommand)
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id,"Admin") and not vRP.hasGroup(user_id,"Dev") then
		TriggerClientEvent("mostrarid",source, 15)
	else
		TriggerClientEvent("mostrarid",source, args[1])
	end
end)

RegisterCommand('modegod',function(source,args,rawCommand)
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id,"Admin") then
		TriggerClientEvent("admin_id:toggleGodmode",source)
	end
end)

RegisterCommand('superjump',function(source,args,rawCommand)
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id,"Admin") then
		TriggerClientEvent("admin_id:superjump",source)
	end
end)

RegisterCommand('modeflash',function(source,args,rawCommand)
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id,"Admin") then
		TriggerClientEvent("admin_id:toggleFlash",source)
	end
end)

RegisterCommand('makefly',function(source,args,rawCommand)
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id,"Admin") then
		TriggerClientEvent("admin_id:makeFly",source)
	end
end)

RegisterCommand('ragdoll',function(source,args,rawCommand)
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id,"Admin") then
		TriggerClientEvent("admin_id:ragdoll",source)
	end
end)

RegisterCommand('modefire',function(source,args,rawCommand)
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id,"Admin") then
		TriggerClientEvent("admin_id:fire",source)
	end
end)

RegisterCommand('spectate',function(source,args,rawCommand)
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id,"Admin") then
		TriggerClientEvent("admin_id:spectate",source, vRP.userSource(args[1]))
	end
end)