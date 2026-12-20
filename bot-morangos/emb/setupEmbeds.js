const {
    EmbedBuilder,
    ActionRowBuilder,
    ButtonBuilder,
    SelectMenuBuilder,
    ButtonStyle
} = require('discord.js')

module.exports = {
    name: "setupEmbeds",
    AllowlistSetupMessage: () => {
        const actionRow = new ActionRowBuilder().addComponents(
            new SelectMenuBuilder()
                .setCustomId('allowlistSelectType')
                .setPlaceholder('Selecione o tipo de whitelist')
                .setMaxValues(1)
                .setMinValues(1)
                // .setDisabled(true) //COMENTAR AQUI QUANDO ABRIR A WHITELIST
                .setOptions([
                    {
                        label: 'Whitelist Padrão',
                        description: 'Enviar uma Whitelist Normal.',
                        value: 'allowlistNormal',
                        emoji: '📄',
                    },
                    {
                        label: 'Whitelist Codiguin',
                        description: 'Enviar uma Whitelist Codiguin',
                        value: 'allowlistGiftCode',
                        emoji: '🎫',
                    },
                ])
        )
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                '> **LEIA ATENTAMENTE ANTES DE COMEÇAR!**\n \n```WHITELIST PADRÃO``` Nossa **Whitelist Padrão** você pode fazer a qualquer momento e terá seu resultado enviado pelo seu **PRIVADO** assim que lida e avaliada.\n \n ```WHITELIST CODIGUIN``` Alguns de nossos **PARCEIROS** estarão distribuindo alguns codiguins para vocês obterem essa **WHITELIST** que é lida mais rapidamente, dando assim uma certa prioridade para leitura de sua **WHITELIST**.\n \n > `ATENÇÃO PARA QUEM FOR USAR CODIGUIN!`\n Se você usar o codiguin e sua **WHITELIST** fechar pela demora do envio de resposta, você perderá o codiguin e só poderá enviar uma **Whitelist Padrão**.'
            )
            // '> **LEIA ATENTAMENTE ANTES DE COMEÇAR!**\n \n```WHITELIST PADRÃO``` Nossa **Whitelist Padrão** você pode fazer a qualquer momento e terá seu resultado enviado pelo seu **PRIVADO** assim que lida e avaliada.\n \n ```WHITELIST CODIGUIN``` Alguns de nossos **PARCEIROS** estarão distribuindo alguns codiguins para vocês obterem essa **WHITELIST** que é lida mais rapidamente, dando assim uma certa prioridade para leitura de sua **WHITELIST**.\n \n > `ATENÇÃO PARA QUEM FOR USAR CODIGUIN!`\n Se você usar o codiguin e sua **WHITELIST** fechar pela demora do envio de resposta, você perderá o codiguin e só poderá enviar uma **Whitelist Padrão**.\n \n > `❗ MUITA ATENÇÃO ❗`\n Prepare sua história para ter **no máximo 1023 CARACTERES**, `NÃO É PERMITIDO` o envio de ARQUIVOS nas respostas da sua **WHITELIST** caso seja enviado a **WHITELIST** é cancelada na **HORA** e se for **CODIGUIN** será **CANCELADO** junto.'

            .setImage('https://i.imgur.com/92G6jzr.png')
            .setFooter('Astra | 📄 Sistema de Whitelist')

        return { embeds: [embed], components: [actionRow]}
    },

    informationMessage: () => {
        const actionRowOne = new ActionRowBuilder().addComponents(
            new ButtonBuilder()
                .setStyle(ButtonStyle.Link)
                .setLabel('Regras')
                .setURL(
                    'https://docs.google.com/document/d/1h3eOoRHAt-K0LfNDp2CRbNwlzElYmE_MlpvDse4FTv4/edit?usp=sharing'
                )
                .setEmoji('📃')
                .setDisabled(false),
            new ButtonBuilder()
                .setStyle(ButtonStyle.Link)
                .setLabel('Instagram')
                .setURL('https://www.instagram.com/astracity_roleplay')
                .setEmoji('940382026530430986')
                .setDisabled(false),
            new ButtonBuilder()
                .setStyle(ButtonStyle.Link)
                .setLabel('Twitter')
                .setURL('https://www.instagram.com/astracity_roleplay')
                .setEmoji('940382025142136872')
                .setDisabled(false),
            new ButtonBuilder()
                .setStyle(ButtonStyle.Link)
                .setLabel('Tiktok')
                .setURL('https://www.instagram.com/astracity_roleplay')
                .setEmoji('940382026366849034')
                .setDisabled(false)
        )
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                'Ola Astronalta! Eu me chamo **jobson**, e serei **seu guia em sua experiência!**\n\n*Deixarei alguns links que podem ser úteis!\n Com carinho, Jobson.*'
            )

        return {
            // content: '|| @here ||',
            embeds: [embed],
            components: [actionRowOne],
        }
    },
    ticketMessage: () => {
        const actionRow = new ActionRowBuilder().addComponents(
            new SelectMenuBuilder()
                .setCustomId('selectTicketCategory')
                .setPlaceholder('Selecione a categoria do ticket')
                .setMaxValues(1)
                .setMinValues(1)
                .addOptions([
                    {
                        label: '💰 Ticket Financeiro',
                        description: 'Compras, comprovantes e orçamentos.',
                        value: 'financeTicket',
                    },
                    {
                        label: '🗨️ Ticket Suporte',
                        description:
                            'Denúncias, perdas por bugs, dúvidas e contato geral.',
                        value: 'suportTicket',
                    },
                ])
        )
        const embed = new EmbedBuilder()
            .setColor('#2f3136')
            .setDescription(
                '🔔 **PROCESSO DE TICKET**\n \n ``` INFORMAÇÕES IMPORTANTES: ``` \n • A partir do momento de **abertura** de um novo **ticket** temos um prazo de **72 horas** para **resposta**. \n • Em caso de **denuncias** deverá ser enviado: IDs dos envolvidos, provas *(Links ou imagens)* e contexto do ocorrido \n • É **TERMINANTEMENTE PROIBIDO COMENTAR** sobre assuntos tratados em **tickets** ou **suporte** dentro do** roleplay**. \n \n ``` PARA INICIAR UM TICKET ESCOLHA A CATEGORIA. ``` \n • 💰   **TICKET FINANCEIRO** para: Compras, comprovantes e orçamentos. \n • 🗨️   **TICKET SUPORTE** para: Denúncias, perdas por bugs, dúvidas e contato geral. \n'
            )
            .setImage('https://i.imgur.com/GIguk2b.png')
            .setFooter('Selecione o tipo de TICKET a ser aberto:')

        return { embeds: [embed], components: [actionRow] }
    },
}
