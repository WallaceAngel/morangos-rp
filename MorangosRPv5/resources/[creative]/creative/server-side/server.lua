-----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
sRP = {}
Tunnel.bindInterface("creative",sRP)

function sRP.checkPerm(group) 
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id, "Admin") or vRP.hasGroup(user_id, group) then
		return true
	end
	return false
end

function sRP.getUserId() 
	local source = source
	return vRP.getUserId(source)
end