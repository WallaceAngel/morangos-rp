const {
    EmbedBuilder,
    ActionRowBuilder,
    ButtonBuilder,
    SelectMenuBuilder,
} = require('discord.js');

module.exports = {
    name: "ingameController",
    itemSend: (member, data) => {
        const embed = new EmbedBuilder()
            .setDescription(`
            📦 **ITEM ENVIADO**

            **ENVIADO PARA:**
            > <@${data.infoAccount.discord}>
            > **ID:** ${data.userInfos.id}
            > **Nome:** ${data.userInfos.name} ${data.userInfos.name2}

            **ENVIADO POR:**
            > <@${member}>

            **DROP:**
            > **Item:** ${data.item.name}
            > **Quant.:** ${data.amount}
            > **Tipo:** ${data.item.type}
            > **Peso:** ${data.item.weight} Kg

            `)
            .setTimestamp()
        return { embeds: [embed] };
    },
}