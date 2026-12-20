"use strict"
const sProxy = require('../Proxy/Proxy')
const vRP = sProxy.getInterface('vRP')

const get = {
    getBank: async function (data) {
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
    },
    getFines: async function (data) {
        let user = await vRP.query("characters/getUsers", { id: data.userId })
        if (user.length > 0) {
            if (data.userId) {
                let userInfos = await vRP.userIdentity(data.userId)
                let infoAccount = await vRP.infoAccount(userInfos.steam)
                return { error: false, userInfos: userInfos, infoAccount: infoAccount }
            }
            return { error: true, msg: "Algo está faltando! Usuário inválido!" }
        } else {
            return { error: true, msg: "Não encontrei passaporte para este cidadão!" }
        }
    },
    getGems: async function (data) {
        let infoAccount = await vRP.query("accounts/getInfosDisc", { discord: data.discord })
        if (infoAccount.length > 0) {
            return { error: false, infoAccount: infoAccount[0] }
        } else {
            return { error: true, msg: "Não encontrei passaporte para este cidadão!" }
        }
    }
}
const set = {
    addBank: async function (data) {
        let user = await vRP.query("characters/getUsers", { id: data.userId })
        if (user.length > 0) {
            if (data.userId && data.amount) {
                await vRP.addBank(data.userId, data.amount, "Private")
                let userInfos = await vRP.userIdentity(data.userId)
                let infoAccount = await vRP.infoAccount(userInfos.steam)
                let getBank = await vRP.getBank(data.userId)
                return { error: false, userInfos: userInfos, infoAccount: infoAccount, getBank: getBank }
            }
            return { error: true, msg: "Algo está faltando! Quantidade inválida!" }
        } else {
            return { error: true, msg: "Não encontrei passaporte para este cidadão!" }
        }
    },
    delBank: async function (data) {
        let user = await vRP.query("characters/getUsers", { id: data.userId })
        if (user.length > 0) {
            if (data.userId && data.amount) {
                let getBank = await vRP.getBank(data.userId)
                if (getBank >= data.amount) {
                    await vRP.delBank(data.userId, data.amount, "Private")
                    let userInfos = await vRP.userIdentity(data.userId)
                    let infoAccount = await vRP.infoAccount(userInfos.steam)
                    let getBank = await vRP.getBank(data.userId)
                    return { error: false, userInfos: userInfos, infoAccount: infoAccount, getBank: getBank }
                } else {
                    return { error: true, msg: "Saldo bancário insuficiente!" }
                }
            }
            return { error: true, msg: "Algo está faltando! Quantidade inválida!" }
        } else {
            return { error: true, msg: "Não encontrei passaporte para este cidadão!" }
        }
    },
    addGems: async function (data) {
        let infoAccount = await vRP.query("accounts/getInfosDisc", { discord: data.discord })
        if (infoAccount.length > 0) {
            if (data.amount) {
                await vRP.execute("accounts/infosUpdategems", { steam: infoAccount[0].steam, gems: data.amount })
                infoAccount = await vRP.query("accounts/getInfosDisc", { discord: data.discord })
                return { error: false, msg: "**GEMAS** adicionadas da conta.", infoAccount: infoAccount[0] }
            }
        } else {
            return { error: true, msg: "Não encontrei passaporte para este cidadão!" }
        }
    },
    delGems: async function (data) {
        let infoAccount = await vRP.query("accounts/getInfosDisc", { discord: data.discord })
        if (infoAccount.length > 0) {
            if (data.amount) {
                if (infoAccount[0].gems >= data.amount) {
                    await vRP.execute("accounts/removeGems", { steam: infoAccount[0].steam, gems: data.amount })
                    infoAccount = await vRP.query("accounts/getInfosDisc", { discord: data.discord })
                    return { error: false, msg: "**GEMAS** removidas da conta.", infoAccount: infoAccount[0] }
                } else {
                    return { error: true, msg: `Saldo de **GEMAS** insuficiente! Atual: ${infoAccount[0].gems} Gema(s).` }
                }
            }
        } else {
            return { error: true, msg: "Não encontrei passaporte para este cidadão!" }
        }
    },
    addFines: async function (data) {
        let user = await vRP.query("characters/getUsers", { id: data.userId })
        if (user.length > 0) {
            if (data.userId && data.amount) {
                await vRP.addFines(data.userId, data.amount)
                let userInfos = await vRP.userIdentity(data.userId)
                let infoAccount = await vRP.infoAccount(userInfos.steam)
                return { error: false, userInfos: userInfos, infoAccount: infoAccount }
            }
            return { error: true, msg: "Algo está faltando! Usuário inválido ou Valor inválido!" }
        } else {
            return { error: true, msg: "Não encontrei passaporte para este cidadão!" }
        }
    },
    delFines: async function (data) {
        let user = await vRP.query("characters/getUsers", { id: data.userId })
        if (user.length > 0) {
            if (data.userId && data.amount) {
                let delFines = await vRP.getFines(data.userId)
                if (delFines >= data.amount) {
                    await vRP.delFines(data.userId, data.amount)
                    let userInfos = await vRP.userIdentity(data.userId)
                    let infoAccount = await vRP.infoAccount(userInfos.steam)
                    return { error: false, userInfos: userInfos, infoAccount: infoAccount }
                } else {
                    return { error: true, msg: "Valor do pagamento é superior a das multas!" }
                }
            }
            return { error: true, msg: "Algo está faltando! Usuário inválido ou Valor inválido!" }
        } else {
            return { error: true, msg: "Não encontrei passaporte para este cidadão!" }
        }
    }
}
module.exports = {
    getBank: get.getBank,
    getFines: get.getFines,
    getGems: get.getGems,
    addBank: set.addBank,
    delBank: set.delBank,
    addGems: set.addGems,
    delGems: set.delGems,
    addFines: set.addFines,
    delFines: set.delFines,
}