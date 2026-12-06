# Sites et domaines

Un site qu'un bot crée pour vous peut être mis en ligne à une adresse que vous pouvez donner à quelqu'un : un nom sur le domaine de sites de Casama en un toucher, ou votre propre domaine. Les visiteurs l'ouvrent comme n'importe quel site web, en HTTPS, sans connexion.

Un site est l'une de vos [pages](/guide/pages) : la même page dans votre [Bibliothèque](/guide/library), avec les mêmes versions et modifications. Le mettre en ligne rend la page publique.

## Mettre un site en ligne

<ReelEmbed id="e1" />

1. Demandez un site à un bot, par exemple « Fais un site de trois pages pour ma boulangerie avec un formulaire de contact. »
2. Ouvrez le site dans la **Bibliothèque** et touchez **Publier sur le web**.
3. Choisissez le nom de son adresse. L'adresse complète s'affiche pendant la saisie, et Casama vérifie qu'elle est libre.
4. Touchez **Publier**.

L'adresse est `https://<name>.<sites domain>`, par exemple `https://crumb-bakery.<sites domain>`. Elle fonctionne immédiatement. Une fois le site en ligne, son écran affiche l'adresse avec **Copier** et **Ouvrir**, ainsi que :

- **Permettre aux moteurs de recherche de le trouver** : désactivé au départ. Tant qu'il est désactivé, les moteurs de recherche sont invités à ne pas référencer le site. Avec le forfait Gratuit, il reste désactivé.
- **Utiliser votre propre nom de domaine** : place le site sur un domaine de votre espace de travail, quand le serveur le propose.
- **Dépublier** : retire le site du web. La page redevient privée, et l'adresse vous reste réservée : republier le site le remet donc à la même adresse.

Un bot peut aussi mettre l'une de ses propres pages en ligne avec `sites.publish`. Il vous demande toujours d'abord, car la page devient publique.

### Noms d'adresse

- De 3 à 40 caractères : lettres de a à z, chiffres et traits d'union, sans trait d'union au début ni à la fin.
- Certains noms sont réservés à Casama (comme `www`, `mail`, `api`, `admin`, `login`, `support`), et les noms qui ressemblent à la page de connexion d'une autre entreprise (une banque, une société de paiement, un grand service d'e-mail ou un réseau social) ne peuvent pas être utilisés.
- Vous pouvez changer l'adresse d'un site une fois par jour. L'ancien nom est conservé 90 jours, pour que les anciens liens n'affichent jamais le site de quelqu'un d'autre. Votre espace de travail peut le reprendre plus tôt.

### Ce que sert un site

- La page est la page d'accueil, à `/`. Les autres fichiers du site sont à leurs propres chemins : `/about.html`, `/img/logo.png`. Un lien vers `/about` ouvre `about.html` (ou `about/index.html`).
- Un `404.html` parmi les fichiers du site s'affiche pour les adresses qui n'existent pas.
- `robots.txt` et `sitemap.xml` sont créés pour vous, sauf si le site a les siens. Tant que les moteurs de recherche ne sont pas autorisés, `robots.txt` leur demande de rester à l'écart.
- Les formulaires fonctionnent sur chaque page d'un site qui recueille des réponses. Les réponses vont à Casama, jamais à un autre serveur. Consultez [Les pages qui recueillent des réponses](/guide/pages#pages-that-take-input).
- Un site ne charge que ses propres fichiers. Les scripts, styles, polices et images d'autres sites ne se chargent pas ; les liens ordinaires vers d'autres sites fonctionnent.
- Les pages se mettent à jour pour les visiteurs dans la minute qui suit une modification.

### Demander un bon site à un bot

Les bots savent comment créer un site pour le web : un seul `index.html`, des liens relatifs, un titre et une description sur chaque page, un `favicon.ico`, et leur propre `404.html` si vous en voulez un. Pour prouver la propriété auprès de Google Search Console, demandez au bot d'ajouter la balise meta ou le fichier que Google vous fournit.

### Le badge et les signalements

Chaque site sur une adresse Casama affiche dans un coin un petit lien **Créé avec Casama · Signaler**. Les visiteurs utilisent **Signaler** pour informer Casama d'un hameçonnage, d'un logiciel malveillant ou de tout contenu illégal. Quand trois personnes différentes signalent un site, il est mis hors ligne sur toutes ses adresses à la fois jusqu'à ce que quelqu'un le vérifie. La page du domaine de sites accepte aussi les signalements par adresse.

## Utiliser votre propre nom de domaine

Un site peut aussi s'ouvrir sur un domaine que possède votre espace de travail, comme `www.crumbbakery.com`. Les admins de l'espace de travail connectent les domaines dans **Réglages** → **Noms de domaine**, ou depuis l'écran d'un site avec **Utiliser votre propre nom de domaine**.

1. Touchez **Connecter un domaine qui vous appartient** et saisissez le domaine : `crumbbakery.com`, `www.crumbbakery.com` ou un sous-domaine comme `shop.crumbbakery.com`. Choisissez le site qu'il doit afficher.
2. Casama affiche les enregistrements DNS à ajouter, chacun avec **Copier**. Ajoutez-les là où le DNS de votre domaine est géré (souvent chez l'entreprise qui vous l'a vendu). Quand Casama connaît cette entreprise, les étapes sont rédigées pour elle.
3. Casama vérifie de lui-même : toutes les minutes pendant la première heure, puis toutes les heures. **Vérifier à nouveau** vérifie tout de suite. À côté de chaque enregistrement, vous voyez si Casama le trouve déjà.
4. Une fois les enregistrements trouvés, le domaine reçoit son certificat (en général en quelques minutes), puis affiche **En ligne**. Dès lors, les visiteurs de l'adresse Casama du site sont redirigés vers votre domaine.

### `www` et le domaine nu

Saisir `crumbbakery.com` ou `www.crumbbakery.com` connecte les deux. `www` fonctionne toujours : c'est un enregistrement CNAME. La possibilité pour `crumbbakery.com` lui-même d'ouvrir le site dépend de votre fournisseur DNS :

| Votre DNS | Ce que vous ajoutez pour `crumbbakery.com` |
|---|---|
| Cloudflare | Un CNAME à la racine (Cloudflare l'aplatit), réglé sur **DNS only**, plus l'enregistrement TXT |
| Tout autre fournisseur | Activez une **redirection** de `crumbbakery.com` vers `https://www.crumbbakery.com` chez votre registraire |

L'écran du domaine indique le cas qui s'applique. Un hôte est le **principal** ; tous les autres hôtes du site y redirigent les visiteurs. **Définir comme principal** le change.

### Rester connecté

- Les enregistrements restent en place tant que le domaine affiche votre site. Casama vérifie une fois par jour qu'ils sont toujours là. S'ils manquent 7 jours de suite, le domaine est **déconnecté**, et vous recevez un e-mail. Remettez-les et touchez **Vérifier à nouveau**.
- Les enregistrements jamais trouvés sont abandonnés au bout de 7 jours, et un certificat qui n'arrive jamais au bout de 72 heures ; le domaine affiche alors **Attention requise** et la raison. **Vérifier à nouveau** recommence.
- Un domaine appartient à un seul espace de travail à la fois. Si un autre espace de travail a commencé à le connecter sans jamais ajouter les enregistrements, vous pouvez le reprendre au bout d'une heure. Si un autre espace de travail en a prouvé la propriété, Casama affiche un enregistrement TXT à ajouter pour prouver qu'il est à vous, puis le transfère.
- **Déconnecter** retire un domaine connecté de Casama. Supprimez aussi ses enregistrements chez votre fournisseur DNS.

Un bot peut diriger l'un de ses propres sites vers un domaine que l'espace de travail possède déjà avec `domains.connect`. Il demande toujours d'abord. Les bots ne peuvent pas connecter, acheter ni transférer des domaines.

## Acheter un domaine

Sur Casama Cloud, les admins d'un espace de travail avec un forfait payant peuvent acheter un domaine pour un site sans toucher au DNS.

1. Dans **Réglages** → **Noms de domaine**, touchez **Trouver un nom de domaine** et saisissez un nom ou quelques mots. Casama affiche les noms disponibles pour chaque extension qu'il vend (.com .net .org .co .io .app .dev .xyz .me .info), avec le prix de la première année et le prix de renouvellement. Les noms déjà pris et premium sont grisés.
2. Touchez **Acheter**. La première fois, renseignez les informations du titulaire : la personne ou l'entreprise au nom de laquelle le domaine est enregistré. L'e-mail est d'abord celui de votre compte. Cochez la case indiquant que vous acceptez les [conditions des domaines](/guide/domain-terms).
3. Payez dans le navigateur. Avec **Renouveler automatiquement** activé, le paiement conserve aussi votre moyen de paiement pour les renouvellements, et les achats suivants lui sont facturés sans passer par le navigateur.
4. Casama enregistre le domaine, configure son DNS et le dirige vers le site que vous avez choisi. Il est en ligne en quelques minutes, sans rien à ajouter de votre côté.

À savoir :

- **Les prix sont hors taxes** ; le prestataire de paiement ajoute les taxes là où elles s'appliquent. Le prix de renouvellement est calculé à partir du coût du bureau d'enregistrement le jour même, et affiché sur l'écran du domaine et dans l'avis envoyé un mois avant.
- **Les ventes sont définitives une fois le domaine enregistré.** Si un domaine payé ne peut pas être enregistré (quelqu'un l'a obtenu avant vous, son prix a augmenté, ou le bureau d'enregistrement l'a refusé), Casama vous rembourse intégralement de lui-même et vous prévient.
- **Confirmez l'e-mail du titulaire.** Dans les 15 jours, le bureau d'enregistrement envoie un e-mail à l'adresse du titulaire ; ouvrez-le et confirmez. Les règles des domaines l'exigent, et le domaine cesse de fonctionner tant que ce n'est pas fait. L'écran du domaine affiche cette étape jusqu'à ce qu'elle soit faite.
- Un domaine est enregistré pour un an à la fois et se renouvelle chaque année. Les informations d'enregistrement sont privées : le bureau d'enregistrement les masque gratuitement dans les recherches publiques.
- Un espace de travail peut acheter 3 domaines pendant ses 30 premiers jours, puis 10 par mois. Le premier achat d'un tout nouvel espace de travail est vérifié par Casama avant l'enregistrement, ce qui peut prendre quelques heures.
- L'achat et le renouvellement s'affichent sur le web, dans l'app pour ordinateur et dans les apps iPhone, iPad et Mac de l'App Store américain. Dans l'app Android, et dans les apps de l'App Store des autres pays, vous pouvez voir, connecter et gérer vos domaines et désactiver le renouvellement automatique ; achetez-les ou renouvelez-les depuis Casama sur le web ou dans l'app pour ordinateur.

Les bots peuvent rechercher des noms et des prix avec `domains.search`, et leur réponse renvoie vers **Trouver un nom de domaine**. Seule une personne peut acheter un domaine.

## Garder un domaine acheté

Tout ce qui concerne un domaine acheté se trouve sur son écran dans **Réglages** → **Noms de domaine**.

### Renouvellement

- **Renouveler automatiquement** (activé par défaut) débite le moyen de paiement enregistré lors de l'achat environ deux semaines avant l'expiration du domaine, au prix de renouvellement du jour. Si le débit échoue, Casama vous prévient et réessaie 10, 7 et 3 jours avant.
- Vous recevez un avis et un e-mail un mois avant (avec le prix et l'indication d'un débit ou non), une semaine avant et la veille. Ce sont des avis obligatoires concernant quelque chose qui vous appartient : ils arrivent même quand les autres e-mails sont désactivés.
- **Renouveler maintenant** renouvelle pour un an à tout moment, dans le navigateur. Renouveler en avance ne fait jamais perdre de jours : l'année s'ajoute à la date d'expiration actuelle.
- Avec **Renouveler automatiquement** désactivé, vous recevez quand même tous les avis et rien n'est débité.

### S'il expire

- À sa date d'expiration, le domaine cesse de fonctionner, tout comme le site qui s'y trouve.
- Pendant les 25 jours qui suivent, il peut encore être renouvelé au prix normal avec **Renouveler maintenant**. Vous recevez un rappel 3 jours et 20 jours après.
- Ensuite, le bureau d'enregistrement le reprend. Il peut encore être restauré pendant un temps, moyennant des frais de restauration, en écrivant au support ; ce n'est pas garanti.

### Enregistrements DNS

**Enregistrements DNS** affiche les enregistrements du domaine, lus en direct auprès du bureau d'enregistrement. Ajoutez, modifiez ou supprimez des enregistrements A, AAAA, CNAME, MX, TXT et SRV : pour un e-mail chez un autre fournisseur (MX, SPF, DKIM, DMARC), un sous-domaine dirigé ailleurs, ou un enregistrement de vérification de site. Les enregistrements utilisés par votre site Casama sont signalés et verrouillés ; c'est en déconnectant le site qu'on les supprime.

Afficher un autre site sur un sous-domaine (`shop.bakery.com`) ne demande aucun enregistrement : connectez-le, et Casama ajoute son enregistrement de lui-même.

### Coordonnées et e-mail du titulaire

**Coordonnées du titulaire** modifie les informations du titulaire pour tous les domaines achetés par l'espace de travail. Un e-mail modifié doit être confirmé à nouveau : le bureau d'enregistrement envoie un e-mail à la nouvelle adresse. Tant que l'e-mail du titulaire n'est pas confirmé, l'écran du domaine affiche l'étape, avec **Renvoyer**, et Casama vous le rappelle 3, 7 et 12 jours après l'achat.

### Transférer un domaine vers un autre bureau d'enregistrement

1. Sur l'écran du domaine, touchez **Transférer vers un autre bureau d'enregistrement**. Un nouveau domaine ne peut pas être transféré pendant 60 jours après l'achat (une règle des domaines) ; l'écran indique la date.
2. Le propriétaire de l'espace de travail saisit le nom du domaine pour confirmer. Il peut vous être demandé de vous reconnecter.
3. Casama déverrouille le domaine et affiche une seule fois son code de transfert. Donnez-le au nouveau bureau d'enregistrement. Le propriétaire reçoit un e-mail indiquant qu'un code a été émis, et les admins un avis.
4. **Verrouiller à nouveau** le reverrouille si vous changez d'avis ; Casama le reverrouille au bout de 14 jours si aucun transfert n'a commencé.

Une fois le transfert terminé, le domaine s'affiche comme connecté : le site reste en ligne tant que le DNS du domaine chez le nouveau bureau d'enregistrement pointe toujours ici.

### Supprimer un espace de travail qui a des domaines achetés

Les domaines restent enregistrés au nom de leur titulaire jusqu'à leur expiration, mais ils ne se renouvellent plus et leurs sites sont mis hors ligne. Le titulaire reçoit un e-mail qui l'en informe, et peut demander le code de transfert au support pour les transférer.

## Limites

| | Gratuit | Plus | Pro | Max |
|---|---|---|---|---|
| Sites en ligne | 1 | 3 | 10 | 50 |
| Domaines (connectés ou achetés) | 0 | 1 | 5 | 20 |
| Les moteurs de recherche peuvent référencer un site | Non | Oui | Oui | Oui |

Quand vous êtes à la limite, dépubliez un site avant d'en publier un autre, ou passez à un forfait supérieur. Les serveurs auto-hébergés n'ont pas de limites.

Si votre forfait change et que votre espace de travail a plus de domaines que le forfait n'en inclut, rien ne change pendant 14 jours ; un avis vous est envoyé le premier et le dixième jour. Ensuite, les domaines les plus récents au-delà de la limite sont **mis en pause** : les visiteurs sont redirigés vers l'adresse Casama du site, qui continue de fonctionner. Rien n'est supprimé, et passer à un forfait supérieur les rétablit dans l'heure.

Un site cesse d'être servi immédiatement quand sa page est rendue privée, supprimée de la Bibliothèque, retirée après des signalements, ou quand son espace de travail est suspendu. Annuler une suppression le rétablit.

## Qui peut publier

Toute personne qui peut modifier la page : la personne pour qui elle a été créée et les personnes qui gèrent le bot. Sur Casama Cloud, vous devez avoir confirmé votre adresse e-mail.

## Serveurs auto-hébergés

Les adresses de sites sont désactivées tant que le serveur n'a pas de domaine de sites, et les domaines connectés nécessitent que le serveur génère leurs certificats. Consultez [Configuration](/self-hosting/configuration#sites-and-domains). Sur un serveur auto-hébergé, l'enregistrement TXT est toujours requis.
