const {
	EmbedBuilder,
	ActionRowBuilder,
	ButtonBuilder,
	SelectMenuBuilder,
} = require('discord.js');

module.exports = {
	name: "charEmbeds",
    characterErrorEmbed: (fields, memberId) => {
		const embed = new EmbedBuilder()
			.setColor('#2f3136')
			.setDescription(
				`> ❌ **ERRO AO SETAR PERSONAGEM NO DISCORD** \n DiscordId: ${memberId}`
			)
			.setFields(fields)
			.setFooter('Verificar manualmente.');

		return { embeds: [embed] };
	},
	characterSetEmbed: (fields, memberId) => {
		const embed = new EmbedBuilder()
			.setColor('#2f3136')
			.setDescription(
				`> ✅ **NOVO PERSONAGEM SETADO** \n DiscordId: <@${memberId}> `
			)
			.setFields(fields)
			.setFooter('Personagem configurado com o discord.');

		return { embeds: [embed] };
	},
	secondCharacterWaitEmbed: (fields, memberId) => {
		const embed = new EmbedBuilder()
			.setColor('#2f3136')
			.setDescription(
				`> 🔍 **SEGUNDO PERSONAGEM CRIADO** \n DiscordId: <@${memberId}> `
			)
			.setFields(fields);
		// .setFooter('.')

		return { embeds: [embed] };
	}
}