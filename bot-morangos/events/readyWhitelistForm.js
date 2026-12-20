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
    function sendWlFormMSG() {
      client.guilds.cache.forEach( async guild => {
        if(!client.config.whiteListForm) return;
        if(client.config.serverId == guild.id){
          const oniChan = client.channels.cache.get(client.config.whiteListForm.canalAbertura)
          await oniChan.bulkDelete(99).then(messages => console.log(`Bulk deleted WHITELIST Form ${messages.size} messages`))
          .catch(console.error);
          const whitelist = new ButtonBuilder().setCustomId("wl").setLabel("Preencher Whitelist").setStyle(ButtonStyle.Secondary).setEmoji('905497149658234930')
          const row = new ActionRowBuilder().addComponents(whitelist)
          const embed = new EmbedBuilder()
          .setColor('2f3136')
          .setAuthor({ name: '📖 ALLOWLIST', iconURL: client.user.avatarURL()})
          .setImage('https://imgur.com/nCeuA2i.png')
          .setDescription(`**SEJA BEM-VINDO(a) a ALLOWLIST Morangos Roleplay** 

          > • Para os novos cidadães que desejem entrar na cidade, estes devem obter o seu **PASSAPORTE**.
          > • Para você obter seu **PASSAPORTE** você deve realizar um preenchimento de uma **ALLOWLIST**.
          
          \`ATENÇÃO A SEGUIR:\`

          • Primeiramente, antes de iniciar a **ALLOWLIST**, você deve fazer uma tentativa de entrada (Pesquisar por: \`Morangos Roleplay\` ou Conectar pelo F8: \`connect 131.196.197.73:30120\`) na cidade para ser informado a sua Steam HEX no inicío do preenchimento.
          • O formulário contém 11 (onze) questões sobre *Roleplay* e um texto referente a história do seu personagem.
          • A história do seu personagem deve ser totalmente feita por VOCÊ, sendo assim cópias não serão aceitas, caso ocorra sua **ALLOWLIST** será reprovada automaticamente.
          • A sua história deve conter no máximo **4000 CARACTERES**, não envie qualquer tipo de imagem ou link durante a sua **ALLOWLIST** isso pode acarretar em reprovação automática.
          
          \`RESULTADO:\`

          🔔 O resultado da sua **ALLOWLIST** será enviada no seu **PRIVADO**, verifique se **VOCÊ** está aceitando mensagens diretas.
          `)
          .setFooter({ text: client.config.footerText, iconURL: client.user.avatarURL()});
          oniChan.send({
            embeds: [embed],
            components: [row]
          })
        }
      })
    }
    setTimeout(() => {
      sendWlFormMSG()
    });
  },
};