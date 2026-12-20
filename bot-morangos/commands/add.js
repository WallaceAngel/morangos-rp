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
module.exports = {
  data: new SlashCommandBuilder()
    .setName('add')
    .setDescription('adicionar um usuário')
    .addUserOption(option =>
      option.setName('membro')
        .setDescription('Adicionar um membro ao ticket')
        .setRequired(true)
    ).setDMPermission(false)
    .setDefaultMemberPermissions(PermissionFlagsBits.UseApplicationCommands),
  async execute(interaction, client) {
    if (interaction.guild.id != client.config.serverId) return;
    const chan = client.channels.cache.get(interaction.channelId);
    if(chan.parentId != client.config.ticket.categoriaCompras && chan.parentId != client.config.ticket.categoriaDuvidas && chan.parentId != client.config.ticket.CategoriaSuporte) return;
    const user = interaction.options.getUser('membro');
    if (chan.name.includes('ticket')) {
      chan.edit({
        permissionOverwrites: [{
          id: user.id,
          allow: [PermissionsBitField.Flags.SendMessages, PermissionsBitField.Flags.ViewChannel],
        },
        {
          id: interaction.guild.roles.everyone,
          deny: [PermissionsBitField.Flags.ViewChannel],
        },
        {
          id: client.config.ticket.cargoSuporte,
          allow: [PermissionsBitField.Flags.SendMessages, PermissionsBitField.Flags.ViewChannel],
        },
        ],
      }).then(async () => {
        interaction.reply({
          content: `<@${user.id}> foi adicionado!`
        });
      });
    } else {
      interaction.reply({
        content: 'Você não tem um ticket!',
        ephemeral: true
      });
    };
  },
};
