const {
	EmbedBuilder,
	ActionRowBuilder,
	ButtonBuilder,
	SelectMenuBuilder,
} = require('discord.js');

module.exports = {
	name: "questionsController",
	nextQuestion : (reply = null) => {
        return {
            content: `Otimo! Vamos continuar...`, reply: { messageReference: (reply) ? reply : null} 
        }
    },
	correctFormatNameEmbed: (member, reply) => {
		const embed = new EmbedBuilder()
			.setColor('#b63434')
			.setDescription(
				`❌ **FORMATO INVALIDO**\n\n> Seu nome deve seguir os seguintes requisitos: \n\n • Possuir **NOME** e **SOBRENOME**\n • Deve conter somente espaço na separação entre os nomes.\n • Não conter caracteres especiais.`
			)
		return { content: `<@${member}>`, embeds: [embed], reply: { messageReference: (reply) ? reply : null} };
	}
}