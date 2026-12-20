const {
	EmbedBuilder,
	ActionRowBuilder,
	ButtonBuilder,
	SelectMenuBuilder,
	ButtonStyle
} = require('discord.js');

module.exports = {
	name: "loadEmbeds",
	newAllowlist: (allowlistInfo) => {
		const embed = new EmbedBuilder()
			.setDescription(
				`**Prioridade: ** ${
					allowlistInfo.isPriority ? '⭐ **Alta**' : '*Baixa*'
				} \n **Data criação: ** *${allowlistInfo.createdAt.toString()}* \n **Jogador: ** *<@${
					allowlistInfo._id
				}>* \n \n > **PERGUNTAS E RESPOSTAS**`
			)
			.setTimestamp()
			.setColor('#2f3136')
			.setFooter(`DiscordID: ${allowlistInfo._id}`)
			.setFields(allowlistInfo.questions);

		const actionRow = new ActionRowBuilder().addComponents(
			new ButtonBuilder()
				.setCustomId('approveAllowlist')
				.setStyle(ButtonStyle.Success)
				.setLabel('Aprovar'),
			new ButtonBuilder()
				.setCustomId('reproveAllowlist')
				.setStyle(ButtonStyle.Danger)
				.setLabel('Reprovar')
		);

		return {
			content: `<@${allowlistInfo._id}>`,
			embeds: [embed],
			components: [actionRow],
		};
	},
	allowlistLoadedQuantity: quantity => {
		const embed = new EmbedBuilder()
			.setColor('#2f3136')
			.setDescription(
				quantity > 1
					? `🔔 Foram carregadas ${quantity} whitelists! `
					: `🔔 Apenas uma whitelist foi encontrada e carregada! `
			);
		return { embeds: [embed] };
	},
	alreadyHaveReaderChannel: (interaction, channel) => {
		const embed = new EmbedBuilder()
			.setColor('#2f3136')
			.setDescription(
				`🔔  ${interaction.user.toString()} você já possui a sala ${channel.toString()} aguardando suas respostas!`
			);

		return { embeds: [embed] };
	},
}