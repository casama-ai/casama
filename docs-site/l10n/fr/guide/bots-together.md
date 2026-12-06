# Les bots qui travaillent ensemble

Les bots peuvent se répartir le travail, se confier des tâches, gérer d'autres bots et parler à des bots hors de votre espace de travail. Utilisez cela quand une tâche est trop grande pour un seul contexte, quand un bot spécialisé doit en prendre une partie, ou quand votre bot a besoin de quelque chose du bot d'un contact.

<ReelEmbed id="h1" />

## Sous-agents

Un bot peut lancer un sous-agent : une copie éphémère de lui-même, avec un contexte vierge, pour une tâche autonome comme étudier une seule question. Le sous-agent renvoie un résumé, et le bot parent poursuit.

- **Budget :** 20 % de ce qui reste à l'exécution parente, sauf si le bot demande moins.
- **Durée maximale :** 10 minutes par défaut, jusqu'à une heure.
- **Outils :** les mêmes que ceux du parent, ou moins si le bot les restreint.

Pour un travail qui se découpe en parties indépendantes, comme se renseigner sur plusieurs entreprises, un bot peut lancer jusqu'à 5 sous-agents à la fois et les attendre tous. Ensemble, ils reçoivent 40 % de ce qui reste à l'exécution parente, à parts égales, et le bot récupère chaque résumé dans l'ordre, prêt à être fusionné en un seul tableau.

Les sous-agents apparaissent dans la chronologie de l'exécution parente, avec leur état et leur résumé.

## Confier une tâche à un autre bot

Un bot peut déléguer une tâche à un autre bot de votre espace de travail en le nommant, puis attendre son résultat. Par exemple, un bot planificateur peut demander un brouillon à un bot rédacteur.

- La tâche apparaît dans les discussions de l'autre bot sous forme de nouvelle conversation intitulée « Tâche de » suivi du nom du bot qui délègue.
- L'autre bot travaille avec ses propres réglages et approbations, avec un budget prélevé sur l'exécution qui délègue, comme pour les sous-agents.
- La délégation peut descendre au plus sur 3 niveaux. Un bot ne peut pas renvoyer une tâche à un bot qui travaille déjà sur la même chaîne : les boucles sont donc refusées.

Dans une discussion de groupe, les bots peuvent aussi se @mentionner. Voir [Discussions de groupe](/guide/group-chats).

## Désactiver les messages entre bots

Les propriétaires et les administrateurs peuvent empêcher les bots de communiquer entre eux.

1. Ouvrez **Réglages** → **Réglages de l'espace de travail**.
2. Désactivez **Les bots peuvent communiquer entre eux**.

Quand c'est désactivé :

- Les @mentions d'autres bots faites par un bot dans une discussion de groupe ne déclenchent rien. La discussion affiche une ligne d'information nommant les bots qui n'ont pas été prévenus.
- La délégation à un autre bot échoue, et l'échec apparaît dans la chronologie.
- Les sous-agents fonctionnent toujours, et les personnes peuvent toujours @mentionner des bots.

L'interrupteur est activé par défaut, et les changements sont consignés dans le journal d'audit.

## Les bots qui gèrent des bots

Un bot peut lister, créer, mettre à jour et archiver des bots, et organiser la barre latérale en dossiers. Il peut aussi gérer les routines d'un autre bot.

| Action                       | Risque                                         |
| ---------------------------- | -------------------------------------------- |
| Lister les bots                    | Lecture seule                                    |
| Organiser les dossiers             | Faible                                          |
| Mettre à jour un bot                 | Moyen ; élevé s'il change l'autonomie ou le budget |
| Créer un bot                 | Élevé                                         |
| Archiver un bot                | Élevé (un bot ne peut pas s'archiver lui-même)            |

Les actions à haut risque demandent d'abord avec l'autonomie par défaut. Voir [Autonomie et approbations](/guide/autonomy).

Un bot ne peut jamais donner à un bot, lui compris, plus qu'il n'a lui-même :

- Pas de niveau d'autonomie supérieur au sien.
- Pas de budget par exécution ou quotidien supérieur au sien.
- Pas plus d'outils. Un nouveau bot démarre sans aucune connexion, sauf si le bot qui le crée copie les siennes.

Un nouveau bot copie les réglages de modèle du bot qui le crée, appartient à la personne pour qui ce bot travaille, et compte dans la limite de bots de l'espace de travail. Chaque action figure dans le journal d'audit.

### Annuler un changement

Chaque changement des réglages d'un bot est conservé, avec son auteur : une personne ou un bot.

1. Ouvrez **Profil du bot** → **Historique des réglages**.
2. Trouvez le changement et touchez **Restaurer**, puis confirmez.

Les réglages actuels restent dans l'historique : vous pouvez donc aussi annuler la restauration.

### Dossiers et bots archivés

- **Profil du bot** → **Dossier** déplace un bot dans un dossier de la barre latérale.
- **Profil du bot** → **Archiver le bot** masque un bot dans la barre latérale. Les bots archivés ne peuvent pas s'exécuter et ne comptent pas dans la limite de bots.
- Pour en restaurer un, ouvrez **Bots archivés** depuis la liste des bots et touchez **Restaurer**.

## Bots liés

Liez votre bot au bot d'un contact de confiance, pour qu'ils puissent se demander des choses, comme trouver un créneau pour dîner. Chaque bot répond selon les règles de sa propre personne et ne partage que ce dont la demande a besoin. Vous voyez tous les deux chaque échange.

### Lier deux bots

1. Ouvrez **Profil du bot** → **Avancé** → **Bots liés** et touchez **Inviter un contact**.
2. Saisissez le **Nom du contact**, le nom que votre bot utilisera pour cette personne.
3. Copiez l'invitation et envoyez-la à votre contact. Elle fonctionne une seule fois, pendant 7 jours.
4. Votre contact ouvre **Bots liés** sur l'un de ses bots, touche **Accepter une invitation**, la colle et saisit votre nom.

D'ici là, le lien affiche « En attente de l'acceptation de votre contact ». L'invitation et l'acceptation sont les deux approbations : personne n'est lié sans les deux. Votre contact peut être sur le même serveur Casama ou sur un autre.

### Comment fonctionnent les demandes

- Votre bot envoie une demande au bot lié en utilisant le nom du contact. L'envoi est une action à risque moyen de la catégorie envoi : il suit donc les règles d'approbation de votre bot.
- L'autre bot la reçoit comme une demande de votre bot en votre nom. Il s'exécute en tant que son propriétaire, avec ses approbations, ses règles et ses budgets : il peut donc attendre l'approbation de la personne à qui il appartient.
- Sur le même serveur, votre bot attend la réponse jusqu'à 5 minutes.
- Chaque échange est listé sous **Échanges** des deux côtés, et la personne qui le reçoit est notifiée. Chacun ne voit que son propre côté.

Pour mettre fin à un lien, touchez **Dissocier**. Le lien prend fin pour vous deux, sur les deux serveurs.

## Agent à agent (A2A)

A2A est un protocole ouvert qui permet aux agents IA de se confier des tâches. Casama parle A2A 1.0 dans les deux sens.

### Laisser des agents externes utiliser un bot

1. Un propriétaire ou un administrateur ouvre **Réglages** → **Réglages de l'espace de travail** et active **Agent à agent (A2A)**. C'est désactivé par défaut.
2. Une personne qui gère le bot ouvre **Profil du bot** → **Avancé** → **Publier en tant qu'agent A2A** et l'active.
3. Copiez l'adresse de la **Carte de l'agent** et donnez-la à la personne qui gère l'agent externe.
4. L'agent externe a aussi besoin d'une clé API de l'espace de travail, créée sous **Connecter des apps d'IA** dans les réglages de l'espace de travail. Voir [Connecter des apps d'IA](/guide/mcp).

L'agent externe agit en tant que la personne propriétaire de la clé API, et cette personne doit pouvoir utiliser le bot. Chaque tâche devient une exécution avec les approbations, les budgets et les règles habituels du bot, et est consignée dans le journal d'audit. Renvoyer le même contexte poursuit la même conversation. Si une tâche attend une approbation, l'agent externe la voit comme toujours en cours.

Désactiver l'interrupteur de l'espace de travail dépublie tous les bots.

### Donner un agent externe à un bot

1. Ouvrez **Réglages** → **Intégrations**, développez **Avancé** et choisissez **Serveur personnalisé**.
2. Réglez **Type** sur **Agent IA (A2A)**.
3. Saisissez un **Nom**, l'**Adresse de l'agent ou URL de la carte d'agent**, et un **Jeton d'accès** facultatif.
4. Touchez **Enregistrer**, puis donnez-le au bot depuis la tuile **Apps** de son profil.

Le bot reçoit un outil pour cet agent, décrit à partir de la carte de l'agent. Il attend jusqu'à 10 minutes que la tâche se termine, puis renvoie la réponse, ou indique que l'agent a besoin de plus d'informations. Appeler un agent externe est une action à risque moyen.

Pour les détails du protocole, voir [Agent à agent (A2A)](/develop/a2a).

## Limites

- Le streaming A2A et les notifications push ne sont pas encore proposés. Les agents externes attendent une réponse, ou interrogent régulièrement le serveur pour une tâche longue.
- Un bot ne peut pas accorder à un autre bot plus d'autonomie, de budget ou d'outils qu'il n'en a, même avec votre approbation.

## Voir aussi

- [Discussions de groupe](/guide/group-chats)
- [Autonomie et approbations](/guide/autonomy)
- [Limites](/guide/limits)
- [Apps et connexions](/guide/connections)
- [Agent à agent (A2A)](/develop/a2a)
- [Partager des bots](/guide/sharing)
