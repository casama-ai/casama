# Contribuir com o Casama

O Casama é open source, e relatos de bugs, correções na documentação, testes e recursos são todos bem-vindos. Esta página coloca uma máquina de desenvolvimento para funcionar, mostra como rodar as verificações e explica como uma alteração é incorporada. Para um mapa do código, leia antes [Como o Casama é construído](/develop/architecture).

- Encontrou um bug? [Abra uma issue](https://github.com/casama-ai/casama/issues/new/choose) com os passos para reproduzi-lo.
- Está planejando uma alteração grande? Comece uma [discussão](https://github.com/casama-ai/casama/discussions) antes, para combinar a abordagem antes de escrever o código.
- Encontrou um problema de segurança? Não abra uma issue. Siga o [SECURITY.md](https://github.com/casama-ai/casama/blob/main/SECURITY.md).
- Quer algo pequeno para começar? Procure uma [`good first issue`](https://github.com/casama-ai/casama/labels/good%20first%20issue) e avise que vai pegá-la.

## O que tem no repositório

O [`casama-ai/casama`](https://github.com/casama-ai/casama) reúne as partes abertas do Casama: os apps (`client/`, com os apps para Apple Watch e Wear OS), a extensão de navegador (`apps/extension`), o `computerd`, a CLI e os SDKs (`dart/`, `packages/client`), o servidor MCP e o verificador de plugins, os schemas da API (`packages/contracts`), as regras de segurança (`packages/safety`), a imagem do computador do bot e a proteção de rede (`infra/`), o kit para desenvolver sobre o Casama e esta documentação. O [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) lista todas as pastas.

O Casama Engine (a API, o worker, o agente e o banco de dados por trás do Casama Cloud) não é open source e não está no repositório, então alterações nele não podem ser enviadas como pull requests. Conte o que você precisa em uma issue. Os apps e a CLI rodam contra o Casama Cloud.

## Do que você precisa

| Ferramenta    | Versão                                  | Usada para                                   |
| ------- | ---------------------------------------- | ------------------------------------------ |
| Node.js | 24 ou mais recente (veja `.nvmrc`)               | Os pacotes TypeScript e a extensão  |
| pnpm    | 12 (`packageManager` em `package.json`)  | Dependências JavaScript                    |
| Dart    | 3 (estável)                               | A CLI, os SDKs e o `computerd`              |
| Flutter | 3.50                                     | Os apps                                   |

No macOS: `brew install node pnpm` e depois instale o Flutter. No Ubuntu e no Debian: `npm install -g pnpm@12` (ou `corepack enable`) e depois o Flutter. Para o app desktop de Linux, instale também os pacotes de build dele:

```sh
sudo apt install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev libstdc++-12-dev \
  libsecret-1-dev libjsoncpp-dev libcurl4-openssl-dev libx11-dev libxi-dev \
  libayatana-appindicator3-dev libpulse-dev
```

`libpulse-dev` é opcional: sem ele, o compartilhamento de tela do app de Linux não tem áudio do sistema.

Depois, clone o repositório e instale as dependências JavaScript:

```sh
git clone https://github.com/casama-ai/casama.git
cd casama
pnpm install
```

## Rodar o app

```sh
cd client
flutter run -d macos --dart-define=CASAMA_API_URL=https://api.casama.ai
```

Use `-d linux`, `-d chrome`, um simulador de iOS ou um emulador de Android em vez de `macos`, se preferir. O app obtém tudo o mais de que precisa pela API, então o endereço da API é a única configuração. Entre com sua conta do Casama. Os builds oficiais das lojas são feitos pela Stackwares.

### Cards de mapa

Os mapas que os bots desenham em um chat carregam os blocos de uma de quatro fontes, testadas nesta ordem: Google Map Tiles, MapTiler, HERE e, por fim, OpenStreetMap. Uma fonte sem chave é pulada. Quando uma falha (recusada, com limite de taxa atingido, offline), todos os mapas seguintes naquela sessão do app passam para a próxima.

Passe as chaves ao compilar o app, com `--dart-define` ou com um arquivo passado a `--dart-define-from-file`:

| Configuração | Fonte |
| --- | --- |
| `CASAMA_GOOGLE_MAPS_KEY` | Google Map Tiles API |
| `CASAMA_MAPTILER_KEY` | MapTiler |
| `CASAMA_HERE_MAPS_KEY` | HERE |

Sem chaves, os mapas usam os blocos públicos do OpenStreetMap. Coloque uma cota diária em uma chave do Google para que o tráfego extra receba uma recusa, que passa para a próxima fonte, e não uma cobrança. O HERE tem alertas, mas não tem um teto rígido de gastos, então deixe a chave dele vazia, a menos que você acompanhe o uso.

## Rodar a CLI

```sh
cd dart/cli
dart run bin/casama.dart config --api-url https://api.casama.ai
dart run bin/casama.dart signup --email you@example.com
dart run bin/casama.dart chat Anna "What can you do?"
```

Veja [CLI](/develop/cli) para conhecer todos os comandos.

## Rodar a documentação

```sh
pnpm --filter @casama/docs dev      # http://localhost:5173
pnpm --filter @casama/docs build    # fails on broken links
```

## Rodar as verificações

Rode o que se aplica à sua alteração antes de fazer push. A CI do repositório roda tudo em cada pull request.

```sh
pnpm -r run typecheck                                   # every TypeScript package
pnpm -r run test                                        # their tests, the network guard's and the extension's
pnpm gen && git diff --exit-code                        # after a change to packages/contracts
(cd dart && dart pub get && dart analyze && dart test cli casama_sdk computerd)
(cd client && flutter pub get && flutter gen-l10n && flutter analyze && flutter test)
```

Para um único pacote, use o nome dele: `pnpm --filter @casama/safety test`. Para um único arquivo de teste do app: `(cd client && flutter test test/<file>_test.dart)`.

- **Nenhum teste chama um modelo real nem o Casama Cloud.** Os testes do app rodam contra um backend falso, e os testes de ponta a ponta da CLI são pulados, a menos que `CASAMA_E2E_API` aponte para um servidor.
- **No Windows, o primeiro `flutter test` leva minutos.** Os hooks de build nativos do Flutter (sqlite3, flutter_soloud, cnativeapi e outros) são recompilados sempre que o `PATH` muda, então alternar entre PowerShell, Git Bash e outro terminal custa cerca de 2,5 minutos uma vez. Além disso, a primeira compilação fica em "loading" por 2–3 minutos enquanto o Windows Defender verifica o cache de pacotes. Depois disso, um arquivo de teste leva cerca de 15 segundos. Para acelerar, rode os testes sempre do mesmo tipo de shell e adicione exclusões do Defender (como administrador) para o checkout, `%LOCALAPPDATA%\Pub\Cache` e o SDK do Flutter, ou coloque-os em um Dev Drive.
- **Builds Android no Windows:** o JDK, o SDK, os emuladores e as ferramentas de release são configurados como em [Builds Android no Windows](./android-windows.md).

## Regras para toda alteração

1. **Só pastas abertas.** Altere as pastas listadas em `LICENSING.md`. O `package.json` da raiz, `pnpm-workspace.yaml`, `pnpm-lock.yaml` e os outros arquivos de configuração da raiz são gravados pela sincronização; se sua alteração precisar mudar algum deles, diga isso no pull request.
2. **Contratos primeiro.** Altere rotas e schemas em `packages/contracts`, rode `pnpm gen` e faça commit do que ele gerar. Nunca edite à mão o cliente Dart gerado (`dart/casama_api`).
3. **Nada de segredos** no código, nos logs, nas fixtures ou na saída dos testes.
4. **Testes em toda alteração.** Se um teste falhar, corrija a causa; não pule o teste.
5. **Os textos do app** vão em `client/lib/l10n/app_en.arb`.
6. **Dependências novas** na versão compatível mais recente, e compatíveis com a licença da pasta. Coloque as atualizações em um commit próprio.
7. **A documentação muda junto com o comportamento** que ela descreve. A documentação para usuários fica em `docs-site/`.
8. **Formate só o que você mexer.** Rode `npx biome check --write <files>` no TypeScript que você alterou e `dart format <files>` nos arquivos Dart que você criou. O código existente do app não está na largura do `dart format`, então edite à mão os arquivos Dart existentes. Não reformate pastas inteiras.

## Enviar uma alteração

1. Faça um fork do repositório e crie um branch a partir de `main`.
2. Faça sua alteração em commits pequenos e focados, com testes.
3. Assine cada commit:

   ```sh
   git commit -s -m "Fix watch complication refresh"
   ```

   Isso adiciona uma linha `Signed-off-by` que atesta o [Developer Certificate of Origin](https://developercertificate.org/): que você escreveu a alteração ou tem o direito de enviá-la.
4. Abra um pull request em `casama-ai/casama` e preencha o template: o que mudou, por que e como você testou.
5. Assine uma única vez o [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md) comentando no seu primeiro pull request: "I have read the Casama CLA (CLA.md) and I agree to it."

Um mantenedor faz a revisão, geralmente em poucos dias. Pull requests pequenos são revisados mais rápido.

**O que acontece quando aceitamos:** o repositório público é uma cópia do repositório privado do Casama, atualizada por um commit de sincronização de cada vez. Um mantenedor copia seu pull request para o repositório privado, com você como coautor, e roda todas as verificações lá. Sua alteração chega no próximo commit de sincronização, e fechamos seu pull request com um link para esse commit. Por isso o pull request aparece como fechado, não como mesclado, mas a alteração e o seu crédito chegam ao repositório.

## Licenças

Os apps, o `computerd` e as regras de segurança (as regras de quando um bot precisa perguntar antes, o que ele nunca pode fazer em sites, quem pode fazer o quê em um espaço de trabalho, o horário de silêncio e como os segredos são ocultados), a imagem do computador do bot e a proteção de rede estão sob a AGPL-3.0. Os SDKs, a CLI, o servidor MCP, o kit de plugins, os exemplos e esta documentação estão sob a Apache-2.0, então o que você criar sobre o Casama pode usar qualquer licença. O Casama Cloud roda no Casama Engine, que não é open source. Sua contribuição é publicada sob a licença da pasta que você alterar, e toda contribuição exige o [Contributor License Agreement](https://github.com/casama-ai/casama/blob/main/CLA.md), assinado uma única vez. O [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) tem os detalhes, e o [TRADEMARKS.md](https://github.com/casama-ai/casama/blob/main/TRADEMARKS.md) trata do nome Casama em forks.
