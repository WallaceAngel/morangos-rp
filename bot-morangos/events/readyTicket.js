const {
  EmbedBuilder,
  ActionRowBuilder,
  ButtonBuilder,
  SelectMenuBuilder,
  ButtonStyle
} = require('discord.js')

module.exports = {
  name: 'ready',
  once: true,
  async execute(client) {
    function sendTicketMSG() {
      client.guilds.cache.forEach(guild => {
        if(!client.config.ticket) return;
        if(client.config.serverId == guild.id){
          const oniChan = client.channels.cache.get(client.config.ticket.canalAbertura)
          oniChan.bulkDelete(99).then(messages => console.log(`Bulk deleted Ticket ${messages.size} messages`))
          .catch(console.error);
          oniChan.send(client.embeds.ticketEmbeds.ticketReady(client))
        }
      })
    }
    setTimeout(() => {
      sendTicketMSG()
    });
  }
}