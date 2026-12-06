# Casama pour Chrome

Casama pour Chrome relie votre navigateur à vos bots Casama. Posez à un bot une question sur la page où vous êtes, envoyez-lui des choses à garder ou sur lesquelles travailler, et répondez à ce dont vos bots ont besoin sans ouvrir l'app. L'extension fonctionne dans Chrome et dans les navigateurs qui installent depuis le Chrome Web Store (Brave, Arc, Vivaldi, Opera). Elle existe aussi pour [Edge et Firefox](#edge-and-firefox).

Elle ne lit une page que lorsque vous le demandez : quand vous commencez un message à son sujet, activez une puce, utilisez son menu ou un raccourci, ou l'enregistrez. Changer d'onglet met seulement à jour les puces avec l'adresse et le titre du nouvel onglet. Rien n'est lu en arrière-plan, et rien ne quitte votre navigateur tant que vous n'envoyez ou n'enregistrez rien.

## Installer et se connecter

1. Installez **Casama** depuis le [Chrome Web Store](https://casama.ai/get/chrome) (ou [Edge Add-ons](https://casama.ai/get/edge) sur Microsoft Edge), puis épinglez l'extension à la barre d'outils depuis le menu en forme de pièce de puzzle.
2. Les réglages de l'extension s'ouvrent. Lisez ce qu'elle envoie et touchez **Agree and continue**.
3. Choisissez où elle peut lire les pages (voir [Accès aux sites](#site-access)). **On all sites** est recommandé.
4. Connectez-vous de l'une de ces trois façons :
   - **Avec l'app web** : dans [app.casama.ai](https://app.casama.ai), ouvrez **Se connecter sur un autre appareil** et touchez **Connecter Chrome**. L'app web transmet la connexion à l'extension.
   - **Avec un lien de connexion** : dans l'app, touchez **Se connecter sur un autre appareil**, copiez le lien et collez-le dans l'extension.
   - **Avec un code reçu par e-mail** : saisissez votre adresse e-mail, puis le code à six chiffres.

Pour utiliser un serveur auto-hébergé, touchez **Change** à côté du serveur avant de vous connecter et saisissez son adresse. Vous pourrez ajouter d'autres comptes et serveurs plus tard depuis le menu **Account**, et y changer aussi d'espace de travail.

## Le panneau latéral

Cliquez sur le bouton Casama dans la barre d'outils, ou appuyez sur <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd>, pour ouvrir le panneau latéral. Il comporte quatre onglets.

### Discussion

<figure class="casama-shot"><img src="/screens/chrome-chat.png" alt="Casama for Chrome side panel showing a chat with Researcher about the open article"></figure>

Choisissez un bot ou une discussion de groupe et une conversation en haut, tapez votre message et appuyez sur <kbd>Enter</kbd>. Vous pouvez aussi changer d'espace de travail directement depuis l'en-tête du panneau. La réponse s'affiche au fur et à mesure avec une chronologie d'outils repliable (y compris l'endroit de l'ordinateur utilisé par un bot), des cartes de données riches et en direct (météo, vols avec suivi des prix, hébergements, produits, colis, graphiques, tableaux, listes de contrôle, commandes, etc.), et des cartes intégrées de prise de contrôle et de partage d'identifiant, de secret et de MCP dans la discussion. **Stop** met fin à une réponse. Sous une réponse, **Copy** la copie, **Read aloud** la lit (avec un bouton Stop), et vous pouvez **Edit**, **Regenerate**, **Branch**, **Delete** ou **Report** les messages. Survolez un message et cliquez sur le smiley pour réagir avec l'un des six emoji ; cliquez sur une puce de réaction pour l'ajouter, ou sur la vôtre pour la retirer (voir [Réactions](/guide/chat#reactions)). Pendant qu'un bot utilise l'écran d'un ordinateur cloud, une **Screen Card** repliable avec un curseur de bot animé apparaît au-dessus de la discussion.

Au-dessus de la zone de saisie, des puces montrent ce qui accompagne votre message :

| Puce | Ce qu'elle envoie | Activée par défaut |
|---|---|---|
| **Page** | L'adresse et le titre de l'onglet | Oui |
| **Selection** | Le texte que vous avez sélectionné, jusqu'à 8 000 caractères | Oui |
| **Page text** | Le texte lisible de la page, jusqu'à 60 000 caractères. Sur un PDF, c'est **PDF text** ; sur une vidéo YouTube, c'est **Transcript**, avec l'endroit où vous en êtes dans la vidéo | Non |
| **Screenshot** | Ce qui est visible dans l'onglet | Non |

Touchez une puce pour l'activer ou la désactiver pour ce message ; changez les valeurs par défaut dans les réglages. Dès que vous commencez à écrire, chaque puce affiche sa taille, car une longue page représente beaucoup de lecture pour un bot et consomme plus de crédits. La puce de sélection apparaît alors aussi, si vous avez sélectionné quelque chose.

<figure class="casama-shot"><img src="/screens/chrome-context.png" alt="Casama for Chrome context chips showing Page, Selection, Page text and Screenshot"></figure>

Ajoutez des fichiers avec **Attach**, en collant une image, ou en déposant des fichiers ou des images de la page sur le panneau. **Region** vous permet de tracer un cadre sur la page pour n'envoyer que cette partie. **Mic** transcrit ce que vous dites (les réglages demandent l'accès au micro une fois).

Sous chaque message envoyé, **What was sent** liste exactement ce qui l'accompagnait, avec un lien vers la chronologie de l'exécution dans l'app.

Autres possibilités dans la zone de saisie :

- Tapez **/** pour vos [commandes de page](#page-commands) et les compétences du bot ; choisissez-en une pour remplir la zone.
- Tapez **@** pour mentionner une app connectée (`@App`), un bot (`@Bot` dans les discussions de groupe), ou ajouter un autre onglet ouvert ou un groupe d'onglets au message. Chrome demande une fois l'autorisation de laisser Casama voir les titres de vos onglets ; un onglet n'est lu que lorsque vous le choisissez.
- **Point** vous permet de cliquer sur un tableau, un bouton ou une partie de la page pour désigner « ceci ».
- Quand vous avez sélectionné du texte et que le modèle d'IA intégré de Chrome est sur votre ordinateur, **On this computer** propose Summarize, Explain et Translate. La réponse est produite sur votre ordinateur et rien n'est envoyé. Sans ce modèle, ces options n'apparaissent pas.
- **Send less of long pages** (activé par défaut dans les réglages) réduit une longue page, sur votre ordinateur, aux parties qui correspondent à votre question avant l'envoi. « What was sent » indique quand c'est le cas.

**Call** en haut lance un appel en direct avec le bot pendant que vous regardez la page. Le bot connaît l'adresse et le titre de la page (quand la puce Page est activée), et ce qui a été dit est enregistré dans la conversation quand vous raccrochez.

Quand vous revenez sur une page dont vous avez discuté ou que vous avez surlignée, **This page before** l'indique. Touchez **Show** pour lister ces discussions et ces surlignages ; c'est seulement alors que le panneau interroge votre serveur.

### Boîte de réception

<figure class="casama-shot"><img src="/screens/chrome-inbox.png" alt="Casama for Chrome Inbox tab showing pending approvals and today's brief"></figure>

Filtrez par **All**, **Needs you**, **Briefs** ou **Updates**. Le résumé du jour est en haut, suivi de tout ce qui vous attend : les demandes de prise de contrôle (avec **Share Login**), les étapes en attente d'approbation (avec des aperçus d'arguments masqués et des badges d'emplacement de l'ordinateur – **Approve**, **Deny** ou **Always allow**), les secrets demandés par les bots, les propositions de compétences, les suggestions (avec leur expiration et **Don't suggest again**), les mises à jour avec leur état de lecture, et les exécutions en cours avec **Stop**. Le badge du bouton de la barre d'outils compte ce qui est en attente.

### Bibliothèque

<figure class="casama-shot"><img src="/screens/chrome-library.png" alt="Casama for Chrome Library tab showing options to save the page as Markdown, PDF or Screenshot"></figure>

Enregistrez la page dans la [Bibliothèque](/guide/library) au format **Markdown**, **PDF** ou **Screenshot**, dans un projet si vous en choisissez un. Un PDF est une copie propre et lisible du texte de la page ; les images restent des liens. Parcourez vos créations avec la recherche, des filtres par type (**Images**, **Docs**, **Notes**, **Files**), des miniatures de couverture, la suppression, et ouvrez des tâches que vous pouvez cocher directement. En dessous, envoyez la page à un bot : **Add page to knowledge**, **Add whole site** ou **Make a task**. Les enregistrements faits hors ligne attendent et partent dès votre retour en ligne.

### Plus

**This page :** **Translate the page** (sur place, sur votre ordinateur, quand Chrome le peut ; sinon le bot la traduit dans la discussion), **Read the page aloud** avec la voix de votre ordinateur, **Watch part of this page** (cliquez sur la partie, comme un prix, et le bot vous prévient quand elle change ; votre serveur vérifie les pages publiques, sans vos cookies, donc une page derrière une connexion ne peut pas être suivie ainsi ; un suivi s'arrête de lui-même au bout de 90 jours, vous pouvez en garder jusqu'à 25 à la fois, et vous pouvez mettre en pause ou arrêter ceux que vous avez créés depuis les suivis du bot), **Read it for me later** (le bot la résume dans votre prochain résumé) et **Send these tabs** (le groupe d'onglets où vous êtes, ou les onglets de cette fenêtre, accompagnent votre prochain message).

En dessous : recherchez dans vos conversations, exécutez ou mettez en pause des routines, regardez l'ordinateur cloud d'un bot (**Live view** : **Watch** ici, **Pop out** dans une petite fenêtre avec une vidéo WebRTC en direct facultative sur les ordinateurs de bureau, ou **Take over in Casama**), consultez vos crédits, le compte à rebours du plafond quotidien, **Use Reset** en un clic, les heures d'ordinateur et vos propres clés de fournisseur connectées, et ouvrez les réglages.

**Record** dans la zone de discussion enregistre l'onglet où vous êtes, avec son son, pendant deux minutes au maximum (appuyez de nouveau pour arrêter). Chrome indique que l'onglet est partagé pendant l'enregistrement ; la vidéo accompagne votre prochain message. Fermer le panneau l'arrête.

## Sur les pages

Avec l'accès aux sites réglé sur tous les sites ou sur les sites que vous choisissez, Casama peut ajouter quelques éléments aux pages. Chacun a son propre interrupteur dans les réglages, sous **On pages**, et aucun ne lit quoi que ce soit tant que vous ne le touchez pas.

- **Selection bar** (désactivée jusqu'à ce que vous l'activiez) : sélectionnez du texte et une petite barre propose Ask, Explain, Summarize, Translate, Highlight et vos premières commandes de page.
- **Write button** (désactivé jusqu'à ce que vous l'activiez) : dans une zone de texte, le bouton rond **C** propose Draft, Rewrite, Shorten et Reply in my voice. Le texte du bot est placé dans la zone pour que vous le vérifiiez et l'envoyiez vous-même. <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> dans une zone de texte fait la même chose.
- **Site helpers** : sur les vidéos YouTube (résumé, chapitres), les fils Gmail (résumé, brouillon de réponse), les pull requests et tickets GitHub (résumé, notes de revue), les résultats de recherche (une réponse), les longs fils sur X, LinkedIn et Reddit, et les pages de shopping (comparer, suivre le prix). Si un site modifie sa page de sorte qu'un assistant ne trouve plus sa place, celui-ci se masque.
- **Highlights** : **Highlight** dans la barre de sélection conserve le texte. Il s'affiche de nouveau à votre prochaine visite, et vos bots peuvent le retrouver quand vous les interrogez sur quelque chose que vous avez lu.

## Commandes de page

Des prompts enregistrés que vous lancez avec **/** dans le panneau, comme « tldr: Résume cette page en trois puces pour mon équipe ». Ajoutez-les et supprimez-les dans les réglages, sous **Page commands**. Ils sont conservés dans votre compte : chaque navigateur où vous vous connectez les a donc.

Le menu du clic droit propose aussi **Send this link's file to the bot's computer** (fichiers publics uniquement, dans l'ordinateur propre de ce bot), **Read it for me (in my next brief)** et **Watch part of this page for changes**.

## Clic droit, raccourcis et barre d'adresse

Faites un clic droit sur une sélection, un lien, une image ou la page pour les actions **Casama** : poser une question, expliquer, résumer, traduire ou réécrire une sélection ; la mémoriser ; enregistrer une note, un lien, une image ou la page dans la Bibliothèque ; ajouter la page aux connaissances d'un bot ; créer une tâche.

| Raccourci | Action |
|---|---|
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> | Ouvrir le panneau latéral |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> | Poser une question sur la sélection |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>S</kbd> | Faire une capture d'une partie de la page |
| <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>L</kbd> | Enregistrer la page dans la Bibliothèque |

Modifiez-les sur `chrome://extensions/shortcuts`.

Dans la barre d'adresse, tapez `ca`, un espace, puis votre question pour la poser au dernier bot utilisé.

## Notifications

Quand un bot a besoin de vous ou termine, Chrome affiche une notification. Une approbation a des boutons **Approve** et **Deny** directement dessus ; cliquez n'importe où ailleurs pour ouvrir le panneau. Désactivez les notifications dans les réglages de l'extension. Votre navigateur apparaît dans la liste des appareils dans Réglages, où **Se déconnecter partout** déconnecte tous les navigateurs et appareils d'un coup.

## Accès aux sites

Chrome ne permet à une extension de lire un onglet qu'avec votre autorisation. Choisissez une option dans les réglages :

- **On all sites** (recommandé) : le panneau vous suit d'onglet en onglet et peut lire l'onglet où vous êtes quand vous le demandez.
- **On sites you pick** : la même chose, mais seulement sur les sites que vous listez.
- **When you click** : l'extension ne peut lire un onglet qu'après que vous avez cliqué sur son bouton, ou utilisé son menu ou un raccourci sur cet onglet. Quand elle ne le peut pas, le panneau affiche **Allow on this site**.

Quel que soit votre choix, elle ne lit que lorsque vous le demandez.

## Les pages qu'elle ne lit jamais

- Les propres pages de Casama, y compris l'adresse de votre propre serveur si vous l'hébergez vous-même.
- Toute page avec un champ de mot de passe ou de carte bancaire. Les captures d'écran et les enregistrements les ignorent aussi.
- Les sites de banque et de paiement, de santé, de gestionnaires de mots de passe et de documents d'identité officiels, par défaut.
- Les sites de votre **never-list** dans les réglages, un par ligne.

Sur ces pages, les puces expliquent pourquoi rien n'est envoyé.

## Confidentialité

Ce que vous envoyez fait partie de la conversation sur votre serveur Casama, comme tout message. L'extension garde votre connexion et vos réglages dans ce navigateur uniquement et ne les synchronise jamais avec vos autres ordinateurs. Voir [Confidentialité et sécurité](/guide/privacy) et la [politique de confidentialité](https://casama.ai/privacy#chrome).

## Les bots dans votre navigateur

Les bots que vous choisissez peuvent ouvrir des pages et agir dans ce navigateur, où vous êtes déjà connecté à vos sites : ils n'ont donc jamais besoin de vos mots de passe.

**Associez-le.** Dans le panneau, ouvrez **More**, choisissez les bots sous **Your browser** et appuyez sur **Let bots use this browser**. Le navigateur apparaît alors dans l'app sous Réglages, Connexions de l'appareil, où vous pouvez aussi le dissocier. Un propriétaire d'espace de travail peut désactiver cela pour tout le monde dans les réglages de l'espace de travail.

**Quel navigateur un bot utilise.** Une discussion lancée depuis l'extension utilise votre navigateur tant qu'il est en ligne ; les autres discussions utilisent l'ordinateur propre du bot. Dites « dans mon navigateur » pour demander le vôtre. Une routine ou un suivi de page peut être réglé pour utiliser votre navigateur, et pour l'attendre (ou utiliser l'ordinateur du bot) quand il est hors ligne. Seule la personne qui a créé une routine peut la diriger vers son propre navigateur : si quelqu'un d'autre la modifie, elle revient à l'ordinateur du bot. Un suivi de page s'exécute tout seul : il ne lit donc que les sites que vous avez réglés sur **Always allow** et ne demande jamais rien.

**Ce que vous voyez.**

- Chaque bot travaille dans son propre groupe d'onglets, à son nom, généralement replié pendant que vous naviguez. Il ne voit jamais que les onglets de ce groupe : faites glisser un onglet dedans pour le partager, faites-le glisser dehors pour le reprendre.
- Un onglet dans lequel travaille un bot a un cadre coloré et une bannière avec **Stop**.
- Chrome affiche une barre indiquant que Casama a commencé à déboguer ce navigateur. C'est ainsi que les bots cliquent et tapent. Son bouton **Annuler** arrête aussi le bot.
- L'onglet **More** du panneau liste les étapes de chaque bot au fur et à mesure, avec **Stop**.

**Prendre le contrôle.** Cliquez ou tapez dans l'onglet et le bot se met en pause (« You took over »). Appuyez sur **Hand back** dans la bannière ou le panneau quand vous avez terminé.

**Ce qui vous est demandé d'abord.** Une petite fenêtre Casama (et une notification) vous demande avant que :

- un bot utilise un site pour la première fois : **Allow this once**, **Always allow** ou **Never** ;
- un clic envoie, supprime, publie, partage ou connecte, ou que la touche Entrée d'un formulaire le fasse ;
- la touche Entrée (ou Ctrl ou Cmd avec Entrée) soit pressée dans une zone de texte hors d'un champ de recherche, puisque les zones de discussion et de commentaire envoient de cette façon ;
- du texte lu sur un site soit tapé sur un autre site ;
- un fichier soit placé dans le champ d'envoi de fichiers d'une page.

Sans réponse dans les 5 minutes, c'est non.

**Ce que les bots ne font jamais.** Les achats, les changements de mot de passe, les champs de mot de passe, les numéros de carte et les codes à usage unique vous sont confiés : le bot s'arrête et indique ce qu'il reste à faire. Les propres pages de Casama sont toujours exclues, pour qu'un bot ne puisse pas approuver ses propres étapes. Les sites de banque et de paiement, de santé, de gestionnaires de mots de passe et de documents d'identité officiels sont exclus aussi ; vous pouvez permettre aux bots de demander à utiliser un type de site dans **Settings**, sous **Your browser**, où vous listez aussi les sites qu'ils peuvent utiliser sans demander et ceux qu'ils ne doivent jamais utiliser. Votre never-list s'applique aussi aux bots. Le texte qu'une page cache aux personnes (invisible, hors de la page, minuscule) est exclu de ce que lit le bot.

**Ce qu'il peut faire de plus.** Lire la page, remplir des formulaires (à partir d'À propos de vous, de la mémoire ou d'un fichier), copier des tableaux dans un CSV, télécharger des fichiers avec votre connexion dans la Bibliothèque, placer des fichiers de la Bibliothèque dans des champs d'envoi, répondre aux boîtes de dialogue des pages et, pour les développeurs, lire la console et les requêtes réseau de l'onglet.

**Arrêter.** Chacune de ces actions arrête aussitôt le travail du bot dans votre navigateur et annule sa tâche : **Stop** dans la bannière, **Stop** dans le panneau, **Annuler** de Chrome, la fermeture du groupe d'onglets du bot, ou la dissociation. Si le navigateur perd sa connexion, l'étape en cours prend fin et le bot reprend une fois la connexion revenue.

**Enseigner en montrant.** Sous **Your browser**, choisissez un bot et appuyez sur **Teach in this tab**, puis faites la tâche une fois. Casama enregistre les pages que vous ouvrez par leur adresse, ce sur quoi vous cliquez et ce que vous tapez (jamais les mots de passe), et rédige une compétence ; **Save skill** la conserve. Les étapes se rejouent dans votre navigateur sans le modèle.

**Pour les administrateurs.** Les stratégies d'entreprise de Chrome peuvent définir `ServerAddress`, `ActDisabled`, `BlockedSites`, `AllowedSites` et `ExtensionDisabled` pour Casama pour Chrome.

Injection de prompt : une page peut essayer de pousser un bot à faire quelque chose. Les demandes ci-dessus, le filtre de texte caché et les endroits bloqués rendent cela beaucoup plus difficile, mais pas impossible : gardez donc un œil sur ce que fait un bot sur les sites importants.

## Ce navigateur comme appareil

Les bots que vous autorisez peuvent demander quelques informations à ce navigateur depuis n'importe où : Telegram, votre téléphone, une routine. Chaque fonction est désactivée jusqu'à ce que vous l'activiez dans **Settings**, sous **This browser as a device**, et Chrome demande alors son autorisation.

- **The tab in front :** pour « qu'est-ce que je regarde ? ». Son adresse, son titre, votre sélection et, avec l'accès aux sites, son texte. Lu uniquement quand un bot le demande, jamais conservé. La demande rapide de l'app de bureau sous Windows et Linux l'utilise aussi, pour savoir sur quel onglet vous êtes.
- **History and bookmarks :** pour « l'article que j'ai lu la semaine dernière ». Seules les pages correspondant à la recherche sont envoyées, 50 au maximum ; jamais conservées.
- **Start routines :** une routine peut démarrer quand vous ouvrez un site qu'elle nomme, qu'un téléchargement se termine ou que vous ajoutez un favori. Seuls ces événements sont envoyés, et seulement quand l'une de vos routines démarre sur eux. Les sites de banque, de santé, de gestionnaires de mots de passe et de documents d'identité officiels, ainsi que ceux de Casama, ne lancent jamais de routines.
- **Activity recap :** les minutes par site et par heure (noms de sites uniquement, jamais les pages ni les titres), pour les récapitulatifs de fin de journée. Conservé 30 jours.

Les bots autorisés à demander sont indiqués dans l'app sous Réglages, Connexions de l'appareil, où vous pouvez empêcher un bot de demander. **Private models only** n'envoie ce que partage ce navigateur, et le contenu de page que vous envoyez depuis le panneau, qu'aux bots dont tous les modèles tournent en privé ; sinon, le modèle intégré de Chrome répond sur cet ordinateur quand il le peut (« Nothing was sent »), ou rien n'est envoyé.

**Bring in your bookmarks** ajoute vos favoris (et votre liste de lecture) aux connaissances d'un bot sous forme d'une liste de titres et d'adresses, une seule fois. Rien n'est synchronisé ensuite.

**Meeting notes from captions**, là où votre espace de travail en dispose : pendant un appel Google Meet, ouvrez l'onglet **More** du panneau et appuyez sur **Take notes from captions** après avoir prévenu les autres participants (une note est prévue pour être collée dans la discussion Meet). Une bannière s'affiche à l'écran pendant la prise de notes. Activez d'abord les sous-titres dans Meet : les notes viennent d'eux, et aucun audio n'est enregistré. **Stop and write notes** envoie la transcription au bot ; **Stop without sending** n'envoie rien. Enregistrer ce que disent les autres peut nécessiter leur consentement là où vous êtes.

## Les agents de code dans votre navigateur

Quand un bot exécute Claude Code ou Codex sur votre ordinateur et que ce navigateur est associé et laisse entrer ce bot, l'agent de code peut ouvrir des pages dans votre navigateur pour vérifier son travail, y compris des adresses locales comme `http://localhost:3000`. Il travaille dans le groupe d'onglets du bot selon les mêmes règles que le bot : les mêmes demandes, les mêmes sites bloqués et le même Stop. Son accès prend fin avec la tâche du bot.

## Edge et Firefox

**Edge** : installez **Casama** depuis [Edge Add-ons](https://casama.ai/get/edge). C'est la même extension, avec le panneau latéral et tout ce qui figure sur cette page. Deux différences : Edge n'a pas de service push pour les extensions, donc les notifications d'approbation arrivent dans la minute plutôt qu'immédiatement, et les autres nouvelles (le résultat d'une routine, le message d'un bot) s'affichent dans le panneau et sur le badge de la barre d'outils sans notification ; et les réponses rapides sur votre ordinateur utilisent le modèle intégré d'Edge quand votre Edge en a un.

**Firefox** (140 ou plus récent) : installez **Casama** depuis Firefox Add-ons. Il permet de poser des questions sur les pages, d'enregistrer, d'utiliser les commandes de page, le menu du clic droit, les raccourcis et la Boîte de réception. Il n'a pas les [bots dans votre navigateur](#bots-in-your-browser) (Firefox n'a pas d'interface pour cela), [ce navigateur comme appareil](#this-browser-as-a-device), l'enregistrement d'un onglet, les notes de réunion, ni les assistants [sur les pages](#on-pages) (la barre de sélection, le bouton d'écriture, les assistants de site et les surlignages) : Firefox ne peut pas tenir la connexion de l'extension hors de portée des scripts qui s'exécutent sur les pages. Par ailleurs :

- Le panneau est la barre latérale de Firefox. Le bouton de la barre d'outils et <kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> l'ouvrent.
- Connectez-vous avec un lien de connexion ou un code reçu par e-mail. Il n'y a pas d'étape **Connecter Chrome** : Firefox ne permet pas à une page web de transmettre une connexion à l'extension.
- Les notifications d'approbation n'ont pas de boutons **Approve** et **Deny**. Cliquer sur une notification ouvre l'approbation dans l'app web, et elles arrivent dans la minute. Les autres nouvelles s'affichent dans la barre latérale et sur le badge.
- **Read aloud** se lit dans la barre latérale : la lecture s'arrête donc quand vous fermez la barre latérale.
- À l'installation, Firefox indique ce que l'extension envoie à votre serveur Casama : votre connexion, vos messages et le contenu des pages que vous envoyez. L'import des favoris fait l'objet d'une demande séparée.

