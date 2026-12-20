"use strict"
const sProxy = require('../Proxy/Proxy')
const vRP = sProxy.getInterface('vRP')

setTimeout(() => {
    vRP.prepare("accounts/getInfosDisc","SELECT * FROM summerz_accounts WHERE discord = @discord")
}, 200);