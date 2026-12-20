const fs = require('fs');
const {
  REST,
  Client,
  Collection,
  GatewayIntentBits,
  Partials,
  ActivityType
} = require('discord.js');

const Discord = require('discord.js');
const mysql = require('mysql2');
const prepareSQL = require('./prepare');

const config = require('./config.json');
const connectionFx = mysql.createPool(config.baseFx);
const connectionBot = mysql.createPool(config.baseBot);

const {
  Routes
} = require('discord-api-types/v10');
const {
  botId
} = require('./config.json');
const t = require('./token.json');

const slashcommands = [];
const slashcommandFiles = fs.readdirSync('./commands').filter(file => file.endsWith('.js'));

for (const file of slashcommandFiles) {
  const command = require(`./commands/${file}`);
  slashcommands.push(command.data.toJSON());
}

const rest = new REST({ version: '10' }).setToken(t.token);

rest.put(Routes.applicationCommands(botId), {
  body: slashcommands
})
  .then(() => console.log('Successfully registered application commands.'))
  .catch(console.error);

const client = new Client({
  intents: [GatewayIntentBits.Guilds, GatewayIntentBits.GuildMessages, GatewayIntentBits.MessageContent, GatewayIntentBits.GuildMembers],
  partials: [Partials.Channel] 
});

client.discord = Discord;
client.config = config;
client.connectionFx = connectionFx;
client.connectionBot = connectionBot;
client.prepareSQL = prepareSQL;
client.statusWhiteList = []

const embeds = fs.readdirSync('./emb').filter(file => file.endsWith('.js'));
client.embeds = []
for (const file of embeds) {
  const command = require(`./emb/${file}`);
  client.embeds[command.name] = command
};

client.commands = new Collection();
const commandFiles = fs.readdirSync('./commands').filter(file => file.endsWith('.js'));

for (const file of commandFiles) {
  const command = require(`./commands/${file}`);
  client.commands.set(command.data.name, command);
};

const eventFiles = fs.readdirSync('./events').filter(file => file.endsWith('.js'));

for (const file of eventFiles) {
  const event = require(`./events/${file}`);
  client.on(event.name, (...args) => event.execute(...args, client));
};

client.on('interactionCreate', async interaction => {
  if (!interaction.isCommand()) return;


  const command = client.commands.get(interaction.commandName);
  if (!command) return;

  try {
    await command.execute(interaction, client, config);
  } catch (error) {
    return interaction.reply({
      content: 'Ocorreu um erro ao executar este comando!',
      ephemeral: true
    });
  };
});

client.on('ready', () => {
  i = 0;
  setInterval(() => {
    let activities = [
      { text: client.guilds.cache.find(guild => guild.id === client.config.serverId).memberCount + ` MEMBROS`, type: "Listening" },
      { text: `DÚVIDAS? ABRA UM TICKET`, type: "Playing" },
      { text: `LANÇAMENTO NO DIA...`, type: "Watching" }
    ]
    let posi = i++ % activities.length
    client.user.setActivity(`${activities[posi].text}`, { type: ActivityType[activities[posi].type] })
  }, 10000);

})
client.login(require('./token.json').token);

function antiCrash(title, subTitle, argA) {
  let embed = new Discord.EmbedBuilder()
    .setColor('#ff2525')
    .setTitle(title)
    .setDescription(`${subTitle}

\` ${argA} \`
  `
    )
    .setTimestamp()
  return { embeds: [embed]}
}
const webhook = new Discord.WebhookClient({url:"https://example.invalid/discord-webhook"});
process.on('unhandledRejection', (reason, p) => {
  console.log(reason, p)
  webhook.send(antiCrash(client.config.nomeServer, '**[ ANTICRASH ] | SCRIPT REJEITADO**', `Caught exception: ${reason}\n` +
  `Exception origin: ${p}`))
});

process.on("uncaughtException", (err, origin) => {
  console.log(err, origin)
  webhook.send(antiCrash(client.config.nomeServer, '**[ ANTICRASH] | CATCH ERROR**', err, origin))
})

process.on('uncaughtExceptionMonitor', (err, origin) => {
  console.log(err, origin)
  webhook.send(antiCrash(client.config.nomeServer, '**[ ANTICRASH ] | BLOQUEADO**', err, origin))
});