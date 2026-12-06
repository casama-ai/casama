# Instalar no seu computador

O app de desktop do Casama pode rodar um servidor no seu próprio computador com um clique. Você não precisa de terminal. Uma licença pessoal é grátis para o uso pessoal de uma pessoa; o uso profissional precisa de uma [licença empresarial](/self-hosting/licenses).

<ReelEmbed id="i3b" />

## Quais apps fazem isso

| App | Rodar neste computador |
| --- | --- |
| Mac, baixado de [casama.ai/download](https://casama.ai/download) | Sim |
| App de desktop para Windows | Sim |
| App de desktop para Linux | Sim |
| Mac App Store | Não |
| iPhone, iPad, Android, web | Não. Eles se conectam ao seu servidor, veja [Usar seu servidor no celular](/self-hosting/remote-access) |

## Do que você precisa

- **Docker.** Docker Desktop no Mac ou no Windows (o Windows usa WSL 2), ou Docker com Compose v2 no Linux. O app ajuda você a instalá-lo.
- **Cerca de 10 GB de disco livre.** O primeiro download tem cerca de 2,5 GB; com o que ele descompacta, as imagens ocupam cerca de 10 GB. Os arquivos dos seus bots ocupam mais com o tempo.
- **8 GB de memória ou mais.** Conte com cerca de 2 GB para cada computador em execução.
- **Uma conta do Casama**, para sua licença pessoal grátis.
- **Um modelo:** sua própria chave de provedor, ou um modelo que você mesmo roda, como um no Ollama.

## Configurar

1. Abra o app. Na tela de login, escolha **Executar neste Mac** (**Executar neste computador** no Windows e no Linux).
2. **Docker.** O app procura o Docker. Se ele não estiver instalado, o app indica o instalador. A configuração continua assim que o Docker estiver rodando.
3. **Servidor.** O app baixa a versão de auto-hospedagem mais recente, escreve as configurações e os novos segredos, baixa as imagens e inicia o servidor. O primeiro início leva alguns minutos.
4. **Licença.** Entre com sua conta do Casama para obter sua licença pessoal grátis. Se você tiver uma chave empresarial, digite-a no lugar.
5. **Conta e modelo.** Crie a conta que você vai usar neste servidor e depois adicione uma chave de modelo ou o endereço de um modelo local.
6. **Celular (opcional).** Ative o [Casama Link](/self-hosting/remote-access) e escaneie o código com o celular.

O servidor escuta só neste computador. Se uma porta de que ele precisa estiver ocupada, o app escolhe outra.

No Linux, se o Docker estiver rodando mas seu usuário não tiver permissão para usá-lo, rode `sudo usermod -aG docker $USER` e depois saia da sessão e entre de novo.

## Rodar pelo terminal

A CLI instala a mesma versão:

```sh
casama selfhost install --local
```

Veja [Instalar em um servidor](/self-hosting/server) para todas as etapas.

## Mantenha atualizado

O app procura uma nova versão todos os dias. **Atualizar** faz backup, instala a nova versão e volta para a antiga se a nova não iniciar direito. Veja [Atualizações e reversão](/self-hosting/updates).

## Veja também

- [Auto-hospedagem](/self-hosting/)
- [Licenças](/self-hosting/licenses)
- [Usar seu servidor no celular](/self-hosting/remote-access)
- [O que volta para casa](/self-hosting/what-goes-home)
- [Solução de problemas](/self-hosting/troubleshooting)
