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
sRP = {}
Tunnel.bindInterface("groups",sRP)
vCLIENT = Tunnel.getInterface("groups")
vRP.prepare("playerdata/getUsersGroup","SELECT user_id FROM summerz_playerdata WHERE dkey = 'Datatable' AND dvalue REGEXP @dvalue")

function sRP.getPermissionsGroup(group) 
	return vRP.getPermissionsGroup(group)
end

function sRP.hasGroup(group) 
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id, "Admin") or vRP.hasGroup(user_id, group) then
		return true
	end
	return false
end

function sRP.hasPermission(perm) 
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasPermission(user_id, "Admin") or vRP.hasPermission(user_id, perm) then
		return true
	end
	return false
end

function sRP.getUsersByGroup(group)
	
	local t1 = {}
	for k,v in pairs(vRP.getPermissionsGroup(group) ) do 
		table.insert(t1, k)
	end
	group = table.concat(t1, "|" )
	local tableList = {}
	for k,v in pairs(vRP.query("playerdata/getUsersGroup",{ dvalue = group })) do
		table.insert(tableList, vRP.userIdentity(v["user_id"]))
	end
	return tableList
end

RegisterNetEvent("groups:InfoMembers")
AddEventHandler("groups:InfoMembers",function(group)
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id, "Admin") or vRP.hasGroup(user_id, group) then
		TriggerClientEvent("groups:InfoMembersNUI", source, json.encode(sRP.getUsersByGroup(group)), group)
	else
		TriggerClientEvent("Notify",source,"vermelho","Você não tem acesso.",5000)
	end
end)

RegisterNetEvent("groups:AddMember")
AddEventHandler("groups:AddMember",function(group)
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id,"Admin") or vRP.hasGroup(user_id,group) then
		local nid = vRP.prompt(source,"Adicionar membro (ID):","")
		if nid == "" then
			return
		end
		vRP.setPermission(nid,group)
		TriggerClientEvent("Notify",source,"verde","Adicionado ao grupo <b>"..group.."</b> o passaporte <b>"..nid.."</b>.",5000)
		if vRP.userSource(nid) then
			Wait(1000)
			vRP.forceDatatable(nid)
		end
	else
		TriggerClientEvent("Notify",source,"vermelho","Você não tem acesso.",5000)
	end
end)

RegisterNetEvent("groups:RemMember")
AddEventHandler("groups:RemMember",function(group)
	local source = source
	local user_id = vRP.getUserId(source)
	if vRP.hasGroup(user_id,"Admin") or vRP.hasGroup(user_id,group) then
		local nid = vRP.prompt(source,"Remover membro (ID):","")
		if nid == "" then
			return
		end
		vRP.remPermission(nid,group)
		TriggerClientEvent("Notify",source,"verde","Removido do grupo <b>"..group.."</b> o passaporte <b>"..nid.."</b>.",5000)
			if vRP.userSource(nid) then
				Wait(1000)
				vRP.forceDatatable(nid)
			end
		else
			TriggerClientEvent("Notify",source,"vermelho","Você não tem acesso.",5000)
		end
	end)

RegisterNetEvent("groups:Craft")
AddEventHandler("groups:Craft",function(group)
	if not menuOpen then
		if vRP.hasGroup("Admin") or vRP.hasGroup(group)then
			exports["dynamic"]:AddButton("Checar","Checar membros do grupo.","groups:InfoMembers",group,user_id,true)
				exports["dynamic"]:AddButton("Adicionar","Checar membros do grupo.","groups:AddMember",group,user_id,true)
					exports["dynamic"]:AddButton("Remover","Remover membros do grupo.","groups:RemMember",group,user_id,true)
						exports["dynamic"]:AddButton("Criação","Abrir o menu de Criação do grupo.","groups:Craft",group,user_id,true)
							exports["dynamic"]:AddButton("Baú","Abrir o baú do grupo.","groups:Chest",group,user_id,true)
								exports["dynamic"]:openMenu()
							else
								TriggerEvent("Notify",source,"vermelho","Você não tem acesso.",5000)
							end
						end
					end)

RegisterNetEvent("groups:Chest")
AddEventHandler("groups:Chest",function(group)
	if not menuOpen then
		if vRP.hasGroup("Admin") or vRP.hasGroup(group)then
			exports["dynamic"]:AddButton("Checar","Checar membros do grupo.","groups:InfoMembers",group,user_id,true)
				exports["dynamic"]:AddButton("Adicionar","Checar membros do grupo.","groups:AddMember",group,user_id,true)
					exports["dynamic"]:AddButton("Remover","Remover membros do grupo.","groups:RemMember",group,user_id,true)
						exports["dynamic"]:AddButton("Criação","Abrir o menu de Criação do grupo.","groups:Craft",group,user_id,true)
							exports["dynamic"]:AddButton("Baú","Abrir o baú do grupo.","groups:Chest",group,user_id,true)
								exports["dynamic"]:openMenu()
							else
								TriggerEvent("Notify",source,"vermelho","Você não tem acesso.",5000)
							end
						end
					end)