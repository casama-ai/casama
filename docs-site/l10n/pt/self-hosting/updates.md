# Atualizações e reversão

Uma nova versão de auto-hospedagem sai junto com as atualizações do servidor do Casama Cloud, para que um servidor auto-hospedado possa rodar o mesmo que o Cloud roda. Uma versão fixa cada imagem pelo digest.

## No app de desktop

O app procura uma nova versão todos os dias. Quando houver uma, escolha **Atualizar**. Ele:

1. Faz backup do servidor.
2. Baixa as imagens novas.
3. Aplica as migrações do banco de dados e inicia a nova versão.
4. Espera o servidor informar que está saudável.

Se a verificação de saúde falhar, o app volta para as imagens que você rodava antes.

## Em um servidor

```sh
casama selfhost update
```

Ele faz o mesmo: backup, download, migração, início, verificação de saúde e volta para as imagens anteriores se a verificação falhar. Suas configurações no `.env` e seus dados são mantidos.

Se você instalou manualmente e não usa a CLI, faça backup primeiro, depois descompacte a versão mais nova sobre a sua pasta de instalação e rode `./install.sh` de novo. Ele mantém o `.env`. Desse jeito, não há volta automática para a versão antiga.

As execuções sobrevivem ao reinício. Execuções esperando uma aprovação, uma chave ou uma intervenção são retomadas, e o tempo de espera não conta para o limite de tempo de uma execução.

## Depois de uma atualização

- Verifique o servidor com `casama selfhost status` e pelo console de admin.
- Os computadores passam a usar as imagens novas, com seus arquivos e logins, na próxima vez que forem suspensos e retomados ou reiniciados.

## Se uma atualização foi revertida

Seu servidor volta a rodar a versão anterior. Uma reversão restaura as imagens anteriores, não o banco de dados: as mudanças no banco que a atualização já fez continuam lá. Se a versão anterior não iniciar com elas, restaure o backup feito antes da atualização (abaixo). Leia os logs, corrija o que eles relatam e tente de novo:

```sh
casama selfhost logs migrate api worker
```

O backup feito antes da atualização continua no disco. Para restaurar os dados também, veja [Restauração](/self-hosting/operations#restore).

## Versões

Uma versão tem o formato `2026.11.26-c20edba`: a data e o commit a partir do qual foi compilada. O `images.env` da sua pasta de instalação registra a que você roda, como `CASAMA_ENGINE_VERSION`. A versão mais recente está listada em `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`.

## Veja também

- [Operação](/self-hosting/operations)
- [Licenças](/self-hosting/licenses)
- [Solução de problemas](/self-hosting/troubleshooting)
