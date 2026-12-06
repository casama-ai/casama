# Sites e domínios

Um site que um bot cria para você pode ir para a web em um endereço que você passaria para alguém: um nome no domínio de sites do Casama, com um toque, ou o seu próprio domínio. Os visitantes o abrem como qualquer site, por HTTPS, sem login.

Um site é uma das suas [páginas](/guide/pages): a mesma página da sua [Biblioteca](/guide/library), com as mesmas versões e alterações. Colocá-lo na web torna a página pública.

## Colocar um site na web

<ReelEmbed id="e1" />

1. Peça um site a um bot, por exemplo “Crie um site de três páginas para a minha padaria, com um formulário de contato.”
2. Abra o site na **Biblioteca** e toque em **Publicar na Web**.
3. Escolha o nome do endereço. O endereço completo aparece enquanto você digita, e o Casama verifica se ele está livre.
4. Toque em **Publicar**.

O endereço é `https://<name>.<sites domain>`, por exemplo `https://crumb-bakery.<sites domain>`. Ele funciona na hora. Quando o site está na web, a tela dele mostra o endereço com **Copiar** e **Abrir**, além de:

- **Permitir que buscadores encontrem**: desativado de início. Enquanto está desativado, os mecanismos de busca são instruídos a não listar o site. No plano Grátis, fica sempre desativado.
- **Usar seu próprio domínio**: coloca o site em um domínio que o seu espaço de trabalho tem, quando o servidor oferece isso.
- **Remover da web**: tira o site da web. A página fica privada e o endereço continua sendo seu, então publicar de novo o traz de volta no mesmo endereço.

Um bot também pode colocar uma das próprias páginas na web com `sites.publish`. Ele sempre pergunta a você antes, porque a página se torna pública.

### Nomes de endereço

- De 3 a 40 caracteres: letras de a a z, dígitos e hifens, sem começar nem terminar com hífen.
- Alguns nomes são reservados para o Casama (como `www`, `mail`, `api`, `admin`, `login`, `support`), e nomes que parecem a página de login de outra empresa (um banco, uma empresa de pagamentos, um grande site de e-mail ou rede social) não podem ser usados.
- Você pode mudar o endereço de um site uma vez por dia. O nome antigo fica reservado por 90 dias, para que links antigos nunca mostrem o site de outra pessoa. Seu espaço de trabalho pode retomá-lo antes disso.

### O que um site serve

- A página é a página inicial, em `/`. Os outros arquivos do site ficam nos próprios caminhos: `/about.html`, `/img/logo.png`. Um link para `/about` abre `about.html` (ou `about/index.html`).
- Um `404.html` nos arquivos do site aparece para endereços que não existem.
- `robots.txt` e `sitemap.xml` são criados para você, a menos que o site tenha os próprios. Enquanto os mecanismos de busca não são permitidos, o `robots.txt` pede que eles fiquem de fora.
- Os formulários funcionam em todas as páginas de um site que recebe respostas. As respostas vão para o Casama, nunca para outro servidor. Veja [Páginas que recebem respostas](/guide/pages#pages-that-take-input).
- Um site só carrega os próprios arquivos. Scripts, estilos, fontes e imagens de outros sites não carregam; links comuns para outros sites funcionam.
- As páginas se atualizam para os visitantes até um minuto depois de uma alteração.

### Peça um bom site a um bot

Os bots são instruídos sobre como criar um site para a web: um `index.html`, links relativos, um título e uma descrição em cada página, um `favicon.ico` e um `404.html` próprio, se você quiser. Para comprovar a propriedade no Google Search Console, peça ao bot para adicionar a meta tag ou o arquivo que o Google fornecer.

### O selo e as denúncias

Todo site em um endereço do Casama mostra um pequeno link **Made with Casama · Report** em um canto. Os visitantes usam **Report** para avisar o Casama sobre phishing, malware ou qualquer coisa ilegal. Quando três pessoas diferentes denunciam um site, ele sai do ar em todos os endereços ao mesmo tempo até alguém verificá-lo. A página do próprio domínio de sites também recebe denúncias por endereço.

## Usar seu próprio domínio

Um site também pode abrir em um domínio que o seu espaço de trabalho possui, como `www.crumbbakery.com`. Os administradores do espaço de trabalho conectam domínios em **Configurações** → **Domínios** ou pela tela de um site, com **Usar seu próprio domínio**.

1. Toque em **Conectar um domínio próprio** e digite o domínio: `crumbbakery.com`, `www.crumbbakery.com` ou um subdomínio como `shop.crumbbakery.com`. Escolha o site que ele deve mostrar.
2. O Casama mostra os registros DNS a adicionar, cada um com **Copiar**. Adicione-os onde o DNS do seu domínio é gerenciado (muitas vezes a empresa onde você o comprou). Quando o Casama conhece essa empresa, os passos são escritos para ela.
3. O Casama verifica sozinho: a cada minuto na primeira hora e depois a cada hora. **Verificar novamente** verifica agora. Ao lado de cada registro, você vê se o Casama já consegue encontrá-lo.
4. Quando os registros são encontrados, o domínio recebe o certificado (normalmente em poucos minutos) e passa a mostrar **Ao vivo**. A partir daí, os visitantes do endereço do site no Casama são enviados para o seu domínio.

### `www` e o domínio raiz

Digitar `crumbbakery.com` ou `www.crumbbakery.com` conecta os dois. O `www` sempre funciona: é um registro CNAME. Se o próprio `crumbbakery.com` consegue abrir o site depende da sua empresa de DNS:

| Seu DNS | O que você adiciona para `crumbbakery.com` |
|---|---|
| Cloudflare | Um CNAME na raiz (a Cloudflare o achata), definido como **DNS only**, mais o registro TXT |
| Qualquer outro | Ative o **redirecionamento** de `crumbbakery.com` para `https://www.crumbbakery.com` no seu registrador |

A tela do domínio diz qual caso se aplica. Um host é o **principal**; todos os outros hosts do site enviam os visitantes para ele. **Tornar principal** muda isso.

### Como manter conectado

- Os registros ficam no lugar enquanto o domínio mostrar o seu site. O Casama verifica uma vez por dia se eles ainda estão lá. Se faltarem por 7 dias seguidos, o domínio fica **desconectado** e você recebe um e-mail. Coloque-os de volta e toque em **Verificar novamente**.
- Registros que nunca são encontrados são abandonados depois de 7 dias, e um certificado que nunca chega, depois de 72 horas; o domínio mostra **Precisa de atenção** e o motivo. **Verificar novamente** recomeça o processo.
- Um domínio pertence a um espaço de trabalho de cada vez. Se outro espaço de trabalho começou a conectá-lo mas nunca adicionou os registros, você pode assumi-lo depois de uma hora. Se outro espaço de trabalho já comprovou a propriedade, o Casama mostra um registro TXT a adicionar que comprova que ele é seu e depois o transfere.
- **Desconectar** remove do Casama um domínio conectado. Remova também os registros dele na sua empresa de DNS.

Um bot pode apontar um dos próprios sites para um domínio que o espaço de trabalho já tem com `domains.connect`. Ele sempre pergunta antes. Os bots não podem conectar, comprar nem transferir domínios.

## Comprar um domínio

No Casama Cloud, os administradores do espaço de trabalho em um plano pago podem comprar um domínio para um site sem mexer no DNS.

1. Em **Configurações** → **Domínios**, toque em **Encontrar um domínio** e digite um nome ou algumas palavras. O Casama mostra nomes em cada terminação que vende (.com .net .org .co .io .app .dev .xyz .me .info), com o preço do primeiro ano e o preço de renovação. Nomes já registrados e premium aparecem em cinza.
2. Toque em **Comprar**. Na primeira vez, preencha os dados do registrante: a pessoa ou empresa em cujo nome o domínio fica registrado. O e-mail começa como o da sua conta. Marque que você aceita os [termos de domínio](/guide/domain-terms).
3. Pague no navegador. Com **Renovar automaticamente** ativado, o pagamento também guarda sua forma de pagamento para as renovações, e as compras seguintes são cobradas nela sem passar pelo navegador.
4. O Casama registra o domínio, configura o DNS dele e o aponta para o site que você escolheu. Ele entra no ar em poucos minutos, sem nada para você adicionar.

O que você precisa saber:

- **Os preços não incluem impostos**; o provedor de pagamento acrescenta os impostos quando aplicáveis. O preço de renovação é calculado a partir do custo do registrador no dia e aparece na tela do domínio e no aviso enviado um mês antes.
- **As vendas são definitivas depois que um domínio é registrado.** Se um domínio pago não puder ser registrado (alguém o pegou antes, o preço subiu ou o registrador recusou), o Casama reembolsa você integralmente, por conta própria, e avisa.
- **Confirme o e-mail do registrante.** Em até 15 dias, o registrador envia um e-mail para o endereço do registrante; abra-o e confirme. As regras de domínios exigem isso, e o domínio para de funcionar até ser confirmado. A tela do domínio mostra essa etapa até ela ser concluída.
- Um domínio é registrado por um ano de cada vez e é renovado todo ano. Os dados de registro são privados: o registrador os oculta das consultas públicas sem custo.
- Um espaço de trabalho pode comprar 3 domínios nos primeiros 30 dias e 10 por mês depois disso. A primeira compra de um espaço de trabalho novinho é verificada pelo Casama antes do registro, o que pode levar algumas horas.
- A compra e a renovação aparecem na web, no app para desktop e nos apps de iPhone, iPad e Mac da App Store dos EUA. No app para Android, e nos apps da App Store de outros países, você pode ver, conectar e gerenciar seus domínios e desativar a renovação automática; compre ou renove pelo Casama na web ou no app para desktop.

Os bots podem consultar nomes e preços com `domains.search`, e a resposta deles leva a **Encontrar um domínio**. Só uma pessoa pode comprar um domínio.

## Como manter um domínio comprado

Tudo sobre um domínio comprado fica na tela dele, em **Configurações** → **Domínios**.

### Renovação

- **Renovar automaticamente** (ativado por padrão) cobra a forma de pagamento salva na compra cerca de duas semanas antes de o domínio expirar, pelo preço de renovação do dia. Se a cobrança falhar, o Casama avisa você e tenta de novo 10, 7 e 3 dias antes.
- Você recebe um aviso e um e-mail um mês antes (com o preço e se ele será cobrado), uma semana antes e na véspera. Esses avisos são obrigatórios por tratarem de algo que é seu, então chegam mesmo com os outros e-mails desativados.
- **Renovar agora** renova por um ano a qualquer momento, no navegador. Renovar antes nunca faz você perder dias: o ano é somado à data de expiração atual.
- Com **Renovar automaticamente** desativado, você continua recebendo todos os avisos e nada é cobrado.

### Se ele expirar

- Na data de expiração, o domínio para de funcionar, e o site nele também.
- Por 25 dias depois disso, ele ainda pode ser renovado pelo preço normal com **Renovar agora**. Você recebe um lembrete 3 dias e 20 dias depois.
- Depois disso, o registrador o retoma. Talvez ainda seja possível restaurá-lo por um tempo, mediante uma taxa de restauração, escrevendo para o suporte; isso não é garantido.

### Registros DNS

**Registros DNS** mostra os registros do domínio, lidos ao vivo do registrador. Adicione, altere ou exclua registros A, AAAA, CNAME, MX, TXT e SRV: para e-mail em outro provedor (MX, SPF, DKIM, DMARC), um subdomínio apontado para outro lugar ou um registro de verificação de site. Os registros que o seu site do Casama usa ficam marcados e bloqueados; é desconectar o site que os remove.

Mostrar outro site em um subdomínio (`shop.bakery.com`) não exige registros: conecte-o, e o Casama adiciona o registro sozinho.

### Dados de contato e o e-mail do registrante

**Dados de contato** altera os dados do registrante de todos os domínios que o espaço de trabalho comprou. Um e-mail alterado precisa ser confirmado de novo: o registrador envia um e-mail para o novo endereço. Até o e-mail do registrante ser confirmado, a tela do domínio mostra essa etapa, com **Enviar novamente**, e o Casama lembra você 3, 7 e 12 dias depois da compra.

### Transferir um domínio para outro registrador

1. Na tela do domínio, toque em **Mover para outro registrador**. Um domínio novo não pode ser transferido nos 60 dias seguintes à compra (uma regra de domínios); a tela mostra a data.
2. O proprietário do espaço de trabalho digita o nome do domínio para confirmar. Talvez seja preciso entrar de novo.
3. O Casama desbloqueia o domínio e mostra o código de transferência uma vez. Passe-o ao novo registrador. O proprietário recebe um e-mail avisando que um código foi emitido, e os administradores recebem um aviso.
4. **Bloquear novamente** volta a bloqueá-lo se você mudar de ideia; o Casama o bloqueia de novo depois de 14 dias se nenhuma transferência tiver começado.

Quando a transferência termina, o domínio aparece como conectado: o site continua no ar enquanto o DNS do domínio no novo registrador ainda aponta para cá.

### Excluir um espaço de trabalho com domínios comprados

Os domínios continuam registrados em nome do registrante até expirarem, mas deixam de ser renovados e os sites neles saem do ar. O registrante recebe um e-mail avisando isso e pode pedir ao suporte o código de transferência para levá-los para outro lugar.

## Limites

| | Grátis | Plus | Pro | Max |
|---|---|---|---|---|
| Sites no ar | 1 | 3 | 10 | 50 |
| Domínios (conectados ou comprados) | 0 | 1 | 5 | 20 |
| Os mecanismos de busca podem listar um site | Não | Sim | Sim | Sim |

Quando você atinge o limite, tire um site da web antes de publicar outro ou faça upgrade. Servidores auto-hospedados não têm limites.

Se o seu plano mudar e o seu espaço de trabalho tiver mais domínios do que o plano inclui, nada muda por 14 dias; você é avisado no primeiro e no décimo dia. Depois disso, os domínios mais novos acima do limite ficam **pausados**: os visitantes são enviados para o próprio endereço do site no Casama, que continua funcionando. Nada é excluído, e fazer upgrade os traz de volta em até uma hora.

Um site para de funcionar na hora quando a página dele fica privada, é excluída da Biblioteca, é removida depois de denúncias ou quando o espaço de trabalho dele é suspenso. Desfazer uma exclusão o traz de volta.

## Quem pode publicar

Qualquer pessoa que pode alterar a página: a pessoa para quem ela foi feita e quem gerencia o bot. No Casama Cloud, você precisa ter confirmado seu endereço de e-mail.

## Servidores auto-hospedados

Os endereços de sites ficam desativados até o servidor ter um domínio de sites, e os domínios conectados exigem que o servidor gere certificados para eles. Veja [Configuração](/self-hosting/configuration#sites-and-domains). Em um servidor auto-hospedado, o registro TXT é sempre obrigatório.
