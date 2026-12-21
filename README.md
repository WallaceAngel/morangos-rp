# Morangos RP

Servidor brasileiro de **GTA V Roleplay** para FiveM, desenvolvido durante a pandemia. O servidor original foi testado e era funcional, conforme confirmado por seus desenvolvedores. Este acervo reúne os recursos do servidor, a estrutura do banco de dados e o código do bot do Discord.

## Créditos

- **Morangos RP** — Willian (Kokero) e Wallace.
- **Base Creative V5** — Summerz.
- Os avisos e licenças encontrados nos componentes continuam junto aos respectivos arquivos. Os créditos identificam a autoria e a origem dos componentes.

## Sobre esta cópia

Uma versão anterior do servidor circulou fora da distribuição dos autores e pode conter arquivos maliciosos. Esta é a versão sanitizada do backup disponibilizado pelo proprietário. A revisão estática foi concluída, e o funcionamento integral desta publicação ainda precisa ser confirmado com as dependências e a configuração atuais no FiveM.

- Credenciais e webhooks encontrados na triagem foram substituídos por valores de exemplo.
- Backups compactados, dependências instaladas, inicializadores, banco com registros e arquivos locais de desenvolvimento foram excluídos. Os arquivos SQL de estrutura foram preservados.
- Recursos de celular, uma integração auxiliar e versões empacotadas do oxmysql ficaram fora da cópia enquanto são revisados. A restauração dessas partes depende de fontes confiáveis e das permissões de redistribuição aplicáveis.

## Estrutura

- `MorangosRPv5/resources/` reúne os recursos de jogo.
- `MorangosRPv5/config/resources.cfg.example` contém a ordem de inicialização revisada.
- `MorangosRPv5/database_limpa.sql` e `MorangosRPv5/summerz_propertys.sql` contêm estruturas SQL.
- `bot-morangos/` contém o projeto do bot do Discord e seus manifestos de dependências.

Para uma futura instalação, use um ambiente de teste e credenciais novas. Revise os recursos e as versões das dependências antes de habilitá-los. Se os tokens e webhooks antigos ainda estiverem ativos, revogue-os nas plataformas de origem.

## Teste local do FiveM

1. Instale o FXServer oficial em uma máquina virtual dedicada e obtenha uma chave Cfx em sua conta.
2. Copie `MorangosRPv5/server.cfg.example` para `server.cfg` e `server.local.cfg.example` para `server.local.cfg`. Preencha a chave e uma conexão de banco exclusiva para o teste. O servidor escuta apenas no endereço local.
3. Importe a estrutura dos arquivos SQL em uma instância MariaDB de teste. Instale o oxmysql de uma versão oficial compatível com a base em `resources/[sql]/oxmysql`.
4. Execute o FXServer a partir da pasta MorangosRPv5 com `+exec server.cfg`. Verifique o console antes de conectar pelo FiveM.

O segundo recurso de entregas foi preservado em `review-resources/deliver-jobs` porque compartilha o nome e os eventos da versão ativa. Os recursos ausentes e a tela de carregamento permanecem desabilitados. As prévias de roupas e tatuagens precisam de novos arquivos de imagem locais para voltar a aparecer. Os registros do bot são anexados ao canal de logs do Discord, que deve ser restrito à equipe.
