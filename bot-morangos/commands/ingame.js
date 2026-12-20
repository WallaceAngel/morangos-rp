const {
    EmbedBuilder,
    ActionRowBuilder,
    ButtonBuilder,
    SelectMenuBuilder,
    ButtonStyle,
    ChannelType,
    PermissionsBitField,
    SlashCommandBuilder,
    PermissionFlagsBits
} = require('discord.js')
const fetch = require("node-fetch");
const token = "REPLACE_ME"
const host = "http://localhost:5000/vRPcreative"
module.exports = {
    data: new SlashCommandBuilder()
        .setName('ingame')
        .setDescription('Comandos in-game.')
        .setDMPermission(false)
        .setDefaultMemberPermissions(PermissionFlagsBits.UseApplicationCommands)
        //COMANDO ITEM
        .addSubcommand(subcommand =>
            subcommand
                .setName('item')
                .setDescription('Dar itens a um player.')
                .addIntegerOption(option =>
                    option.setName('id')
                        .setDescription('ID do Player a ser DROPADO o item.')
                        .setRequired(true)
                )
                .addStringOption(option =>
                    option.setName('item')
                        .setDescription('Nome do item.')
                        .setRequired(true)
                )
                .addIntegerOption(option =>
                    option.setName('quant')
                        .setDescription('Quantidade.')
                        .setRequired(true)
                )
        )
        //COMANDO INVENTARIO
        .addSubcommand(subcommand =>
            subcommand
                .setName('inventario')
                .setDescription('Retorna os itens no inventário de um player.')
                .addIntegerOption(option =>
                    option.setName('id')
                        .setDescription('ID do Player.')
                        .setRequired(true)
                )
        )
        //COMANDO TAMANHO MOCHILA
        .addSubcommand(subcommand =>
            subcommand
                .setName('mochila')
                .setDescription('Retorna a capacidade da mochila de um player.')
                .addIntegerOption(option =>
                    option.setName('id')
                        .setDescription('ID do Player.')
                        .setRequired(true)
                )
        )
        //COMANDO QUANT. DE GEMAS
        .addSubcommand(subcommand =>
            subcommand
                .setName('gems')
                .setDescription('Retorna a quant. Gemas de conta.')
                .addUserOption(option =>
                    option.setName('membro')
                        .setDescription('Membro.')
                        .setRequired(true)
                )
        )
        //COMANDO ADICIONA GEMAS
        .addSubcommand(subcommand =>
            subcommand
                .setName('addgems')
                .setDescription('Adiciona Gemas a uma conta.')
                .addUserOption(option =>
                    option.setName('membro')
                        .setDescription('Membro.')
                        .setRequired(true)
                )
                .addIntegerOption(option =>
                    option.setName('quant')
                        .setDescription('Quantidade.')
                        .setRequired(true)
                )
        )
        //COMANDO REMOVE GEMAS
        .addSubcommand(subcommand =>
            subcommand
                .setName('delgems')
                .setDescription('Remove Gemas de uma conta.')
                .addUserOption(option =>
                    option.setName('membro')
                        .setDescription('Membro.')
                        .setRequired(true)
                )
                .addIntegerOption(option =>
                    option.setName('quant')
                        .setDescription('Quantidade.')
                        .setRequired(true)
                )
        )
        //COMANDO RETORNA DINHEIRO
        .addSubcommand(subcommand =>
            subcommand
                .setName('bank')
                .setDescription('Retorna saldo bancário.')
                .addIntegerOption(option =>
                    option.setName('id')
                        .setDescription('ID do Player.')
                        .setRequired(true)
                )
        )
        //COMANDO ADICIONA DINHEIRO
        .addSubcommand(subcommand =>
            subcommand
                .setName('addbank')
                .setDescription('Adiciona um valor para conta bancária com dinheiro público.')
                .addIntegerOption(option =>
                    option.setName('id')
                        .setDescription('ID do Player.')
                        .setRequired(true)
                )
                .addIntegerOption(option =>
                    option.setName('valor')
                        .setDescription('Valor.')
                        .setRequired(true)
                )
        )
        //COMANDO REMOVE DINHEIRO
        .addSubcommand(subcommand =>
            subcommand
                .setName('delbank')
                .setDescription('Remove um valor para conta bancária.')
                .addIntegerOption(option =>
                    option.setName('id')
                        .setDescription('ID do Player.')
                        .setRequired(true)
                )
                .addIntegerOption(option =>
                    option.setName('valor')
                        .setDescription('Valor.')
                        .setRequired(true)
                )
        )
        //COMANDO MULTAS
        .addSubcommand(subcommand =>
            subcommand
                .setName('multas')
                .setDescription('Remove um valor para conta bancária.')
                .addIntegerOption(option =>
                    option.setName('id')
                        .setDescription('ID do Player.')
                        .setRequired(true)
                )
        )
        //COMANDO ADICIONA MULTAS
        .addSubcommand(subcommand =>
            subcommand
                .setName('multar')
                .setDescription('Remove um valor para conta bancária.')
                .addIntegerOption(option =>
                    option.setName('id')
                        .setDescription('ID do Player.')
                        .setRequired(true)
                )
                .addIntegerOption(option =>
                    option.setName('valor')
                        .setDescription('Valor.')
                        .setRequired(true)
                )                
                .addStringOption(option =>
                    option.setName('motivo')
                        .setDescription('Motivo.')
                        .setRequired(true)
                )
        )
        //COMANDO REMOVE MULTAS
        .addSubcommand(subcommand =>
            subcommand
                .setName('pagarmulta')
                .setDescription('Paga um valor de multa com dinheiro público.')
                .addIntegerOption(option =>
                    option.setName('id')
                        .setDescription('ID do Player.')
                        .setRequired(true)
                )
                .addIntegerOption(option =>
                    option.setName('valor')
                        .setDescription('Valor.')
                        .setRequired(true)
                )                                
                .addStringOption(option =>
                    option.setName('motivo')
                        .setDescription('Motivo.')
                )
        ),
    async execute(interaction, client) {
        if (interaction.guild.id != client.config.serverId) return;
        if (!interaction.member.roles.cache.find(role => role.id === client.config.integracaoBaseFX.ingame)) {
            return interaction.reply({
              content: 'Você não tem permissão para usar este comando!',
              ephemeral: true
            });
          };
        //COMANDO ITEM
        if (interaction.options.getSubcommand() === "item") {
            const response = await fetch(host, {
                method: 'post',
                body: JSON.stringify(
                    {
                        "token": token,
                        "event": {
                            "name": "giveItem",
                            "userId": interaction.options.getInteger('id'),
                            "indexItem": interaction.options.getString('item'),
                            "amount": interaction.options.getInteger('quant')
                        }
                    }
                ),
                headers: { 'Content-Type': 'application/json' }
            })
            const data = await response.json().then();
            if (response.status == 200) {
                if (!data.error) {
                    interaction.reply(client.embeds.ingameController.itemSend(interaction.member.id, data))
                } else {
                    interaction.reply({ content: `⛔ ${data.msg}`, ephemeral: true })
                }
            } else {
                interaction.reply({ content: "Servidor **Offline**.", ephemeral: true })
            }
        }
        //COMANDO INVENTARIO
        if (interaction.options.getSubcommand() === "inventario") {
            const response = await fetch(host, {
                method: 'post',
                body: JSON.stringify(
                    {
                        "token": token,
                        "event": {
                            "name": "inventory",
                            "userId": interaction.options.getInteger('id'),
                        }
                    }
                ),
                headers: { 'Content-Type': 'application/json' }
            })
            const data = await response.json().then();
            if (response.status == 200) {
                if (!data.error) {
                    let string = ''
                    for (let elem of Object.entries(data.myInventory)) {
                        string = string.concat('', `\n > [${elem[1].slot}] ${elem[1].amount}x ${elem[1].name}`)
                    }
                    let embed = new EmbedBuilder()
                        .setDescription(`
                🎒 **MOCHILA**

                _⚖️ ${data.inventoryWeight.toFixed(3)} / ${data.getBackpack} KG(s)_

                > <@${data.infoAccount.discord}>
                > **ID:** ${data.userInfos.id}
                > **Nome:** ${data.userInfos.name} ${data.userInfos.name2}
                
                **ITENS:**${string}
                `);
                    embed.setTimestamp()
                    interaction.reply({ embeds: [embed] })
                } else {
                    interaction.reply({ content: `⛔ ${data.msg}`, ephemeral: true })
                }
            } else {
                interaction.reply({ content: "⛔ Servidor **Offline**.", ephemeral: true })
            }
        }
        //COMANDO MOCHILA
        if (interaction.options.getSubcommand() === "mochila") {
            const response = await fetch(host, {
                method: 'post',
                body: JSON.stringify(
                    {
                        "token": token,
                        "event": {
                            "name": "getBackpack",
                            "userId": interaction.options.getInteger('id'),
                        }
                    }
                ),
                headers: { 'Content-Type': 'application/json' }
            })
            const data = await response.json().then();
            if (response.status == 200) {
                if (!data.error) {
                    let embed = new EmbedBuilder()
                        .setDescription(`
                🎒 **MOCHILA**

                _⚖️ ${data.inventoryWeight.toFixed(3)} / ${data.getBackpack} KG(s)_

                **DE:**
                > <@${data.infoAccount.discord}>
                > **ID:** ${data.userInfos.id}
                > **Nome:** ${data.userInfos.name} ${data.userInfos.name2}
                `);
                    embed.setTimestamp()
                    interaction.reply({ embeds: [embed] })
                } else {
                    interaction.reply({ content: `⛔ ${data.msg}`, ephemeral: true })
                }
            } else {
                interaction.reply({ content: "⛔ Servidor **Offline**.", ephemeral: true })
            }
        }
        //COMANDO GEMAS
        if (interaction.options.getSubcommand() === "gems") {
            const response = await fetch(host, {
                method: 'post',
                body: JSON.stringify(
                    {
                        "token": token,
                        "event": {
                            "name": "gems",
                            "discord": interaction.options.getUser('membro').id,
                        }
                    }
                ),
                headers: { 'Content-Type': 'application/json' }
            })
            const data = await response.json().then();
            if (response.status == 200) {
                if (!data.error) {
                    let embed = new EmbedBuilder()
                        .setDescription(`
                💎 **GEMAS**

                **${data.infoAccount.gems}** Gema(s)

                **DE:**
                > <@${data.infoAccount.discord}>
                `);
                    embed.setTimestamp()
                    interaction.reply({ embeds: [embed] })
                } else {
                    interaction.reply({ content: `⛔ ${data.msg}`, ephemeral: true })
                }
            } else {
                interaction.reply({ content: "⛔ Servidor **Offline**.", ephemeral: true })
            }
        }
        //COMANDO ADDGEMAS
        if (interaction.options.getSubcommand() === "addgems") {
            const response = await fetch(host, {
                method: 'post',
                body: JSON.stringify(
                    {
                        "token": token,
                        "event": {
                            "name": "addgems",
                            "discord": interaction.options.getUser('membro').id,
                            "amount": interaction.options.getInteger('quant')
                        }
                    }
                ),
                headers: { 'Content-Type': 'application/json' }
            })
            const data = await response.json().then();
            console.log(data)
            if (response.status == 200) {
                if (!data.error) {
                    let embed = new EmbedBuilder()
                        .setDescription(`
                💎 **GEMAS**

                Transferido **${interaction.options.getInteger('quant')}** Gema(s).

                **PARA:**
                > <@${data.infoAccount.discord}>
                > **Gemas.:** ${data.infoAccount.gems}
                `);
                    embed.setTimestamp()
                    interaction.reply({ embeds: [embed] })
                } else {
                    interaction.reply({ content: `⛔ ${data.msg}`, ephemeral: true })
                }
            } else {
                interaction.reply({ content: "⛔ Servidor **Offline**.", ephemeral: true })
            }
        }
        //COMANDO DELGEMAS
        if (interaction.options.getSubcommand() === "delgems") {
            const response = await fetch(host, {
                method: 'post',
                body: JSON.stringify(
                    {
                        "token": token,
                        "event": {
                            "name": "delgems",
                            "discord": interaction.options.getUser('membro').id,
                            "amount": interaction.options.getInteger('quant')
                        }
                    }
                ),
                headers: { 'Content-Type': 'application/json' }
            })
            const data = await response.json().then();
            if (response.status == 200) {
                if (!data.error) {
                    let embed = new EmbedBuilder()
                        .setDescription(`
                💎 **GEMAS**

                Retirado **${interaction.options.getInteger('quant')}** Gema(s).

                **DE:**
                > <@${data.infoAccount.discord}>
                > **Gemas.:** ${data.infoAccount.gems}
                `);
                    embed.setTimestamp()
                    interaction.reply({ embeds: [embed] })
                } else {
                    interaction.reply({ content: `⛔ ${data.msg}`, ephemeral: true })
                }
            } else {
                interaction.reply({ content: "⛔ Servidor **Offline**.", ephemeral: true })
            }
        }
        //COMANDO BANCO
        if (interaction.options.getSubcommand() === "bank") {
            const response = await fetch(host, {
                method: 'post',
                body: JSON.stringify(
                    {
                        "token": token,
                        "event": {
                            "name": "bank",
                            "userId": interaction.options.getInteger('id'),
                        }
                    }
                ),
                headers: { 'Content-Type': 'application/json' }
            })
            const data = await response.json().then();
            if (response.status == 200) {
                if (!data.error) {
                    let embed = new EmbedBuilder()
                        .setDescription(`
                🏦 **BANCO**

                **DE:**
                > <@${data.infoAccount.discord}>
                > **ID:** ${data.userInfos.id}
                > **Nome:** ${data.userInfos.name} ${data.userInfos.name2}
                > **Conta Banc.:** ${data.getBank},00
                `);
                    embed.setTimestamp()
                    interaction.reply({ embeds: [embed] })
                } else {
                    interaction.reply({ content: `⛔ ${data.msg}`, ephemeral: true })
                }
            } else {
                interaction.reply({ content: "⛔ Servidor **Offline**.", ephemeral: true })
            }
        }
        //COMANDO ADDBANK
        if (interaction.options.getSubcommand() === "addbank") {
            const response = await fetch(host, {
                method: 'post',
                body: JSON.stringify(
                    {
                        "token": token,
                        "event": {
                            "name": "addbank",
                            "userId": interaction.options.getInteger('id'),
                            "amount": interaction.options.getInteger('valor'),
                        }
                    }
                ),
                headers: { 'Content-Type': 'application/json' }
            })
            const data = await response.json().then();
            if (response.status == 200) {
                if (!data.error) {
                    let embed = new EmbedBuilder()
                        .setDescription(`
                🏦 **BANCO**

                Transferido **$ ${interaction.options.getInteger('valor')},00** dos cofres públicos.

                **PARA:**
                > <@${data.infoAccount.discord}>
                > **ID:** ${data.userInfos.id}
                > **Nome:** ${data.userInfos.name} ${data.userInfos.name2}
                > **Conta Banc.:** ${data.getBank},00
                `);
                    embed.setTimestamp()
                    interaction.reply({ embeds: [embed] })
                } else {
                    interaction.reply({ content: `⛔ ${data.msg}`, ephemeral: true })
                }
            } else {
                interaction.reply({ content: "⛔ Servidor **Offline**.", ephemeral: true })
            }
        }
        //COMANDO DELBANK
        if (interaction.options.getSubcommand() === "delbank") {
            const response = await fetch(host, {
                method: 'post',
                body: JSON.stringify(
                    {
                        "token": token,
                        "event": {
                            "name": "delbank",
                            "userId": interaction.options.getInteger('id'),
                            "amount": interaction.options.getInteger('valor'),
                        }
                    }
                ),
                headers: { 'Content-Type': 'application/json' }
            })
            const data = await response.json().then();
            if (response.status == 200) {
                if (!data.error) {
                    let embed = new EmbedBuilder()
                        .setDescription(`
                🏦 **BANCO**

                Retido **$ ${interaction.options.getInteger('valor')},00** para os cofres públicos.

                **DE:**
                > <@${data.infoAccount.discord}>
                > **ID:** ${data.userInfos.id}
                > **Nome:** ${data.userInfos.name} ${data.userInfos.name2}
                > **Conta Banc.:** ${data.getBank},00
                `);
                    embed.setTimestamp()
                    interaction.reply({ embeds: [embed] })
                } else {
                    interaction.reply({ content: `⛔ ${data.msg}`, ephemeral: true })
                }
            } else {
                interaction.reply({ content: "⛔ Servidor **Offline**.", ephemeral: true })
            }
        }

                //COMANDO MULTAS
                if (interaction.options.getSubcommand() === "multas") {
                    const response = await fetch(host, {
                        method: 'post',
                        body: JSON.stringify(
                            {
                                "token": token,
                                "event": {
                                    "name": "fines",
                                    "userId": interaction.options.getInteger('id'),
                                }
                            }
                        ),
                        headers: { 'Content-Type': 'application/json' }
                    })
                    const data = await response.json().then();
                    if (response.status == 200) {
                        if (!data.error) {
                            let embed = new EmbedBuilder()
                                .setDescription(`
                        📋 **MULTAS**
        
                        **DE:**
                        > <@${data.infoAccount.discord}>
                        > **ID:** ${data.userInfos.id}
                        > **Nome:** ${data.userInfos.name} ${data.userInfos.name2}
                        > **Multas.:** ${data.userInfos.fines},00
                        `);
                            embed.setTimestamp()
                            interaction.reply({ embeds: [embed] })
                        } else {
                            interaction.reply({ content: `⛔ ${data.msg}`, ephemeral: true })
                        }
                    } else {
                        interaction.reply({ content: "⛔ Servidor **Offline**.", ephemeral: true })
                    }
                }
                //COMANDO MULTAR
                if (interaction.options.getSubcommand() === "multar") {
                    const response = await fetch(host, {
                        method: 'post',
                        body: JSON.stringify(
                            {
                                "token": token,
                                "event": {
                                    "name": "addfines",
                                    "userId": interaction.options.getInteger('id'),
                                    "amount": interaction.options.getInteger('valor'),
                                }
                            }
                        ),
                        headers: { 'Content-Type': 'application/json' }
                    })
                    const data = await response.json().then();
                    if (response.status == 200) {
                        if (!data.error) {
                            let embed = new EmbedBuilder()
                                .setDescription(`
                        📋 **MULTAS**
        
                        Multa de **$ ${interaction.options.getInteger('valor')},00** aplicada.
        
                        **PARA:**
                        > <@${data.infoAccount.discord}>
                        > **ID:** ${data.userInfos.id}
                        > **Nome:** ${data.userInfos.name} ${data.userInfos.name2}
                        > **Multas.:** ${data.userInfos.fines},00
                        `);
                            embed.setTimestamp()
                            interaction.reply({ embeds: [embed] })
                        } else {
                            interaction.reply({ content: `⛔ ${data.msg}`, ephemeral: true })
                        }
                    } else {
                        interaction.reply({ content: "⛔ Servidor **Offline**.", ephemeral: true })
                    }
                }
                //COMANDO PAGARMULTA
                if (interaction.options.getSubcommand() === "pagarmulta") {
                    const response = await fetch(host, {
                        method: 'post',
                        body: JSON.stringify(
                            {
                                "token": token,
                                "event": {
                                    "name": "delfines",
                                    "userId": interaction.options.getInteger('id'),
                                    "amount": interaction.options.getInteger('valor'),
                                }
                            }
                        ),
                        headers: { 'Content-Type': 'application/json' }
                    })
                    const data = await response.json().then();
                    if (response.status == 200) {
                        if (!data.error) {
                            let embed = new EmbedBuilder()
                                .setDescription(`
                        📋 **MULTAS**
        
                        Pagamento de **$ ${interaction.options.getInteger('valor')},00** em multas com os cofres públicos.
        
                        **DE:**
                        > <@${data.infoAccount.discord}>
                        > **ID:** ${data.userInfos.id}
                        > **Nome:** ${data.userInfos.name} ${data.userInfos.name2}
                        > **Multas.:** ${data.userInfos.fines},00
                        `);
                            embed.setTimestamp()
                            interaction.reply({ embeds: [embed] })
                        } else {
                            interaction.reply({ content: `⛔ ${data.msg}`, ephemeral: true })
                        }
                    } else {
                        interaction.reply({ content: "⛔ Servidor **Offline**.", ephemeral: true })
                    }
                }
    }
}