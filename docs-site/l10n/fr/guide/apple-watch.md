---
description: "Casama sur Apple Watch : répondez à vos bots, demandez-leur quelque chose à la voix et voyez qui travaille. Nécessite watchOS 26 et fonctionne sans votre iPhone à proximité."
---

# Casama sur Apple Watch

L'app pour montre vous permet de répondre à vos bots, de leur demander quelque chose à la voix et de voir qui travaille, depuis votre poignet. Elle se connecte toute seule, continue de fonctionner quand votre iPhone est hors de portée, et laisse tout ce qui est long au téléphone.

Elle nécessite watchOS 26 ou une version ultérieure. Pour les montres Wear OS, voir [Casama sur Wear OS](./wear-os).

## Ce que vous pouvez faire

| Écran | Ce qu'il fait |
|---|---|
| **Maintenant** | Le premier écran. **Vous attend** d'abord, puis chaque bot au travail avec son étape et un chronomètre, puis ce qui s'exécute ensuite. Rien en attente : **Tout est bon**. |
| **Vous attend** | Répondez à une demande avec **Autoriser** ou **Refuser**, ou à une suggestion avec **Faire** ou **Pas maintenant**. |
| **Demander** | Lance l'écoute. Dites une chose, et le bot répond. |
| **Bots** | Jusqu'à huit bots et l'état de chacun. Touchez-en un pour voir sa dernière discussion. |
| **À venir** | Les routines dans l'ordre où elles s'exécutent, chacune avec **Exécuter maintenant**. |
| **Résumé** | Le résumé de ce matin, avec **Lire à voix haute**. |
| **Réglages** | Qui est connecté, le bot qu'utilise **Demander**, et les options de confidentialité ci-dessous. |

Une réponse s'affiche en texte brut, sur environ un ou deux écrans. Une réponse plus longue se termine par « Suite sur l'iPhone ». Une carte, une page, un fichier ou une image s'affiche sur une ligne avec **Ouvrir sur iPhone**.

**Ouvrir sur iPhone** l'ouvre dans Casama sur le téléphone quand l'app est ouverte devant vous. Sinon, une notification est laissée sur votre téléphone, qui l'ouvre quand vous la touchez.

## Se connecter

**Depuis votre iPhone.** Ouvrez Casama sur la montre alors que Casama est connecté sur l'iPhone. Le téléphone connecte la montre pour vous, et tous deux l'indiquent. Si l'app iPhone n'est pas ouverte, ou si personne n'est encore connecté sur le téléphone, la montre affiche « Ouvrez Casama sur votre iPhone pour terminer » et se connecte une fois que c'est fait. Avec le [verrouillage de l'app](./privacy) activé, l'iPhone demande avant de connecter la montre. Si vous refusez, la montre attend que vous touchiez **Réessayer**.

**Avec un code.** Sur la montre, choisissez **Se connecter avec un code**. Elle affiche un code valable dix minutes. Dans Casama sur votre téléphone ou votre ordinateur, ouvrez **Réglages → Montre → Connecter une montre avec un code**, saisissez-le, vérifiez quelle montre fait la demande, et touchez **Connecter**. Cela fonctionne avec Casama Cloud. Un serveur [auto-hébergé](/self-hosting/) connecte une montre via l'iPhone.

La montre ne détient jamais votre mot de passe. Elle crée sa propre clé, et seule l'empreinte de cette clé en sort.

## Répondre à une demande

Quand un bot a besoin de votre accord, une notification arrive à votre poignet avec **Autoriser** et **Refuser**. Le serveur décide de ce qu'une montre peut autoriser :

| La demande | Sur la montre |
|---|---|
| Risque faible | **Autoriser** d'un toucher, ou **Refuser** |
| Risque moyen | **Maintenir pour autoriser**, après avoir affiché ce qui sera envoyé ou modifié, ou **Refuser** |
| Risque élevé, ou un paiement | **Voir sur iPhone**, ou **Refuser** |
| Une prise de contrôle, un mot de passe, une question d'une app connectée, une nouvelle compétence | **Ouvrir sur iPhone** |

**Toujours autoriser** n'est pas disponible sur la montre : cela change le comportement d'un bot pour la suite, ce qui relève du téléphone. **Refuser** fonctionne toujours. Une demande à laquelle quelqu'un a déjà répondu affiche « Déjà répondu ».

La montre est connectée à un seul espace de travail, celui de votre iPhone. Une notification d'un autre de vos espaces de travail arrive quand même à votre poignet, sans boutons : elle indique qu'elle vient d'un autre espace de travail, et **Ouvrir sur iPhone** vous y emmène. Changez d'espace de travail sur le téléphone, et la montre suit.

Si une réponse donnée depuis une notification ne passe pas (pas de connexion, un problème de serveur), la demande s'ouvre sur la montre et en indique la raison, pour que vous puissiez réessayer.

**Vous attend** liste ce à quoi la montre peut répondre. Quand il y a plus en attente qu'elle ne peut en afficher (une nouvelle compétence, une question d'une app connectée), elle indique combien d'autres éléments sont sur votre téléphone.

Sur une montre avec Toucher deux fois, un pincement appuie sur **Autoriser** pour une demande à faible risque. Avec VoiceOver, **Maintenir pour autoriser** devient un toucher suivi d'une question de confirmation.

Pour autoriser, la montre doit être à votre poignet et déverrouillée. Une montre sans code peut lire et refuser, mais pas autoriser.

Choisissez ce qu'une montre peut autoriser dans **Réglages → Montre → Autoriser depuis la montre** : **Risque faible et moyen** (par défaut), **Risque faible uniquement** ou **Jamais**.

## Demander à la voix

Touchez **Demander** et parlez. L'écoute s'arrête après un court silence, ou quand vous touchez l'écran. Ce qu'elle a entendu s'affiche un instant avec **Annuler**, puis disparaît. Vos propres demandes de départ sont sous le micro, et **Écrire plutôt** ouvre le clavier de la montre, Griffonner et la dictée.

Chaque demande ouvre une nouvelle discussion, comme la demande rapide sur le téléphone. **Répondre** sur la réponse d'un bot poursuit cette discussion. Si la montre est hors ligne, la demande est gardée et envoyée au retour de la connexion, et l'écran l'indique. Si le serveur ne peut pas accepter une demande gardée après quelques essais, la montre l'abandonne et vous prévient.

La dictée et **Lire à voix haute** utilisent le même service vocal que le téléphone et coûtent la même chose. **Parler**, un appel en direct, démarre toujours sur le téléphone : l'appel au poignet n'existe pas encore.

## Sur le cadran

**Complications** que vous pouvez ajouter à un cadran :

| Forme | Complication | Affiche |
|---|---|---|
| En ligne | **Casama** | « 2 vous attendent », sinon la prochaine routine, sinon « Tout est bon » |
| Circulaire | **Vous attend** | Le nombre |
| Circulaire | **Demander** | Le visage d'un bot ; touchez pour lui demander quelque chose |
| Circulaire | **Crédits** | La part de la période en cours que vous avez utilisée |
| Coin | **Vous attend** | Le nombre |
| Rectangulaire | **Vous attend** | Qui a besoin de quoi, avec **Autoriser** directement pour une demande à faible risque et **Examiner** pour les autres |
| Rectangulaire | **Bot** | Un bot, son état et son étape |
| Rectangulaire | **À venir** | La prochaine routine et un compte à rebours |

**Smart Stack.** Tournez la Digital Crown sur le cadran. **Vous attend** apparaît quand quelque chose attend, **Au travail** pendant qu'un bot que vous avez lancé travaille, **À venir** peu avant une routine, et **Résumé** après son arrivée.

**Commandes** (le Centre de contrôle, la Smart Stack et le bouton Action de l'Apple Watch Ultra) : **Demander à Casama**, **Parler à un bot**, **Exécuter une routine**.

**Siri.** Dites « Demander à Casama », « Lance mon résumé du matin dans Casama » (avec le nom d'une routine) ou « Qu'est-ce qui m'attend dans Casama ».

**Réglages → Montre** dans Casama sur votre iPhone montre comment ajouter chacune d'elles. Touchez et maintenez votre cadran, touchez **Modifier**, puis choisissez Casama.

Les complications s'actualisent selon le propre calendrier de la montre et chaque fois que l'app de la montre s'exécute. Une complication qui n'a pas pu s'actualiser depuis une demi-heure cesse d'afficher ce qu'elle savait comme si c'était actuel : une grande indique son ancienneté (« à 9:12 ») et retire son chronomètre et son bouton **Autoriser**, et une petite affiche le logo Casama. Le serveur n'envoie pas encore d'actualisations à un cadran.

## Confidentialité

- Poignet baissé, les nombres, les noms des bots et les chronomètres restent visibles, et vos mots sont masqués. C'est l'option **Masquer les détails poignet baissé** dans les **Réglages** de la montre, activée par défaut.
- **Afficher les détails sur la montre** dans Casama sur votre iPhone (**Réglages → Montre**) masque ce que les bots ont écrit sur toutes les montres : la montre n'affiche alors que des nombres et des noms de bots. L'option est désactivée tant que le verrouillage de l'app est activé, jusqu'à ce que vous l'activiez. Désactivée, une notification ouverte sur la montre affiche le bot et « Attend votre accord », sans le texte. Le premier aperçu d'une notification que votre iPhone transmet à la montre est dessiné par le système à partir de la copie du téléphone : masquez donc aussi les aperçus des notifications sur l'iPhone.
- **Masquer le texte des réponses** (Réglages → Notifications) masque le texte des réponses sur la montre, comme sur le téléphone.
- Rien d'un enregistrement n'est conservé sur la montre. Elle garde le dernier résumé et la dernière discussion affichés, et efface les deux quand vous la déconnectez.

## Retirer une montre

Dans Casama sur votre iPhone, ouvrez **Réglages → Montre**, trouvez la montre sous **Montres connectées** et touchez **Retirer**. Elle se déconnecte aussitôt. Vous pouvez aussi toucher **Déconnecter cette montre** sur la montre, ou vous déconnecter de Casama sur le téléphone. Les complications d'une montre retirée affichent « Ouvrez Casama pour vous connecter ». Une montre déconnectée le reste jusqu'à ce que vous touchiez **Se connecter** dessus.

## Auto-hébergement

Une montre communique avec votre propre serveur : le serveur doit donc être joignable depuis la montre. Hors de chez vous, utilisez une adresse [Casama Link](./casama-link). Connectez-vous via l'iPhone, car une montre ne peut pas découvrir seule l'adresse d'un serveur. La montre exige https, sauf pour un serveur sur votre réseau domestique (une adresse comme `192.168.1.20`, un nom en `.local` ou un nom simple), qu'elle joint aussi en http. Les notifications push passent par le relais de Casama Cloud, comme pour le téléphone ; avec les notifications privées activées, elles ne contiennent aucun texte et la montre récupère le reste elle-même.

## Limites

- La montre n'est pas l'app complète. Il n'y a pas de réglages pour les bots, pas de Bibliothèque, pas de facturation.
- Les approbations depuis la montre ne peuvent pas encore être désactivées pour tout un espace de travail. Chaque personne règle les siennes.
- Une Apple Watch restée sous watchOS 10 ou une version antérieure ne reçoit que les notifications recopiées, rien de plus.
- C'est nouveau : cela n'a pas encore été testé sur toutes les montres.

## Voir aussi

- [Casama sur Wear OS](./wear-os)
- [Widgets et commandes](./widgets)
- [Les bots sur l'écran verrouillé](./lock-screen)
- [Notifications et attention](./attention)
