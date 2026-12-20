const {
    EmbedBuilder,
    ActionRowBuilder,
    ButtonBuilder,
    SelectMenuBuilder,
} = require('discord.js')

module.exports = {
    name: "questionsALLOWLIST",
    formHex : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**Identidade:**\n\n> **Qual sua Steam HEX apresentada no Jogo**❔\n\n• Você possui 5 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    },
    formName : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**Nome:**\n\n> **Qual o Nome do seu Personagem**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal\n\n Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    },
    p1 : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**Questão 1**\n\n> **O que significa amor a vida**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    },
    p2 : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**Questão 2**\n\n> **O que significa RDM**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    },
    p3 : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**Questão 3**\n\n> **O que significa VDM**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    },
    p4 : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**Questão 4**\n\n> **O que é Combat-Logging**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    },
    p5 : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**Questão 5**\n\n> **O que é Meta-Gaming?**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    },
    p6 : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**Questão 6**\n\n> **Se um bandido apontasse a arma na sua cabeça para te assaltar, o que você faria**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    },
    p7 : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**Questão 7**\n\n> **O que é Power-Gaming**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    },
    p8 : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**Questão 8**\n\n> **Caso você presencie uma situação de ANTI-RP, o que você faria**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    },
    p9 : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**Questão 9**\n\n> **Você está em uma safezone e alguém lhe assalta, o que você faria**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    },
    p10 : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**Questão 10**\n\n> **Você está andando pela rua. De repente, um bandido te assalta, você reage e é morto o quê você faria após isso**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    },
    p11 : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**Questão 11**\n\n> **O que é Dark-RP**❔\n\n• Você possui 2 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    },
    history : (member) => {
        const embedHex = new EmbedBuilder()
        .setDescription('**História**\n\n> **Conte nos um pouco sobre seu personagem**❔\n\n• Você possui 5 minutos para responder ⏲️\n• Somente você e o bot possuem acesso a este canal 🔐\n\n• Se falhar, terá que refazer a ALLOWLIST!')
        .setColor('#2f3136')
        .setTimestamp()
        return {
            content: `<@${member}>`, embeds: [embedHex]
        }
    }
}