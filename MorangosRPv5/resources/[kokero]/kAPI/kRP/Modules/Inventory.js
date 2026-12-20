"use strict"
const sProxy = require('../Proxy/Proxy')
const vRP = sProxy.getInterface('vRP')

const get = {
    getBackpack: async function (data) {
        return { getBackpack: await vRP.getBackpack(data.userId), inventoryWeight: await vRP.inventoryWeight(data.userId) }
    },
    userInventory: async function (data) {
        let source = await vRP.userSource(data.userId)
        let userInfos = await vRP.userIdentity(data.userId)
        let infoAccount = await vRP.infoAccount(userInfos.steam)
        var myInventory = {}
        let inventory = await vRP.userInventory(data.userId)
        if (source && userInfos) {
            for (let entry of Object.entries(inventory)) {
                const [k, v] = entry
                v["amount"] = parseInt(v["amount"])
                v["name"] = await vRP.itemName(v["item"])
                v["peso"] = await vRP.itemWeight(v["item"])
                v["index"] = await vRP.itemIndex(v["item"])
                v["max"] = await vRP.itemMaxAmount(v["item"])
                v["type"] = await vRP.itemType(v["item"])
                v["desc"] = await vRP.itemDescription(v["item"])
                v["key"] = v["item"]
                v["slot"] = k

                let splitName = v["item"].split("-")
                if (splitName[1] != undefined) {
                    if (await vRP.itemDurability(v["item"])) {
                        v["durability"] = parseInt(Date.now() - splitName[1])
                        v["days"] = await vRP.itemDurability(v["item"])
                    } else {
                        v["durability"] = 0
                        v["days"] = 1
                    }
                } else {
                    v["durability"] = 0
                    v["days"] = 1
                }
                myInventory[k] = v
            }
            return { error: false, userInfos: userInfos, infoAccount: infoAccount, myInventory: myInventory, inventoryWeight: await vRP.inventoryWeight(data.userId), getBackpack: await vRP.getBackpack(data.userId) }
        } else {
            return { error: true, msg: "Não encontrei o cidadão na cidade!" }
        }
    }
}
const set = {
    generateItem: async function (data) {
        let source = await vRP.userSource(data.userId)
        let userInfos = await vRP.userIdentity(data.userId)
        let infoAccount = await vRP.infoAccount(userInfos.steam)
        let item = await vRP.itemBody(data.indexItem)
        if (source && userInfos) {
            if (data.userId && data.amount && item != undefined) {
                vRP.generateItem(data.userId, data.indexItem, data.amount, true)
                return { error: false, msg: "Item enviado!", item: item, amount: data.amount, userInfos: userInfos, infoAccount: infoAccount }
            }
            return { error: true, msg: "Algo está faltando! Quantidade inválida ou item não existe!" }
        } else {
            return { error: true, msg: "Não encontrei o cidadão na cidade!" }
        }
    }
}
module.exports = {
    getBackpack: get.getBackpack,
    userInventory: get.userInventory,
    generateItem: set.generateItem,
}