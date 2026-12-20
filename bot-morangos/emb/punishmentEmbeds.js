const {
    EmbedBuilder,
    ActionRowBuilder,
    ButtonBuilder,
    SelectMenuBuilder,
} = require('discord.js')

module.exports = {
    name: "punishmentEmbeds",
    PunishedMember: (member, interaction, reason, days) => {
        const embed = new EmbedBuilder()
            .setColor('#dd2e44')
            .setTitle('🔴 Novo aviso para você')
            .setDescription(
                `**${
                    member.user.username
                }**, você recebeu uma punição! Estamos tristes que tenha chegado nessa situação, mas acreditamos que este é uma forma de aprender com o erro! \n\n **Motivo:** ${reason} \n**Responsável:** ${interaction.toString()} \n **Tempo:** ${days} Dias`
            )
            .setFooter('Sistema de punições de >>Cidade Astra<<')

        return { embeds: [embed] }
    },
    PunishFinished: (member) => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                `✅  **${member.user.username}**, sua punição foi finalizada, seu **banimento** temporário foi **removido** com sucesso. Esperamos que isto não aconteça novamente!`
            )
            .setFooter('Sistema de punições de >>Cidade Astra<<')

        return { embeds: [embed] }
    },
    PunishLog: (member, interaction, reason, date) => {
        const embed = new EmbedBuilder()
            .setColor('#dd2e44')
            .setTitle('🔴 Novo aviso para você')
            .setDescription(
                `**PUNIDO:** ${
                    member.user.username
                } \n **POR:** ${interaction.toString()} \n **MOTIVO:** ${reason} \n **TEMPO:** ${date}`
            )
            .setFooter('Sistema de punições de >>Cidade Astra<<')

        return { embeds: [embed] }
    },
}
