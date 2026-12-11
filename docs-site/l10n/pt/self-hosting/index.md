# Auto-hospedagem

O Casama roda no Casama Cloud, ou no seu próprio computador ou servidor. Na auto-hospedagem, um único computador com Docker executa toda a pilha: Supabase (Postgres, Auth, REST e Realtime), a API e o worker do Casama, o supervisor da sandbox e o proxy de saída para os computadores dos bots, o relay TURN para a visualização ao vivo e o Caddy para HTTPS. Você traz suas próprias chaves de modelo ou um modelo que você mesmo executa.

## Personal e Business

| | Personal | Business |
| --- | --- | --- |
| **Para** | Uma pessoa, uso pessoal. Não é para trabalho nem para empresas | Trabalho e empresas |
| **Preço** | Grátis | US$29 por pessoa ativa por mês, ou US$24 por mês na cobrança anual. [Fale conosco](mailto:partners@casama.ai) |
| **Como obter** | Entre com sua conta do Casama | Uma chave Business. Uma chave de teste de 30 dias pode ser pedida em [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **Pessoas** | Um membro | Pessoas ativas até o número de vagas da licença |
| **Bots** | Quantos o seu computador aguentar | Quantos o seu computador aguentar |
| **Modelos** | Suas próprias chaves de provedor e endpoints compatíveis com OpenAI, incluindo os locais, grátis. Ou os [modelos do Casama Cloud](/self-hosting/casama-link-cloud) com qualquer plano do Cloud | Suas próprias chaves de provedor e endpoints compatíveis com OpenAI, grátis. Ou os [modelos do Casama Cloud](/self-hosting/casama-link-cloud) com qualquer plano do Cloud |
| **Compartilhamento do espaço de trabalho, SSO, exportação de auditoria** | Não | Business. SSO e encaminhamento de auditoria vêm com as licenças anuais |

Uma licença Personal inclui um endereço do [Casama Link](/self-hosting/remote-access) para o seu celular. A licença se renova sozinha, on-line. Quando uma expira, seus dados continuam sendo seus, para ler e exportar. Veja [Licenças](/self-hosting/licenses).

## O que é aberto e o que é fechado

Os apps do Casama, o `computerd`, os SDKs, a CLI e o servidor MCP são de código aberto (AGPL-3.0 e Apache-2.0), assim como tudo o que decide o que um bot pode fazer: as regras de segurança, o computador do bot e a proteção de rede dele. O Casama Cloud roda no Casama Engine, que não é de código aberto.

Para executar o motor por conta própria, você o instala como imagens de contêiner assinadas, mediante uma licença. As imagens não exigem login em registro. As partes abertas, incluindo as imagens dos computadores e o proxy de saída, são compiladas a partir do código-fonte público. Veja [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Duas formas de instalar

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[No seu computador](/self-hosting/desktop):** um clique no app para Mac baixado de casama.ai, ou no app de desktop para Windows ou Linux.
- **[Em um servidor](/self-hosting/server):** a versão de auto-hospedagem do GitHub, instalada com `install.sh` ou `casama selfhost install`.

Depois, veja [Atualizações e reversão](/self-hosting/updates), [O que volta para casa](/self-hosting/what-goes-home), [Configuração](/self-hosting/configuration) e [Operações](/self-hosting/operations).

## O que você recebe

A instalação inicia estes serviços com o Docker Compose (projeto `casama-selfhost`, para nunca colidir com outra pilha do Casama no mesmo computador):

| Serviço         | O que faz                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | O único endereço público. Obtém certificados TLS automaticamente e encaminha as solicitações para a API, o Supabase ou o app web. |
| `api`           | A API do Casama (porta 8787 dentro da pilha), mais as páginas na porta 8790.                                         |
| `worker`        | Executa os bots: chats, rotinas, memória, conexões e tarefas agendadas.                                          |
| `db`            | Supabase Postgres 17. Guarda todos os dados, inclusive segredos criptografados no Supabase Vault.                         |
| `auth`          | Supabase Auth (contas, login, login em duas etapas, SAML SSO).                                               |
| `rest`          | PostgREST, usado pelos apps para leitura.                                                                       |
| `realtime`      | Supabase Realtime, que envia aos apps as atualizações de chats e execuções.                                           |
| `kong`          | O gateway do Supabase na frente do Auth, do REST e do Realtime.                                                    |
| `migrate`       | Roda uma vez a cada início. Espera o Auth e o Realtime e depois aplica as migrações do banco de dados do Casama.             |
| `supervisor`    | Cria, coloca para dormir e acorda os computadores dos bots. É o único serviço com acesso ao socket do Docker.                   |
| `egress`        | O único caminho dos computadores até a internet. Bloqueia endereços privados, de loopback e de metadados da nuvem.        |
| `turn`          | Um relay coturn para a visualização ao vivo de computadores desktop.                                                           |

Perfis opcionais do Compose adicionam mais:

| Perfil      | Serviços                                   | Para ativar, use                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter e Grafana      | A opção do instalador `--monitoring`                |
| `search`     | SearXNG, busca gratuita na web para bots          | A opção do instalador `--search`                            |
| `backup`     | Backups externos diários                     | A opção do instalador `--backups`                           |
| `link`       | `connector`: o túnel do Casama Link, um endereço público sem domínio | `casama selfhost remote on`, veja [Usar seu servidor no celular](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, para **Exportar PDF** nas páginas     | Veja [PDFs de páginas](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, armazenamento de objetos compatível com S3    | Veja [Armazenamento de objetos](/self-hosting/configuration#object-storage) |

Como uma solicitação flui:

```text
Apps, CLI, browser
        |
        v
  Caddy :80/:443 --- /v1, /hooks, /link, /oauth, /mcp, /a2a, ----> api :8787
        |      |     /links, /telephony, /healthz, /readyz, /.well-known/...
        |      \---- /auth/v1, /rest/v1, /realtime/v1 --------> kong ---> auth, rest, realtime
  Caddy :8790 ------ Pages (bots' web pages, own origin) ------> api :8790

  worker ---> supervisor ---> computer containers (one private network each)
                                   |-- internet only through egress
                                   \-- live view media only through turn :3478
```

Os computadores dos bots são contêineres Docker chamados `casama-c-<id>`. Eles rodam com um usuário não root, sistema de arquivos raiz somente leitura, sem capacidades do Linux, com limites de CPU, memória e processos, e em uma rede privada cuja única saída é o proxy de saída. Veja [Provedores de computadores](/self-hosting/computers) para detalhes e para executar computadores no E2B, Daytona, Kubernetes e outros.

## Relacionados

- [Instalar no seu computador](/self-hosting/desktop)
- [Instalar em um servidor](/self-hosting/server)
- [Licenças](/self-hosting/licenses)
- [Atualizações e reversão](/self-hosting/updates)
- [O que volta para casa](/self-hosting/what-goes-home)
- [Configuração](/self-hosting/configuration)
- [Operações](/self-hosting/operations)
- [Provedores de computadores](/self-hosting/computers)
- [Usar seu servidor no celular](/self-hosting/remote-access)
- [Modelos, computadores e créditos do Casama Cloud](/self-hosting/casama-link-cloud)
- [Migrar para o Casama Cloud](/self-hosting/move-to-cloud)
- [Solução de problemas](/self-hosting/troubleshooting)
- [Início rápido](/quick-start)
- [CLI](/develop/cli)
- [Bot de IA auto-hospedado com Docker, passo a passo](https://casama.ai/learn/how-to-self-host-an-ai-agent) (em casama.ai)
