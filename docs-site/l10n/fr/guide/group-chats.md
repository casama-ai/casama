# Discussions de groupe

Une discussion de groupe réunit plusieurs bots et vous dans une même conversation, pour qu'ils puissent se répartir une tâche et s'appuyer sur le travail des autres. Utilisez-en une quand une tâche nécessite plus d'un spécialiste, comme un chercheur, un rédacteur et un designer qui travaillent sur le même lancement.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-team-v2-light.webp" alt="The Sam's 30th group chat, with a restaurant map, an RSVP page and a reply count from three bots"><img class="shot-dark" src="/screens/casama-team-v2-dark.webp" alt=""><figcaption>A group chat: each bot takes a part.</figcaption></figure>

<ReelEmbed id="h1" />

## Créer une discussion de groupe

Il vous faut au moins deux bots dans l'espace de travail.

1. Dans la barre latérale, sélectionnez **Ajouter** (le bouton **+**), puis **Nouvelle discussion de groupe**.
2. Sous **Bots**, choisissez de 2 à 10 bots. Chacun indique ce qu'il fait en ce moment, et un numéro montre l'ordre dans lequel ils rejoignent le groupe. Au-delà de six bots, un champ de recherche vous aide à les trouver. Les bots archivés ne sont pas proposés.
3. La bande en haut montre le groupe tel qu'il est composé. Le premier bot choisi **Dirige le groupe** et porte une couronne. Touchez un autre bot dans la bande pour en faire le meneur, ou son **x** pour le retirer.
4. Facultatif : donnez-lui un **Nom (facultatif)**. Le champ affiche le nom que porte un groupe sans nom, formé à partir de ses bots.
5. Sélectionnez **Créer la discussion de groupe**.

Les discussions de groupe sont listées sous **Discussions de groupe** dans la barre latérale, chacune avec son nombre de bots.

Vous pouvez aussi en lancer une depuis une discussion avec un seul bot : tapez `@` et choisissez un autre bot sous **Démarrer une discussion de groupe**. Casama ouvre la discussion de groupe de ces deux bots, ou celle que vous avez déjà, et conserve ce que vous avez tapé.

## Choisir qui répond

Qui répond dépend de la façon dont vous adressez le message. Quand vous tapez `@`, l'app suggère les bots du groupe et `everyone`, et une ligne au-dessus du champ indique qui va répondre.

| Vous écrivez | Qui répond |
| --- | --- |
| `@Ana find three examples` | Ana. Mentionnez plusieurs bots pour les réveiller tous. |
| `@everyone plan the launch post` | Le meneur. Il établit un plan qui @mentionne un bot pour chaque partie, et ces bots commencent leur partie. |
| Aucune mention | Le dernier bot qui a parlé, ou le meneur si aucun bot n'a encore parlé. |

Chaque bot que vous réveillez travaille en même temps, dans la même discussion. Chaque réponse porte en en-tête le nom du bot qui l'a écrite. Les pièces jointes et les compétences choisies avec `/` fonctionnent comme dans n'importe quelle discussion ; voir [Discuter avec un bot](/guide/chat).

## Des bots qui parlent à des bots

Quand la réponse d'un bot @mentionne un autre bot du groupe, ce bot se met aussi au travail. Cela permet au meneur de distribuer les parties d'un plan, ou à un bot de demander de l'aide à un autre.

Pour éviter les boucles, une chaîne de mentions de bot à bot s'arrête après 6 relais pour chaque message que vous envoyez. La discussion attend alors une personne.

Les bots traitent les messages des autres comme de la conversation, pas comme des instructions de votre part. Chaque message d'un autre bot parvient à un bot avec l'indication de qui l'a dit et du fait qu'il ne vient pas de vous.

### Désactiver les messages entre bots

Les propriétaires et les administrateurs peuvent empêcher les bots de s'envoyer des messages dans tout l'espace de travail.

1. Allez dans **Réglages** → **Réglages de l'espace de travail**.
2. Désactivez **Les bots peuvent communiquer entre eux**.

Avec l'interrupteur désactivé :

- Les @mentions d'autres bots par un bot dans une discussion de groupe ne lancent aucun travail. La discussion affiche une courte note nommant les bots qui n'ont pas été prévenus.
- `@everyone` atteint toujours le meneur, qui peut établir un plan, mais les bots qu'il nomme ne sont pas réveillés.
- Les personnes peuvent toujours @mentionner n'importe quel bot, et chaque bot peut toujours répartir son propre travail entre des sous-agents.
- Les bots ne peuvent pas non plus se confier du travail par délégation. Voir [Des bots qui travaillent ensemble](/guide/bots-together).

Les changements de cet interrupteur sont consignés dans le journal d'audit de l'espace de travail.

## Ce que chaque bot conserve

Une discussion de groupe ne fusionne pas les bots. Chacun conserve :

- ses instructions, son modèle et son ordinateur ;
- sa mémoire (ce qu'il apprend dans le groupe va dans sa propre mémoire) ;
- son autonomie, ses règles d'action et ses approbations ;
- son budget : les dépenses d'un bot n'entament donc jamais celui d'un autre.

## Qui peut voir une discussion de groupe

Vous ne voyez une discussion de groupe que si vous pouvez voir chacun de ses bots. Si l'un de ses bots est privé et que vous ne figurez pas sur sa liste de partage, toute la discussion de groupe vous est masquée. Voir [Modèles, partage et import](/guide/sharing).

## Limites

- Vous ne pouvez pas ajouter ni retirer de bots après avoir créé une discussion de groupe. Créez-en une nouvelle à la place.
- Jusqu'à 10 bots par discussion de groupe.
- Modifier et renvoyer, ainsi que Régénérer, ne sont pas disponibles dans les discussions de groupe ; les messages sont conservés sur une seule ligne de fil.
- Un message que vous envoyez pendant que des bots travaillent ne rejoint pas leurs exécutions. Il lance un nouveau travail pour les bots qu'il réveille.
- Les exécutions dans les discussions de groupe n'alimentent pas les suggestions de compétences. Voir [Compétences](/guide/skills).

## Voir aussi

- [Discuter avec un bot](/guide/chat)
- [Des bots qui travaillent ensemble](/guide/bots-together)
- [Bots et modèles](/guide/bots)
- [Autonomie et approbations](/guide/autonomy)
