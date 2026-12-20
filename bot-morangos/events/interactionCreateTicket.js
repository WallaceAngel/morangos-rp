const {
  EmbedBuilder,
  ActionRowBuilder,
  ButtonBuilder,
  SelectMenuBuilder,
  ButtonStyle,
  ChannelType,
  PermissionsBitField,
  ComponentType
} = require('discord.js')

module.exports = {
  name: 'interactionCreate',
  async execute(interaction, client) {
    if (!client.config.ticket) return;
    if (interaction.customId == "open-ticket") {
      if (client.guilds.cache.get(interaction.guildId).channels.cache.find(c => c.name == (`ticket-${interaction.user.username}-${interaction.values[0]}`).toLowerCase())) {
        client.channels.cache.get(interaction.message.channelId).messages.fetch(interaction.message.id).then((msg) => msg.edit(client.embeds.ticketEmbeds.ticketReady(client)));
        return interaction.reply({
          content: 'Você já possui um ticket criado!',
          ephemeral: true
        });
      };
      if (interaction.values[0] == 'Dúvidas') {
        categoriaTicket = client.config.ticket.categoriaDuvidas
      };
      if (interaction.values[0] == 'Financeiro') {
        categoriaTicket = client.config.ticket.categoriaCompras
      };
      if (interaction.values[0] == 'Suporte') {
        categoriaTicket = client.config.ticket.categoriaSuporte
      };
      interaction.guild.channels.create({
        name: `ticket-${interaction.user.username}-${interaction.values[0]}`, 
        parent: categoriaTicket,
        topic: interaction.user.id,
        permissionOverwrites: [{
          id: interaction.user.id,
          allow: [PermissionsBitField.Flags.SendMessages, PermissionsBitField.Flags.ViewChannel, PermissionsBitField.Flags.ReadMessageHistory],
        },
        {
          id: client.config.ticket.cargoSuporte,
          allow: [PermissionsBitField.Flags.SendMessages, PermissionsBitField.Flags.ViewChannel, PermissionsBitField.Flags.ReadMessageHistory],
        },
        {
          id: interaction.guild.roles.everyone,
          deny: [PermissionsBitField.Flags.ViewChannel],
        },
        ],
        type: ChannelType.GuildText
      }).then(async c => {
        await interaction.reply({
          content: `O ticket foi aberto! <#${c.id}>`,
          ephemeral: true
        });
        client.channels.cache.get(interaction.message.channelId).messages.fetch(interaction.message.id).then((msg) => msg.edit(client.embeds.ticketEmbeds.ticketReady(client)));
        const embed = new EmbedBuilder()
          .setColor('2f3136')
          .setAuthor({ name: 'Ticket' })
          .setDescription(`<@${interaction.user.id}> criou o **Ticket** com o motivo **${interaction.values[0]}**`)
          .setFooter({ text: client.config.footerText, uconURL: client.user.avatarURL() })
          .setTimestamp();

        const row = new ActionRowBuilder()
          .addComponents(
            new ButtonBuilder()
              .setCustomId('close-ticket')
              .setLabel('Fechar TICKET')
              .setStyle(ButtonStyle.Danger)
          );

        const opened = await c.send({
          content: `<@&${client.config.ticket.cargoSuporte}>`,
          embeds: [embed],
          components: [row]
        });

        const collector = c.createMessageCollector({
          componentType: ComponentType.TextInput,
          time: 300000
        });

        collector.on('end', collected => {
          if (collected.size < 1) {
            c.send(`⏲️ Não ouve interação, o **TICKET** foi **ENCERRADO**. Este canal será excluído em 1 minuto.`).then(() => {
              setTimeout(() => {
                if (c.deletable) {
                  c.delete();
                };
              }, 60000);
            });
          }
        });
      });
    };

    if (interaction.customId == "close-ticket") {
      const guild = client.guilds.cache.get(interaction.serverId);
      const chan = client.channels.cache.get(interaction.channelId);

      const row = new ActionRowBuilder()
        .addComponents(
          new ButtonBuilder()
            .setCustomId('confirm-close')
            .setLabel('Fechar')
            .setStyle(ButtonStyle.Danger),
          new ButtonBuilder()
            .setCustomId('no')
            .setLabel('Cancelar')
            .setStyle(ButtonStyle.Secondary),
        );

      const verif = await interaction.reply({
        content: 'Você realmente que encerrar o Ticket?',
        components: [row]
      });

      const collector = interaction.channel.createMessageComponentCollector({
        componentType: ComponentType.Button,
        time: 60000
      });

      collector.on('collect', i => {
        if (i.customId == 'confirm-close') {
          interaction.editReply({
            content: `O Ticket foi fechado por <@${interaction.user.id}>`,
            components: []
          });

          chan.edit({
            name: `closed-${chan.name}`,
            permissionOverwrites: [
              {
                id: client.users.cache.get(chan.topic),
                deny: [PermissionsBitField.Flags.SendMessages, PermissionsBitField.Flags.ViewChannel, PermissionsBitField.Flags.UseApplicationCommands],
              },
              {
                id: client.config.ticket.cargoSuporte,
                allow: [PermissionsBitField.Flags.SendMessages, PermissionsBitField.Flags.ViewChannel],
              },
              {
                id: interaction.guild.roles.everyone,
                deny: [PermissionsBitField.Flags.ViewChannel, PermissionsBitField.Flags.UseApplicationCommands],
              },
            ],
          })
            .then(async () => {
              const embed = new EmbedBuilder()
                .setColor('2f3136')
                .setAuthor({ name: 'Ticket' })
                .setDescription('```Clique para arquivar```')
                .setFooter({ text: client.config.footerText, uconURL: client.user.avatarURL() })
                .setTimestamp();

              const row = new ActionRowBuilder()
                .addComponents(
                  new ButtonBuilder()
                    .setCustomId('arquivar-ticket')
                    .setLabel('Arquivar')
                    .setEmoji('🗃️')
                    .setStyle(ButtonStyle.Success),
                );

              chan.send({
                embeds: [embed],
                components: [row]
              });
            });

          collector.stop();
        };
        if (i.customId == 'no') {
          interaction.editReply({
            content: 'Encerramento do Ticket cancelado!',
            components: []
          });
          collector.stop();
        };
      });

      collector.on('end', (i) => {
        if (i.size < 1) {
          interaction.editReply({
            content: 'A confirmação encerramento do Ticket expirou!',
            components: []
          });
        };
      });
    };

    if (interaction.customId == "arquivar-ticket") {
      const guild = client.guilds.cache.get(interaction.serverId);
      const chan = client.channels.cache.get(interaction.channelId);

      interaction.reply({
        content: 'Salvando log e arquivando...'
      });

      chan.messages.fetch().then(async (messages) => {
        let a = messages.filter(m => m.author.bot !== true).map(m =>
          `${new Date(m.createdTimestamp).toLocaleString('pt-BR')} - ${m.author.username}#${m.author.discriminator}: ${m.attachments.size > 0 ? m.attachments.first().proxyURL : m.content}`
        ).reverse().join('\n');
        if (a.length < 1) a = "Este ticket foi encerrado sem interações."
        const embed = new EmbedBuilder()
          .setAuthor({ name: 'Logs Ticket' })
          .setDescription(`📰 Ticket-Logs \`${chan.name}\` criado por <@${chan.topic}> e deletado por <@${interaction.user.id}>\n\nLogs: Arquivo de texto anexado.`)
          .setColor('2f3136')
          .setTimestamp();

        const embed2 = new EmbedBuilder()
          .setAuthor({ name: 'Logs Ticket' })
          .setDescription(`📰 Logs do seu ticket \`${chan.name}\`: Arquivo de texto anexado.`)
          .setColor('2f3136')
          .setTimestamp();

        await client.channels.cache.get(client.config.ticket.canalLogs).send({
              embeds: [embed],
              files: [{ attachment: Buffer.from(a, 'utf8'), name: 'registro.txt' }]
            });
        client.users.cache.get(chan.topic).send({
          embeds: [embed2],
          files: [{ attachment: Buffer.from(a, 'utf8'), name: 'ticket.txt' }]
        }).catch(() => { console.log('I cant send it DM') });
        chan.send('Canal encerrado.');

        setTimeout(() => {
          chan.delete();
        }, 5000);
          }).catch(error => {
            console.error('Falha ao registrar o atendimento:', error.message);
            interaction.followUp({ content: 'Não foi possível arquivar o registro.', ephemeral: true }).catch(console.error);
          });
    };
  }
};
