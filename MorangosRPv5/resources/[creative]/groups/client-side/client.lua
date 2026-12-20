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
Tunnel.bindInterface("groups",cRP)
vSERVER = Tunnel.getInterface("groups")
local groupsCoords = {
	{
		-933.29,-2033.44,10.33,226.78,
      	"Lspd", --Acesso
      	"Comando.Lspd", --Gerencia valor nil desabilita a opção de gerenciar
      	nil, --Posição no crafting, valor nil desabilita a opção crafting
      	"Lspd" --Nome
      },
	{
		412.15,3.9,84.92,235.28,
      	"Callisto", --Acesso
      	"Lider.Callisto", --Gerencia valor nil desabilita a opção de gerenciar
      	1, --Posição no crafting, valor nil desabilita a opção crafting
      	"Callisto" --Nome
      },
	  {
		-569.38,227.65,74.88,167.25,
      	"Anonymous", --Acesso
      	"Lider.Anonymous", --Gerencia valor nil desabilita a opção de gerenciar
      	2, --Posição no crafting, valor nil desabilita a opção crafting
      	"Anonymous" --Nome
      },
	  {
	  	811.82,-2323.87,30.46,348.67,
	  	"Marabunta", --Acesso
	 	"Lider.Marabunta", --Gerencia valor nil desabilita a opção de gerenciar
	  	7, --Posição no crafting, valor nil desabilita a opção crafting
		"Marabunta" --Nome
	  },
	  {
		915.53,-2046.3,30.62,277.8,
		"Mechanic", 
		"Lider.Mechanic",
		nil,
		"Mecanica"
	  },
	  {
		1115.98,254.0,-45.06,82.21,
		"Cassino", 
		"Lider.Cassino",
		26,
		"Cassino"
	  },
	{
		1385.03,-176.94,162.26,223.94,
      	"Favela01", --Acesso
      	"Lider.Favela01", --Gerencia valor nil desabilita a opção de gerenciar
      	3, --Posição no crafting, valor nil desabilita a opção crafting
      	"Favela01" --Nome
      },
	  {
		1713.57,446.09,233.81,39.69,
      	"Favela02", --Acesso
      	"Lider.Favela02", --Gerencia valor nil desabilita a opção de gerenciar
      	4, --Posição no crafting, valor nil desabilita a opção crafting
      	"Favela02" --Nome
      },
	  {
		2250.44,52.08,251.42,328.82,
      	"Favela03", --Acesso
      	"Lider.Favela03", --Gerencia valor nil desabilita a opção de gerenciar
      	5, --Posição no crafting, valor nil desabilita a opção crafting
      	"Favela03" --Nome
      },
	  {
		2993.94,3032.26,105.73,121.89,
      	"Favela04", --Acesso
      	"Lider.Favela04", --Gerencia valor nil desabilita a opção de gerenciar
      	6, --Posição no crafting, valor nil desabilita a opção crafting
      	"Favela04" --Nome
      },
	  {
		-1529.05,149.65,61.67,130.4,
      	"Tokyo", --Acesso
      	"Lider.Tokyo", --Gerencia valor nil desabilita a opção de gerenciar
      	7, --Posição no crafting, valor nil desabilita a opção crafting
      	"Tokyo" --Nome
      }
  }
  Citizen.CreateThread(function()
  	for k,v in pairs(groupsCoords) do
  		exports["target"]:AddCircleZone("Grupo:"..k,vector3(v[1],v[2],v[3]),1.75,{
  			name = "Grupo:"..k,
			heading = 3374176,
			--debugPoly = true
  			--heading = v[4]
  		},{
  			shop = k,
  			distance = 1.25,
  			options = {
  				{
  					event = "groups:Menu",
  					label = "Abrir menu "..v[8],
  					tunnel = "groups"
  				}
  			}
  		})
  	end
  end)

  RegisterNetEvent("groups:Menu")
  AddEventHandler("groups:Menu",function(groupPos)
  	if not menuOpen then
  		if vSERVER.hasGroup(groupsCoords[groupPos][5]) then
  			if groupsCoords[groupPos][6] then
  				if vSERVER.hasPermission(groupsCoords[groupPos][6]) or vSERVER.hasPermission("Gerente."..groupsCoords[groupPos][5]) or vSERVER.hasPermission("Comando."..groupsCoords[groupPos][5]) then
  					for k,v in pairs(vSERVER.getPermissionsGroup(groupsCoords[groupPos][5])) do
  						local name = splitString(k,".")[1]
  						exports["dynamic"]:AddButton(name,"Adicionar o membro com está permissão.","groups:AddMember",k,"AddMember",true)
  					end
  					exports["dynamic"]:SubMenu("Adicionar","Adicionar membros ao grupo.","AddMember")
  					exports["dynamic"]:AddButton("Remover","Remover membros do grupo.","groups:RemMember",groupsCoords[groupPos][5],false,true)
  					end
  				end
  				exports["dynamic"]:AddButton("Checar","Checar membros do grupo.","groups:InfoMembers",groupsCoords[groupPos][5],false,true)
  					if groupsCoords[groupPos][7] then
  						exports["dynamic"]:AddButton("Criação","Abrir o menu de Criação do grupo.","crafting:openSystem",groupsCoords[groupPos][7],false,false)
  						end
  						exports["dynamic"]:openMenu()
  					else
  						TriggerEvent("Notify","amarelo","Você não tem acesso.",5000)
  					end
  				end
  			end)

  RegisterNetEvent("groups:InfoMembersNUI")
  AddEventHandler("groups:InfoMembersNUI",function(players, group)
  	TriggerEvent("dynamic:closeSystem")
  	SetNuiFocus(true,true)
  	SendNUIMessage({ players = players, group =  group})
  end)

  RegisterNUICallback("close",function(data)
  	SetNuiFocus(false,false)
  	SendNUIMessage({ players = false})
  end)