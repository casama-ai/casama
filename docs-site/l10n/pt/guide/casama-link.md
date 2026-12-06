# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

O Casama Link conecta um servidor do Casama que você mesmo roda a um espaço de trabalho do Casama Cloud. Ele se chamava Casama Connect, e a parte paga, Cloud Connect.

Ele tem duas partes. Você pode usar qualquer uma delas, ou as duas.

| Parte | O que ela dá ao seu servidor | Custo | Por onde começar |
| --- | --- | --- | --- |
| **Acesso remoto** | Um endereço `https://….casama.link` que seu celular consegue acessar sem domínio nem portas abertas, login escaneando um código e notificações nos apps da App Store e do Google Play | Grátis em todos os planos. Vídeo ao vivo longe do computador vem com o Plus ou superior. | [Usar seu servidor no celular](/self-hosting/remote-access) |
| **Computadores na nuvem e créditos** | Computadores de bots que rodam no Casama Cloud e chamadas de modelo pagas com créditos do Casama Cloud | Cobrado do espaço de trabalho na nuvem | [Computadores na nuvem e créditos](/self-hosting/casama-link-cloud) |

O Casama Link precisa de uma conta do Casama Cloud. Veja [Cadastro](/guide/getting-an-invite).

Seus bots, chats, memória e arquivos ficam no seu servidor de qualquer forma. O Casama Cloud guarda um registro do servidor vinculado (o nome, o endereço e quando ele deu sinal pela última vez) e repassa o que a parte que você usa precisa: notificações para o acesso remoto, comandos de computador e chamadas de modelo para a parte paga.

<ReelEmbed id="i2" />

## De qual eu preciso?

- **Meu servidor roda no meu Mac ou PC, e quero usá-lo pelo celular.** Acesso remoto. Rode `casama selfhost remote on`, ou escolha **Usar no celular** em **Configurações → Casama Link** no app para computador.
- **Meu servidor tem um domínio próprio, mas as notificações não chegam aos apps das lojas.** Só a parte de notificações do acesso remoto: `casama selfhost remote link`. Veja [Vincular sem um endereço](/self-hosting/remote-access#link-without-an-address).
- **Não quero hospedar computadores de bots nem gerenciar chaves de modelo.** Computadores na nuvem e créditos.
- **A máquina do meu servidor não consegue rodar computadores de bots.** Os computadores na nuvem dão aos bots do servidor um lugar para rodar. Veja [Computadores na nuvem e créditos](/self-hosting/casama-link-cloud).

## Chaves

Cada servidor vinculado tem uma chave (`kcc_…`) em `CASAMA_CLOUD_KEY`. O que a chave pode fazer depende de como ela foi criada:

| Criada por | Pode | Gasta créditos |
| --- | --- | --- |
| Vinculação (`casama selfhost remote on` ou `remote link`, ou o app para computador) | Manter um endereço, enviar notificações | Não |
| **Nova chave do Casama Link** na tela de Cobrança do Casama Cloud | Computadores na nuvem, créditos de modelo | Sim |
| A API (`POST /v1/orgs/{id}/link/keys` com `scopes`) | Qualquer combinação das quatro | Se incluir computadores ou modelos |

Proprietários e administradores do espaço de trabalho veem os servidores vinculados e as chaves no Casama Cloud em **Configurações → Cobrança**, em **Cobranças por servidor, servidores do Casama Link e chaves**. Revogar uma chave impede na hora que aquele servidor a use, e remove o endereço dele, se tiver um.

## Veja também

- [Usar seu servidor no celular](/self-hosting/remote-access)
- [Computadores na nuvem e créditos](/self-hosting/casama-link-cloud)
- [Auto-hospedagem](/self-hosting/)
- [Uso, orçamentos e planos](/guide/usage)
- [Privacidade e segurança](/guide/privacy)
