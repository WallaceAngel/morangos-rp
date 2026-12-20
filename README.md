# Morangos RP

Servidor brasileiro de **GTA V Roleplay** para FiveM, desenvolvido durante a pandemia. Este acervo reúne os recursos do servidor, a estrutura do banco de dados e o código do bot do Discord.

## Créditos

- **Morangos RP** — Willian (Kokero) e Wallace.
- **Base Creative V5** — Summerz.
- Os avisos e licenças encontrados nos componentes continuam junto aos respectivos arquivos. Os créditos identificam a autoria e a origem dos componentes.

## Sobre esta cópia

Uma versão anterior do servidor circulou fora da distribuição dos autores e pode conter arquivos maliciosos. Esta é uma cópia de revisão preparada a partir do backup fornecido pelo proprietário. O funcionamento integral desta cópia ainda precisa ser validado em ambiente isolado.

- Credenciais e webhooks encontrados na triagem foram substituídos por valores de exemplo.
- Backups compactados, dependências instaladas, inicializadores, banco com registros e arquivos locais de desenvolvimento foram excluídos. Os arquivos SQL de estrutura foram preservados.
- Recursos de celular, uma integração auxiliar e versões empacotadas do oxmysql ficaram fora da cópia enquanto são revisados. A restauração dessas partes depende de fontes confiáveis e das permissões de redistribuição aplicáveis.

## Estrutura

- `MorangosRPv5/resources/` reúne os recursos de jogo.
- `MorangosRPv5/config/resources.cfg.example` registra a configuração histórica como referência para revisão.
- `MorangosRPv5/database_limpa.sql` e `MorangosRPv5/summerz_propertys.sql` contêm estruturas SQL.
- `bot-morangos/` contém o projeto do bot do Discord e seus manifestos de dependências.

Para uma futura instalação, use um ambiente de teste e credenciais novas. Revise os recursos e as versões das dependências antes de habilitá-los. Se os tokens e webhooks antigos ainda estiverem ativos, revogue-os nas plataformas de origem.
