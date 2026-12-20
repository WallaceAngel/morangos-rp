const {
    EmbedBuilder,
    ActionRowBuilder,
    ButtonBuilder,
    SelectMenuBuilder,
    ButtonStyle
} = require('discord.js')

module.exports = {
    name: 'guildMemberAdd',
    async execute(interaction, client) {
        let id = interaction.user.id

        let guild = client.guilds.cache.get(client.config.serverId)
        let channel = client.channels.cache.get(client.config.feedMembers);
        if (guild != interaction.guild) {
            return console.log(`Não foi encontrado ${id} em guildMemberRemove()`);
        } else {
            let embed = new EmbedBuilder()
                .setDescription(`✅ _ ${interaction.user.username} _ Entrou no servidor.
                
                **Contador:** ${client.guilds.cache.find(guild => guild.id === client.config.serverId).memberCount} Membro(s)
                `)
                .setTimestamp();

            channel.send({ embeds: [embed] });
            let newRole = await interaction.guild.roles.cache.find(role => role.id === client.config.cargoInicial)
            interaction.guild.members.cache.get(id).roles.add(newRole)
        }
    }
}