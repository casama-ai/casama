# Notas de reunião

O Casama não envia um bot para as suas chamadas. Em vez disso, um bot trabalha a partir das notas que o seu app de reuniões já gera, ou da sua agenda, e as transforma em um resumo, decisões e itens de ação que você encontra depois.

## Conectar um app de notas

Conecte o app que grava ou transcreve suas reuniões e depois dê acesso a ele ao bot. Estes vêm da [galeria aberta](https://gallery.casama.ai/#app) e se conectam com um clique:

| App | O que um bot pode ler |
| --- | --- |
| Fireflies | Transcrições e resumos de reuniões |
| Granola | Notas e transcrições de reuniões |
| Circleback | Notas de reunião e itens de ação |
| Otter | Transcrições e resumos de reuniões |
| Fathom | Gravações, notas e resumos |
| tl;dv | Gravações e notas |
| MeetGeek | Gravações e resumos |
| Krisp | Notas e transcrições de reuniões |
| Plaud | Gravações, transcrições e resumos |

1. Abra **Configurações** → **Integrações**, escolha a aba **Explorar** e procure seu app.
2. Conecte-o e escolha quais bots podem usá-lo. Veja [Apps e conexões](/guide/connections).

Você também pode simplesmente pedir a um bot no chat para conectá-lo; ele mostra um botão **Conectar**.

Sem um app de notas, um bot ainda pode trabalhar a partir dos eventos da sua agenda e das notas que você enviar a ele.

## Organize as notas do dia toda noite

A ideia de rotina **Notas de reunião** faz isso por você em todo dia útil, às 18h:

- Ela reúne as notas do dia do seu app de notas conectado ou, se não houver, dos eventos de hoje na agenda e de tudo o que você enviou ao bot.
- Para cada reunião, ela escreve um resumo de três linhas, as decisões e os itens de ação com responsáveis e datas.
- Ela salva um arquivo Markdown por reunião na pasta da equipe, `shared/meetings/`, e coloca os links na resposta.
- Ela pergunta a você antes de enviar qualquer coisa para alguém.

Para configurar:

1. Abra o chat do bot, abra o menu **Mais** e toque em **Perfil do bot** e depois em **Rotinas**.
2. Toque em **Nova rotina** e depois em **Notas de reunião**, em **Ideias**.
3. Mude as instruções ou o horário se quiser e toque em **Criar**.

Veja [Rotinas](/guide/routines) para editar, pausar e encerrar rotinas.

## Logo depois de cada reunião

Uma rotina de reunião também pode rodar um tempo definido depois que cada reunião termina, como “5 minutos depois do fim de cada reunião diária”, para que as notas fiquem prontas enquanto a reunião ainda está fresca.

No app, as rotinas de **Reuniões** contam a partir do início da reunião (até **15 min** depois). Para contar a partir do fim, crie a rotina pela [API](/develop/api) com `anchor: "end"` no gatilho de agenda:

```json
{
  "bot_id": "…",
  "name": "Standup notes",
  "instructions": "Get this meeting's notes from my notes app and file them in shared/meetings/.",
  "trigger": "calendar_event",
  "calendar": {
    "integration_id": "…",
    "offset_minutes": 5,
    "anchor": "end",
    "title_match": "standup"
  }
}
```

Envie para `POST /v1/routines`. `offset_minutes` conta a partir do fim, então `5` significa cinco minutos depois do fim da reunião. Os outros filtros de agenda funcionam como no app. Veja [Gatilhos de reunião](/guide/routines#meeting-triggers).

## Limites

- O Casama não tem um bot de reunião que entra nas chamadas e as grava. Use um app de notas para isso.
- Contar a partir do fim de uma reunião só pode ser configurado pela API; o app ainda não oferece isso.
- As conexões com apps de notas seguem a documentação pública de cada fornecedor e nem todas foram testadas com contas reais.

## Relacionados

- [Rotinas](/guide/routines)
- [Apps e conexões](/guide/connections)
- [Computadores](/guide/computers)
- [Biblioteca](/guide/library)
