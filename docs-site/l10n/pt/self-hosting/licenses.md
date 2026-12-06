# Licenças

Um servidor do Casama auto-hospedado roda com uma chave de licença. Há três tipos.

| | Pessoal | Teste | Empresarial |
| --- | --- | --- | --- |
| **Para quem é** | Uma pessoa, uso pessoal, no seu próprio computador ou servidor | Avaliar o Casama para uma empresa | Trabalho e empresas |
| **Preço** | Grátis | Grátis | US$ 29 por usuário ativo por mês, ou US$ 24 por mês com cobrança anual. [Fale com a gente](mailto:partners@casama.ai) |
| **Como obter** | Entre com sua conta do Casama | Peça em [casama.ai/self-hosted](https://casama.ai/self-hosted); a chave chega por e-mail | Escreva para [partners@casama.ai](mailto:partners@casama.ai); a chave chega por e-mail |
| **Duração** | 30 dias, renova sozinha online | 30 dias | Conforme combinado |
| **Pessoas** | Um membro | Definido pela chave | Usuários ativos até o número de vagas |

## Pessoal

A licença pessoal é grátis. Ela é para uma pessoa e para uso pessoal, não para trabalho nem para empresas. Ela cobre o seu próprio computador ou o seu próprio servidor.

Ela inclui o que um usuário Pro do Casama Cloud tem, sem os modelos do Casama Cloud: um membro, quantos bots a sua máquina aguentar, suas próprias chaves de provedor e endpoints compatíveis com OpenAI (incluindo os locais) e um endereço do [Casama Link](/self-hosting/remote-access).

Compartilhamento do espaço de trabalho, login único e exportação de auditoria precisam de uma licença empresarial. Convidar uma segunda pessoa pede uma.

**Para obtê-la**, entre com sua conta do Casama quando o servidor pedir. No app de desktop, isso é uma etapa da configuração. Em um servidor, use o app do Casama conectado a ele ou rode `casama selfhost license personal`. Se você ainda não tem uma conta do Casama, pode criar uma na mesma etapa: pedir uma licença pessoal libera o seu endereço de e-mail da lista de convites.

## Empresarial

Uma empresa precisa de uma licença paga para cada usuário ativo: US$ 29 por usuário ativo por mês, ou US$ 24 por mês com cobrança anual. Um usuário ativo é um membro que usou o servidor naquele mês. Escreva para [partners@casama.ai](mailto:partners@casama.ai). Uma licença anual pode incluir login único, encaminhamento do log de auditoria e uma chave offline.

### Testar antes

Digite seu endereço de e-mail em [casama.ai/self-hosted](https://casama.ai/self-hosted) e enviamos uma chave de teste de 30 dias por e-mail. A chave se vincula ao seu servidor na primeira vez que se renova.

### Vagas

Uma licença empresarial conta os usuários ativos. Quando todas as vagas estão ocupadas, adicionar um membro falha com `license_seats` até você ter mais vagas ou remover alguém.

### Chaves offline

Uma chave offline, parte de uma licença anual, não se renova online. Digite-a como qualquer outra chave. Peça uma nova antes que ela expire.

## Digitar uma chave

Faça uma destas opções:

- Abra o app do Casama conectado ao seu servidor e escolha digitar uma chave empresarial.
- Rode `casama selfhost license` no servidor.
- Coloque-a no `.env` como `CASAMA_LICENSE_KEY` e depois rode `casama selfhost up`.

Enquanto um servidor não tem licença, qualquer pessoa que consiga acessá-lo pode digitar a primeira. Depois disso, só um dono da instância pode mudá-la. Uma chave definida no app ou pela CLI fica guardada no banco de dados e prevalece sobre a do `.env` quando for mais nova.

## Renovação

As chaves pessoais e de teste duram 30 dias. A partir do dia 20, o servidor as renova em segundo plano em `api.casama.ai`. Para isso, ele precisa de HTTPS de saída de vez em quando. A renovação envia só o que [O que volta para casa](/self-hosting/what-goes-home) lista.

## Quando uma licença acaba

Seus dados nunca ficam bloqueados. Login, leitura, exportação e backups continuam funcionando.

| Quando | O que acontece |
| --- | --- |
| Antes de expirar | Tudo funciona |
| 14 dias depois de expirar (carência) | Tudo funciona, e um banner explica como renovar |
| Depois do período de carência | Novas execuções de bots param com `license_expired`. Leitura, exportação e backups continuam funcionando |

Renove ou digite uma chave nova e os bots voltam a funcionar.

## Mudar para um computador novo

Você recebe uma licença pessoal por conta. Para mudar, instale o Casama no novo computador ou servidor e entre com a mesma conta do Casama. A licença passa para lá, e o servidor antigo para de renová-la. A chave do servidor antigo vale até expirar, e então vale o período de carência.

Para levar seus dados junto, [faça backup](/self-hosting/operations#back-up-your-server) do servidor antigo e restaure-o no novo.

## Verificar sua licença

O app mostra o estado da licença. `casama selfhost license` o mostra no terminal. O servidor também responde sem login:

```sh
curl https://casama.example.com/v1/selfhost/status
```

Ele retorna o estado (`setup`, `active`, `grace` ou `expired`), a edição, quando a chave expira, quando termina o período de carência, os membros e as vagas, e a versão do engine.

## Termos

A licença não permite remover ou contornar a verificação de licença, compartilhar uma chave nem oferecer o engine a terceiros como serviço hospedado. Os termos completos acompanham a licença, e o [LICENSING.md](https://github.com/casama-ai/casama/blob/main/LICENSING.md) lista o que é código aberto.

## Veja também

- [Auto-hospedagem](/self-hosting/)
- [Atualizações e reversão](/self-hosting/updates)
- [O que volta para casa](/self-hosting/what-goes-home)
