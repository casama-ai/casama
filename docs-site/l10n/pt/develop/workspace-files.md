# Rotinas e habilidades como arquivos

Cada rotina e habilidade de um espaço de trabalho pode existir como um arquivo Markdown. Exporte-as para uma pasta, edite-as em qualquer editor, revise as mudanças em pull requests e importe-as de volta. Ou conecte um repositório do GitHub e deixe o Casama manter os dois lados sincronizados.

Exportar, importar e sincronizar com Git são ações para proprietários e administradores do espaço de trabalho, porque os arquivos cobrem todos os bots do espaço de trabalho.

## A estrutura de pastas

```text
casama-files/
├── casama.json                     which folder is which bot
├── invoicer/                       one folder per bot
│   ├── routines/
│   │   └── weekly-chase.md         one file per routine
│   └── skills/
│       └── dunning/
│           ├── SKILL.md            one folder per skill
│           └── templates/
│               └── reminder.md     files the skill uses
└── workspace/
    └── skills/
        └── house-style/
            └── SKILL.md            a skill every bot in the workspace has
```

As pastas dos bots têm o nome do bot (em minúsculas, com hifens). `workspace/` é reservada para as habilidades que todo o espaço de trabalho compartilha.

### casama.json

O índice que liga as pastas aos bots:

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

Na importação, uma pasta corresponde a um bot pelo `id` em `casama.json`. Sem correspondência ali (ou sem nenhum `casama.json`), o Casama compara o nome da pasta com os nomes dos bots. Renomear um bot no app não quebra o vínculo, desde que o `casama.json` mantenha o id dele.

### Arquivos de rotina

`<bot>/routines/<name>.md`: front matter entre linhas `---` e, depois, as instruções.

```markdown
---
id: 8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
name: Weekly chase
schedule: 0 9 * * 1
timezone: America/Chicago
trigger: schedule
enabled: true
notify: true
ends_at: null
max_runs: null
---

Check for overdue invoices and follow the dunning skill. Send me a short summary of who you
contacted.
```

| Campo | Obrigatório | Significado |
| --- | --- | --- |
| `id` | não | O id da rotina. O Casama o grava na exportação; omita-o para uma rotina nova. |
| `name` | sim | Até 120 caracteres |
| `schedule` | para gatilhos `schedule` | Uma expressão cron de 5 campos; `null` para outros gatilhos |
| `run_at` | para gatilhos `once` | Quando uma rotina de execução única roda, como `2027-01-15T09:00:00.000Z`. Veja [Rotinas de execução única](#one-time-routines). |
| `timezone` | não | Um fuso horário IANA, como `America/Chicago`. O padrão é `UTC`. |
| `trigger` | não | `schedule` (padrão), `once`, `webhook`, `github`, `calendar_event`, `message` ou `device` |
| `calendar`, `message`, `device` | para esses gatilhos | As configurações do gatilho. Veja [Gatilhos de evento](#event-triggers). |
| `enabled` | não | `true` (padrão) ou `false` |
| `notify` | não | Se você recebe uma notificação quando ela roda: `true` (padrão) ou `false` |
| `ends_at` | não | Quando a rotina se desativa sozinha, ou `null` para nunca. Não vale para `once`. |
| `max_runs` | não | Quantas execuções a mais até ela se desativar sozinha (de 1 a 10.000), ou `null` para sem limite. Não vale para `once`. |

O corpo depois do front matter são as instruções: obrigatórias, até 20.000 caracteres.

#### Rotinas de execução única

```markdown
---
name: Renew the passport
schedule: null
run_at: 2027-01-15T09:00:00.000Z
timezone: Asia/Manila
trigger: once
enabled: true
notify: true
---

Remind me to renew my passport and list the documents I need.
```

A exportação grava a execução pendente como `run_at`, e `null` depois que a rotina rodou. Na importação, um `run_at` muda a execução de horário; um `run_at` ausente (ou `null`) mantém a execução pendente da rotina, então editar as instruções não a cancela. Ativar uma rotina de execução única exige um `run_at` no futuro. Mudar o `trigger` entre `schedule` e `once` alterna a rotina entre repetir e rodar uma vez só, como no app.

#### Gatilhos de evento

As rotinas de calendário, mensagem e dispositivo guardam as configurações sob uma chave com o nome do gatilho: `calendar` para `calendar_event`, `message` e `device`. A exportação as grava como uma linha de JSON (que também é YAML); os campos são os mesmos dos [campos `calendar`, `message` e `device`](/develop/api) da API:

```markdown
---
name: Arrive home
schedule: null
timezone: Asia/Manila
trigger: device
device: {"event":"arrive","place":"Home"}
enabled: true
notify: true
ends_at: null
max_runs: 20
---

Turn on the porch light routine and tell me what's on tonight.
```

À mão, um mapa indentado também funciona:

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

A importação os verifica como a API faz: uma rotina de mensagem precisa de pelo menos um filtro, chegada e saída precisam de um `place`, rotinas de notificação precisam de um `app`, rotinas de arquivo precisam de uma `folder`, e o `integration_id` de uma rotina de calendário precisa ser um calendário conectado neste espaço de trabalho (então uma rotina de calendário de outro espaço de trabalho precisa ter esse id trocado antes). A sincronização com Git não consegue criar rotinas de dispositivo, porque elas seguem o celular ou o computador de uma pessoa: importe essas pelo app ou pela CLI.

#### Quando uma rotina termina

`ends_at` e `max_runs` funcionam como em **Quando termina** no app e em `PATCH /v1/routines/{id}`:

- A exportação grava os dois para todas as rotinas, exceto `once`, com `null` quando não há fim.
- Na importação, `null` remove o fim, e uma chave ausente o deixa como está (arquivos de antes de existirem fins não os trazem).
- Um `max_runs` alterado conta a partir da importação, então `max_runs: 3` significa mais três execuções. Um que não mudou continua contando.
- Uma rotina não pode ser ativada (`enabled: true`) depois do `ends_at` dela nem depois de ter rodado `max_runs` vezes. O arquivo é informado em `errors`, e a rotina fica desativada até o arquivo adiar o fim, aumentar o número de execuções ou removê-los. Uma rotina pausada pode manter um `ends_at` no passado, então as exportações de rotinas encerradas voltam a ser importadas como estão.

::: warning Gatilhos de webhook e do GitHub
Um arquivo não pode criar uma rotina de webhook ou do GitHub, nem mudar uma rotina para esses gatilhos, porque eles precisam de um segredo que só o app mostra. Crie essas rotinas no app ou pela API (veja [Webhooks](/develop/webhooks)); depois disso, os arquivos delas podem atualizar o nome, as instruções e os outros campos como em qualquer rotina.
:::

::: tip Mudar o gatilho
Um arquivo pode alternar uma rotina entre `schedule` e `once`. As rotinas de calendário, mensagem, dispositivo, webhook e GitHub mantêm o tipo de gatilho (as configurações podem mudar); para mudar o tipo, crie uma rotina nova.
:::

### Arquivos de habilidade

`<bot>/skills/<name>/SKILL.md` para a habilidade de um bot, ou `workspace/skills/<name>/SKILL.md` para uma habilidade que todos os bots do espaço de trabalho têm. É um `SKILL.md` normal do [Agent Skills](https://agentskills.io), mais o `id` e o `enabled` do Casama:

```markdown
---
name: dunning
description: Follow-up cadence for overdue invoices. Use when an invoice is past due.
id: 0f9e8d7c-6b5a-4c3d-2e1f-0a9b8c7d6e5f
enabled: true
---

1. Day 7: a friendly reminder, using templates/reminder.md.
2. Day 14: a firmer note with the invoice attached.
3. Day 30: tell me before sending anything else.
```

| Campo | Obrigatório | Significado |
| --- | --- | --- |
| `name` | sim | Letras minúsculas, dígitos, `-` e `_`, até 63 caracteres. Precisa ser igual ao nome da pasta. |
| `description` | sim | Quando usar a habilidade. O Casama guarda os primeiros 300 caracteres. |
| `id` | não | Gravado na exportação |
| `enabled` | não | `true` (padrão) ou `false` |

O corpo são as instruções da habilidade (até 50.000 caracteres). Todos os outros arquivos da pasta da habilidade vão junto, para o bot encontrá-los no computador dele. Os arquivos importados dessa forma não ficam marcados como executáveis, então inicie os scripts com o interpretador (`bash scripts/check.sh`, `python3 tool.py`). Veja [Habilidades](/guide/skills).

### O que fica de fora

A exportação pula as habilidades instaladas por [plugins](/develop/plugins) (altere o plugin em vez disso) e as rotinas de aviso, que o Casama gerencia para você. Bots arquivados não são exportados.

Os arquivos de rotina não trazem a contagem de execuções da rotina (quantas vezes ela rodou em direção ao `max_runs`), o segredo de um webhook nem a lista de eventos de uma rotina do GitHub; esses ficam como estão.

## Exportar

**No app:** Configurações do espaço de trabalho → **Rotinas e habilidades como arquivos** → **Exportar como arquivos** salva um ZIP.

**Com a CLI:**

```sh
casama files export ./casama-files --org acme
```

**Com a API:** `POST /v1/orgs/{id}/files/export` retorna os mesmos arquivos, tanto em um ZIP quanto um a um, codificados em base64:

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/export" \
  -H "authorization: Bearer $TOKEN" | jq -r .zip_base64 | base64 --decode > casama-files.zip
```

```json
{
  "zip_base64": "UEsDBBQ...",
  "count": 4,
  "files": [{ "path": "casama.json", "content_base64": "ewogICJmb3JtYXQi..." }]
}
```

## Importar

**No app:** Configurações do espaço de trabalho → **Rotinas e habilidades como arquivos** → **Importar arquivos**, escolha um ZIP, revise a prévia (novos, alterados e sem alteração) e toque em **Aplicar**.

**Com a CLI:**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

A CLI pula arquivos e pastas cujos nomes começam com `.`, como `.git`.

**Com a API:** `POST /v1/orgs/{id}/files/import` aceita um ZIP ou uma lista de arquivos:

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Campo | Significado |
| --- | --- |
| `zip_base64` | Um ZIP da pasta, codificado em base64. Um ZIP cujos arquivos estejam todos em uma única pasta de topo com o `casama.json` dentro também funciona. |
| `files` | Em vez de um ZIP: `[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | `true` para ver o que mudaria sem mudar nada |

```json
{
  "created": ["invoicer/routines/month-end.md"],
  "updated": ["invoicer/skills/dunning/SKILL.md"],
  "deleted": [],
  "unchanged": 2,
  "errors": ["invoicer/routines/bad.md: \"0 9 * *\" isn't a valid cron schedule"],
  "dry_run": true
}
```

### Como a importação decide

- **Correspondência.** Uma rotina corresponde pelo `id` ou, se não houver, pelo bot e pelo nome. Uma habilidade corresponde pelo bot e pelo nome.
- **Alterações.** Um arquivo alterado atualiza a rotina ou a habilidade dele; um arquivo novo cria uma. Mudar um agendamento ou um fuso horário muda a próxima execução.
- **Nada é excluído.** Remover um arquivo e importar mantém a rotina ou a habilidade onde está. Exclua-a no app. (A sincronização com Git é diferente; veja abaixo.)
- **Arquivos com problema são pulados.** Cada arquivo é verificado: front matter, cron, fuso horário, nomes, configurações de gatilho, fins (como acima) e se a pasta de uma habilidade corresponde ao nome dela. Os problemas são listados em `errors`, e os outros arquivos são aplicados mesmo assim. A CLI sai com o código 1 quando há erros.
- **As habilidades de plugins ficam como estão.** Um arquivo de uma habilidade que veio de um plugin é informado como erro.

## Sincronização com Git

A sincronização com Git mantém as rotinas e habilidades de um espaço de trabalho em um repositório do GitHub, nos dois sentidos. Edite uma rotina no app e o Casama faz commit da mudança; envie uma mudança para o repositório e o Casama a aplica.

### Configurar

1. **Adicione um token do GitHub.** Nos segredos do espaço de trabalho, adicione um segredo chamado `GITHUB_TOKEN`, permitido para o host `api.github.com`, com um token que possa fazer push no repositório e abrir pull requests.
2. **Conecte o repositório.** Em Configurações do espaço de trabalho → **Rotinas e habilidades como arquivos** → **Sincronização com Git**, informe o repositório (`owner/name`), o branch (padrão `main`) e, opcionalmente, uma pasta dentro do repositório. Ou use a API:

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **Adicione o webhook.** A primeira configuração retorna um `webhook_url` e um `webhook_secret`, mostrados só desta vez. Em **Settings → Webhooks** do repositório, adicione um webhook para eventos de push com essa payload URL e esse segredo, e o content type `application/json`. Veja [Webhook da sincronização com Git](/develop/webhooks#git-sync-webhook).

O webhook é opcional, mas faz as mudanças do repositório chegarem em até um minuto, em vez de em até 10 minutos.

### Como a sincronização funciona

Cada sincronização compara três versões de cada arquivo: o que foi sincronizado da última vez, o que o Casama tem agora e o que o branch tem agora.

| Alterado em | Resultado |
| --- | --- |
| Só no Casama | O Casama faz commit da mudança no branch |
| Só no repositório | O Casama verifica o arquivo e o aplica. Um arquivo com problema é informado e tentado de novo quando for corrigido. |
| Nos dois | O Casama mantém a versão dele e abre um pull request com ela em um branch `casama/sync-...`. Mesclar esse pull request deixa os dois lados iguais. |

- **Quando.** As mudanças no Casama são sincronizadas em cerca de um minuto. O Casama também verifica o repositório a cada 10 minutos, e um webhook de push faz com que ele verifique no minuto seguinte. **Sincronizar agora** no app (ou `POST /v1/orgs/{id}/git-sync/run`) faz o mesmo.
- **As mesmas regras da importação.** A sincronização com Git aplica os arquivos do repositório com as verificações acima, então um push também não consegue ativar uma rotina depois do fim dela ou sem execuções restantes.
- **Exclusões.** Ao contrário da importação, a sincronização com Git exclui uma rotina ou habilidade quando você remove o arquivo dela do repositório (só arquivos que têm um `id`).
- **Mudanças de local.** Mudar o repositório, o branch ou a pasta começa tudo de novo, como se fosse a primeira sincronização.

`GET /v1/orgs/{id}/git-sync` mostra o estado: `last_synced_at`, `last_commit`, `last_error` (arquivos com problema e outros erros) e `open_pr_url` quando um pull request está esperando por você. `has_token` diz se o segredo `GITHUB_TOKEN` está configurado. `DELETE /v1/orgs/{id}/git-sync` para a sincronização e deixa o repositório como está.

## Limites

| O quê | Limite |
| --- | --- |
| Nome da rotina | 120 caracteres |
| Instruções da rotina | 20.000 caracteres |
| Nome da habilidade | 63 caracteres |
| Descrição da habilidade | 300 caracteres guardados |
| Corpo da habilidade | 50.000 caracteres guardados |
| Arquivos na lista `files` de uma importação pela API | 5,000 |
| Quem | Proprietários e administradores do espaço de trabalho |

## Relacionados

- [Rotinas](/guide/routines)
- [Habilidades](/guide/skills)
- [Webhooks](/develop/webhooks)
- [Formato de template de bot](/develop/bot-templates): um bot como arquivo compartilhável
- [CLI](/develop/cli#routines-and-skills-as-files-files)
