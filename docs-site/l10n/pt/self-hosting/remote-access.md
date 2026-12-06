# Usar seu servidor no celular (Casama Link)

Um servidor do Casama no seu próprio Mac ou PC normalmente só responde naquele computador. O Casama Link dá a ele um endereço `https://` que seu celular consegue acessar de qualquer lugar, sem domínio, sem configurar o roteador e sem abrir portas. Você entra no celular escaneando um código, e as notificações chegam aos apps do Casama da App Store e do Google Play.

Esta página leva você de um servidor no seu computador até o seu celular conectado a ele, e depois explica o que vai para onde, quanto custa e como desativar. O Casama Link também pode dar a um servidor auto-hospedado os computadores e os créditos de modelo do Casama Cloud; essa parte é cobrada e tem página própria: [Computadores na nuvem e créditos](/self-hosting/casama-link-cloud).

<ReelEmbed id="i2" />

## Antes de começar

Você precisa de:

- **Um servidor neste computador**, iniciado pela configuração **Executar neste Mac** do app de desktop ou instalado com `--local`. Veja [Instalar no seu computador](/self-hosting/desktop) e [Instalar em um servidor](/self-hosting/server).
- **Sua conta nesse servidor.** O acesso remoto se recusa a ativar enquanto ninguém tiver se cadastrado, porque ele fecha os cadastros, e a primeira conta, caso contrário, ficaria com quem achasse o endereço primeiro.
- **Uma conta grátis do Casama Cloud** em que você seja dono ou admin de um espaço de trabalho. Você pode criar uma enquanto aprova o vínculo: veja [Cadastro](/guide/getting-an-invite).
- **Porta de saída 7844, TCP e UDP.** O contêiner `connector` se conecta à Cloudflare por ela. A maioria das redes domésticas permite. Algumas redes corporativas e VPNs não.
- **Um Casama Cloud que distribua endereços.** A CLI e o app usam `https://api.casama.ai`. Se essa nuvem não distribuir endereços, o vínculo para com “This Casama Cloud does not give out addresses.”

Um servidor que já tem o próprio domínio `https://` não precisa de endereço. Ele ainda pode [se vincular só para notificações](#link-without-an-address).

## Configurar

### 1. Ative o acesso remoto

**No app de desktop**, no computador que roda o servidor:

1. Abra **Configurações** e depois **Casama Link** (em Conexões). A linha só aparece para o dono da instância do servidor.
2. Escolha **Usar no celular**.
3. Seu navegador abre a página **Vincular um servidor** do Casama Cloud. Entre se for pedido, confira se ela mostra o mesmo código do app, escolha o espaço de trabalho e escolha **Vincular**.
4. O app passa por **Vincular este servidor**, **Obter um endereço**, **Reiniciar o servidor** e **Conectar**. O reinício leva cerca de um minuto.
5. Quando terminar, o app mostra um QR code para o seu celular.

O botão **Usar no celular** só aparece quando o app está conectado ao servidor que ele mesmo instalou. Para um servidor instalado de outro jeito, a tela mostra o comando abaixo.

**Em um terminal**, na pasta de instalação do servidor:

```sh
casama selfhost remote on
```

Ele mostra um código e um link e abre o link em um navegador. Aprove o código lá (ele vale por 15 minutos). Depois o comando obtém o endereço, reinicia a pilha com ele, espera até três minutos pelo connector e mostra o endereço.

| Opção            | O que faz                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| `--name <name>`   | Como chamar este servidor no Casama Cloud. Padrão: o nome da máquina.              |
| `--invites`       | Permite que as pessoas que você convidar por e-mail criem uma conta. Veja [Quem pode se cadastrar](#who-can-sign-up). |
| `--no-invites`    | Fecha os cadastros de novo.                                                               |
| `--relink`        | Vincula de novo mesmo quando o servidor já tem uma chave, por exemplo depois que ela foi revogada.         |
| `--no-browser`    | Só mostra o link. Útil pelo SSH.                                               |
| `--cloud <url>`   | Usa outro Casama Cloud (padrão `CASAMA_CLOUD_URL`, depois `https://api.casama.ai`). |
| `-v`, `--verbose` | Mostra a saída do instalador enquanto o servidor reinicia.                              |

Verifique quando quiser:

```sh
casama selfhost remote status
```

Ele diz se o endereço responde de fora e, quando não responde, onde para: o registro do Casama Cloud, o connector ou o próprio endereço.

### 2. Ative o login em duas etapas

O endereço pode ser acessado de toda a internet. Ative o login em duas etapas da sua conta em **Configurações → Login em duas etapas**, para que uma senha adivinhada não baste. A tela do Casama Link lembra você até que faça isso.

### 3. Entre no celular

1. Instale o Casama pela App Store ou pelo Google Play.
2. Escaneie o código:
   - com a câmera do celular e depois abra o link, ou
   - na tela de login do app, escolha **Escanear um código do computador**.
3. O app pergunta **Entrar em** com o endereço do seu servidor. Escolha **Entrar**.

O código guarda o endereço do servidor e um código de login de uso único. Ele funciona uma vez, por cinco minutos, e mostrar um código novo invalida o antigo. Quem escanear o código entra como você, então não compartilhe uma foto dele. Cada vez que um código é usado, sua conta recebe um aviso de “Novo login”. Se sua conta tem login em duas etapas, o celular ainda pede a segunda etapa.

Para mostrar um código de novo:

- no app: **Configurações → Entrar em outro dispositivo**, ou **Mostrar código de acesso** na tela do Casama Link, ou
- em um terminal em que a CLI esteja conectada: `casama pair`.

Os dois funcionam em qualquer servidor do Casama, incluindo o Casama Cloud. Você também pode digitar o endereço manualmente: na tela de login do celular, escolha **Mais opções** e depois **Servidor**.

### 4. Mantenha o computador ligado

Os celulares só acessam o servidor enquanto o computador está ligado, ativo e online. No Mac, ative **Manter este Mac ativo enquanto estiver na tomada** na tela do Casama Link. Isso mantém o Mac ativo enquanto o Casama estiver aberto e o carregador estiver conectado. Em outros sistemas, mude as configurações de energia do próprio computador.

## Como funciona

```text
Phone ── https ──> Cloudflare edge ── tunnel ──> connector ──> Caddy ──> API, Auth, Pages
                   (*.casama.link)              (your computer, dials out on 7844)

Your server ── check-in every hour, notifications ──> Casama Cloud (control desk only)
```

1. **O vínculo.** Seu servidor pede um código ao Casama Cloud. Um dono ou admin do espaço de trabalho o aprova, e o servidor recebe uma chave (`kcc_…`) uma única vez. Essa chave pode manter um endereço e enviar notificações. Ela não pode gastar os créditos do espaço de trabalho.
2. **O endereço.** O Casama Cloud cria um túnel da Cloudflare para o seu servidor e dois nomes em `casama.link`: `https://<12 random characters>.casama.link` para o app, e o mesmo nome com `-p` para as [Pages](/guide/pages) dos bots, que ficam na própria origem delas.
3. **O connector.** O contêiner `connector` (o `cloudflared` da Cloudflare, em versão fixa) mantém o túnel aberto. Ele só faz conexões de saída, e nada no seu computador fica publicado na rede. A API busca o segredo do túnel no Casama Cloud e o entrega ao connector por um volume Docker privado.
4. **O tráfego do seu celular** vai para a borda da Cloudflare e desce pelo túnel até o seu computador. Ele nunca passa pelos servidores do Casama.
5. **Sinais de vida.** A cada hora, o servidor avisa o Casama Cloud que está lá. Se o túnel da Cloudflare foi recriado, o servidor busca o novo segredo. Se o connector ficar desconectado por cinco minutos, o servidor pede o túnel de novo. Perder o contato com o Casama Cloud nunca derruba um endereço que funciona: o segredo guardado mantém o connector rodando.
6. **O app no próprio computador do servidor** continua usando o endereço local (`CASAMA_LOCAL_URL`, por exemplo `http://localhost:8080`). Ele continua conectado e funciona sem internet. Só os outros dispositivos usam o endereço público.

### Quem pode ver o quê

| Parte                     | Quem pode ver                                                                                     |
| ------------------------ | -------------------------------------------------------------------------------------------------- |
| Suas conversas, arquivos e chamadas de API | Seu servidor, e a Cloudflare em trânsito: o TLS termina na borda da Cloudflare, como em qualquer site com proxy da Cloudflare, e o túnel até o seu computador é criptografado de novo. Os servidores do Casama nunca transportam nem guardam esse conteúdo. |
| Códigos de login            | Só o seu servidor. O código fica na parte do link depois do `#`, que os navegadores não enviam para `casama.ai`, e o celular o resgata no seu servidor. O Casama Cloud não consegue entrar no seu servidor. |
| Notificações            | O Casama Cloud as repassa para o Firebase e a Apple, com o texto, a menos que **Notificações privadas** esteja ativado. Ele não guarda o texto nem os tokens dos dispositivos. |
| Vídeo ao vivo de longe     | O relay repassa um vídeo que ele não consegue ler: o WebRTC o criptografa entre o computador do bot e o seu celular. |
| O registro do seu servidor     | O Casama Cloud guarda o espaço de trabalho ao qual ele está vinculado, o nome e o id dele, o endereço, a plataforma e a versão que ele informa, e quando ele deu sinal pela última vez. |

O que o Casama Cloud pode fazer: ele roda os túneis e os nomes `casama.link` na própria conta da Cloudflare, então pode tirar um endereço do ar ou apontá-lo para outro lugar. Ele não consegue ler o que passa pelo túnel. Se você não quer nenhum terceiro no caminho, dê ao servidor um domínio próprio ou use uma rede privada, como uma VPN.

## Quem pode se cadastrar

Ativar o acesso remoto define `DISABLE_SIGNUP=true`, porque qualquer pessoa que descobrir o endereço consegue chegar à tela de login. Quem já tem conta entra como antes; o app diz a todas as outras pessoas “Este servidor não está aceitando novas contas.”

Para deixar mais pessoas entrarem, ative **Permitir cadastro de pessoas convidadas** na tela do Casama Link (ou rode `casama selfhost remote on --invites`). A partir daí, só um endereço de e-mail com um convite pendente para um espaço de trabalho do seu servidor pode criar uma conta. O hook de cadastro do servidor verifica isso antes de a conta ser criada e recusa o cadastro se a verificação não puder rodar. O servidor reinicia para mudar essa configuração.

## Notificações

Os apps da App Store e do Google Play só aceitam notificações enviadas com a chave do Firebase do próprio Casama, e toques de chamada no iPhone com a chave da Apple do próprio Casama. Por isso, um servidor vinculado sem uma chave do Firebase própria (`FCM_SERVICE_ACCOUNT`) entrega as notificações e os toques de chamada ao Casama Cloud, que os repassa.

**Notificações privadas** (na tela do Casama Link, só para o dono da instância) mantém o texto no seu servidor. O celular então mostra “Nova atividade”, os toques de chamada mostram “Casama” em vez do nome do bot, e o app carrega o resto do seu servidor quando você o abre. A opção vale em segundos, sem reiniciar.

O progresso de um bot na Tela Bloqueada (uma Atividade ao Vivo no iPhone, ou a notificação ao vivo do Android) segue o mesmo caminho, para continuar atualizado com o app fechado. Com Notificações privadas ativado, o Casama Cloud só recebe se o bot está trabalhando, precisa de você ou terminou: o celular mostra isso com as próprias palavras, sem o nome do bot nem a etapa. Um servidor que não consegue enviar push nenhum ainda atualiza a Tela Bloqueada enquanto o app estiver aberto.

Sem vínculo, um servidor auto-hospedado ainda preenche a caixa de entrada do app; ele só não consegue enviar push para os apps das lojas.

## Visualização ao vivo longe do computador

A visualização ao vivo do desktop de um bot é um vídeo que passa por um relay. O relay do seu servidor só escuta no seu computador, então:

| Onde você assiste                           | O que você recebe                                                       |
| ----------------------------------------- | ------------------------------------------------------------------ |
| No computador que roda o servidor       | Vídeo ao vivo, como sempre. Não precisa de internet.                         |
| Em qualquer outro lugar, plano Plus ou superior do Casama Cloud | Vídeo ao vivo pelo relay do Casama Cloud, e você pode assumir o controle. |
| Em qualquer outro lugar, plano Grátis                   | A tela como captura, mais ou menos uma vez por segundo.                    |

“Em qualquer outro lugar” inclui um celular no mesmo Wi-Fi: ele também acessa o servidor pelo endereço público. O plano é o do espaço de trabalho do Casama Cloud ao qual o servidor está vinculado. A tela do Casama Link (**Visualização ao vivo fora daqui**) e `casama selfhost remote status` dizem qual se aplica.

Como o relay é acessado: seu celular se conecta direto a ele. O computador de um bot não tem rota para a internet além do proxy de saída, então, com o acesso remoto ativado, o contêiner `turn` encaminha mais uma porta (3479, nunca publicada) para esse relay e para nenhum outro lugar. O relay só aceita credenciais de vida curta que seu servidor obtém do Casama Cloud. Elas duram até 12 horas, e um servidor pode pedi-las no máximo 24 vezes por dia.

## Quando o celular não consegue acessar o servidor

Se o servidor parar de responder com o app aberto, uma barra sobre o app mostra **Não foi possível alcançar seu servidor Casama**, ou **Seu servidor está offline** quando a Cloudflare respondeu mas o seu computador não (o computador está em repouso, desligado ou sem internet). O app verifica de novo a cada 10 segundos e quando você o traz de volta para o primeiro plano, e recarrega sozinho assim que o servidor responde. **Tentar novamente** verifica na hora.

## Servidores por plano

Um espaço de trabalho do Casama Cloud pode vincular esta quantidade de servidores ao mesmo tempo:

| Plano | Servidores | Vídeo ao vivo longe do computador |
| ---- | ------- | --------------------------------- |
| Grátis | 1       | Não (capturas de tela)                  |
| Plus | 1       | Sim                               |
| Pro  | 3       | Sim                               |
| Max  | 10      | Sim                               |

O endereço, o login por QR code e as notificações são grátis em todos os planos. Veja [Uso, orçamentos e planos](/guide/usage).

## Limites

- Os uploads pelo endereço são limitados a 100 MB cada, e uma resposta precisa começar em até 100 segundos. Esses são limites da Cloudflare.
- O endereço é aleatório, mas não é secreto. Trate o servidor como público: uma boa senha e login em duas etapas.
- As notificações pelo Casama Cloud são limitadas a 2.000 dispositivos por hora por servidor.
- Um servidor que não dá sinal há 14 dias pode ter o túnel guardado. O endereço continua, e o túnel volta em até um minuto depois que o servidor inicia de novo.
- Um endereço que você desativou, ou um servidor que foi removido, mantém o nome reservado por 90 dias.
- Endereços usados para phishing ou malware são tirados do ar. Denuncie um em [casama.link](https://casama.link/#report) ou para `security@casama.ai`.

## Desativar

No app: **Configurações → Casama Link → Desativar**. Em um terminal:

```sh
casama selfhost remote off
```

O endereço para de responder, o connector para, e o servidor volta a responder só neste computador. Todas as configurações que o acesso remoto mudou voltam ao que eram, incluindo os cadastros. O servidor continua vinculado: ativar de novo dá a ele o mesmo endereço.

Para desvincular por completo, remova o servidor no seu espaço de trabalho do Casama Cloud: **Configurações → Cobrança**, abra **Cobranças por servidor, servidores do Casama Link e chaves**, encontre-o em **Servidores vinculados** e escolha **Remover**. Isso libera a vaga dele no plano, mesmo quando o servidor está offline ou não existe mais.

## Vincular sem endereço

Um servidor com domínio próprio já tem um endereço, mas sem uma chave do Firebase própria ele não consegue notificar os apps das lojas. Vincule-o ao Casama Cloud só para notificações e toques de chamada:

```sh
casama selfhost remote link
```

Ele mostra um código para aprovar, salva a chave e reinicia o servidor. Nada muda em quem consegue acessar o servidor: sem endereço, sem túnel, e os cadastros continuam como estão. **Notificações privadas** funciona do mesmo jeito. `remote link` aceita `--name`, `--cloud`, `--relink`, `--no-browser` e `--verbose`.

## O que é definido

`casama selfhost remote on` e o app de desktop escrevem estas configurações no `.env` e depois rodam o instalador de novo, que inicia o contêiner `connector` (perfil `link` do Compose). Você não deve precisar editá-las manualmente.

| Nome                     | O que guarda                                                                 |
| ------------------------ | ----------------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `on` ou `off`. `on` inicia o connector e o encaminhador do relay.             |
| `CASAMA_CLOUD_URL`, `CASAMA_CLOUD_KEY` | O vínculo com o Casama Cloud. Uma chave vinculada mantém um endereço e envia notificações. Ela não pode gastar dinheiro. |
| `CASAMA_INSTANCE_ID`     | O id deste servidor no Casama Cloud. O mesmo id recebe de volta o mesmo endereço.      |
| `CASAMA_PUBLIC_URL`, `CASAMA_PAGES_URL` | O endereço público, e o das páginas dos bots.               |
| `CASAMA_LOCAL_URL`       | O endereço neste computador, que o app dele continua usando.                   |
| `DISABLE_SIGNUP`, `SIGNUP_INVITED_ONLY`, `SIGNUP_HOOK_ENABLED`, `SIGNUP_HOOK_URI` | Quem pode criar uma conta. Veja [Quem pode se cadastrar](#who-can-sign-up). |
| `TRUSTED_CLIENT_IP_HEADER`, `AUTH_RATE_LIMIT_HEADER` | `cf-connecting-ip`, para que os limites de taxa contem quem realmente chamou. |
| `CASAMA_REMOTE_ACCESS_BEFORE` | Os valores de antes, para que desativar os restaure exatamente.            |

`casama selfhost up`, `down` e `logs` adicionam o perfil `link` sozinhos enquanto o acesso remoto estiver ativado.

## Solução de problemas

Comece com `casama selfhost remote status` e depois veja [Acesso remoto](/self-hosting/troubleshooting#remote-access-casama-link) em Solução de problemas. Ela segue o caminho da requisição: o celular, a Cloudflare, o connector e o Casama Cloud.

## Veja também

- [Visão geral do Casama Link](/guide/casama-link)
- [Computadores na nuvem e créditos](/self-hosting/casama-link-cloud)
- [Auto-hospedagem](/self-hosting/)
- [Configuração](/self-hosting/configuration#casama-link)
- [Solução de problemas](/self-hosting/troubleshooting#remote-access-casama-link)
- [CLI](/develop/cli)
