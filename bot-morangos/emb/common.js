const {
	EmbedBuilder,
	ActionRowBuilder,
	ButtonBuilder,
	SelectMenuBuilder,
} = require('discord.js');

module.exports = {
    name: "common",
    init: () => {
		const embed = new EmbedBuilder()
			.setColor('#2f3136')
			.setDescription(
				`> **Iniciando...**`
			)
		return { embeds: [embed] };
	}
}