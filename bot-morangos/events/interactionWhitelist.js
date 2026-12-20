const {
    EmbedBuilder,
    ActionRowBuilder,
    ButtonBuilder,
    SelectMenuBuilder,
    ButtonStyle,
    ChannelType,
    PermissionsBitField
} = require('discord.js')


function isHex(h) {
    let reg = /^([0-1]{7})([a-f0-9]{8})$/i
    return reg.test(h)
}

function isFirstLastName(n) {
    if (n.match(/^[a-zA-Z\u00C0-\u017F´]+\s+[a-zA-Z\u00C0-\u017F´]{0,}$/) && n.trim().split(' ').length == 2) {
        return true
    } else {
        return false
    }
}

function allowSendPermissionUser(interaction, userId, toggle) {
    interaction.channel.permissionOverwrites.edit(userId, {
        SendMessages: toggle,
        ViewChannel: true,
        UseApplicationCommands: false
    }).catch(console.error);
}

function paramAwaitMessage(filter, time = null) {
    return {
        filter: filter,
        max: 1,
        time: (time) ? time : 60000,
        errors: ['time']
    }
}

function timeOutWl(interaction, client, userId) {
    interaction.channel.send(`⏲️ Não ouve interação, a **ALLOWLIST** foi **ENCERRADA**. Este canal será excluído em 1 minuto.`).then(() => {
        setTimeout(async () => {
            if (interaction.channel.deletable) {
                await client.connectionBot.promise().query(client.prepareSQL.prepared('delete', 'white_list'), [{ channel_id: interaction.channelId }])
                interaction.channel.delete();
                client.users.fetch(userId, false).then((user) => {
                    user.send(client.embeds.allowlistEmbeds.timeoutQuestionsWhiteList(client))
                });
            };
        }, 60000);
    });
}

module.exports = {
    name: 'messageCreate',
    async execute(interaction, client) {
        if (interaction.guild.id != client.config.serverId) return;
        if (!client.config.whiteListForm) return;

        if (!interaction.channelId) return;
        if (client.statusWhiteList[interaction.channelId]) return;
        const chan = client.channels.cache.get(interaction.channelId)
        if (!chan.parentId) return;
        if (chan.parentId != client.config.whiteListForm.categoriaForm) return;
        const [retWhiteList] = await client.connectionBot.promise().query(client.prepareSQL.prepared('getWhiteListChannelIdInitiate', 'white_list'), [interaction.channelId])
        client.statusWhiteList[interaction.channelId] = true

        if (retWhiteList.length > 0) {
            const filter = response => {
                return response.author.id === retWhiteList[0].user_id
            };
            if (!retWhiteList[0].hex) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**Identidade:**\n\n> **Qual sua Steam HEX apresentada no Jogo**❔\n\n_Dica: Você pode obter ao tentar entrar no servidor:_\n**Pesquise por Morangos Roleplay na lista de servidores.**\n\n• Você possui 5 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 300000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var hex = collected.first().content;
                        if (isHex(hex)) {
                            client.connectionFx.query(client.prepareSQL.prepared('getHex', 'summerz_accounts'), [hex], function (err, rows, fields) {
                                if (rows.length > 0) {
                                    if (rows[0].discord > 0) {
                                        client.statusWhiteList[interaction.channelId] = true
                                        chan.send(client.embeds.hexController.alreadyOwnsDiscord(retWhiteList[0].user_id, collected.first().id))
                                        setTimeout(() => {
                                            if (chan.deletable) {
                                                client.connectionBot.promise().query(client.prepareSQL.prepared('delete', 'white_list'), [{ channel_id: interaction.channelId }])
                                                chan.delete();
                                                client.users.fetch(retWhiteList[0].user_id, false).then((user) => {
                                                    user.send(client.embeds.allowlistEmbeds.closeAlreadyOwnsHex())
                                                });
                                            };
                                        }, 5000);
                                    } else {
                                        chan.send(client.embeds.hexController.hexWaitEmbed(collected.first().id))
                                        client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ hex: hex }, { channel_id: interaction.channelId }])
                                        setTimeout(() => {
                                            client.statusWhiteList[interaction.channelId] = null
                                        }, 2000);
                                        setTimeout(() => {
                                            chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                                        }, 4000);
                                    }
                                } else {
                                    chan.send(client.embeds.hexController.hexErrorEmbed(retWhiteList[0].user_id, collected.first().id))
                                    setTimeout(() => {
                                        client.statusWhiteList[interaction.channelId] = null
                                    }, 2000);
                                    setTimeout(() => {
                                        chan.send("Vamos tentar novamente!")
                                    }, 5000);
                                }
                            })
                        } else {
                            chan.send(client.embeds.hexController.correctFormatEmbed(retWhiteList[0].user_id, collected.first().id))
                            setTimeout(() => {
                                client.statusWhiteList[interaction.channelId] = null
                            }, 2000);
                            setTimeout(() => {
                                chan.send("Vamos tentar novamente!")
                            }, 5000);
                        }
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else if (!retWhiteList[0].nome) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**Nome:**\n\n> **Qual o Nome do seu Personagem**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal\n\n Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 120000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var name = collected.first().content;
                        if (isFirstLastName(name)) {
                            client.statusWhiteList[interaction.channelId] = null
                            client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ nome: name }, { channel_id: interaction.channelId }])
                            setTimeout(() => {
                                chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                            }, 4000);
                        } else {
                            chan.send(client.embeds.questionsController.correctFormatNameEmbed(retWhiteList[0].user_id, collected.first().id))
                            setTimeout(() => {
                                client.statusWhiteList[interaction.channelId] = null
                            }, 2000);
                            setTimeout(() => {
                                chan.send("Vamos tentar novamente!")
                            }, 5000);
                        }
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else if (!retWhiteList[0].p1) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**Questão 1**\n\n> **O que significa amor a vida**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 120000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var p1 = collected.first().content;
                        client.statusWhiteList[interaction.channelId] = null
                        client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ p1: p1 }, { channel_id: interaction.channelId }])
                        setTimeout(() => {
                            chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                        }, 4000);
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else if (!retWhiteList[0].p2) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**Questão 2**\n\n> **O que significa RDM**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 120000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var p2 = collected.first().content;
                        client.statusWhiteList[interaction.channelId] = null
                        client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ p2: p2 }, { channel_id: interaction.channelId }])
                        setTimeout(() => {
                            chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                        }, 4000);
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else if (!retWhiteList[0].p3) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**Questão 3**\n\n> **O que significa VDM**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 120000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var p3 = collected.first().content;
                        client.statusWhiteList[interaction.channelId] = null
                        client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ p3: p3 }, { channel_id: interaction.channelId }])
                        setTimeout(() => {
                            chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                        }, 4000);
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else if (!retWhiteList[0].p4) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**Questão 4**\n\n> **O que é Combat-Logging**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 120000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var p4 = collected.first().content;
                        client.statusWhiteList[interaction.channelId] = null
                        client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ p4: p4 }, { channel_id: interaction.channelId }])
                        setTimeout(() => {
                            chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                        }, 4000);
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else if (!retWhiteList[0].p5) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**Questão 5**\n\n> **O que é Meta-Gaming?**❔\n\n• Você possui 2 minutoss para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 120000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var p5 = collected.first().content;
                        client.statusWhiteList[interaction.channelId] = null
                        client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ p5: p5 }, { channel_id: interaction.channelId }])
                        setTimeout(() => {
                            chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                        }, 4000);
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else if (!retWhiteList[0].p6) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**Questão 6**\n\n> **Se um bandido apontasse a arma na sua cabeça para te assaltar, o que você faria**❔\n\n• Você possui 2 minutoss para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 120000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var p6 = collected.first().content;
                        client.statusWhiteList[interaction.channelId] = null
                        client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ p6: p6 }, { channel_id: interaction.channelId }])
                        setTimeout(() => {
                            chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                        }, 4000);
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else if (!retWhiteList[0].p7) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**Questão 7**\n\n> **O que é Power-Gaming**❔\n\n• Você possui 2 minutoss para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 120000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var p7 = collected.first().content;
                        client.statusWhiteList[interaction.channelId] = null
                        client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ p7: p7 }, { channel_id: interaction.channelId }])
                        setTimeout(() => {
                            chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                        }, 4000);
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else if (!retWhiteList[0].p8) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**Questão 8**\n\n> **Caso você presencie uma situação de ANTI-RP, o que você faria**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 120000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var p8 = collected.first().content;
                        client.statusWhiteList[interaction.channelId] = null
                        client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ p8: p8 }, { channel_id: interaction.channelId }])
                        setTimeout(() => {
                            chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                        }, 4000);
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else if (!retWhiteList[0].p9) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**Questão 9**\n\n> **Você está em uma safezone e alguém lhe assalta, o que você faria**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 120000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var p9 = collected.first().content;
                        client.statusWhiteList[interaction.channelId] = null
                        client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ p9: p9 }, { channel_id: interaction.channelId }])
                        setTimeout(() => {
                            chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                        }, 4000);
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else if (!retWhiteList[0].p10) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**Questão 10**\n\n> **Você está andando pela rua. De repente, um bandido te assalta, você reage e é morto o quê você faria após isso**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 120000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var p10 = collected.first().content;
                        client.statusWhiteList[interaction.channelId] = null
                        client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ p10: p10 }, { channel_id: interaction.channelId }])
                        setTimeout(() => {
                            chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                        }, 4000);
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else if (!retWhiteList[0].p11) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**Questão 11**\n\n> **O que é Dark-RP**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 120000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var p11 = collected.first().content;
                        client.statusWhiteList[interaction.channelId] = null
                        client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ p11: p11 }, { channel_id: interaction.channelId }])
                        setTimeout(() => {
                            chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                        }, 4000);
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else if (!retWhiteList[0].history) {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, true)
                interaction.channel.send(client.embeds.allowlistEmbeds.allowlistQuestionEmbed(retWhiteList[0].user_id, { question: '**História**\n\n> **Conte nos um pouco sobre seu personagem**❔\n\n• Você possui 5 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a whitelist!' })).then(() => {
                    interaction.channel.awaitMessages(paramAwaitMessage(filter, 300000)).then(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        var history = collected.first().content;
                        client.statusWhiteList[interaction.channelId] = null
                        client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ history: history }, { channel_id: interaction.channelId }])
                        setTimeout(() => {
                            chan.send(client.embeds.questionsController.nextQuestion(collected.first().id))
                        }, 4000);
                    }).catch(collected => {
                        allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                        timeOutWl(interaction, client, retWhiteList[0].user_id)
                    });
                })
            } else {
                await chan.bulkDelete(99).then(messages => console.log(`Foram deletadas ${messages.size} mensagens do canal ${interaction.channelId} de WL`))
                allowSendPermissionUser(interaction, retWhiteList[0].user_id, false)
                let user = await client.users.fetch(retWhiteList[0].user_id);
                const canalRevisao = client.channels.cache.get(client.config.whiteListForm.canalRevisao)
                let embedfinal = new EmbedBuilder()
                    .setColor('#2f3136')
                    .setTitle('📋 Nova WHITELIST recebida! 📋')
                    .setDescription(`
                    **Membro:**
                    <@${retWhiteList[0].user_id}>

                    **Nome do Personagem / Steam HEX:**
                    \`${retWhiteList[0].nome}\`  \`${retWhiteList[0].hex}\`

                    > **1️. _O que significa amor a vida?_**
                    > ${retWhiteList[0].p1}

                    > **2. _O que significa RDM?_**
                    > ${retWhiteList[0].p2}

                    > **3. _O que significa VDM?_**
                    > ${retWhiteList[0].p3}

                    > **4. _O que é Combat-Logging?_**
                    > ${retWhiteList[0].p4}

                    > **5. _O que é Meta-Gaming?_**
                    > ${retWhiteList[0].p5}

                    > **6. _Se um bandido apontasse a arma na sua cabeça para te assaltar, o que você faria?_**
                    > ${retWhiteList[0].p6}

                    > **7. _O que é Power-Gaming?_**
                    > ${retWhiteList[0].p7}

                    > **8. _Caso você presencie uma situação de ANTI-RP, o que você faria?_**
                    > ${retWhiteList[0].p8}

                    > **9. _Você está em uma safezone e alguém lhe assalta, o que você faria?_**
                    > ${retWhiteList[0].p9}

                    > **1️0. _Você está andando pela rua. De repente, um bandido te assalta, você reage e é morto o quê você faria após isso?_**
                    > ${retWhiteList[0].p10}
                    
                    > **1️1. _O que é Dark-RP?_**
                    > ${retWhiteList[0].p11}

                    > **_História:_**
                    > ${retWhiteList[0].history}`)

                    .setTimestamp();
                if (user.avatar) {
                    embedfinal.setThumbnail(`${user.avatarURL()}`)
                }
                const row = new ActionRowBuilder()
                    .addComponents(
                        new ButtonBuilder()
                            .setCustomId('aprovacao-wl-form:aprovar:' + retWhiteList[0].user_id + ":" + retWhiteList[0].hex)
                            .setLabel('Aprovar')
                            .setStyle(ButtonStyle.Success)
                            .setEmoji('✅'),
                        new ButtonBuilder()
                            .setCustomId('aprovacao-wl-form:liberarEntrevista:' + retWhiteList[0].user_id + ":" + retWhiteList[0].hex)
                            .setLabel('Liberar entrevista')
                            .setStyle(ButtonStyle.Primary)
                            .setEmoji('🗨️'),
                        new ButtonBuilder()
                            .setCustomId('aprovacao-wl-form:reprovar:' + retWhiteList[0].user_id)
                            .setLabel('Reprovar')
                            .setStyle(ButtonStyle.Danger)
                            .setEmoji('⛔')
                    );
                canalRevisao.send({ embeds: [embedfinal], components: [row] })
                let embed1 = new EmbedBuilder()
                    .setColor('#32a834')
                    .setTitle('📋 Formulário Enviado! 📋')
                    .setDescription(`✅ Parabéns <@${retWhiteList[0].user_id}>\n > A sua ALLOWLIST foi enviada para nossa equipe e você receberá sua resposta em breve!\n\n > _Dica: Fique de olho nos canais: <#${client.config.whiteListForm.canalResultadoAprovacao}> & <#${client.config.whiteListForm.canalResultadoReprovacao}>_\n\n _Este canal será fechado em 20 Segundos!_`)
                    .setTimestamp()
                chan.send({ embeds: [embed1] })
                setTimeout(() => {
                    if (interaction.channel.deletable) {
                        interaction.channel.delete()
                    }
                }, 30000);
            }
        } else {
            return
        }
    }
}