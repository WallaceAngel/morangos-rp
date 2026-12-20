const {
    EmbedBuilder,
    ActionRowBuilder,
    ButtonBuilder,
    SelectMenuBuilder,
    ButtonStyle
} = require('discord.js')

module.exports = {
    name: "allowlistEmbeds",
    welcomeMessageAllowlist: (interaction, disabledButtonInit = false) => {
        const embed = new EmbedBuilder()
            .setColor('2f3136')
            .setImage('https://imgur.com/nCeuA2i.png')
            .setDescription(
                `📄 **Sistema de Whitelist Morangos Roleplay**
                
                > Bem-vindo(a) ao nosso sistema de Whitelist, aqui você poderá começar seu processo de **ALLOWLIST**, mas antes deixa eu te passar algumas informações, dicas e sugetões.
                
                • Primeiramente antes de iniciar a **ALLOWLIST**, você deve fazer uma tentativa de entrada na cidade para que seja informado a sua Steam HEX.
                • Você terá **5 MINUTOS** para para iniciar a sua **ALLOWLIST**.
                • Cada pergunta tem seu prazo máximo para resposta. **Então FIQUE ATENTO**.
                • Não **ANEXE ARQUIVOS** ou **ENVIE LINKS** nas suas respostas, caso seja enviado sua ALLOWLIST será **CANCELADA** na mesma hora.
                • Essa é uma **ALLOWLIST PADRÃO** assim tendo uma prioridade de leitura **NORMAL**.
                • Ao terminio do preenchimento do formulário suas respostas serão enviadas para STAFF aprovar sua **ALLOWLIST**.
                
                Então é isso, boa sorte e responda com calma as perguntas!`
            )
        const actionRow = new ActionRowBuilder().addComponents(
            new ButtonBuilder()
                .setCustomId('iniciar-wl-form')
                .setLabel('Iniciar ALLOWLIST')
                .setStyle(ButtonStyle.Secondary)
                .setEmoji('📄')
                .setDisabled((disabledButtonInit) ? true : false),
            new ButtonBuilder()
                .setCustomId('close-wl-form:'+interaction.user.id)
                .setLabel('Fechar')
                .setStyle(ButtonStyle.Danger)
        )

        return {
            embeds: [embed],
            components: [actionRow],
        }
    },
    whiteListInit: () => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                '🗨️ Sua ALLOWLIST foi iniciada! Vamos lá.'
            )
        return { embeds: [embed] }
    },
    timeoutAllowlist: (client) => {
        const embed = new EmbedBuilder()
                    .setColor('#b63434')
                    .setTitle('🔔 **ALLOWLIST encerrada!**')
                    .setDescription(`> A sua **ALLOWLIST** foi encerrada por estourar o prazo limite de espera para iniciar o preenchimento.\n\n> Você pode voltar a preenchê-la acessando a sala de <#${client.config.whiteListForm.canalAbertura}>.`)
                    .setTimestamp()
        return { embeds: [embed] }
    },
    timeoutQuestionsWhiteList: (client) => {
        const embed = new EmbedBuilder()
                    .setColor('#b63434')
                    .setTitle('🔔 **ALLOWLIST encerrada!**')
                    .setDescription(`> A sua **ALLOWLIST** foi encerrada por estourar o tempo limite entre as respostas no momento do preenchimento.\n\n> Você pode voltar a preenchê-la acessando a sala de <#${client.config.whiteListForm.canalAbertura}>.`)
                    .setTimestamp()
        return { embeds: [embed] }
    },
    closeAlreadyOwnsHex: () => {
        const embed = new EmbedBuilder()
                    .setColor('#b63434')
                    .setTitle('🔔 **ALLOWLIST encerrada!**')
                    .setDescription(`> A sua **ALLOWLIST** foi encerrada por informar uma Steam HEX já liberada na cidade.\n\n> Você pode entrar em contado com a ADMINISTRAÇÃO via Ticket caso entender que essa HEX pertence a você.`)
                    .setTimestamp()
        return { embeds: [embed] }
    },
    formError: (err) => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                `🔔 **ERRO ALLOWLIST: **${err}! `
            )
        return { embeds: [embed] }
    },
    alreadyInicializedAllowlist: (interaction, channel) => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                `🔔  ${interaction.user.toString()} você já possui a sala ${channel.toString()} aguardando suas respostas!`
            )
        return { embeds: [embed] }
    },
    alreadyMadeAllowlist: (interaction, channel) => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                `🔔  ${interaction.user.toString()} você já fez sua whitelist, entrarei em contato quando o resultado estiver disponível!`
            )
        return { embeds: [embed] }
    },
    giftcodeQuestionAllowlist: (interaction) => {
        const embed = new EmbedBuilder()
            .setTitle('> **Digite o código de ativação: **')
            .setColor('#2f3136')
            .setFooter('Você tem 5 minutos para responder a esta pergunta.')
        return { content: `<@${interaction.member.user.id}>`, embeds: [embed] }
    },
    giftCodeEmbed: (code) => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                `> ** NOVO GIFTCODE GERADO! ** \n Este código deverá ser usado no canal de whitelist podendo ser utilizado somente uma vez e por uma única pessoa. \n \`\`\`${code}\`\`\` `
            )

        return {
            embeds: [embed],
            ephemeral: true,
        }
    },
    giftCodeListEmbed: (code) => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(`> **Lista de codigos não utilizados** `)
            .setFields(
                code.map((c) => {
                    return {
                        name: c._id,
                        value: c.createdAt.toLocaleString(),
                        inline: false,
                    }
                })
            )

        return {
            embeds: [embed],
            ephemeral: true,
        }
    },
    errorGiftCode: () => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                `🔔  Este código não foi encontrado ou já foi utilizado.`
            )

        return { embeds: [embed] }
    },
    allowlistQuestionEmbed: (member, question) => {
        const embed = new EmbedBuilder()
            .setDescription(question.question)
            .setColor('#2f3136')
            .setTimestamp()

        if (question.options) {
            const actionRow = new ActionRowBuilder().addComponents(
                new SelectMenuBuilder(question)
            )

            return {
                content: `<@${member}>`,
                embeds: [embed],
                components: [actionRow],
            }
        } else {
            return {
                content: `<@${member}>`,
                embeds: [embed],
            }
        }
    },
    confirmSendAllowlist: (member) => {
        const embed = new EmbedBuilder()
            .setDescription(
                '```ATENÇÃO NESTA ETAPA!``` \n Você tem **certeza** que deseja enviar sua whitelist? '
            )
            .setColor('#2f3136')

        const actionRow = new ActionRowBuilder().addComponents(
            new ButtonBuilder()
                .setCustomId('confirmSendAllowlist')
                .setStyle(ButtonStyle.Success)
                .setLabel('SIM'),
            new ButtonBuilder()
                .setCustomId('denySendAllowlist')
                .setStyle(ButtonStyle.Danger)
                .setLabel('NÃO')
        )

        return { content: `<@${member}>`, embeds: [embed], components: [actionRow] }
    },
    sentedAllowlist: () => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                ` > **LEIA ATENTAMENTE!** \n Parabéns, você concluiu sua whitelist, fique tranquilo, **o resultado será enviado para seu privado. Lembre-se de ativar as mensagens diretas deste servidor** para que eu possa enviar o resultado.`
            )
            .setImage('https://imgur.com/nCeuA2i.png')

        return { embeds: [embed] }
    },
    allowlistApprovedMember: (memberPendingApprove) => {
        const embed = new EmbedBuilder().setColor('#2f3136').setDescription(
            `🔔 **VOCÊ FOI APROVADO(A)!** \n Parabéns ${memberPendingApprove}, você foi **aprovado(a)** em nossa whitelist!\n \n Fique **atento** nos horários de **entrevistas** ou nos **anúncios da staff**.`
            )
        return { embeds: [embed] }
    },
    allowlistApprovedChannel: (memberPendingApprove) => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setTitle('✅ **ALLOWLIST APROVADA**')
            .setDescription(
                `A **whitelist** de <@${memberPendingApprove}> foi **aprovada**.`
            )
            .setTimestamp()
        return { embeds: [embed], components: [] }
    },
    allowlistReprovedMember: (memberPendingDisapprove, staffMember) => {
        const embed = new EmbedBuilder()
            .setColor('#b63434')
            .setDescription(
                `🔔  **VOCÊ FOI REPROVADO.** \n Sinto muito ${memberPendingDisapprove}, sua whitelist foi **reprovada**. Infelizmente **não atendeu a um ou mais requisitos**, mas fique a vontade para **tentar novamente**! \n\n Duvidas, entre em contato com o membro responsável pela sua avaliação: ${staffMember}`
            )
        return { embeds: [embed] }
    },
    allowlistReprovedChannel: (memberPendingDisapprove) => {
        const embed = new EmbedBuilder()
            .setColor('#b63434')
            .setTitle('❌ **ALLOWLIST REPROVADA**')
            .setDescription(
                `A **whitelist** de <@${memberPendingDisapprove}> foi **reprovada**.`
            )
            .setTimestamp()
        return { embeds: [embed], components: [] }
    },
    allowlistListReadFinished: () => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription('🔔 Todas as ALOOWLISTS foram lidas! ')
        return { embeds: [embed] }
    },
    allowlistErrorFounded: (err) => {
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setTitle('❌ **ERRO**')
            .setDescription(err)
            .setTimestamp()
        return { embeds: [embed], components: [] }
    },
}
