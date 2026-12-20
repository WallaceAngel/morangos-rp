const {
  EmbedBuilder,
  ActionRowBuilder,
  ButtonBuilder,
  SelectMenuBuilder,
  ButtonStyle,
  ChannelType,
  PermissionsBitField,
  SlashCommandBuilder
} = require('discord.js')

module.exports = {
  data: new SlashCommandBuilder()
    .setName('botinfo')
    .setDescription('Informações do BOT'),
  async execute(interaction, client) {
    const embed = new EmbedBuilder()
      .setColor('2f3136')
      .setAuthor({ name: 'Bot Info', iconURL: client.user.avatarURL() })
      .setDescription(`**Rotinas:**
      * _Gerenciamento de Allowlist._
      * _Gerenciamento de Ticket._
      
      Bot Developer <@634491047132790816>`
      )
      .setTimestamp();
    await interaction.reply({
      embeds: [embed]
    });
  },
};