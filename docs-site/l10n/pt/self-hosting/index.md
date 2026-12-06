# Auto-hospedagem

::: info Disponível a partir da próxima versão
A auto-hospedagem volta na próxima versão. Até ela sair, os downloads, comandos e botões do app destas páginas ainda não estão disponíveis.
:::

O Casama roda no Casama Cloud, ou no seu próprio computador ou servidor. Na auto-hospedagem, uma única máquina com Docker roda a pilha inteira: Supabase (Postgres, Auth, REST e Realtime), a API e o worker do Casama, o supervisor do sandbox e o proxy de saída para os computadores dos bots, o relay TURN para a visualização ao vivo e o Caddy para HTTPS. Você traz suas próprias chaves de modelo ou um modelo que você mesmo roda.

## Pessoal e empresarial

| | Pessoal | Empresarial |
| --- | --- | --- |
| **Para** | Uma pessoa, uso pessoal. Não serve para trabalho nem para empresas | Trabalho e empresas |
| **Preço** | Grátis | US$ 29 por usuário ativo por mês, ou US$ 24 por mês com cobrança anual. [Fale com a gente](mailto:partners@casama.ai) |
| **Como obter** | Entre com sua conta do Casama | Uma chave empresarial. Uma chave de teste de 30 dias está em [casama.ai/self-hosted](https://casama.ai/self-hosted) |
| **Pessoas** | Um membro | Usuários ativos até o número de vagas da licença |
| **Bots** | Quantos a sua máquina aguentar | Quantos a sua máquina aguentar |
| **Modelos** | Suas próprias chaves de provedor e endpoints compatíveis com OpenAI, incluindo os locais, grátis. Ou os [modelos do Casama Cloud](/self-hosting/casama-link-cloud) com qualquer plano do Cloud | Suas próprias chaves de provedor e endpoints compatíveis com OpenAI, grátis. Ou os [modelos do Casama Cloud](/self-hosting/casama-link-cloud) com qualquer plano do Cloud |
| **Compartilhamento do espaço de trabalho, SSO, exportação de auditoria** | Não | Empresarial. SSO e encaminhamento de auditoria vêm com as licenças anuais |

Uma licença pessoal inclui um endereço do [Casama Link](/self-hosting/remote-access) para o seu celular. Uma licença se renova sozinha online. Quando uma acaba, seus dados continuam seus para ler e exportar. Veja [Licenças](/self-hosting/licenses).

## O que é aberto e o que é fechado

Os apps do Casama, o `computerd`, os SDKs, a CLI e o servidor MCP são de código aberto (AGPL-3.0 e Apache-2.0), assim como tudo o que decide o que um bot pode fazer: as regras de segurança, o computador do bot e sua proteção de rede. O Casama Cloud roda sobre o Casama Engine, que não é código aberto.

Para rodar o motor por conta própria, você o instala como imagens de contêiner assinadas mediante uma licença. As imagens não exigem login em registry. As partes abertas, incluindo as imagens dos computadores e o proxy de saída, são criadas a partir do código público. Veja [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md).

## Duas formas de instalar

<ReelStrip :ids="['k5', 'i3b', 'i3', 'i2']" />

- **[No seu computador](/self-hosting/desktop):** um clique no app para Mac baixado de casama.ai, ou no app de desktop para Windows ou Linux.
- **[Em um servidor](/self-hosting/server):** a versão de auto-hospedagem do GitHub, instalada com `install.sh` ou `casama selfhost install`.

Depois veja [Atualizações e reversão](/self-hosting/updates), [O que volta para casa](/self-hosting/what-goes-home), [Configuração](/self-hosting/configuration) e [Operação](/self-hosting/operations).

## O que você recebe

A instalação inicia estes serviços com o Docker Compose (projeto `casama-selfhost`, para nunca colidir com outra pilha do Casama na mesma máquina):

| Serviço         | O que faz                                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------------------------ |
| `caddy`         | O único endereço público. Obtém os certificados TLS automaticamente e roteia as requisições para a API, o Supabase ou o app web. |
| `api`           | A API do Casama (porta 8787 dentro da pilha), mais as Pages na porta 8790.                                         |
| `worker`        | Roda os bots: conversas, rotinas, memória, conexões e tarefas agendadas.                                          |
| `db`            | Supabase Postgres 17. Guarda todos os dados, incluindo os segredos criptografados no Supabase Vault.                         |
| `auth`          | Supabase Auth (contas, login, login em duas etapas, SSO SAML).                                               |
| `rest`          | PostgREST, usado pelos apps para leituras.                                                                       |
| `realtime`      | Supabase Realtime, que transmite as atualizações de conversas e execuções para os apps.                                           |
| `kong`          | O gateway do Supabase na frente do Auth, do REST e do Realtime.                                                    |
| `migrate`       | Roda uma vez a cada início. Espera o Auth e o Realtime e depois aplica as migrações do banco de dados do Casama.             |
| `supervisor`    | Cria, suspende e retoma os computadores dos bots. O único serviço com acesso ao socket do Docker.                   |
| `egress`        | A única rota dos computadores para a internet. Bloqueia endereços privados, de loopback e de metadados da nuvem.        |
| `turn`          | Um relay coturn para a visualização ao vivo dos computadores com desktop.                                                           |

Perfis opcionais do Compose adicionam mais:

| Perfil      | Serviços                                   | Como ativar                                    |
| ------------ | ------------------------------------------ | -------------------------------------------------- |
| `monitoring` | Prometheus, node-exporter e Grafana      | A opção do instalador `--monitoring`                |
| `search`     | SearXNG, busca na web grátis para os bots          | A opção do instalador `--search`                            |
| `backup`     | Backups externos diários                     | A opção do instalador `--backups`                           |
| `link`       | `connector`: o túnel do Casama Link, um endereço público sem domínio | `casama selfhost remote on`, veja [Usar seu servidor no celular](/self-hosting/remote-access) |
| `pdf`        | Gotenberg, para **Exportar PDF** nas páginas     | Veja [PDFs de páginas](/self-hosting/configuration#page-pdfs) |
| `s3`         | SeaweedFS, armazenamento de objetos compatível com S3    | Veja [Armazenamento de objetos](/self-hosting/configuration#object-storage) |

Como uma requisição flui:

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

Os computadores dos bots são contêineres Docker chamados `casama-c-<id>`. Eles rodam como um usuário sem root, com um sistema de arquivos raiz somente leitura, sem capabilities do Linux, com limites de CPU, memória e processos, e uma rede privada cuja única saída é o proxy de saída. Veja [Provedores de computadores](/self-hosting/computers) para os detalhes e para rodar computadores no E2B, Daytona, Kubernetes e outros.

## Veja também

- [Instalar no seu computador](/self-hosting/desktop)
- [Instalar em um servidor](/self-hosting/server)
- [Licenças](/self-hosting/licenses)
- [Atualizações e reversão](/self-hosting/updates)
- [O que volta para casa](/self-hosting/what-goes-home)
- [Configuração](/self-hosting/configuration)
- [Operação](/self-hosting/operations)
- [Provedores de computadores](/self-hosting/computers)
- [Usar seu servidor no celular](/self-hosting/remote-access)
- [Modelos, computadores e créditos do Casama Cloud](/self-hosting/casama-link-cloud)
- [Migrar para o Casama Cloud](/self-hosting/move-to-cloud)
- [Solução de problemas](/self-hosting/troubleshooting)
- [Início rápido](/quick-start)
- [CLI](/develop/cli)
- [Agente de IA auto-hospedado com Docker, passo a passo](https://casama.ai/learn/how-to-self-host-an-ai-agent) (em casama.ai)
