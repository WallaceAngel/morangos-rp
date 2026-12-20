const {
    EmbedBuilder,
    ActionRowBuilder,
    ButtonBuilder,
    SelectMenuBuilder,
} = require('discord.js')

module.exports = {
    name: "intimateEmbeds",
    IntimatedMember: (member, interaction, date) => {
        const embed = new EmbedBuilder()
            .setColor('#0074ba')
            .setTitle('🔵 Nova intimação para você')
            .setDescription(
                `**${
                    member.user.username
                }**, você está sendo convidado para participar de uma reunião com a equipe de administração e moderação de >>Cidade Astra<<. Favor entrar em contato com **${interaction.toString()}** até **${date}**, caso **contrário** você recebera sua **punição sem direito a contestação**.`
            )
            .setFooter('Sistema de punições de Reliquia Rolepaly')

        return { embeds: [embed] }
    },
    IntimatedLog: (member, interaction, date) => {
        const embed = new EmbedBuilder()
            .setColor('#0074ba')
            .setTitle('Nova intimação criada')
            .setDescription(
                `INTIMADO: **${
                    member.user.username
                }**\n POR: **${interaction.toString()}** \n DATA LIMITE: **${date}**`
            )
            .setFooter('Sistema de punições de >>Cidade Astra<<')

        return { embeds: [embed] }
    },
}
