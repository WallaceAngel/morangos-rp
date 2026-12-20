local Tunnel = module("vrp", "lib/Tunnel")
local Proxy = module("vrp", "lib/Proxy")

vRP = Proxy.getInterface("vRP")
vRPclient = Tunnel.getInterface("vRP","banco_k") 

local bankOpen = false

RegisterNetEvent('send:banco')
AddEventHandler('send:banco', function(banco)
	TransitionToBlurred(1000)
	SetNuiFocus(true, true)
	SendNUIMessage({
		openBank = true,
		banco = banco
	})
end)


function closeGui()
	TransitionFromBlurred(1000)
	SetNuiFocus(false)
	SendNUIMessage({openBank = false})
	bankOpen = false
	atmOpen = false
end
AddEventHandler("bank:openSystem",function(shopId)
	if LocalPlayer["state"]["Route"] < 900000 then
		local playerPed = PlayerPedId()
		TaskStartScenarioInPlace(playerPed, "PROP_HUMAN_ATM", 0, true)
		TriggerServerEvent("bank:update")
		Wait(1000)
		TriggerServerEvent("get:banco")
		Wait(3500)
		ClearPedTasksImmediately(playerPed)
		bankOpen = true
	end
end)

-- NUI Callback Methods
RegisterNUICallback('close', function(data, cb)
	closeGui()
	cb('ok')
end)

RegisterNUICallback('balance', function(data, cb)
	SendNUIMessage({openSection = "balance"})
	cb('ok')
end)

RegisterNUICallback('multasbalance', function(data, cb)
	SendNUIMessage({openSection = "multasbalance"})
	cb('ok')
end)
RegisterNUICallback('walletbalance', function(data, cb)
	SendNUIMessage({openSection = "walletbalance"})
	cb('ok')
end)

RegisterNUICallback('withdraw', function(data, cb)
	SendNUIMessage({openSection = "withdraw"})
	cb('ok')
end)

RegisterNUICallback('deposit', function(data, cb)
	SendNUIMessage({openSection = "deposit"})
	cb('ok')
end)

RegisterNUICallback('transfer', function(data, cb)
	SendNUIMessage({openSection = "transfer"})
	cb('ok')
end)

RegisterNUICallback('quickCash', function(data, cb)
	TriggerServerEvent('bank:quickCash')
	cb('ok')
end)

RegisterNUICallback('erroMulta', function()
	TriggerEvent('Notify',"amarelo","Você não tem nenhuma multa para pagar.", 5000)
	return
end)
RegisterNUICallback('erroMulta2', function()
	TriggerEvent('Notify',"vermelho","Valor desejado inexistente.", 5000)
	return
end)

RegisterNUICallback('withdrawSubmit', function(data, cb)
	TriggerEvent('bank:withdraw', data.amount)
	cb('ok')
end)

RegisterNUICallback('depositSubmit', function(data, cb)
	TriggerEvent('bank:deposit', data.amount)
	cb('ok')
end)

RegisterNUICallback('pagarMulta', function(data,cb)
	TriggerEvent('bank:pagarmulta', tonumber(data.amount))
	cb('ok')
end)

RegisterNUICallback('transferSubmit', function(data, cb)
	local toPlayer = data.toPlayer
	local amount = data.amount
	TriggerServerEvent("bank:transfer", toPlayer, tonumber(amount))
end)


RegisterNetEvent('bank:pagarmulta')
AddEventHandler('bank:pagarmulta', function(amount)
		TriggerServerEvent("bank:pagarmulta", tonumber(amount))
end)

RegisterNetEvent('bank:deposit')
AddEventHandler('bank:deposit', function(amount)
		TriggerServerEvent("bank:deposit", tonumber(amount))
end)

RegisterNetEvent('bank:withdraw')
AddEventHandler('bank:withdraw', function(amount)
		TriggerServerEvent("bank:withdraw", tonumber(amount))
end)

RegisterNetEvent('banking:updateBalance')
AddEventHandler('banking:updateBalance', function(balance, walletbalance, multasbalance,   identidade)
	SendNUIMessage({
		updateBalance = true,
		balance = balance,
		walletbalance = walletbalance,
		multasbalance = multasbalance,   
		identidade = identidade
		
	})
end)

RegisterNetEvent("banking:addBalance")
AddEventHandler("banking:addBalance", function(amount)
	SendNUIMessage({
		addBalance = true,
		amount = amount
	})
end)

RegisterNetEvent("banking:removeBalance")
AddEventHandler("banking:removeBalance", function(amount)
	SendNUIMessage({
		removeBalance = true,
		amount = amount
	})
end)