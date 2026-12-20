const {
	EmbedBuilder,
	ActionRowBuilder,
	ButtonBuilder,
	SelectMenuBuilder,
} = require('discord.js');

module.exports = {
	name: "whitelistController",
	closeWhitelist: (client) => {
		const embed = new EmbedBuilder()
			.setColor('#b63434')
			.setTitle(`❌ **ALLOWLIST ENCERRADA** ❌`)
			.setDescription(`🔔 Sua **ALLOWLIST** foi encerrada de forma espontânea.`)
			.setTimestamp()
		return { embeds: [embed] };
	},
	disapproveWhitelist: (client) => {
		const embed = new EmbedBuilder()
			.setColor('#b63434')
			.setTitle('⛔ REPROVADO ⛔')
			.setDescription(`🔔 A sua **ALLOWLIST FOI REPROVADA** após analisarmos suas respostas em ${client.config.nomeServer}.\n\n _Você pode fazer uma nova tentativa em_ <#${client.config.whiteListForm.canalAbertura}>.`)
			.setTimestamp()
		return { embeds: [embed] };
	},
	approvedWhitelist: (client) => {
		const embed = new EmbedBuilder()
			.setColor('#32a834')
			.setTitle('✅ Parabéns ✅')
			.setDescription(`🔔 A sua **ALLOWLIST FOI APROVADA** !\n\n _Seja bem vindo(a) em _ ${client.config.nomeServer}.\n\n > Dica: Acesse o canal <#${client.config.whiteListForm.canalConnect}> para receber instruções de acesso a cidade.`)
			.setTimestamp()
		return { embeds: [embed] };
	},
	releaseConference: (client) => {
		const embed = new EmbedBuilder()
			.setColor('#32a834')
			.setTitle('✅ Parabéns ✅')
			.setDescription(`> 🔔 O seu **FORMULÁRIO FOI APROVADO** após analisarmos suas respostas em ${client.config.nomeServer}.\n\n _Você deve se apresentar a uma das salas de entrevista <#${client.config.canalEntrevista}> para concluir sua **ALLOWLIST**_.`)
			.setTimestamp()
		return { embeds: [embed] };
	},
	releaseCommandWL: (client) => {
		const embed = new EmbedBuilder()
			.setColor('#32a834')
			.setTitle('✅ Parabéns ✅')
			.setDescription(`🔔 A sua **ALLOWLIST** foi liberada na cidade ${client.config.nomeServer}!\n\n _Seja bem vindo(a) em _ ${client.config.nomeServer}. \n\n > Dica: Acesse o canal <#${client.config.whiteListForm.canalConnect}> para receber instruções de acesso a cidade.`)
			.setTimestamp()
		return { embeds: [embed] };
	}
}