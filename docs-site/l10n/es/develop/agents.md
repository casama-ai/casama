# Crear con agentes de IA

Si creas sobre Casama con un agente de programación como Claude Code, Codex o Cursor, dale estos recursos y podrá responder con la documentación y la API reales en lugar de adivinar. Todas las opciones son gratis y no necesitan una cuenta de Casama.

| Qué | Le da a tu agente | Configuración |
| --- | --- | --- |
| [Kit para agentes](#the-agent-kit) | Habilidades para plugins, la API, A2A, plantillas de bots, la galería y el repositorio de Casama, además del servidor de documentación | Un comando en Claude Code |
| [Servidor de documentación (MCP)](#the-docs-server) | Buscar en la documentación, leer cualquier página, consultar cualquier operación de la API | Una URL |
| [Documentación en markdown](#docs-as-markdown) | `llms.txt`, una copia en markdown de cada página, el documento OpenAPI | Nada |
| [La galería](#check-the-gallery-first) | Habilidades, apps, rutinas, bots, plugins y apariencias listos para reutilizar antes de crear nada | `gallery_search`, o JSON simple |
| [Proyectos de inicio](#starter-projects) | Un plugin, habilidad, bot o rutina desde el que empezar, con un `AGENTS.md` | `casama init` |
| [Verificador de plugins](#check-a-plugin) | Las mismas comprobaciones que Casama hace al instalar | `npx @casama/plugin-check` |
| [Cliente de TypeScript](/develop/typescript) | Llamadas tipadas para cada ruta de la API | `npm i @casama/client` |

## El kit para agentes

El kit para agentes es un conjunto de habilidades, una por tarea, además del servidor de documentación. Cada habilidad contiene los formatos, límites y pasos exactos de su tarea, y el agente la carga solo cuando la tarea lo requiere.

| Habilidad | Para |
| --- | --- |
| `casama-overview` | Qué es Casama, sus conceptos, dónde está la documentación y qué habilidad cargar después |
| `casama-plugin` | Escribir, comprobar y publicar un [plugin](/develop/plugins) |
| `casama-api` | Llamar a la [API HTTP](/develop/api): iniciar sesión, chatear con un bot, seguir ejecuciones, aprobaciones, [webhooks](/develop/webhooks), SDK y la CLI |
| `casama-a2a` | Publicar un bot por [A2A](/develop/a2a) o llamar a un agente externo |
| `casama-bot-template` | [Plantillas de bots](/develop/bot-templates), y [rutinas y habilidades como archivos](/develop/workspace-files) |
| `casama-gallery` | Agregar apps, habilidades, bots de inicio, ideas de rutinas, plugins y temas a la [galería](https://gallery.casama.ai) |
| `casama-sites` | Publicar páginas como [sitios](/guide/sites-and-domains) en su propia dirección, conectar dominios, leer registros DNS y estados |
| `casama-contribute` | Cambiar Casama en sí. Consulta también [Contribuir a Casama](/develop/contributing). |

**Claude Code:**

```text
/plugin marketplace add casama-ai/casama
/plugin install casama-dev@casama
```

**Codex, Cursor y otras herramientas:** copia las carpetas de [`agent-kit/skills`](https://github.com/casama-ai/casama/tree/main/agent-kit/skills) a donde tu herramienta lee las habilidades (para Codex, `~/.codex/skills`) y agrega el servidor de documentación que se describe abajo.

**Un bot de Casama:** el kit también es un plugin de Casama. En los ajustes de un bot, en **Plugins**, pega `https://github.com/casama-ai/casama/tree/main/agent-kit`.

## El servidor de documentación

`https://api.casama.ai/mcp/docs` es un servidor MCP (Streamable HTTP) con las herramientas de documentación. No necesita iniciar sesión y no puede ver ninguna cuenta.

```sh
claude mcp add --transport http casama-docs https://api.casama.ai/mcp/docs
```

Cursor (`~/.cursor/mcp.json`) y otras herramientas que aceptan JSON:

```json
{
  "mcpServers": {
    "casama-docs": { "url": "https://api.casama.ai/mcp/docs" }
  }
}
```

| Herramienta | Qué hace |
| --- | --- |
| `search_docs` | Busca en la documentación por palabra clave y devuelve las secciones que mejor coinciden |
| `read_doc` | Una página en markdown, o una sección de ella |
| `list_doc_pages` | Todas las páginas, con su título y su dirección |
| `get_api_operation` | Busca operaciones de la API por operationId (`sendMessage`), `METHOD /path` (`POST /v1/routines`) o palabras clave, y muestra sus parámetros, cuerpo de solicitud y respuestas como tipos |

El servidor local, `npx -y @casama/mcp`, tiene las mismas herramientas más `check_plugin` y `gallery_search`, y las herramientas que trabajan con tus bots una vez que inicias sesión. Con `--docs-only` funciona sin iniciar sesión. Consulta [Conectar apps de IA](/guide/mcp#docs-tools-for-building-on-casama).

Un servidor autoalojado también responde en `/mcp/docs`, con la documentación que vino con él.

## Documentación en markdown

| Dirección | Qué contiene |
| --- | --- |
| [`docs.casama.ai/llms.txt`](https://docs.casama.ai/llms.txt) | Un índice de todas las páginas, con un resumen de una línea y un enlace a su markdown ([llmstxt.org](https://llmstxt.org)) |
| `docs.casama.ai/<page>.md` | Cualquier página en markdown: agrega `.md` a su dirección, por ejemplo [`/develop/plugins.md`](https://docs.casama.ai/develop/plugins.md) |
| [`docs.casama.ai/llms-full.txt`](https://docs.casama.ai/llms-full.txt) | Todas las páginas en un solo archivo, de unos 600 KB |
| [`docs.casama.ai/api/openapi.json`](https://docs.casama.ai/api/openapi.json) | La API HTTP como OpenAPI 3.1. Tu propio servidor sirve su versión en `/openapi.json`. |

Los botones de la parte superior de cada página hacen lo mismo a mano: **Copiar página** copia su markdown, y **Abrir en Claude** y **Abrir en ChatGPT** inician un chat que la lee.

## Revisa primero la galería

Antes de que tu agente escriba una habilidad, bot, rutina, plugin o apariencia nuevos, haz que busque en la [galería](https://gallery.casama.ai): puede que alguien ya lo haya hecho, y un elemento de la galería viene revisado y listo para agregar.

- **MCP:** la herramienta `gallery_search` de `npx -y @casama/mcp` acepta palabras simples y, opcionalmente, los tipos que buscar (`skill`, `app`, `routine`, `bot`, `plugin`, `set`, `theme`, `scheme`, `wallpaper`). Devuelve las mejores coincidencias con a qué puede acceder cada una, qué necesita y su página.
- **Terminal:** `casama gallery search "summarize unread email"`, o empieza desde un bot o plugin con `casama init --from-gallery bot/<id>` (o `plugin/<id>`). Consulta la [CLI](/develop/cli#the-gallery-gallery).
- **JSON simple**, sin iniciar sesión:

| Archivo | Qué contiene |
| --- | --- |
| [`index.json`](https://gallery.casama.ai/index.json) | Temas, esquemas de color, fondos de pantalla y habilidades |
| [`apps.json`](https://gallery.casama.ai/apps.json) | Apps a las que pueden conectarse los bots |
| [`bots.json`](https://gallery.casama.ai/bots.json) | Bots de inicio |
| [`routines.json`](https://gallery.casama.ai/routines.json) | Ideas de rutinas |
| [`plugins.json`](https://gallery.casama.ai/plugins.json) | Plugins revisados, cada uno fijado a un commit |
| [`sets.json`](https://gallery.casama.ai/sets.json) | Kits de inicio con elementos que van juntos |
| [`authors.json`](https://gallery.casama.ai/authors.json) | Autores y sus elementos |
| [`manifest.json`](https://gallery.casama.ai/manifest.json) | El SHA-256 de cada archivo anterior, firmado con Ed25519 en `manifest.sig` |
| [`api.casama.ai/v1/gallery/stats`](https://api.casama.ai/v1/gallery/stats) | Cuántas personas usan cada elemento, qué es tendencia y con qué frecuencia terminan sus ejecuciones, con la clave `<type>/<id>`. Las cifras pequeñas se omiten. |

Cada elemento tiene una página en `https://gallery.casama.ai/i/<type>/<id>/` con un botón **Abrir en Casama**. Los formatos de los elementos están en [Formato del catálogo de la galería](/develop/gallery-format).

Los bots dentro de Casama hacen lo mismo: cuando alguien pide algo para lo que un bot no tiene habilidad ni app, el bot busca en la galería y ofrece una coincidencia como una tarjeta con un botón **Agregar**.

## Proyectos de inicio

La [CLI](/develop/cli) escribe un punto de partida que ya pasa las comprobaciones de Casama:

```sh
casama init plugin acme-weather                    # plugin.json, mcp.json, a small server, a skill, a CI check
casama init skill weekly-report                    # a SKILL.md
casama init bot support --name "Support Desk"      # a .casama-bot.json template
casama init routine routines --name "Daily digest" # a routine file
```

Cada uno incluye un `AGENTS.md` que le indica a tu agente de programación las reglas del formato, cómo comprobar el trabajo y dónde está la documentación. `init` no necesita iniciar sesión y nunca sobrescribe un archivo a menos que pases `--force`.

Los ejemplos del repositorio también tienen uno: [`examples/hello-plugin`](https://github.com/casama-ai/casama/tree/main/examples/hello-plugin) y [`examples/sdk_sample`](https://github.com/casama-ai/casama/tree/main/examples/sdk_sample).

## Comprobar un plugin

```sh
npx @casama/plugin-check . --strict
```

Ejecuta el código que Casama ejecuta cuando alguien instala un plugin, y termina con código 1 cuando Casama lo rechazaría (con `--strict`, también cuando omitiría algo). Los agentes pueden ejecutarlo después de cada cambio y corregir lo que reporte. En CI, usa la GitHub Action, como se describe en [Plugins](/develop/plugins#check-your-plugin).

## Consejos para trabajar con un agente

- Pídele que cargue primero `casama-overview`, o que lea `llms.txt`, antes de planear nada.
- Haz que busque en la galería antes de crear una habilidad, bot, rutina o plugin.
- Para trabajar con la API, haz que consulte cada operación con `get_api_operation` en lugar de escribir cuerpos de solicitud de memoria. La API cambia entre versiones; el documento OpenAPI no miente.
- Apúntalo a tu propio servidor: el servidor MCP local lee `CASAMA_API_URL`, y `/openapi.json` en tu servidor describe exactamente lo que ejecuta.
- Para plugins, incluye la comprobación del plugin en el ciclo: escribir, comprobar, corregir y luego hacer commit.

## Relacionado

- [API HTTP](/develop/api)
- [Plugins](/develop/plugins)
- [Conectar apps de IA (MCP)](/guide/mcp)
- [CLI](/develop/cli)
- [Cliente de TypeScript](/develop/typescript)
