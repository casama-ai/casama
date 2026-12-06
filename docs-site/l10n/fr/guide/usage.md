# Utilisation, budgets et forfaits

Casama suit ce que chaque bot dépense en modèles, en ordinateurs cloud et en autres services facturés à l'usage. Cette page vous permet de voir où va l'argent, de plafonner ce qu'un bot peut dépenser, et de comprendre les forfaits et les crédits de Casama Cloud. En auto-hébergement, il n'y a ni forfaits Cloud ni écran de paiement : vous payez directement vos fournisseurs et fixez vos propres limites.

## Voir l'utilisation et le coût

1. Ouvrez **Réglages**. La ligne **Utilisation** affiche les dépenses en modèles du mois.
2. Touchez **Utilisation**.
3. Choisissez une période : **Aujourd'hui**, **Cette semaine**, **Ce mois-ci** ou **Cette année**.

Les chiffres sont récupérés à chaque ouverture d'**Utilisation**. Pour les actualiser pendant que l'écran est ouvert, touchez le bouton d'actualisation en haut ou tirez vers le bas.

Sur Casama Cloud, un compteur de crédits se trouve en haut (consultez [Crédits](#credits)). L'écran affiche :

| Section | Ce qu'elle affiche |
| --- | --- |
| **Dépense**, **Exécutions** | Les totaux de la période, en dollars |
| **Dépenses par jour** | Les dépenses par jour (par mois quand vous choisissez **Cette année**) |
| **Par bot** | Les dépenses par bot. **Non lié à un bot** couvre l'utilisation sans bot. |
| **Par modèle** | Les dépenses par modèle. **Ordinateurs et autres** couvre l'utilisation hors modèles. |
| **Par source** | Les dépenses et les exécutions selon l'origine du travail : **Discussions**, **Apps de messagerie**, **Routines**, **API et autres agents**, ou **Autre** (utilisation non liée à une exécution) |
| **Par personne** | Admins de l'espace de travail uniquement : les dépenses et les exécutions selon la personne qui a lancé le travail. **Automatique** désigne le travail que personne n'a lancé directement. |
| **Tout est mesuré** | Chaque type d'élément facturé, comme **Modèles d'IA** (entrée et sortie ensemble), **Temps d'ordinateur cloud**, **Vue en direct** et **Lecture à voix haute** |

### Filtrer l'utilisation

Sous la période, des puces affinent tous les chiffres de l'écran :

- **Tous les bots** : un bot (affiché quand l'espace de travail en a plusieurs).
- **Tous les modèles** : un modèle (affiché quand plusieurs ont été utilisés).
- **Toutes les sources** : discussions, apps de messagerie, routines ou API.
- **Tout le monde** : **Moi uniquement** ou, pour les admins, n'importe quel membre qui a lancé du travail.

Vous pouvez aussi toucher une ligne sous **Par bot**, **Par modèle**, **Par source** ou **Par personne** pour filtrer dessus. Les filtres se cumulent, par exemple les routines d'un bot sur un modèle. Touchez **Effacer** pour tout revoir. Les exports et **Demander à un bot à ce sujet** utilisent les chiffres filtrés et indiquent ce qui a été filtré.

Pour garder une copie, touchez **Exporter en CSV**. Le nombre de jetons et **Exporter en JSON** se trouvent sous **Avancé**.

::: tip
Les coûts sont des estimations calculées à partir du nombre de jetons et des prix publiés. C'est la facture de votre fournisseur de modèles qui fait foi.
:::

Depuis la CLI :

```sh
casama usage --period day    # or month (the default)
```

La commande affiche le total, ainsi que le coût et les jetons de chaque bot. Pour une sortie lisible par une machine, placez `--json` avant la commande : `casama --json usage`.

## Voir le coût de chaque réponse

Pour voir le coût de chaque réponse pendant que vous discutez, activez **Réglages > Afficher l'utilisation sous les réponses**. Ce réglage est désactivé par défaut et enregistré sur chaque appareil.

Une fois activé, une petite ligne s'affiche sous le dernier message de chaque réponse, par exemple `$0.0420 · 18.2K tokens · 32s`. Pendant que le bot travaille, la ligne se met à jour. Elle inclut les exécutions d'appoint que le bot a lancées pour cette réponse. Touchez la ligne pour voir :

- ce qui a été prélevé sur vos crédits, et ce qu'ont dépensé vos propres clés ou votre forfait ChatGPT ;
- les jetons, la durée de la réponse et le nombre d'étapes du bot ;
- chaque élément facturé, comme l'entrée et la sortie de chaque modèle, le temps d'ordinateur cloud et les recherches web.

**Ouvrir l'exécution**, depuis cette feuille, affiche toute la chronologie de la réponse. Toute personne qui peut voir la discussion peut voir ses coûts. Les mêmes chiffres sont fournis par `GET /v1/runs/{id}/usage`.

## Interroger un bot sur votre utilisation

1. Sur l'écran **Utilisation**, touchez **Demander à un bot à ce sujet**.
2. Sous **Quel bot doit examiner ceci ?**, choisissez un bot.

Casama lance une nouvelle discussion avec ce bot et envoie un résumé de la période. Le bot peut aussi consulter lui-même les chiffres en direct : chaque bot dispose d'un outil d'utilisation en lecture seule qui indique les dépenses de l'espace de travail sur un jour, une semaine, un mois ou une année, par bot, modèle, jour et type d'élément facturé. Vous pouvez demander à n'importe quel bot « combien avons-nous dépensé cette semaine ? » à tout moment.

## Budgets des bots

Chaque bot a deux plafonds de dépenses :

| Limite | Par défaut | Ce qui se passe quand il est atteint |
| --- | --- | --- |
| Par exécution | $1 | L'exécution s'arrête avec « This run reached its budget » |
| Par jour | $10 | Les exécutions du bot s'arrêtent, et les nouvelles sont refusées jusqu'au lendemain (minuit UTC) |

Fixez-les à la création d'un bot avec la CLI :

```sh
casama bot create "Anna" --credential <key-id> --run-budget 2 --daily-budget 20
```

Ou passez `budget` (`per_run_usd`, `daily_usd`) lors de la création d'un bot via l'[API](/develop/api).

Un bot qui gère d'autres bots peut fixer les budgets des bots qu'il crée ou modifie, mais jamais au-dessus du sien. Quand un bot confie du travail à un sous-agent, celui-ci reçoit 20 % de ce qui reste à l'exécution parente (au moins un centime).

### Autres limites de chaque exécution

| Limite | Valeur |
| --- | --- |
| Étapes par exécution | Selon le forfait : Gratuit 40, Plus 60, Pro 100, Max 150 ; 100 en auto-hébergement (8 pour les [points réguliers](/guide/routines#check-ins)) |
| Durée par exécution | 30 minutes |
| Actions répétées | Consultez [la protection contre les boucles](/guide/autonomy#the-loop-guard) |

Quand une exécution de discussion n'a plus d'étapes ou de temps, le bot vous dit ce qu'il a fait et ce qu'il reste, et **Continuer** apparaît sous sa réponse. Touchez-le pour lancer une nouvelle exécution qui reprend la tâche là où elle s'était arrêtée.

Les projets ont leur propre budget et leur propre échéance. Consultez [Projets](/guide/projects). Pour tous les délais, garde-fous d'appel et plafonds d'espace de travail réunis au même endroit, consultez [Limites](/guide/limits).

## Quotas des espaces de travail

Sur un serveur auto-hébergé, le propriétaire de l'instance peut plafonner chaque espace de travail dans la console d'administration :

1. Ouvrez **Réglages → Console d'administration → Espaces de travail**.
2. Trouvez l'espace de travail et touchez **Modifier les quotas**.
3. Réglez **Max. de bots** et **Plafond mensuel (USD)**. Laissez un champ vide pour ne fixer aucune limite.
4. Touchez **Enregistrer**.

La limite mensuelle compte les dépenses de l'espace de travail depuis le début du mois calendaire (UTC). Consultez [Espaces de travail et équipes](/guide/workspaces#the-admin-console).

## Quand une exécution atteint une limite

Les limites sont vérifiées au démarrage d'une exécution et avant chaque étape de modèle. Une exécution qui en atteint une se termine en échec avec un message clair et un code stable (pour les appels en direct, consultez [Quand un appel en direct se termine à cause d'une limite](/guide/limits#when-a-live-call-ends-for-a-limit)) :

| Code | Signification |
| --- | --- |
| `budget_exceeded` | L'exécution a atteint son budget par exécution |
| `daily_budget_exceeded` | Le bot a atteint son budget quotidien |
| `quota_exceeded` | L'espace de travail a atteint sa limite de dépenses mensuelle |
| `out_of_credits` | Un espace de travail Casama Cloud n'a plus de crédits |
| `cloud_daily_cap` | Un espace de travail Casama Cloud a atteint la [limite quotidienne](#daily-limit) de son forfait. Elle est remise à zéro à minuit UTC. |
| `computer_hours_exceeded` | Un espace de travail Casama Cloud a utilisé ses heures d'ordinateur du mois : son ordinateur ne peut donc pas démarrer. La discussion continue de fonctionner avec les crédits. |
| `plan_limit` | Un espace de travail Casama Cloud dépasse une limite de son forfait, comme le nombre d'ordinateurs pouvant tourner |
| `max_steps_exceeded` | L'exécution a utilisé toutes ses étapes |
| `wall_time_exceeded` | L'exécution n'a plus de temps |
| `stuck_looping` | Le bot échouait toujours de la même façon et s'est arrêté. **Continuer** reprend là où il s'est arrêté |
| `no_model_configured` | Le bot n'a pas de modèle. Ajoutez une clé de modèle et choisissez un modèle dans **Profil du bot**. |
| `own_provider_required` | Les modèles de Casama ne sont pas disponibles sur votre forfait pour le moment. Ajoutez votre propre clé de modèle dans **Réglages → Modèles** ou passez à un forfait supérieur. |
| `own_provider_limit` | Votre propre clé de modèle a atteint sa limite de débit ou son plafond de dépenses chez son fournisseur. Vérifiez votre compte chez ce fournisseur, ou activez **Si mon fournisseur échoue, utiliser les modèles de Casama** sur la clé. |

## Forfaits et crédits Casama Cloud

Sur Casama Cloud, chaque espace de travail a un forfait. Ouvrez **Réglages → Facturation** pour le voir.

- **Votre forfait** affiche le forfait, son mode de facturation (**Facturé sur le web**, **Facturé via l'App Store** ou **Facturé via Google Play**), sa date de renouvellement ou de fin, votre solde de **Crédits** et le compteur de crédits.
- **Forfaits** liste ce que comprend chaque forfait : un nombre de bots, des heures d'ordinateur par mois, des crédits par mois et des adresses e-mail de bots.
- **Crédits** (forfaits payants uniquement) liste les packs de crédits que vous pouvez acheter.
- **Personnes supplémentaires** (Pro et Max, abonnements web) fixe le nombre de personnes que vous payez en plus de celles incluses dans le forfait.
- La ligne d'utilisation montre ce que les bots ont utilisé ce mois-ci et ce que cela a coûté. Chaque débit, avec le serveur d'où il vient, se trouve sous **Avancé**.

Les propriétaires et les admins peuvent changer de forfait et acheter des crédits. Les membres voient le forfait et l'utilisation.

### Forfaits

| Forfait | Prix | Crédits par mois | Bots | Ordinateurs (en marche en même temps) | Heures d'ordinateur par mois | Personnes | Stockage de la bibliothèque |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Gratuit** | $0 | $1 | 3 | 1 (1) | 5 | 1 | 1 Go |
| **Plus** | 15 $ par mois ou 150 $ par an | $5 | 10 | 2 (1) | 30 | 1 | 10 Go |
| **Pro** | 49 $ par mois ou 490 $ par an | $15 | Illimité | 5 (2) | 100 | 3 | 50 Go |
| **Max** | 99 $ par mois ou 899 $ par an | $30 | Illimité | 10 (2) | 300 | 10 | 200 Go |

Chaque forfait donne aussi aux bots [leurs propres adresses e-mail](/guide/bot-email) :

| Forfait | Adresses | E-mails par jour | E-mails à de nouvelles personnes par jour | Boîte mail par adresse |
| --- | --- | --- | --- | --- |
| **Gratuit** | 1 | 20 | aucun (réponses à vous et aux personnes que vous autorisez) | 100 Mo |
| **Plus** | 2 | 50 | 10 | 500 Mo |
| **Pro** | 5 | 150 | 30 | 1 Go |
| **Max** | 15 | 300 | 100 | 2 Go |

Plus, Pro et Max peuvent aussi être payés à la semaine (7,99 $, 19,99 $ et 39,99 $). Un forfait hebdomadaire a les mêmes limites que le mensuel et reçoit un quart de ses crédits à chaque semaine payée ; il n'a pas d'essai gratuit, et les personnes supplémentaires n'y sont pas vendues.

Chaque forfait plafonne aussi ce que ses bots peuvent dépenser en un jour sur la clé de modèle de Casama (0,25 $ en Gratuit, 5 $ en Plus, 10 $ en Pro et 25 $ en Max). Les forfaits supérieurs ont aussi des ordinateurs plus puissants : 1 vCPU et 1 Go de mémoire en Gratuit et Plus, 2 en Pro et 4 en Max. Les forfaits peuvent changer : **Facturation** affiche donc toujours les forfaits en vigueur.

Le stockage de la bibliothèque compte ce que les bots conservent dans la [Bibliothèque](/guide/library). Avec [Casama Link](/guide/casama-link), Gratuit et Plus connectent un serveur auto-hébergé, Pro trois et Max dix, et la vue en direct hors de chez vous est incluse à partir de Plus.

**En marche en même temps :** démarrer un autre ordinateur met en veille un ordinateur que personne n'a utilisé depuis 2 minutes. S'ils sont tous utilisés, le démarrage est refusé jusqu'à ce que l'un d'eux se libère.

**Essai de Pro :** Pro est gratuit pendant 7 jours, une fois par personne, si vous n'avez jamais eu d'abonnement. Pendant l'essai, l'espace de travail reçoit 2 $ de crédits et 10 heures d'ordinateur ; le premier paiement complète le mois jusqu'à 15 $.

**Une fois par personne** signifie une fois par boîte e-mail : les comptes utilisant la même boîte e-mail (comme `you+work@gmail.com`, ou Gmail avec des points) partagent le 1 $ par mois du forfait Gratuit, l'essai et les récompenses de parrainage, et supprimer un compte pour se réinscrire ne les remet pas à zéro. Les crédits du forfait Gratuit vont au premier espace de travail gratuit du premier compte de cette boîte e-mail.

Une personne est un membre de l'espace de travail. Gratuit et Plus en ont une, le propriétaire : inviter quelqu'un nécessite donc Pro ou Max. Sur le web, Pro et Max peuvent ajouter des personnes à 12 $ par mois chacune (120 $ par an). Une personne peut posséder jusqu'à cinq espaces de travail sur Casama Cloud.

### Crédits

Les crédits sont des dollars : 1 crédit = 1 $. Le compteur de crédits en haut d'**Utilisation** et sur la carte de forfait de **Facturation** affiche votre solde (par exemple **Crédits : 7,80 $**), une barre indiquant la part des crédits du mois déjà utilisée, et à peu près combien d'exécutions supplémentaires cela représente à votre coût habituel. La barre devient orange à 80 % et rouge quand il ne reste plus rien.

**Historique des crédits**, dans **Réglages → Facturation**, montre d'où vient le solde : les derniers crédits ajoutés ou retirés hors utilisation, comme les crédits mensuels, un pack de crédits, une récompense de parrainage ou un bonus de bienvenue, un remboursement, ou des crédits expirés. Le coût de chaque discussion se trouve dans **Utilisation**, pas ici.

Les crédits paient tout ce que Casama Cloud fait tourner pour vous : les modèles d'IA sur la clé de Casama, le temps d'ordinateur cloud, la vue en direct, les appels en direct, les images et la vidéo, la lecture à voix haute et la dictée, et les apps connectées via le compte de connecteur de Casama. L'utilisation est déduite du solde chaque minute. Chaque exécution sur Casama Cloud nécessite des crédits, car même une exécution courte peut utiliser certains de ces éléments.

Les crédits appartiennent à l'espace de travail, pas à une personne. La plupart ne durent pas éternellement :

| Crédits | Valables jusqu'à |
| --- | --- |
| Les crédits inclus d'un mois | La fin du mois suivant |
| Les packs de crédits achetés sur le web ou dans l'app pour ordinateur, et les récompenses | 12 mois |
| Les packs de crédits achetés sur l'App Store ou Google Play | Ils n'expirent jamais |

Les crédits qui expirent le plus tôt sont dépensés en premier. Seul votre plus ancien espace de travail Gratuit reçoit les crédits mensuels du forfait Gratuit.

Une exécution qui échoue à cause de Casama ou d'un fournisseur de modèles ne coûte pas de crédits de modèle : son utilisation de modèles est annulée, ou remboursée si elle avait déjà été prélevée. Le temps d'ordinateur reste facturé, puisque l'ordinateur a tourné. Les exécutions qui s'arrêtent sur une limite, tournent en boucle ou que vous arrêtez vous-même sont facturées normalement.

Quand le solde d'un espace de travail passe sous 1 $ après une utilisation récente, ses propriétaires reçoivent une notification, au plus une fois par semaine.

### Limite quotidienne

Chaque forfait a aussi une limite quotidienne sur ce que Casama Cloud dépense pour vous en une journée : modèles sur la clé de Casama, appels en direct, images, lecture à voix haute et apps. Le temps d'ordinateur ne compte pas ici ; il a ses propres heures mensuelles.

| Forfait | Limite quotidienne |
| --- | --- |
| Gratuit | $0.25 |
| Plus | $5 |
| Pro | $10 |
| Max | $25 |

La limite arrête les exécutions d'elle-même, même s'il reste des crédits. Sous le compteur de crédits, **Limite du jour** affiche ce qui a été dépensé aujourd'hui par rapport à elle (par exemple **0,10 $ sur 0,25 $**) et l'heure de sa remise à zéro. Elle devient rouge quand la limite est atteinte. La journée est remise à zéro à minuit UTC. Pour aller au-delà, passez à un forfait supérieur.

### Écrans de paiement

Quand un espace de travail épuise quelque chose que son forfait inclut, l'écran de paiement s'ouvre par-dessus ce que vous faisiez, avec la raison (par exemple « Votre forfait permet 3 bots. Passez à un forfait supérieur pour en ajouter. ») et les forfaits payants côte à côte. Fermez-le pour revenir là où vous étiez, comme une feuille **Nouveau bot** à moitié remplie. Les membres sont invités à demander à un propriétaire ou un admin de passer à un forfait supérieur. Cela se produit quand :

- Le solde de crédits est nul ou négatif. Les nouvelles exécutions sont refusées jusqu'à ce que vous ajoutiez des crédits ou changiez de forfait.
- L'espace de travail a utilisé ses heures d'ordinateur du mois et un bot a besoin de son ordinateur. Seul l'ordinateur s'arrête ; la discussion continue de fonctionner avec les crédits. **Utilisation** affiche les heures sous les crédits.
- Créer un autre bot ou ordinateur, ou ajouter un autre membre, dépasserait la limite du forfait.
- Le travail d'un bot atteint une autre limite du forfait, comme la limite quotidienne sur les modèles de Casama.

Un espace de travail payant qui n'a plus de crédits reçoit plutôt une feuille de packs de crédits, avec **Voir les forfaits** en dessous.

Avec le forfait Gratuit, **Facturation** affiche aussi une bannière **Passer à Pro** qui ouvre l'écran de paiement.

### Où acheter

| Où vous utilisez l'app | Abonnements | Packs de crédits |
| --- | --- | --- |
| iPhone, iPad et l'app du Mac App Store | Achat intégré. Aux États-Unis, aussi un lien de paiement sur le web. | Achat intégré |
| Android | Google Play | Google Play |
| Web, Windows, Linux et l'app Mac téléchargée sur le web | Paiement sur le web | Paiement sur le web |

Les packs de crédits existent en 10 $ et 25 $ de crédits, pour les espaces de travail avec un forfait payant. Sur le web, ils coûtent leur valeur faciale. Sur l'App Store et Google Play, ils coûtent un peu plus cher, car les boutiques prélèvent une commission.

Pour gérer ou résilier un abonnement, touchez **Gérer l'abonnement**. Casama revérifie automatiquement les renouvellements App Store et Google Play avant l'expiration d'une période : vous n'avez donc normalement pas besoin de restaurer après un renouvellement ou un changement de forfait ; **Restaurer les achats** reste disponible en solution manuelle si vous avez réinstallé l'app sur un téléphone. Résilier un abonnement en boutique conserve l'accès jusqu'à la fin de la période payée ; un remboursement y met fin.

**Les achats de test** (comme les testeurs TestFlight ou les testeurs de licence Play) activent les fonctionnalités du forfait avec des limites de test (3 $ de crédits par mois, 1 $ par jour, 1 ordinateur, 5 heures d'ordinateur) et n'épuisent pas votre vrai essai gratuit.

### Changer de forfait et codes de réduction

Si vous payez déjà sur le web et changez de forfait dans Casama, une feuille de confirmation s'ouvre avant le débit de votre carte. Elle indique ce qui est débité maintenant (taxes comprises), l'éventuel crédit pour la partie inutilisée de votre période en cours, le prix de renouvellement et la prochaine date de facturation, et demande le verrouillage de l'app s'il est configuré. Rien n'est débité tant que vous n'avez pas touché **Confirmer et payer**.

- **Les nouveaux abonnés** peuvent saisir un code de réduction directement sur la page de paiement web.
- **Les abonnés web existants** peuvent toucher **Vous avez un code ?** sur la feuille de confirmation du changement de forfait pour voir le total réduit et les conditions de renouvellement avant de confirmer.
- **Où apparaît le champ de code :** uniquement dans l'app web, les versions pour ordinateur en téléchargement direct et les versions Android hors Play. Les apps de l'App Store et de Google Play n'affichent jamais de champ de code de réduction ou de code cadeau ; les abonnés des boutiques changent de forfait et utilisent les codes d'offre dans leur boutique.

### Inviter des amis

Sur Casama Cloud, chaque personne a un code et un lien d'invitation personnels dans **Réglages → Inviter des amis**. Quand une personne invitée s'inscrit avec votre code et termine sa première discussion, vous recevez chacun 2 $ d'utilisation gratuite en crédits. Vous pouvez obtenir des récompenses pour 20 amis au maximum. La récompense apparaît sous **Utilisation gratuite gagnée** sur le même écran, et sous forme de ligne dans **Historique des crédits** dans **Réglages → Facturation**. Touchez le bouton d'actualisation en haut (ou tirez vers le bas) pour voir une nouvelle récompense.

Une personne invitée qui s'est inscrite sans votre lien peut encore saisir votre code sous **Vous avez le code d'un ami ?**, dans la semaine suivant son inscription. Les serveurs auto-hébergés n'affichent pas les invitations.

### Forfaits offerts par Casama

Casama offre parfois un forfait payant à un espace de travail, pour un nombre de mois défini : par e-mail, ou avec un code cadeau (`G-XXXXX-XXXXX`, ou un lien casama.ai/g/). **Réglages → Facturation** indique alors **Offert par Casama** et la date de fin. Le forfait fonctionne comme un forfait payant, avec ses limites et ses crédits mensuels ; il n'y a rien à gérer ni à résilier. Un forfait offert s'applique à un espace de travail dont vous êtes propriétaire : par e-mail, le plus ancien ; avec un code, celui que vous choisissez.

- **Utilisez un code** dans l'app web ou l'app pour ordinateur téléchargée sur casama.ai : **Réglages → Facturation → Vous avez un code cadeau ?**, ou ouvrez le lien. Les apps de l'App Store et de Google Play n'acceptent pas les codes, mais le forfait s'y affiche une fois le code utilisé. Une personne ne peut utiliser qu'un seul code cadeau, une seule fois.
- **Pendant la dernière semaine**, vous recevez un rappel, par notification et par e-mail, et **Garder Pro** (ou le nom du forfait) sur l'écran de facturation pour commencer à payer avant la fin. Avant cette semaine, le même forfait ne peut pas être acheté ; un autre forfait le peut.
- **À la fin**, l'espace de travail repasse en Gratuit. Les crédits déjà accordés restent. Acheter un forfait pendant un forfait offert le remplace.

## Auto-hébergement : pas de forfaits Cloud

<ReelStrip :ids="['g6', 'g6b']" />

La facturation est désactivée sur un serveur auto-hébergé, sauf si vous l'activez. **Réglages → Facturation** est masqué, et les limites des forfaits Cloud ne s'appliquent pas. Ce que votre serveur autorise dépend de sa [licence](/self-hosting/licenses) : une licence personnelle couvre un membre. Les budgets des bots et les quotas fixés par le propriétaire de l'instance s'appliquent toujours.

## Limites

- L'app ne permet pas encore de modifier les budgets des bots. Fixez-les à la création avec la CLI ou l'API, ou demandez à un bot qui gère des bots de les baisser. Modifier le budget d'un bot existant n'est possible ni dans l'app ni dans la CLI.
- `casama usage` ne prend en charge que `day` et `month`. Utilisez l'app pour les semaines et les années.
- Les coûts d'utilisation sont des estimations, pas des factures.
- Les prix sont uniquement en dollars américains.

## Voir aussi

- [Limites](/guide/limits)
- [Casama Link](/guide/casama-link)
- [Autonomie, approbations et règles d'action](/guide/autonomy)
- [Projets](/guide/projects)
- [Espaces de travail et équipes](/guide/workspaces)
- [Configuration de l'auto-hébergement](/self-hosting/configuration)

## Recharges en réserve

Un administrateur peut offrir une recharge ponctuelle à votre espace de travail. Consultez [Recharges en réserve](/guide/saved-resets) pour savoir comment l'utiliser, son expiration et les commandes du propriétaire de l'instance.
