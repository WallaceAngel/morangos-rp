 -----------------------------------------------------------------------------------------------------------------------------------------
-- VRP
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")
-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION
-----------------------------------------------------------------------------------------------------------------------------------------
vSERVER = Tunnel.getInterface("tattoos")
-----------------------------------------------------------------------------------------------------------------------------------------
-- VARIABLES
-----------------------------------------------------------------------------------------------------------------------------------------
local cam = nil
local atualShop = {}
local atualTattoo = {}
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADFOCUS
-----------------------------------------------------------------------------------------------------------------------------------------

-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADFOCUS
-----------------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()
	SetNuiFocus(false,false)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- TATTOOS:APPLY
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("tattoos:apply")
AddEventHandler("tattoos:apply",function(status)
	atualTattoo = status

	for k,v in pairs(atualTattoo) do
		AddPedDecorationFromHashes(PlayerPedId(),GetHashKey(v[1]),GetHashKey(k))
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- OPENTATTOOSHOP
-----------------------------------------------------------------------------------------------------------------------------------------
function openTattooShop()
	setCameraCoords()
	SetNuiFocus(true,true)
	local gender = nil
	local ped = PlayerPedId()
	if GetEntityModel(ped) == GetHashKey("mp_m_freemode_01") then
		gender = "male"
		atualShop = tattooShop["male"]
		SetPedComponentVariation(ped,1,-1,0,1)
		SetPedComponentVariation(ped,3,15,0,1)
		SetPedComponentVariation(ped,4,61,0,1)
		SetPedComponentVariation(ped,5,-1,0,1)
		SetPedComponentVariation(ped,6,34,0,1)
		SetPedComponentVariation(ped,7,-1,0,1)
		SetPedComponentVariation(ped,8,15,0,1)
		SetPedComponentVariation(ped,9,-1,0,1)
		SetPedComponentVariation(ped,10,-1,0,1)
		SetPedComponentVariation(ped,11,15,0,1)
	elseif GetEntityModel(ped) == GetHashKey("mp_f_freemode_01") then
		gender = "female"
		atualShop = tattooShop["female"]
		SetPedComponentVariation(ped,1,-1,0,1)
		SetPedComponentVariation(ped,3,15,0,1)
		SetPedComponentVariation(ped,4,17,0,1)
		SetPedComponentVariation(ped,5,-1,0,1)
		SetPedComponentVariation(ped,6,35,0,1)
		SetPedComponentVariation(ped,7,-1,0,1)
		SetPedComponentVariation(ped,8,140,0,1)
		SetPedComponentVariation(ped,9,-1,0,1)
		SetPedComponentVariation(ped,10,-1,0,1)
		SetPedComponentVariation(ped,11,15,3,1)
	end

	ClearAllPedProps(ped)

	SendNUIMessage({ openNui = true, shop = atualShop, tattoo = atualTattoo, sex = gender })
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- ATUALIZARTATTOO
-----------------------------------------------------------------------------------------------------------------------------------------
function atualizarTattoo()
	ClearPedDecorations(PlayerPedId())

	for k,v in pairs(atualTattoo) do
		AddPedDecorationFromHashes(PlayerPedId(),GetHashKey(v[1]),GetHashKey(k))
	end
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- SETCAMERACOORDS
-----------------------------------------------------------------------------------------------------------------------------------------
function setCameraCoords()
	if DoesCamExist(cam) then
		RenderScriptCams(false,true,250,1,0)
		DestroyCam(cam,false)
		cam = nil
	end

	cam = CreateCam("DEFAULT_SCRIPTED_CAMERA",true)
	SetCamActive(cam,true)
	RenderScriptCams(true,true,500,true,true)
	pos = GetEntityCoords(PlayerPedId())
	camPos = GetOffsetFromEntityInWorldCoords(PlayerPedId(),0.0,2.0,0.0)
	SetCamCoord(cam,camPos["x"],camPos["y"],camPos["z"] + 0.75)
	PointCamAtCoord(cam,pos["x"],pos["y"],pos["z"] + 0.15)
end
-----------------------------------------------------------------------------------------------------------------------------------------
-- SETUPCAM
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("setupCam",function(data)
    local value = data["value"]

    if value == 1 then
		local coords = GetOffsetFromEntityInWorldCoords(PlayerPedId(),0,0.45,-0.10)
        SetCamCoord(cam,coords["x"],coords["y"] ,coords["z"] + 0.8)
		PointCamAtCoord(cam,pos["x"],pos["y"],pos["z"] + 0.65)
    elseif value == 2 then
        local coords = GetOffsetFromEntityInWorldCoords(PlayerPedId(),0,0.85,0)
        SetCamCoord(cam,coords["x"],coords["y"],coords["z"] + 0.3)
		PointCamAtCoord(cam,pos["x"],pos["y"],pos["z"] + 0.15)
    elseif value == 3 then
        local coords = GetOffsetFromEntityInWorldCoords(PlayerPedId(),0,0.70,0)
		SetCamCoord(cam,coords["x"],coords["y"],coords["z"] - 0.6)
		PointCamAtCoord(cam,pos["x"],pos["y"],pos["z"] - 0.55)
    else
        SetCamCoord(cam,camPos["x"],camPos["y"],camPos["z"] + 0.75)
		PointCamAtCoord(cam,pos["x"],pos["y"],pos["z"] + 0.15)
    end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- CLOSE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("close",function()
	TriggerEvent("skinshop:updateTattoo")
	RenderScriptCams(false,true,250,1,0)
	vSERVER.updateTattoo(atualTattoo)
	vRP.removeObjects()
	SetNuiFocus(false,false)
	DestroyCam(cam,false)
	cam = nil
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADSYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
local coordsSystem = {
	{ 1322.93,-1652.29,52.27 },
	{ -1154.42,-1425.9,4.95 },
	{ 322.84,180.16,103.58 },
	{ -3169.62,1075.8,20.83 },
	{ 1864.07,3747.9,33.03 },
	{ -293.57,6199.85,31.48 }
}
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADHOVERFY
-----------------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()
	local innerTable = {}
	for k,v in pairs(coordsSystem) do
		table.insert(innerTable,{ v[1],v[2],v[3],2,"E","Loja de Tatuagem","Pressione para abrir" })
	end

	TriggerEvent("hoverfy:insertTable",innerTable)
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADSYSTEM
-----------------------------------------------------------------------------------------------------------------------------------------
Citizen.CreateThread(function()
	while true do
		local timeDistance = 999
		if LocalPlayer["state"]["Route"] < 900000 then
			local ped = PlayerPedId()
			if not IsPedInAnyVehicle(ped) then
				local coords = GetEntityCoords(ped)

				for k,v in pairs(coordsSystem) do
					local distance = #(coords - vector3(v[1],v[2],v[3]))
					if distance <= 2 then
						timeDistance = 1

						if IsControlJustPressed(1,38) and vSERVER.checkShares() and MumbleIsConnected() then
							openTattooShop()
						end
					end
				end
			end
		end
		Citizen.Wait(timeDistance)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- CHANGETATTOO
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("changeTattoo",function(data)
	local newAtualTattoo = {}
	local tattooData = atualShop[data["type"]][data["id"] + 1]

	for k,v in pairs(atualTattoo) do
		if k ~= tattooData["name"] then
			newAtualTattoo[k] = v
		end
	end

	if atualTattoo[tattooData["name"]] == nil then
		newAtualTattoo[tattooData["name"]] = { tattooData["part"] }
	end

	atualTattoo = newAtualTattoo
	atualizarTattoo()
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- LIMPATATTOO
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("limpaTattoo",function()
	ClearPedDecorations(PlayerPedId())
	atualTattoo = {}
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- ROTATE
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("rotate",function(data)
	local ped = PlayerPedId()
	local heading = GetEntityHeading(ped)
	if data == "left" then
		SetEntityHeading(ped,heading + 10)
	elseif data == "right" then
		SetEntityHeading(ped,heading - 10)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- HANDSUP
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("handsup",function()
	local ped = PlayerPedId()
	if IsEntityPlayingAnim(ped,"random@mugging3","handsup_standing_base",3) then
		StopAnimTask(ped,"random@mugging3","handsup_standing_base",2.0)
		vRP.stopActived()
	else
		vRP.playAnim(true,{"random@mugging3","handsup_standing_base"},true)
	end
end)
-----------------------------------------------------------------------------------------------------------------------------------------
-- THREADOPEN
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNetEvent("tattoos:openShop", function()
	openTattooShop()
end)