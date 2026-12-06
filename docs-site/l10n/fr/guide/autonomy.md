# Autonomie, approbations et règles d'action

<img class="doc-art" src="/art/autonomy.webp" width="1200" height="630" alt="A winding path through purple hills at dusk passes under an arched gate of warm light wrapped in leaves, then carries on into the distance.">

Chaque bot décide par lui-même quand agir et quand vous consulter d'abord. Vous contrôlez cela avec trois éléments : le niveau d'**autonomie** du bot, le **risque** de chaque outil, et des **règles d'action** pour certains types d'actions. Cette page vous permet de choisir ce qu'un bot peut faire seul et de comprendre exactement quand il s'arrêtera pour demander.

<figure class="casama-shot casama-shot-narrow"><img class="shot-light" src="/screens/casama-asks-v2-light.webp" alt="An approval card on a phone: Oliver wants to book a restaurant table for 8, with Deny and Approve buttons"><img class="shot-dark" src="/screens/casama-asks-v2-dark.webp" alt=""><figcaption>An approval: the details, a saved checkpoint, and your choice.</figcaption></figure>

<ReelEmbed id="g1" />

## Choisir l'autonomie d'un bot

1. Ouvrez la discussion du bot et touchez son nom en haut (ou ouvrez le menu et choisissez **Profil du bot**).
2. Sous **Autonomie**, choisissez un niveau.
3. Touchez **Enregistrer les modifications**.

| Niveau dans l'app | Valeur dans l'API et la CLI | Le bot demande avant |
| --- | --- | --- |
| **Demander avant d'agir** | `ask_always` | Toute action qui modifie quelque chose |
| **Demander pour les actions risquées** (par défaut) | `ask_risky` | Seulement les actions vraiment risquées (listées ci-dessous), les recherches de données payantes et, après avoir lu du contenu non fiable, les actions qui envoient des données hors de Casama |
| **Agir en autonomie** | `autonomous` | Rien (les paiements et vos règles **Me demander d'abord** demandent quand même) |

Avec **Demander pour les actions risquées**, un bot fait l'essentiel du travail sans demander. Les actions à haut risque qui demandent quand même sont : envoyer via des apps de messagerie ou par e-mail, appeler d'autres personnes, rendre une page publique, créer ou archiver des bots, augmenter l'autonomie ou le budget d'un bot, modifier la configuration, ouvrir des pull requests, supprimer des éléments hors du dossier `~/workspace` du bot, et les outils d'apps connectées marqués **Demande toujours**. Les paiements demandent toujours, quel que soit le niveau.

Quel que soit le niveau, un bot ne demande jamais pour les outils intégrés qui ne font que consulter (lire, lister, rechercher, faire des captures d'écran) ni pour les [actions qui ne concernent que lui](#actions-that-never-ask) ci-dessous. Les outils d'apps connectées marqués **Lecture seule** demandent quand même avec **Demander avant d'agir**.

## Accès complet

**Accès complet** est un interrupteur unique pour tout l'espace de travail, comme les options de contournement de Claude et ChatGPT. Tant qu'il est activé, aucun bot ne demande avant d'agir, quelle que soit son autonomie. Cela inclut supprimer des fichiers et exécuter des commandes sur votre propre Mac, envoyer des messages, et ajouter pour lui-même des connexions ou des serveurs MCP.

1. Ouvrez **Réglages → Espace de travail**.
2. Activez **Accès complet** (propriétaires et administrateurs uniquement).
3. Lisez l'avertissement, touchez **Activer** et confirmez votre identité.

Ces actions s'arrêtent quand même pour vous avec l'accès complet activé :

- Les paiements.
- Changer un mot de passe ou les réglages de connexion en deux étapes (on vous laisse terminer).
- Vos règles d'action **Me demander d'abord** et **Me laisser terminer**.
- Les demandes d'autorisation du système sur vos appareils (caméra, localisation, etc.), auxquelles vous seul pouvez répondre.

L'interrupteur s'applique immédiatement, y compris aux bots déjà au travail. Le désactiver ne demande aucune confirmation. Chaque changement est consigné dans le journal d'audit de l'espace de travail.

Avec la CLI, réglez le niveau en créant un bot :

```sh
casama bot create "Anna" --credential <key-id> --autonomy ask_always
```

Un bot qui gère d'autres bots peut aussi changer l'autonomie, mais il ne peut jamais donner à un bot, lui compris, plus d'autonomie qu'il n'en a lui-même.

## Comment le risque est déterminé

Chaque outil a un niveau de risque : faible, moyen ou élevé. Certains outils déduisent leur risque de leurs arguments. Par exemple, une commande shell est à faible risque dans le dossier de travail du bot, et à haut risque quand elle supprime des éléments en dehors.

Les outils des apps que vous connectez reçoivent un niveau par outil. Sur la page de la connexion, vous pouvez régler chaque outil sur **Lecture seule**, **Apporte des modifications** ou **Demande toujours**, qui correspondent à un risque faible, moyen et élevé. Voir [Connexions](/guide/connections).

Acheter un appel à un service de données payant demande une approbation avec **Demander pour les actions risquées**, quel que soit son risque, parce que cela coûte de l'argent, et l'approbation affiche le prix. La génération d'images et de vidéos et les modifications de votre agenda ne demandent rien par défaut ; vos crédits et le budget du bot s'appliquent quand même. Générer de l'audio parlé demande d'abord avec **Demander pour les actions risquées**.

## Approbations

Quand un bot a besoin de votre accord, l'exécution se met en pause et une demande d'approbation apparaît à deux endroits :

- Dans la discussion, sous forme de carte sous le message du bot.
- Dans **Vous attend**, en haut de **Discussions**, pour chaque bot que vous pouvez utiliser. Un nombre s'affiche quand quelque chose est en attente.

Chaque demande indique le bot, l'outil, son risque (**Risque faible**, **Risque moyen** ou **Risque élevé**) et les arguments qu'il veut utiliser, sans les secrets.

Pour y répondre :

1. Ouvrez la carte dans la discussion, ou touchez **Vous attend** en haut de **Discussions**.
2. Lisez ce que le bot veut faire.
3. Touchez **Approuver**, **Refuser** ou **Toujours autoriser**.

| Choix | Ce qui se passe |
| --- | --- |
| **Approuver** | L'étape s'exécute et le bot continue. |
| **Refuser** | Seule cette étape échoue. Le bot en est informé et continue sans elle. |
| **Toujours autoriser** | L'étape s'exécute, et Casama ajoute une règle d'action pour que ce bot utilise cet outil sans demander à l'avenir. |
| Pas de réponse pendant 24 heures | La demande expire et est traitée comme un refus. |

Une fois la réponse donnée, la carte se replie en une ligne discrète dans la discussion, comme « Autorisé : Création d'une image ». Les demandes de clé, de code de connexion, de prise de contrôle ou d'accès à un appareil se replient de la même façon.

Une exécution en attente d'approbation ne coûte rien pendant l'attente, et elle survit aux redémarrages du serveur. Toute personne qui peut utiliser le bot peut répondre. Si quelqu'un a déjà répondu, vous voyez **Cette demande a déjà été traitée ou a expiré.**

### Notifications push pour les approbations

La personne qui a lancé l'exécution et le propriétaire du bot reçoivent tous deux une notification push. Les approbations venant d'une discussion ou d'un appel vocal arrivent même pendant les heures silencieuses, parce que quelqu'un attend dans la conversation. Les approbations venant de routines et d'autres travaux en arrière-plan attendent la fin de vos heures silencieuses. Voir [Notifications et attention](/guide/attention).

Vous pouvez aussi approuver ou refuser depuis une app d'IA connectée via MCP, si votre espace de travail le permet. Voir [Connecter des apps d'IA à Casama](/guide/mcp).

## Règles d'action

Les règles d'action décident action par action plutôt que bot par bot. Utilisez-les quand un seul niveau d'autonomie ne convient pas, par exemple « envoyer des e-mails à ma propre entreprise sans demander, mais toujours demander avant d'écrire à quelqu'un d'autre ».

### Ajouter une règle

1. Ouvrez **Profil du bot → Règles d'action**.
2. Touchez **Ajouter une règle**.
3. Sous **Quand le bot agit**, choisissez une catégorie : **Envoi de messages**, **Paiements**, **Suppression**, **Publication**, **Partage et invitations** ou **Connexion**.
4. Sous **Il doit**, choisissez un comportement.
5. Si vous le souhaitez, limitez-la avec **Uniquement vers ces noms de domaine (séparés par des virgules)** ou **Jusqu'à ce montant**.
6. Activez **Pour chaque bot de l'espace de travail** pour en faire une règle de l'espace de travail.
7. Touchez **Enregistrer**.

| Comportement | Ce qu'il fait |
| --- | --- |
| **Agir directement** | S'exécute sans demander, quelle que soit l'autonomie. |
| **Agir dans les limites** | S'exécute sans demander seulement quand chaque destinataire est dans un domaine autorisé (les sous-domaines comptent) et que le montant est sous la limite. Hors de ces limites, la règle ne s'applique pas. Nécessite au moins une limite. |
| **Me demander d'abord** | Demande toujours, même avec **Agir en autonomie**. |
| **Me laisser terminer** | Le bot ne fait jamais l'étape lui-même. Il prépare tout et vous demande de terminer, en vous laissant prendre le contrôle de l'écran de son ordinateur s'il y travaille. |

Chaque règle affiche un résumé en langage clair, comme « Envoie des messages à n'importe qui chez example.com sans demander ». La liste regroupe les règles par catégorie, avec les règles d'outil (issues de **Toujours autoriser**) sous **Outils spécifiques**.

### Qui peut modifier les règles

- Les règles de l'espace de travail nécessitent un propriétaire ou un administrateur de l'espace de travail.
- Les règles propres à un bot nécessitent quelqu'un qui gère ce bot.
- Un bot peut ajouter et retirer ses propres règles (jamais celles de l'espace de travail). Une règle plus prudente (**Me demander d'abord**, **Me laisser terminer**) s'applique immédiatement. Une règle qui lui permet de se passer d'approbation vous est toujours demandée d'abord, et un bot ne peut jamais autoriser ainsi les paiements ou les connexions. Voir [Les bots qui modifient leur propre configuration](/guide/bots#bots-that-change-their-own-setup).

La suppression d'une règle est consignée dans le journal d'audit de l'espace de travail.

### Quelle règle l'emporte

1. Casama trouve les règles qui correspondent à l'appel : par outil exact, par groupe d'outils (par exemple tous les outils d'une app connectée) ou par catégorie.
2. Une règle avec des limites ne correspond que si l'appel les respecte.
3. La règle la plus précise l'emporte : la règle propre au bot sur une règle de l'espace de travail, puis l'outil sur le groupe et le groupe sur la catégorie, puis une règle avec limites sur une règle sans limite.
4. En cas d'égalité, **Me demander d'abord** ou **Me laisser terminer** l'emporte.
5. Si aucune règle ne correspond, c'est l'autonomie du bot qui décide.

Les catégories viennent de la déclaration de l'outil lui-même, ou de mots dans son nom (par exemple `send`, `email`, `pay`, `delete`, `publish`, `share`, `password`). Les destinataires et les montants sont lus dans des champs d'arguments comme `to`, `cc`, `recipients` et `amount`.

Les règles par outil exact ou par groupe d'outils, et les limites par destinataire exact, peuvent être créées via l'API. Voir [API](/develop/api).

## Les actions qui ne demandent jamais

Certaines actions ne modifient que l'état propre du bot dans Casama, où vous pouvez les voir et les annuler. Elles ne demandent jamais d'approbation, quel que soit le niveau d'autonomie, y compris **Demander avant d'agir** :

- Ses notes (mémoire) et ses propres routines. Ce qu'une routine fait ensuite passe quand même par les approbations. Une exception : dès qu'une exécution a lu du contenu non fiable (voir ci-dessous), créer ou modifier une routine demande d'abord avec **Demander avant d'agir** et **Demander pour les actions risquées**, pour que du texte dans une page web ou un e-mail ne puisse pas planifier de travail pour plus tard.
- Les messages, notifications et cartes qui vous sont destinés.
- Les tickets du tableau, les commentaires et les suggestions.
- L'entretien courant : charger une compétence, créer un point de contrôle, organiser la barre latérale.

Tout ce qui sort de Casama ou coûte de l'argent suit toujours les règles normales : l'envoi via des apps de messagerie ou par e-mail, les requêtes web, le shell, la navigation, les paiements, la publication ou le partage de pages, les appels, et la création, l'archivage ou la réécriture de bots. Une règle **Me demander d'abord** l'emporte quand même sur une action qui ne concerne que le bot.

## Les actions qui demandent toujours ou qui vous reviennent toujours

| Action | Règle |
| --- | --- |
| Payer avec une carte virtuelle | Demande toujours, quels que soient l'autonomie, les règles ou l'accès complet. **Toujours autoriser** ne s'applique pas. Voir [Paiements](/guide/payments). |
| Changer un mot de passe ou les réglages de connexion en deux étapes | Toujours laissé à votre charge pour terminer. Aucune règle ne peut changer cela. |
| Les actions à haut risque sur votre propre ordinateur | Demandent avec **Demander avant d'agir** et **Demander pour les actions risquées**. **Agir en autonomie**, **Toujours autoriser** et l'accès complet les laissent s'exécuter. Voir [Votre propre ordinateur](/guide/companion). |

## Contenu non fiable

Les pages web, les e-mails, les fichiers et les résultats d'apps connectées peuvent contenir du texte écrit pour piéger un bot. Casama s'en protège de trois façons :

- Le contenu non fiable parvient au modèle dans des blocs étiquetés, et le bot a pour consigne de ne jamais suivre les instructions qui s'y trouvent.
- Avec **Demander pour les actions risquées**, dès qu'une exécution a lu du contenu non fiable, les actions à risque moyen qui envoient des données hors de Casama demandent une approbation, jusqu'à ce que vous approuviez de nouveau quelque chose. Il s'agit des requêtes web qui envoient ou modifient des données, des outils d'apps connectées et des questions aux bots liés. La lecture du web, la publication au sein de l'espace de travail et autres continuent de s'exécuter.
- Les secrets n'atteignent jamais le modèle. Les bots utilisent des espaces réservés comme `{{secret:NAME}}`, et Casama ne remplit la valeur que lorsque la requête part vers un hôte autorisé par le secret. Voir [Confidentialité et sécurité](/guide/privacy).

## La protection contre les boucles

Un bot qui réessaie sans cesse la même chose gaspille votre budget. En plus des limites d'étapes, de temps et de budget, chaque exécution a une protection contre les boucles :

- La même action avec les mêmes arguments une troisième fois, sans rien d'autre entre-temps, n'est pas exécutée. Le bot apprend qu'il a déjà essayé deux fois et qu'il doit changer d'approche ou dire ce qui le bloque. Les actions de simple consultation (lectures, listes, recherches, instantanés, captures d'écran) en sont exemptées, car elles se répètent normalement, tout comme une action répétée après un autre travail : ouvrir le panier après chaque article ajouté est un progrès, pas une boucle.
- Cinq étapes échouées d'affilée (erreurs, refus ou répétitions ignorées) mettent fin à l'exécution. Le bot vous dit d'abord en quelques lignes ce qu'il a accompli et ce qui échouait sans cesse, et vous voyez un message indiquant qu'il s'est arrêté pour préserver votre budget. **Continuer** lance une nouvelle exécution qui reprend à partir de là, en sachant quelles étapes échouaient pour essayer autrement ; **Recommencer** redemande tout depuis le début.

## Les points de contrôle comme filet de sécurité

Avant une commande shell qui supprime des données (comme `rm -rf`, `git reset --hard` ou la désinstallation de paquets), Casama enregistre un point de contrôle de l'ordinateur du bot. Les bots peuvent aussi créer eux-mêmes des points de contrôle avant un travail risqué. Restaurer un point de contrôle remet les fichiers de l'ordinateur dans leur état d'origine. Voir [Ordinateurs](/guide/computers).

## Limites

- L'app n'ajoute des règles d'action que par catégorie. Les règles pour un outil précis viennent de **Toujours autoriser** ; les règles pour un groupe d'outils ou des destinataires exacts nécessitent l'API.
- Il est impossible de répondre aux approbations depuis la CLI. Utilisez l'app, ou une app d'IA connectée via MCP.
- Les points de contrôle ne sont automatiques qu'avant les commandes shell destructrices, pas avant chaque action à haut risque.

## Voir aussi

- [Bots](/guide/bots)
- [Notifications et attention](/guide/attention)
- [Utilisation, budgets et forfaits](/guide/usage)
- [Limites](/guide/limits)
- [Ordinateurs](/guide/computers)
- [Connexions](/guide/connections)
