const {
    EmbedBuilder,
    ActionRowBuilder,
    ButtonBuilder,
    SelectMenuBuilder,
    ButtonStyle
} = require('discord.js')

module.exports = {
    name: 'guildMemberRemove',
    async execute(interaction, client) {
        let id = interaction.user.id
        const [retWhiteList] = await client.connectionFx.promise().query(client.prepareSQL.prepared('getAccountDiscord', 'summerz_accounts'), [id])
        flag = false
        if (retWhiteList.length > 0) {
            await client.connectionFx.promise().query(client.prepareSQL.prepared('update', 'summerz_accounts'), [{ whitelist: 0 }, { steam: retWhiteList[0].steam }])
            flag = true
        }

        let guild = client.guilds.cache.get(client.config.serverId)
        let channel = client.channels.cache.get(client.config.feedMembers);
        if (guild != interaction.guild) {
            return console.log(`Não foi encontrado ${id} em guildMemberRemove()`);
        } else {
            let embed = new EmbedBuilder()
                .setDescription(`⛔ _ ${interaction.user.username} _ Saiu do servidor.\n\n**Contador:** ${client.guilds.cache.find(guild => guild.id === client.config.serverId).memberCount} Membro(s)
                `)
                .setTimestamp();

            channel.send({ embeds: [embed] });
        }
    }
}