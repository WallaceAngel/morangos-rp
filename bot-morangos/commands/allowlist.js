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

function isHex(h) {
    let reg = /^([0-1]{7})([a-f0-9]{8})$/i
    return reg.test(h)
}

module.exports = {
  data: new SlashCommandBuilder()
    .setName('allowlist')
    .setDescription('Allowlist.')
    .setDMPermission(false)
    .setDefaultMemberPermissions(PermissionFlagsBits.UseApplicationCommands)
    .addSubcommand(subcommand =>
      subcommand
        .setName('wl')
        .setDescription('Libera uma HEX na ALLOWLIST.')
        .addUserOption(option =>
          option.setName('membro')
            .setDescription('Membro a ser relacionado a ALLOWLIST.')
            .setRequired(true)
        )
        .addStringOption(option =>
          option.setName('hex')
            .setDescription('Steam HEX a ser liberada.')
            .setRequired(true)
        ))
    .addSubcommand(subcommand =>
      subcommand
        .setName('unwl')
        .setDescription('Remove uma HEX da ALLOWLIST.')
        .addUserOption(option =>
          option.setName('membro')
            .setDescription('Membro a ser relacionado a ALLOWLIST.')
            .setRequired(true)
        )
        .addStringOption(option =>
          option.setName('hex')
            .setDescription('Steam HEX a ser liberada.')
            .setRequired(true)
        )),
  async execute(interaction, client) {
    if (!interaction.member.roles.cache.find(role => role.id === client.config.whiteListForm.cargoSuporte)) {
      return interaction.reply({
        content: 'Você não tem permissão para usar este comando!',
        ephemeral: true
      });
    };
    if (!isHex(interaction.options.getString('hex'))) {
      interaction.reply({
        content: `❌ Essa Steam HEX \`${interaction.options.getString('hex')}\` não é válida.`,
        ephemeral: true
      })
    }
    const [hex] = await client.connectionFx.promise().query(client.prepareSQL.prepared('getHex', 'summerz_accounts'), [interaction.options.getString('hex')])
    if (hex.length > 0) {
      if (interaction.options.getSubcommand() === "wl") {
        const user = await client.guilds.cache.get(interaction.guildId).members.cache.get(interaction.options.getUser('membro').id);
        if (!user) {
          return interaction.reply({
            content: `❌ Este membro não existe.`,
            ephemeral: true
          })
        }
        if (!hex[0].discord || hex[0].discord == 0) {
          if (!hex[0].whitelist) {
            client.connectionFx.promise().query(client.prepareSQL.prepared('update', 'summerz_accounts'), [{ "whitelist": 1, "discord": user.id }, { steam: hex[0].steam }])
            let newRole = await interaction.guild.roles.cache.find(role => role.id === client.config.whiteListForm.cargoEntrevista)
            user.roles.add(newRole)
            user.send(client.embeds.whitelistController.releaseCommandWL(client))
            return interaction.reply({
              content: `✅ Steam HEX \`${interaction.options.getString('hex')}\` liberada.`,
              ephemeral: false
            })
          } else {
            return interaction.reply({
              content: `❌ Esta Steam HEX \`${interaction.options.getString('hex')}\` já está liberada mas **NÃO** tem **DISCORD ASSOCIADO**. \n♻️ Remova a **ALLOWLIST** e libere novamente para corrigir.`,
              ephemeral: true
            })
          }
        } else {
          if (!hex[0].whitelist) {
            return interaction.reply({
              content: `❌ Esta Steam HEX \`${interaction.options.getString('hex')}\` está associada a outro discord.`,
              ephemeral: true
            })
          } else {
            if (hex[0].discord == interaction.options.getUser('membro').id) {
              return interaction.reply({
                content: `❌ Esta Steam HEX \`${interaction.options.getString('hex')}\` já está liberada.`,
                ephemeral: true
              })
            } else {
              return interaction.reply({
                content: `❌ Esta Steam HEX \`${interaction.options.getString('hex')}\` já está liberada para outro **MEMBRO**. \n♻️ Remova a **ALLOWLIST** e libere novamente para corrigir.`,
                ephemeral: true
              })
            }

          }
        }
      } else {
        const user = await client.guilds.cache.get(interaction.guildId).members.cache.get(interaction.options.getUser('membro').id);
        let remRole = await interaction.guild.roles.cache.find(role => role.id === client.config.whiteListForm.cargoEntrevista)
        let addRole = await interaction.guild.roles.cache.find(role => role.id === client.config.cargoInicial)
        user.roles.remove(remRole)
        user.roles.add(addRole)
        client.connectionFx.promise().query(client.prepareSQL.prepared('update', 'summerz_accounts'), [{ "whitelist": 0, "discord": 0 }, { steam: hex[0].steam }])
        return interaction.reply({
          content: `⛔ Steam HEX \`${interaction.options.getString('hex')}\` teve **ALLOWLIST** removida.`,
          ephemeral: false
        })
      }
    } else {
      return interaction.reply({
        content: `❌ Steam HEX \`${interaction.options.getString('hex')}\` não encontrada.`,
        ephemeral: true
      })
    }
  }
};