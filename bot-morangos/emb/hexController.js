const {
	EmbedBuilder,
	ActionRowBuilder,
	ButtonBuilder,
	SelectMenuBuilder,
} = require('discord.js');

module.exports = {
	name: "hexController",
	hexSuccessEmbed: (member) => {
		const embed = new EmbedBuilder()
			.setColor('#2f3136')
			.setDescription(`> ✅ **HEX APROVADA**`)
			.setFooter({ text: 'Hex liberada para entrar na cidade.'});

		return { content: `<@${member}>`, embeds: [embed] };
	},
	hexWaitEmbed: (reply = null) => {
		const embed = new EmbedBuilder()
			.setColor('#2f3136')
			.setDescription(`⏱ **HEX ENCONTRADA** \n\n> *Hex encontrada e aguardando liberação.*`)
			.setFooter({ text: '⚙️ Processando...'});

		return { embeds: [embed], reply: { messageReference: (reply) ? reply : null} };
	},
	hexErrorEmbed: (member, reply) => {
		const embed = new EmbedBuilder()
			.setColor('#2f3136')
			.setDescription(
				`❌ **ERRO:** Hex não encontrada.\n\n> *Certifique-se de ter tentado entrar na cidade ou verifique sua hex.*`
			)

		return { content: `<@${member}>`, embeds: [embed], reply: { messageReference: (reply) ? reply : null}  };
	},
    correctFormatEmbed: (member, reply) => {
		const embed = new EmbedBuilder()
			.setColor('#2f3136')
			.setDescription(
				`❌ **FORMATO INVALIDO**\n\n> Envie sua hex com o seguinte formato de exemplo: \n \`\`\`110000160b04dc0\`\`\``
			)

		return { content: `<@${member}>`, embeds: [embed], reply: { messageReference: (reply) ? reply : null} };
	},
	alreadyOwnsDiscord: (member, reply) => {
		const embed = new EmbedBuilder()
			.setColor('#2f3136')
			.setDescription(
				`❌ **ERRO:** Hex já vinculada a um discord.\n\n> *Certifique-se de ter enviado a hex correta, a mesma já está atrelada a outro discord.*\n\n> *Estou encerrando está ALLOWLIST por segurança.*`
			)
			.setFooter(
				{ text: 'Caso esta hex seja sua e esteja correto, procurar administração.'}
			);

		return { content: `<@${member}>`, embeds: [embed], reply: { messageReference: (reply) ? reply : null} };
	}
}