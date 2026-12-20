const { join } = require('path')
const {
    EmbedBuilder,
    ActionRowBuilder,
    ButtonBuilder,
    SelectMenuBuilder,
    ButtonStyle
} = require('discord.js')

module.exports = {
    name: "ticketEmbeds",
    ticketReady: (client) => {
        const embed = new EmbedBuilder()
        .setColor('2f3136')
        .setAuthor({ name: '🎫 Abertura de TICKET', url: client.user.avatarURL()})
        .setDescription('Não hesite em abrir um, tickets são atendimentos ou solicitações abertas pelos cidadões que auxiliam no registro de informações, na categorização, na priorização e na organização do atendimento.\n\n```INFORMAÇÕES SOBRE OS TICKETS:```\n• A partir do momento de abertura de um novo ticket temos um prazo de 72 horas para resposta.\n• Em caso de denuncias deverá ser enviado: IDs dos envolvidos, provas (Links ou imagens) e contexto do ocorrido.\n• **É TERMINANTEMENTE PROIBIDO COMENTAR** sobre assuntos tratados em tickets ou suporte dentro do roleplay.\n• Cada categoria sobre dúvidas, financeiro e suporte devem ser **tratados em tickets separados.**\n\n```ESCOLHA UMA CATEGORIA PARA INICIAR O ATENDIMENTO:```\n• ❔ **Dúvidas:** Relacionado a dúvidas.\n• 🛒 **Financeiro:** Relacionado a compras de produtos e serviços.\n• 👨‍💻 **Suporte:** Esta categoria deve ser também utilizada para relatar bugs e melhorias.')
        .setFooter({ text: client.config.footerText, iconURL: client.user.avatarURL()})
        const actionRow = new ActionRowBuilder()
        .addComponents(
            new SelectMenuBuilder()
          .setCustomId('open-ticket')
          .setPlaceholder('Selecione um assunto para a abertura do ticket:')
          .addOptions([{
            label: 'Financeiro',
            description: 'Compras e pagamentos.',
            value: 'Financeiro',
            emoji: { name: '🛒' },
            ephemeral: true
          },
          {
            label: 'Dúvidas',
            description: 'Dúvidas relacionadas a produtos e serviços.',
            value: 'Dúvidas',
            emoji: { name: '❔' },
            ephemeral: true
          },
          {
            label: 'Suporte',
            description: 'Denúncias, perdas por bugs, dúvidas e contato geral.',
            value: 'Suporte',
            emoji: { name: '👨‍💻' },
            ephemeral: true
          }
        ]),
        );
        return { embeds: [embed], components: [actionRow] }
    },
    alreadyHaveTicketOpen: () => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setTitle('Nova mensagem para você!')
            .setDescription(
                'Você já possui um ticket aberto com esse tema, finalize um para iniciar outro.'
            )
            .setFooter({ text: 'Sistema de Ticket de Astra' })

        return { embeds: [embed] }
    },
    questionOfDescription: (interaction) => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                `> 🗨️ **Lamar:**\n > Olá ${interaction.user.toString()}, estamos prestes a abrir o seu ticket, antes preciso que me __**informe sobre qual assunto será tratado**__.`
            )
            .setFooter({ text: 'Sistema de Ticket de Astra' })

        return { embeds: [embed] }
    },
    ticketCreated: (interaction, description, configs) => {
        const actionRow = new ActionRowBuilder().addComponents(
            new ButtonBuilder()
                .setStyle(ButtonStyle.Danger)
                .setCustomId('closeTicket')
                .setLabel('Finalizar')
        )

        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                `> 🗨️ **Lamar:**\n > Certo${interaction.user.toString()}, seu ticket foi aberto, em breve um membro da nossa equipe <@&${
                    interaction.values.includes('financeTicket')
                        ? configs.roles.finance
                        : configs.roles.support
                }> entrara em contato!.`
            )
            .setFooter({ text: 'Sistema de Ticket de Astra' })

        return {
            embeds: [embed],
            content: `**Autor:** ${interaction.user.toString()}\n**Categoria:** <@&${
                interaction.values.includes('financeTicket')
                    ? configs.roles.finance
                    : configs.roles.support
            }>\n**Descrição:** \` ${description} \` `,
            components: [actionRow],
        }
    },
    notHavePermission: () => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                `🔔  Somente o membro da equipe responsável pelo ticket pode fechá-lo, caso já tenha sido resolvido, solicitar que o mesmo feche o ticket.`
            )

        return { embeds: [embed] }
    },
    ticketClosed: (interaction) => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                `\`\`\` 🔔 TICKET ENCERRADO \`\`\` \n Este **ticket** foi considerado **encerrado** por ter sido resolvido, **caso** ainda **haja** alguma **dúvida** sobre o assunto, **abrir um novo ticket.**\n\n Encerrado por: ${interaction.member.toString()}`
            )
            .setFooter({ text: 'Este canal será deletado em 1 minuto.' })

        return { embeds: [embed], components: [] }
    },
    closeTicketLogs: (interaction) => {
        const dateNow = new Date().toString()
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                `> ** [TICKET]** REGISTRO DE MENSAGEM \n **Ticket:** ${
                    interaction.channel.name
                } \n**Finalizado por: ** ${interaction.user.toString()} \n **Data: ** ${dateNow}`
            )
        const path = join(process.cwd(), `/util/logs/log.txt`)
        console.log(path)
        return {
            embeds: [embed],
            files: [path],
        }
    },
}
