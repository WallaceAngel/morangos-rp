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
    if (!client.config.whiteListForm) return;
    if (!interaction.isButton()) return;
    if (interaction.guild.id != client.config.serverId) return;
    if (interaction.customId == "wl") {
      if (interaction.member.roles.cache.some(role => role.id === client.config.whiteListForm.cargoSet)) {
        return interaction.reply({
          content: 'Você já é um cidadão com passaporte aprovado na cidade!',
          ephemeral: true
        });
      };
      const [retWhiteList] = await client.connectionBot.promise().query(client.prepareSQL.prepared('getWhiteListUserId', 'white_list'), [interaction.user.id])
      if (retWhiteList.length > 0) {
        return interaction.reply({
          content: 'Você já possui uma **ALLOWLIST** em aberto! _Caso não a encontre entre em contato com a Staff._',
          ephemeral: true
        });
      };
      interaction.guild.channels.create({
        name: `allowlist-${interaction.user.username}`,
        parent: client.config.whiteListForm.categoriaForm,
        topic: interaction.user.id,
        permissionOverwrites: [{
          id: interaction.user.id,
          allow: [PermissionsBitField.Flags.ViewChannel],
          deny: [PermissionsBitField.Flags.SendMessages, PermissionsBitField.Flags.UseApplicationCommands]
        },
        {
          id: client.config.whiteListForm.cargoSuporte,
          allow: [PermissionsBitField.Flags.SendMessages, PermissionsBitField.Flags.ViewChannel, PermissionsBitField.Flags.ReadMessageHistory],
        },
        {
          id: interaction.guild.roles.everyone,
          deny: [PermissionsBitField.Flags.ViewChannel, PermissionsBitField.Flags.UseApplicationCommands],
        },
        ],
        type: ChannelType.GuildText,
      }).then(async c => {
        client.connectionBot.promise().query(client.prepareSQL.prepared('insert', 'white_list'), [{ channel_id: c.id, user_id: interaction.user.id }])
        interaction.reply({
          content: `Seu formulário para **ALLOWLIST** foi aberto! <#${c.id}>`,
          ephemeral: true
        })
        await c.send(client.embeds.allowlistEmbeds.welcomeMessageAllowlist(interaction));

        const collector = c.createMessageCollector({
          componentType: ComponentType.TextInput,
          time: 60000
        });

        collector.on('end', collected => {
          if (collected.size < 1) {
            if (client.guilds.cache.get(interaction.guildId).channels.cache.find(chann => chann.id == c.id)) {
              if (c.deletable) {
                c.send(`⏲️ Não ouve interação, a **ALLOWLIST** foi **ENCERRADA**. _Este canal será excluído em 1 minuto._`).then(() => {
                  setTimeout(async () => {
                    await client.connectionBot.promise().query(client.prepareSQL.prepared('delete', 'white_list'), [{ channel_id: c.id }])
                    c.delete();
                    client.users.fetch(interaction.user.id, false).then((user) => {
                      user.send(client.embeds.allowlistEmbeds.timeoutAllowlist(client))
                    })
                  }, 60000)
                })
              }
            }
          }
        })
      })
    }

    if (interaction.isButton()) {
      if (interaction.customId == 'iniciar-wl-form') {
        interaction.update(client.embeds.allowlistEmbeds.welcomeMessageAllowlist(interaction, true));
        await client.connectionBot.promise().query(client.prepareSQL.prepared('update', 'white_list'), [{ initiate: 1 }, { channel_id: interaction.channelId }])
        const chan = client.channels.cache.get(interaction.channelId);
        client.statusWhiteList[interaction.channelId] = true
        chan.send(client.embeds.allowlistEmbeds.whiteListInit()).then(msg => {
          client.statusWhiteList[interaction.channelId] = null
          setTimeout(() => msg.delete(), 5000)
        })
        setTimeout(() => {
          chan.send(client.embeds.common.init())
        }, 6000);
      }
    }

    if (interaction.isButton()) {
      let split = interaction.customId.split(':')
      if (split[0] == 'aprovacao-wl-form') {
        if (split[1] == 'aprovar') {
          let member = await interaction.guild.members.cache.find(user => user.id === split[2])
          let newRole = await interaction.guild.roles.cache.find(role => role.id === client.config.whiteListForm.cargoSet)
          let remRole = await interaction.guild.roles.cache.find(role => role.id === client.config.whiteListForm.cargoRemover)
          member.roles.add(newRole)
          member.roles.remove(remRole)
          member.send(client.embeds.whitelistController.approvedWhitelist(client))
          client.connectionFx.promise().query(client.prepareSQL.prepared('update', 'summerz_accounts'), [{ "whitelist": 1, "discord": split[2] }, { steam: split[3] }])
          client.channels.cache.get(client.config.whiteListForm.canalResultadoAprovacao).send(`✅ <@${member.id}>, sua **ALLOWLIST** foi **APROVADA** em nosso servidor!`);
          interaction.reply({
            content: '_Salvando log e arquivando..._',
            ephemeral: true
          });
          const chan = client.channels.cache.get(interaction.channelId);
          chan.messages.fetch(interaction.message.id).then(async (message) => {
            let a = `${new Date(message.createdTimestamp).toLocaleString('pt-BR')} - ${message.author.username}#${message.author.discriminator}: ${message.attachments.size > 0 ? message.attachments.first().proxyURL : (message.content != "") ? message.content : message.embeds[0].description}`
            if (a.length < 1) a = "Este ALLOWLIST foi encerrado sem interações."
            const embed = new EmbedBuilder()
              .setAuthor({ name: 'Logs ALLOWLIST' })
              .setDescription(`📰 ALLOWLIST-Logs preenchida por <@${split[2]}> e APROVADO por <@${interaction.user.id}>\n\nLogs: Arquivo de texto anexado.`)
              .setColor('2f3136')
              .setTimestamp();

            await client.channels.cache.get(client.config.ticket.canalLogs).send({
              embeds: [embed],
              files: [{ attachment: Buffer.from(a, 'utf8'), name: 'registro.txt' }]
            });

            setTimeout(async () => {
              await client.connectionBot.promise().query(client.prepareSQL.prepared('delete', 'white_list'), [{ user_id: member.id }])
              message.delete();
            }, 5000);
          }).catch(error => {
            console.error('Falha ao registrar o atendimento:', error.message);
            interaction.followUp({ content: 'Não foi possível arquivar o registro.', ephemeral: true }).catch(console.error);
          });
        }
        if (split[1] == 'reprovar') {
          client.connectionFx.promise().query(client.prepareSQL.prepared('update', 'summerz_accounts'), [{ "whitelist": 0 }, { steam: split[3] }])
          interaction.reply({
            content: '_Salvando log e arquivando..._',
            ephemeral: true
          })
          client.users.fetch(split[2], false).then((user) => {
            user.send(client.embeds.whitelistController.disapproveWhitelist(client))
            client.channels.cache.get(client.config.whiteListForm.canalResultadoReprovacao).send(`⛔ <@${user.id}>, sua **ALLOWLIST** foi **REPROVADA** em nosso servidor! Preste mais atenção nas perguntas e na elaboração das respostas.`);
          });
          const chan = client.channels.cache.get(interaction.channelId);
          chan.messages.fetch(interaction.message.id).then(async (message) => {
            let a = `${new Date(message.createdTimestamp).toLocaleString('pt-BR')} - ${message.author.username}#${message.author.discriminator}: ${message.attachments.size > 0 ? message.attachments.first().proxyURL : (message.content != "") ? message.content : message.embeds[0].description}`
            if (a.length < 1) a = "Este ALLOWLIST foi encerrado sem interações."
            const embed = new EmbedBuilder()
              .setAuthor({ name: 'Logs ALLOWLIST' })
              .setDescription(`📰 ALLOWLIST-Logs preenchida por <@${split[2]}> e REPROVADA por <@${interaction.user.id}>\n\nLogs: Arquivo de texto anexado.`)
              .setColor('2f3136')
              .setTimestamp();

            await client.channels.cache.get(client.config.ticket.canalLogs).send({
              embeds: [embed],
              files: [{ attachment: Buffer.from(a, 'utf8'), name: 'registro.txt' }]
            });

            setTimeout(async () => {
              await client.connectionBot.promise().query(client.prepareSQL.prepared('delete', 'white_list'), [{ user_id: split[2] }])
              message.delete();
            }, 5000);
          }).catch(error => {
            console.error('Falha ao registrar o atendimento:', error.message);
            interaction.followUp({ content: 'Não foi possível arquivar o registro.', ephemeral: true }).catch(console.error);
          });
        }
        if (split[1] == 'liberarEntrevista') {
          let member = await interaction.guild.members.cache.find(user => user.id === split[2])
          let newRole = await interaction.guild.roles.cache.find(role => role.id === client.config.whiteListForm.cargoEntrevista)
          member.roles.add(newRole)
          member.send(client.embeds.whitelistController.releaseConference(client))
          interaction.reply({
            content: '_Entrevista liberada._',
            ephemeral: true
          })
        }
      }
      if (split[0] == 'close-wl-form') {
        const chan = client.channels.cache.get(interaction.channelId);
        await client.connectionBot.promise().query(client.prepareSQL.prepared('delete', 'white_list'), [{ user_id: split[1] }])
        chan.delete().then(() => client.users.fetch(interaction.user.id, false).then((user) => {
          user.send(client.embeds.whitelistController.closeWhitelist(client))
        })
        ).catch(console.error);
      }
    }
  }
};