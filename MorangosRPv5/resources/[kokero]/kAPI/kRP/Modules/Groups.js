"use strict"
const sProxy = require('../Proxy/Proxy')
const vRP = sProxy.getInterface('vRP')

const get = {
    getGroups: async function (data) {
        let user = await vRP.query("characters/getUsers", { id: data.userId })
        if (user.length > 0) {
            if (data.userId) {
                let userInfos = await vRP.userIdentity(data.userId)
                let infoAccount = await vRP.infoAccount(userInfos.steam)
                let getBank = await vRP.getBank(data.userId)
                return { error: false, userInfos: userInfos, infoAccount: infoAccount, getBank: getBank }
            }
            return { error: true, msg: "Algo está faltando! Usuário inválido!" }
        } else {
            return { error: true, msg: "Não encontrei passaporte para este cidadão!" }
        }
    }
}
const set = {
    setGroup: async function (data) {
        let user = await vRP.query("characters/getUsers", { id: data.userId })
        if (user.length > 0) {
            if (data.userId && data.group) {
                if (await vRP.existPerm(data.group)) {
                    await vRP.setPermission(data.userId, data.group)
                    let userInfos = await vRP.userIdentity(data.userId)
                    let infoAccount = await vRP.infoAccount(userInfos.steam)
                    return { error: false, userInfos: userInfos, infoAccount: infoAccount }
                } else {
                    return { error: true, msg: "Não existe está permissão!" }
                }
            }
            return { error: true, msg: "Algo está faltando! Permissão inexistente!" }
        } else {
            return { error: true, msg: "Não encontrei passaporte para este cidadão!" }
        }
    },
    setUngroup: async function (data) {
        let user = await vRP.query("characters/getUsers", { id: data.userId })
        if (user.length > 0) {
            if (data.userId && data.group) {
                if (await vRP.existPerm(data.group)) {
                    await vRP.remPermission(data.userId, data.group)
                    let userInfos = await vRP.userIdentity(data.userId)
                    let infoAccount = await vRP.infoAccount(userInfos.steam)
                    return { error: false, userInfos: userInfos, infoAccount: infoAccount }
                } else {
                    return { error: true, msg: "Não existe está permissão!" }
                }
            }
            return { error: true, msg: "Algo está faltando! Permissão inexistente!" }
        } else {
            return { error: true, msg: "Não encontrei passaporte para este cidadão!" }
        }
    }
}
module.exports = {
    setGroup: set.setGroup,
    setUngroup: set.setUngroup,
}