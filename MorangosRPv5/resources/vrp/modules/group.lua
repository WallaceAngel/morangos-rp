-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIABLES
-----------------------------------------------------------------------------------------------------------------------------------------
local permList = {}
local selfReturn = {}
permList["Taxi"] = {}
permList["Police"] = {}
permList["Runners"] = {}
permList["Mechanic"] = {}
permList["Paramedic"] = {}
permList["Admin"] = {}
-----------------------------------------------------------------------------------------------------------------------------------------
-- PERMISSIONS
-----------------------------------------------------------------------------------------------------------------------------------------
local permissions = {
	["Dev"] = {
		["Dev"] = true
	},
	["Admin"] = {
		["Admin"] = true,
		["Dev"] = true,
		["Tester"] = true
	},
	["Moderator"] = {
		["Moderator"] = true,
		["Admin"] = true,
		["Dev"] = true,
		["Tester"] = true
	},
	["Police"] = {
		["Lspd"] = true,
		["Sheriff"] = true
	},
	["Lspd"] = {
		["Comando.Lspd"] = true,
		["Lspd"] = true
	},
	["Sheriff"] = {
		["Sheriff"] = true
	},
	["Paramedic"] = {
		["Paramedic"] = true
	},
	["Emergency"] = {
		["Lspd"] = true,
		["Sheriff"] = true,
		["Paramedic"] = true
	},
	["Mechanic"] = {
		["Lider.Mechanic"] = true,
		["Gerente.Mechanic"] = true,
		["Mechanic"] = true
	},
	["TheLost"] = {
		["TheLost"] = true
	},
	["Callisto"] = {
		["Lider.Callisto"] = true,
		["Callisto"] = true
	},
	["Marabunta"] = {
		["Lider.Marabunta"] = true,
		["Marabunta"] = true
	},
	["Anonymous"] = {
		["Lider.Anonymous"] = true,
		["Anonymous"] = true
	},
	["Bennys"] = {
		["Lider.Bennys"] = true,
		["Bennys"] = true
	},
	["Cassino"] = {
		["Lider.Cassino"] = true,
		["Cassino"] = true
	},
	["Favela01"] = {
		["Lider.Favela01"] = true,
		["Favela01"] = true
	},
	["Favela02"] = {
		["Lider.Favela02"] = true,
		["Favela02"] = true
	},
	["Favela03"] = {
		["Lider.Favela03"] = true,
		["Favela03"] = true
	},
	["Favela04"] = {
		["Lider.Favela04"] = true,
		["Favela04"] = true
	},
	["Tokyo"] = {
		["Lider.Tokyo"] = true,
		["Tokyo"] = true
	},
	["Foods"] = {
		["Desserts"] = true,
		["PopsDiner"] = true,
		["BurgerShot"] = true,
		["PizzaThis"] = true
	}
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- HASPERMISSION
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.hasPermission(user_id,perm)
	local perm = tostring(perm)
	local dataTable = vRP.getDatatable(user_id)

	if dataTable then
		if dataTable["perm"] then
			if dataTable["perm"][perm] then
				return true
			end
		end
	end

	return false
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- SETPERMISSION
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.setPermission(user_id,perm)
	local perm = tostring(perm)
	local dataTable = vRP.getDatatable(user_id)

	if dataTable then
		if dataTable["perm"] == nil then
			dataTable["perm"] = {}
		end

		if dataTable["perm"][perm] == nil then
			dataTable["perm"][perm] = true
		end
	else
		local userTables = vRP.userData(user_id,"Datatable")

		if userTables["inventory"] then
			if userTables["perm"] == nil then
				userTables["perm"] = {}
			end

			if userTables["perm"][perm] == nil then
				userTables["perm"][perm] = true
			end

			vRP.execute("playerdata/setUserdata",{ user_id = user_id, key = "Datatable", value = json.encode(userTables) })
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- CLEANPERMISSION
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.cleanPermission(user_id)
	local dataTable = vRP.getDatatable(user_id)

	if dataTable then
		if dataTable["perm"] then
			dataTable["perm"] = {}
		end
	else
		local userTables = vRP.userData(user_id,"Datatable")

		if userTables["inventory"] then
			if userTables["perm"] then
				userTables["perm"] = {}
				vRP.execute("playerdata/setUserdata",{ user_id = user_id, key = "Datatable", value = json.encode(userTables) })
			end
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- REMPERMISSION
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.remPermission(user_id,perm)
	local perm = tostring(perm)
	local dataTable = vRP.getDatatable(user_id)

	if dataTable then
		if dataTable["perm"] then
			if dataTable["perm"][perm] then
				dataTable["perm"][perm] = nil
			end
		end
	else
		local userTables = vRP.userData(user_id,"Datatable")

		if userTables["inventory"] then
			if userTables["perm"] then
				if userTables["perm"][perm] then
					userTables["perm"][perm] = nil
					vRP.execute("playerdata/setUserdata",{ user_id = user_id, key = "Datatable", value = json.encode(userTables) })
				end
			end
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- UPDATEPERMISSION
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.updatePermission(user_id,perm,new)
	local new = tostring(new)
	local perm = tostring(perm)
	local dataTable = vRP.getDatatable(user_id)

	if dataTable then
		if dataTable["perm"] == nil then
			dataTable["perm"] = {}
		end

		if dataTable["perm"][perm] then
			dataTable["perm"][perm] = nil
		end

		dataTable["perm"][new] = true
	else
		local userTables = vRP.userData(user_id,"Datatable")
		if userTables["inventory"] then
			if userTables["perm"] == nil then
				userTables["perm"] = {}
			end

			if userTables["perm"][perm] then
				userTables["perm"][perm] = nil
			end

			userTables["perm"][new] = true

			vRP.execute("playerdata/setUserdata",{ user_id = user_id, key = "Datatable", value = json.encode(userTables) })
		end
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- HASGROUP
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.hasGroup(user_id,perm)
	local perm = tostring(perm)
	local dataTable = vRP.getDatatable(user_id)

	selfReturn[user_id] = false

	if dataTable then
		if dataTable["perm"] then
			for k,v in pairs(dataTable["perm"]) do
				if permissions[perm][k] then
					selfReturn[user_id] = true
					break
				end
			end
		end
	end

	return selfReturn[user_id]
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- EXISTPERM
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.existPerm(perm)
	local perm = tostring(perm)
		for k,v in pairs(permissions) do
			if v[perm] ~= nil then
				return true
			end
		end
	return false
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- GETPERMISSIONSGROUP
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.getPermissionsGroup(group)
	if permissions[group] then
		return permissions[group]
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- NUMPERMISSION
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.numPermission(perm)
	local tableList = {}

	for k,v in pairs(permList[perm]) do
		table.insert(tableList,v)
	end

	return tableList
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- INSERTPERMISSION
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.insertPermission(source,user_id,perm)
	if permList[perm] then
		permList[perm][user_id] = source
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- REMOVEPERMISSION
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.removePermission(user_id,perm)
	if permList[perm][user_id] then
		permList[perm][user_id] = nil
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYERDISCONNECT
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("playerDisconnect",function(user_id,source)
	if permList["Police"][user_id] then
		permList["Police"][user_id] = nil
	end

	if permList["Paramedic"][user_id] then
		permList["Paramedic"][user_id] = nil
	end

	if permList["Taxi"][user_id] then
		permList["Taxi"][user_id] = nil
	end

	if permList["Mechanic"][user_id] then
		permList["Mechanic"][user_id] = nil
	end

	if selfReturn[user_id] then
		selfReturn[user_id] = nil
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- PLAYERCONNECT
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("playerConnect",function(user_id,source)
	if vRP.hasGroup(user_id,"Lspd") then
		permList["Police"][user_id] = source
		TriggerClientEvent("vRP:PoliceService",source,true)
		TriggerEvent("blipsystem:Enter",source,"Lspd",true)
		TriggerClientEvent("service:Label",source,"Lspd","Sair de Serviço",5000)
	end

	if vRP.hasGroup(user_id,"Sheriff") then
		permList["Police"][user_id] = source
		TriggerClientEvent("vRP:PoliceService",source,true)
		TriggerEvent("blipsystem:Enter",source,"Sheriff",true)
		TriggerClientEvent("service:Label",source,"Sheriff-1","Sair de Serviço",5000)
		TriggerClientEvent("service:Label",source,"Sheriff-2","Sair de Serviço",5000)
	end

	if vRP.hasGroup(user_id,"Paramedic") then
		permList["Paramedic"][user_id] = source
		TriggerClientEvent("vRP:ParamedicService",source,true)
		TriggerEvent("blipsystem:Enter",source,"Paramedic",true)
		TriggerClientEvent("service:Label",source,"Paramedic-1","Sair de Serviço",5000)
		TriggerClientEvent("service:Label",source,"Paramedic-2","Sair de Serviço",5000)
		TriggerClientEvent("service:Label",source,"Paramedic-3","Sair de Serviço",5000)
	end

	if vRP.hasGroup(user_id,"Mechanic") then
		permList["Mechanic"][user_id] = source
		TriggerClientEvent("service:Label",source,"Mechanic","Sair de Serviço",5000)
	end

end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- GETGROUPSBYUSER
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.getGroupsByUser(user_id)
    local perm = tostring(perm)
    local dataTable = vRP.getDatatable(user_id)
    local tableList = {}
	if dataTable then
        if dataTable["perm"] then
            for kGroup, vGroup in pairs(permissions) do
				for kPerm,vPerm in pairs(vGroup) do
					if dataTable["perm"][kPerm] then
						table.insert(tableList, kGroup)
					end
				end
            end
        end
    end
    return tableList
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- GETUSERBYPERMISSION
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.getUsersByPermission(perm)
	local tableList = {}

	for user_id,source in pairs(vRP.userList()) do
		if vRP.hasPermission(user_id, perm) then
			table.insert(tableList, user_id)
		end
	end

	return tableList
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- GETUSERBYPERMISSION
-----------------------------------------------------------------------------------------------------------------------------------------
function vRP.getUsersByGroup(group)
	local tableList = {}

	for user_id,source in pairs(vRP.userList()) do
		if vRP.hasGroup(user_id, group) then
			table.insert(tableList, user_id)
		end
	end

	return tableList
end