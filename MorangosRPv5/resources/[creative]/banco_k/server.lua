local Tunnel = module("vrp", "lib/Tunnel")
local Proxy = module("vrp", "lib/Proxy")

vRP = Proxy.getInterface("vRP")
vRPclient = Tunnel.getInterface("vRP","banco_k")
isTransfer = false

vRP._prepare("kRP/banco",[[
  CREATE TABLE IF NOT EXISTS banco_history_k(
  id INTEGER AUTO_INCREMENT NOT NULL,
  user_id INTEGER DEFAULT NULL,
  extrato VARCHAR(255) DEFAULT NULL,
  data VARCHAR(255) DEFAULT NULL,
  data_time DATETIME DEFAULT current_timestamp(),
  CONSTRAINT pk_banco PRIMARY KEY(id)
  )
  ]])

vRP._prepare("kRP/insert_history","INSERT INTO banco_history_k(user_id, extrato, data) VALUES(@user_id, @extrato, DATE_FORMAT(CURDATE(), '%d/%m/%Y') )")
vRP._prepare("kRP/get_banco_id","SELECT * FROM banco_history_k WHERE user_id = @user_id ORDER BY data_time desc")
vRP._prepare("kRP/set_banco","UPDATE summerz_bank SET bank = @bank WHERE id = @user_id")
vRP._prepare("kRP/get_user","SELECT id from summerz_characters WHERE id = @user_id")
vRP._prepare("kRP/get_multas","SELECT fines from summerz_characters WHERE id = @user_id")

CreateThread(function()
  vRP.execute("kRP/banco")
end)

RegisterServerEvent('get:banco')
AddEventHandler('get:banco', function()
  local banco = {}
  local source = source
  local user_id = vRP.getUserId(source)
  local ban = vRP.query("kRP/get_banco_id", {user_id = user_id})
  for i=1, #ban, 1 do
    table.insert(banco, {
      extrato = ban[i].extrato,
      data = ban[i].data
    })
  end
  TriggerClientEvent('send:banco', source, banco)
end)

AddEventHandler("vRPclient:playerSpawned",function(user_id,source) 
  local bankbalance = bankBalance(user_id)
  local walletbalance = walletbalance(user_id)
  local finesBalance = finesBalance(user_id)
  TriggerClientEvent('banking:updateBalance', source, bankbalance, finesBalance, walletbalance)
end)

RegisterServerEvent('playerSpawned')
AddEventHandler('playerSpawned', function()
  local user_id = vRP.getUserId(source)
  local bankbalance = bankBalance(user_id)
  local walletbalance = walletbalance(user_id)
  local finesBalance = finesBalance(user_id)

  TriggerClientEvent('banking:updateBalance', source, bankbalance, finesBalance, walletbalance)
end)

function bankBalance(user_id)
  return vRP.getBank(user_id)
end

function finesBalance(user_id)
  return vRP.getFines(user_id)
end

function walletbalance(user_id)
  return vRP.getInventoryItemAmount(user_id,"dollars")[1]
end

function deposit(user_id, amount)
  local bankbalance = bankBalance(user_id)
  local new_balance = bankbalance + math.abs(amount)
  TriggerClientEvent("banking:updateBalance", source, new_balance)
  vRP.addBank(user_id,math.floor(math.abs(amount)), "Private")
end

function round(num, numDecimalPlaces)
  local mult = 5^(numDecimalPlaces or 0)
  if num and type(num) == "number" then
    return math.floor(num * mult + 0.5) / mult
  end
end

function addComma(amount)
  local formatted = amount
  while true do  
    formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1.%2')
    if (k==0) then
      break
    end
  end
  return formatted
end

RegisterServerEvent('bank:addExtract')
AddEventHandler('bank:addExtract', function(user_id,locale,amount)
  local bankbalance = bankBalance(user_id)
  vRP.execute("kRP/insert_history", {user_id = user_id, extrato = "Pagamento no valor de <strong>$"..addComma(math.floor(amount))..",00</strong> no(a) "..locale..". Seu saldo bancário ficou em <strong>$"..addComma(math.floor(bankbalance))..",00</strong>."})
end)

RegisterServerEvent('bank:update')
AddEventHandler('bank:update', function()
  local source = source
  local user_id = vRP.getUserId(source)
  local bankbalance = bankBalance(user_id)
  local identity = vRP.getInformation(user_id)[1]
  local finesBalance = finesBalance(user_id)
  local walletbalance = walletbalance(user_id)
  TriggerClientEvent("banking:updateBalance", source, bankbalance, walletbalance, finesBalance, identity.name.." "..identity.name2)
end)

RegisterServerEvent('bank:pagarmulta')
AddEventHandler('bank:pagarmulta', function(amount)
  local _source = source
  local user_id = vRP.getUserId(_source)
  local rounded = math.ceil(amount)
  if bankMoney >= amount then
    if amount > parseInt(finesQuery) then
      TriggerClientEvent("Notify", _source, "negado", "Você não pode pagar mais do que deve.")
      return
    end
  if vRP.paymentFull(user_id,rounded) then
    vRP.delFines(user_id,amount)
    local newvalor = finesBalance(user_id)
    local bank = bankBalance(user_id)
    local wallet = walletbalance(user_id)
    TriggerClientEvent("banking:updateBalance", _source, bank, wallet, newvalor)
    vRP.execute("kRP/insert_history", {user_id = user_id, extrato = "Você pagou <strong>$"..addComma(math.floor(amount))..",00</strong> em multas, restando <strong>$"..addComma(math.floor(newvalor))..",00</strong> de multas pendentes e seu novo saldo ficou em <strong>$"..addComma(math.floor(bank))..",00</strong> e o valor na carteira é de <strong>$"..wallet..",00</strong>."})
    TriggerClientEvent("Notify", _source, "verde","Você pagou <b>$"..addComma(math.floor(amount))..",00</b>", 5000)
  else
    TriggerClientEvent("Notify", _source, "vermelho","<b>Dinheiro Insuficiente </b>", 5000)
  end
end)
RegisterServerEvent('bank:deposit')
AddEventHandler('bank:deposit', function(amount)
  local _source = source
  local user_id = vRP.getUserId(_source)
  if user_id then
    if amount and type(amount) == "number" then
      local rounded = math.ceil(amount)
      if (rounded > 0) then
        local wallet = walletbalance(user_id)
        local bankbalance = bankBalance(user_id)
        local finesBalance = finesBalance(user_id)
        if (rounded <= wallet) then
          local new_balance = bankbalance + math.abs(rounded)
          vRP.removeInventoryItem(user_id,"dollars",amount,true)
          deposit(user_id, rounded)
          local wallet = walletbalance(user_id)
          TriggerClientEvent("banking:updateBalance", _source, new_balance, wallet, finesBalance)
          vRP.execute("kRP/insert_history", {user_id = user_id, extrato = "Você depositou <strong>$"..addComma(math.floor(rounded))..",00</strong>, seu saldo ficou em <strong>$"..addComma(math.floor(bankbalance + rounded))..",00</strong> e seu novo valor na carteira é de <strong>$"..addComma(math.floor(wallet))..",00</strong>."})
          TriggerClientEvent("Notify", _source, "verde","Você acabou de depositar <b>$" ..addComma(amount)..",00</b>", 5000)
        else
          TriggerClientEvent("Notify", _source, "vermelho","<b>Dinheiro Insuficiente </b>", 5000)
        end
      end
    end
  end
end)

RegisterServerEvent('bank:withdraw')
AddEventHandler('bank:withdraw', function(amount)
  local _source = source
  local user_id = vRP.getUserId(_source)
  if user_id then
    if amount and type(amount) == "number" then
      local rounded = math.ceil(amount)
      local bankbalance = bankBalance(user_id)
      local finesBalance = finesBalance(user_id)
      if (rounded <= bankbalance) then
        local new_balance = bankbalance - math.abs(rounded)
        vRP.withdrawCash(user_id,rounded)
        local wallet = walletbalance(user_id)
        vRP.execute("kRP/insert_history", {user_id = user_id, extrato = "Você fez um saque de <strong>$"..addComma(math.floor(rounded))..",00</strong>, seu saldo ficou em <strong>$" .. addComma(math.floor(bankbalance - rounded)) .. ",00</strong> e seu novo valor na carteira é de <strong>$"..addComma(math.floor(wallet))..",00</strong>."})
        TriggerClientEvent("banking:updateBalance", _source, new_balance, wallet, finesBalance)
        TriggerClientEvent("Notify", _source, "verde","Você acabou de sacar <b>$" ..rounded..",00</b>", 5000)
      else
        TriggerClientEvent("Notify", _source, "vermelho","<b>Dinheiro Insuficiente </b>", 5000)
      end

    end
  end
end)

RegisterServerEvent('bank:quickCash')
AddEventHandler('bank:quickCash', function()
  local _source = source
  local user_id = vRP.getUserId(_source)
  local bankbalance = bankBalance(user_id)
  local finesBalance = finesBalance(user_id)
  local quantia = 1000
  if (bankbalance >= quantia) then
    local new_balance = bankbalance - math.abs(quantia)
    vRP.withdrawCash(user_id,quantia)
    local wallet = walletbalance(user_id)
    TriggerClientEvent("banking:updateBalance", _source, new_balance, wallet, finesBalance)
    TriggerClientEvent("Notify", _source, "verde","Você acabou de sacar <b>$ 1.000,00!</b>", 5000)
    vRP.execute("kRP/insert_history", {user_id = user_id, extrato = "Você fez um saque rápido de <strong>$" .. "1.000,00" .. "</strong>, seu saldo ficou em <strong>$" .. addComma(bankbalance - 1000) .. ",00</strong> e seu novo valor na carteira é de <strong>$"..addComma(math.floor(wallet))..",00</strong>."})
  else
    TriggerClientEvent("Notify", _source, "vermelho","<b>Dinheiro Insuficiente </b>", 5000)
  end
end)

RegisterServerEvent('bank:transfer')
AddEventHandler('bank:transfer', function(toPlayer, amount)
  local _source = source
  local user_id = vRP.getUserId(_source)
  local nuser_id = tonumber(toPlayer)
  if user_id ~= nuser_id then
    if amount and type(amount) == "number" then
      local rounded = math.ceil(amount)
      if (rounded > 0) then
        local bankbalance = bankBalance(user_id)
        if (rounded <= bankbalance) then
          local aleatorio = math.random(10000, 99999)
          -- user_id
          local newBalance = bankbalance - math.abs(rounded)
          -- nuser_id
          local player = vRP.userSource(nuser_id)
          local bank = bankBalance(nuser_id)
          local finesBalance = finesBalance(user_id)
          local wallet = walletbalance(user_id)
          if player then
            vRP.addBank(nuser_id,math.floor(math.abs(amount)), "Private")
            vRP.delBank(user_id,math.floor(math.abs(amount)), "Private")
            TriggerClientEvent("banking:updateBalance", _source, newBalance, wallet, finesBalance)
            TriggerClientEvent("Notify", player, "verde","Você recebeu uma transferência no valor de <b>$"..rounded..",00</b> do <b>ID: "..user_id.."</b>.", 5000)
          else
            if vRP.query('kRP/get_user', {user_id = nuser_id})[1] then
              vRP.addBank(nuser_id,math.floor(math.abs(amount)), "Private")
              vRP.delBank(user_id,math.floor(math.abs(amount)), "Private")
            else
              TriggerClientEvent("Notify", _source, "vermelho","<b>Conta bancária inexistente.</b>", 5000)
              return false
            end
          end
          TriggerClientEvent("banking:updateBalance", _source, newBalance, wallet, finesBalance)
          vRP.execute("kRP/insert_history", {user_id = user_id, extrato = "Você transferiu <strong>$"..addComma(math.floor(rounded))..",00</strong> para o ID: "..toPlayer..", seu saldo ficou em <strong>$"..addComma(math.floor(bankbalance - rounded))..",00</strong>. Comprovante <strong>NP"..aleatorio.."</strong>."})
          vRP.execute("kRP/insert_history", {user_id = nuser_id, extrato = "Você recebeu uma transferência no valor de <strong>$"..addComma(math.floor(rounded))..",00</strong> do ID: "..user_id..", seu saldo ficou em <strong>$"..addComma(math.floor(bank + rounded))..",00</strong>."})
          TriggerClientEvent("Notify", _source, "verde","Você transferiu <b>$"..addComma(math.floor(rounded))..",00</b> para o <b>ID: "..nuser_id.."</b>", 5000)
        else
          TriggerClientEvent("Notify", _source, "vermelho","<b>Dinheiro Insuficiente </b>", 5000)
        end
      else
        TriggerClientEvent("Notify", _source, "vermelho","<b>Você não pode transferir esse valor!</b>", 5000)
      end
    end
  else
    TriggerClientEvent("Notify", _source, "amarelo","<b>Impossivel transferir para você mesmo!</b>", 5000)
  end
end)