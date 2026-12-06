# Início rápido

Entre e dê ao seu primeiro bot uma tarefa. Cerca de 15 minutos.

O Casama roda no Casama Cloud, ou no seu próprio computador ou servidor. A maioria das pessoas começa pelo Casama Cloud.

Use o [Casama Cloud](https://casama.ai/download) no app ou em [app.casama.ai](https://app.casama.ai) e pule para a [etapa 5](#_5-meet-your-first-bot). Você também pode começar sem instalar nada, mandando uma mensagem para [@casama_ai_bot](https://t.me/casama_ai_bot) no Telegram, um e-mail para **get@casama.app** ou uma mensagem para o Casama no [Messenger](https://m.me/1539129842611601). Veja [Apps de chat](/guide/chat-apps).

<ReelEmbed id="k4" />

## 1. Ou rode seu próprio servidor

Grátis para o uso pessoal de uma pessoa; o uso empresarial exige uma [licença](/self-hosting/licenses). Escolha uma opção:

- **No seu computador:** no app para Mac do casama.ai, ou no app para Windows ou Linux, escolha **Executar neste Mac** (**Executar neste computador**) na tela de login. Veja [Instalar no seu computador](/self-hosting/desktop). A configuração cobre as etapas 2 a 4.
- **Em um servidor:** rode `casama selfhost install --domain casama.example.com` (ou `--local`). Veja [Instalar em um servidor](/self-hosting/server).

## 2. Instale um cliente

- **Apps**: iOS, iPadOS, Android, macOS, Windows, Linux e web. Em um Mac, baixe o app em [casama.ai/download](https://casama.ai/download) em vez da Mac App Store se quiser que os bots usem seu Mac ou rodar um servidor nele; veja [qual app para Mac baixar](/faq#should-i-get-the-mac-app-from-the-website-or-the-mac-app-store).
- **CLI**: `brew install stackwares/tap/casama`, ou baixe um binário na [página de versões](https://github.com/casama-ai/casama-releases/releases). Veja [CLI](/develop/cli).

## 3. Entre no seu servidor

**No app:**

1. Toque em **Vamos lá**.
2. Toque em **Mais opções** e depois no botão que mostra o servidor atual (**Servidor:** seguido de um endereço). Digite o endereço do seu servidor (por exemplo, `https://casama.example.com`, ou o endereço que o `--local` mostrou) e toque em **Conectar**.
3. Toque em **Continuar com e-mail** → **Usar senha** → **Primeira vez aqui? Crie uma conta** e digite um e-mail e uma senha.

A primeira conta em um servidor se torna a proprietária dele.

::: info Links por e-mail, Google e Apple
Entrar com um link enviado por e-mail exige que o servidor envie e-mails, e o login com Google e Apple precisa estar configurado no servidor. Um servidor novo não tem nenhum dos dois, então comece com uma senha. Veja [Configuração](/self-hosting/configuration).
:::

**Com a CLI:**

```sh
casama config --api-url https://casama.example.com
casama signup --email you@example.com
```

## 4. Adicione um modelo

Os bots precisam de um modelo. No Casama Cloud, eles já têm um. No seu próprio servidor, abra **Configurações** → **Chaves de modelo** e escolha uma destas opções:

- **Continuar com ChatGPT** para usar um plano do ChatGPT que você já paga. Isso exige o app para desktop, ou `casama credential chatgpt` na CLI.
- **Adicionar chave** para OpenRouter, OpenAI, Anthropic, Google ou xAI.
- **Adicionar chave** → **Servidor compatível com a OpenAI** para um modelo local servido pelo Ollama, LM Studio ou vLLM. Use um endereço que o servidor consiga acessar: em um servidor auto-hospedado, é o endereço de rede da máquina do modelo, e não `localhost`, liberado com `OUTBOUND_ALLOW_CIDRS` (veja [Configuração](/self-hosting/configuration)). Chamadas a um modelo local não custam nada.

Com a CLI:

```sh
casama credential add --provider openrouter      # prompts for the key
casama credential chatgpt                        # or sign in with a ChatGPT plan
casama credential add --provider openai_compatible --base-url http://192.168.1.20:11434/v1
```

## 5. Conheça seu primeiro bot

Na primeira vez que você entra, o app pergunta **Como os bots devem chamar você?**, depois cria um espaço de trabalho com o seu nome e um bot pessoal chamado Casama, e abre o chat dele. Esta é a conversa **Geral** do bot, onde chegam as perguntas rápidas, os resumos e as sugestões dele. O chat começa vazio, com blocos para **Conecte seus apps** e alguns pedidos iniciais em que você pode tocar. Prefere configurar tudo você mesmo? Escolha **Configurar manualmente** enquanto o espaço de trabalho está sendo criado.

Seu primeiro bot já vem com os avisos ativados: toda manhã ele envia um resumo e, durante o dia, procura coisas em que poderia ajudar e as oferece como sugestões que você aceita ou dispensa. Veja [Rotinas e gatilhos](/guide/routines#check-ins).

Com a CLI:

```sh
casama org create "My team" && casama org use my-team
casama credential list                           # find your key's id
casama bot create Anna --credential <id>
casama chat Anna "Research the top three open-source vector databases and write a comparison to report.md"
```

## 6. Dê a ele um trabalho de verdade

Experimente uma tarefa que precise do computador dele:

> Encontre os cinco frameworks web em Rust com mais estrelas no GitHub, compare as versões mais recentes deles e salve uma tabela em `frameworks.md`.

Abra o computador do bot para vê-lo trabalhar. Quando ele quiser fazer algo arriscado, uma aprovação aparece no chat e como notificação. O que ele cria, como a tabela acima, relatórios, imagens e sites, fica guardado na [Biblioteca](/guide/library).

::: tip Está funcionando?
O Casama é de código aberto. Se ele for útil para você, uma [estrela no GitHub](https://github.com/casama-ai/casama) ajuda outras pessoas a encontrá-lo.
:::

## Próximos passos

- Conecte suas ferramentas: [Apps e conexões](/guide/connections)
- Coloque-o em um agendamento: [Rotinas e gatilhos](/guide/routines)
- Decida o que ele pode fazer sozinho: [Autonomia e aprovações](/guide/autonomy)
- Convide sua equipe: [Espaços de trabalho e equipes](/guide/workspaces)
- Fale com ele pelo Slack, Teams, Telegram e mais: [Apps de chat](/guide/chat-apps)
- Use-o na sua ferramenta de programação: [Conectar apps de IA](/guide/mcp)
