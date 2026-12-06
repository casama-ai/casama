---
description: "Casama sur Wear OS : répondez à vos bots, interrogez-les à la voix et voyez qui travaille depuis une Pixel Watch ou une Galaxy Watch. Nécessite Wear OS 3 ou une version ultérieure."
---

# Casama sur Wear OS

L'app pour montre vous permet de répondre à vos bots, de leur demander quelque chose à la voix et de voir qui travaille, depuis votre poignet. Elle se connecte toute seule, continue de fonctionner quand votre téléphone est hors de portée, et laisse tout ce qui est long au téléphone.

Elle nécessite Wear OS 3 ou une version ultérieure (une montre de 2021 ou plus récente, comme une Pixel Watch ou une Galaxy Watch). Pour l'Apple Watch, consultez [Casama sur Apple Watch](./apple-watch).

## Ce que vous pouvez faire

| Écran | Rôle |
|---|---|
| **Maintenant** | Le premier écran. **Vous attend** d'abord, puis chaque bot au travail avec son étape et une durée, puis ce qui s'exécute ensuite. Rien en attente : **Tout est bon**. |
| **Vous attend** | Répondez à une demande avec **Autoriser** ou **Refuser**, ou à une suggestion avec **Faire** ou **Pas maintenant**. |
| **Demander** | Lance l'écoute. Dites une chose, et le bot répond. |
| **Bots** | Jusqu'à huit bots et où chacun en est. Touchez-en un pour voir sa dernière discussion. |
| **À venir** | Les routines dans l'ordre d'exécution, chacune avec **Exécuter**. |
| **Résumé** | Le résumé de ce matin, avec **Lire à voix haute**. |
| **Réglages** | Le compte connecté, le bot qu'utilise **Demander**, et les interrupteurs de confidentialité ci-dessous. |

Une réponse s'affiche en texte simple, jusqu'à environ un ou deux écrans. Une réponse plus longue se termine par « Suite sur téléphone ». Une carte, une page, un fichier ou une image s'affiche sur une ligne avec **Ouvrir sur téléphone**. Balayez vers la droite pour fermer n'importe quel écran.

**Ouvrir sur téléphone** ouvre cet écran dans Casama sur votre téléphone. Si Casama n'y est pas ouvert, une notification est laissée sur le téléphone à la place ; touchez-la pour aller au même endroit.

## Connexion

**Depuis votre téléphone.** Ouvrez Casama sur la montre avec Casama connecté sur le téléphone. Le téléphone connecte la montre pour vous, et les deux l'indiquent. Si l'app du téléphone n'est pas lancée, la montre affiche « Ouvrez Casama sur votre téléphone pour terminer » ; ouvrez-la dans les quinze minutes, ou touchez **Réessayer** sur la montre. Avec le [verrouillage de l'app](./privacy) activé, le téléphone demande avant de connecter la montre.

Une nouvelle montre interroge le téléphone d'elle-même. Une montre qui a été déconnectée ne le fait pas : touchez **Se connecter** dessus quand vous voulez la reconnecter.

**Avec un code.** Sur la montre, choisissez **Se connecter avec un code**. Elle affiche un code valable dix minutes. Dans Casama sur votre téléphone ou votre ordinateur, ouvrez **Réglages → Montre → Connecter une montre avec un code**, saisissez-le, vérifiez quelle montre fait la demande et touchez **Connecter**. Cela fonctionne avec Casama Cloud. Un serveur [auto-hébergé](/self-hosting/) connecte une montre via le téléphone.

La montre ne détient jamais votre mot de passe. Elle crée sa propre clé, la garde chiffrée sur la montre, et seule l'empreinte de la clé la quitte.

## Répondre à une demande

Quand un bot a besoin de votre OK, la montre affiche sa propre notification avec **Autoriser** et **Refuser**. Le serveur décide de ce qu'une montre peut autoriser :

| La demande | Sur la montre |
|---|---|
| Risque faible | **Autoriser** en un toucher, ou **Refuser** |
| Risque moyen | **Maintenir pour autoriser**, après avoir montré ce qui sera envoyé ou modifié, ou **Refuser** |
| Risque élevé, ou un paiement | **Voir sur téléphone**, ou **Refuser** |
| Une prise de contrôle, un mot de passe, une question d'une app connectée, une nouvelle compétence | **Ouvrir sur téléphone** |

**Toujours autoriser** n'est pas sur la montre : ce choix change durablement le comportement d'un bot, et relève donc du téléphone. **Refuser** fonctionne toujours. Une demande à laquelle quelqu'un a déjà répondu affiche « Déjà répondu ». Avec TalkBack, **Maintenir pour autoriser** devient un toucher suivi d'une question de confirmation.

**Faire** sur une suggestion la lance. Si elle ne peut pas démarrer, la suggestion reste : sans crédits, la montre affiche « Plus de crédits », et pour toute autre raison elle propose **Ouvrir sur téléphone**, où Casama explique pourquoi.

Choisissez ce qu'une montre peut autoriser dans **Réglages → Montre → Autoriser depuis la montre** : **Risque faible et moyen** (par défaut), **Risque faible uniquement** ou **Jamais**.

Dès que l'app de la montre a ses propres notifications, Casama demande au système de ne pas afficher la copie du téléphone sur la montre : une demande ne s'affiche donc qu'une fois. Si vous désactivez les notifications de Casama sur la montre, les copies du téléphone s'affichent à nouveau sur la montre.

La montre est connectée à un seul espace de travail, celui que votre téléphone avait sélectionné. Une demande, une suggestion ou une réponse d'un autre de vos espaces de travail s'affiche quand même sur la montre, avec **Ouvrir sur téléphone** et aucun autre bouton : répondez-y sur le téléphone.

Si plus d'éléments attendent que la montre ne peut en afficher (une nouvelle compétence, une question d'une app connectée), la liste **Vous attend** indique combien d'autres se trouvent sur votre téléphone.

## Demander à la voix

Touchez **Demander** et parlez. L'écoute s'arrête après un court silence, ou quand vous touchez l'écran. Ce qui a été entendu s'affiche un instant avec **Annuler**, puis disparaît. Vos propres suggestions de demandes se trouvent sous le micro, et **Écrire plutôt** ouvre la saisie vocale et le clavier de la montre.

Chaque demande lance une nouvelle discussion, comme la demande rapide sur le téléphone. **Répondre**, dans une notification ou sur la réponse d'un bot, poursuit cette discussion. Si la montre est hors ligne, la demande ou la réponse est conservée et envoyée au retour de la connexion, et l'écran l'indique. Si rien n'a été entendu, elle affiche « Je n'ai pas compris » et n'envoie rien. Une demande conservée que le serveur refuse est supprimée, et la montre indique laquelle.

La dictée et **Lecture à voix haute** utilisent le même service vocal que le téléphone et coûtent la même chose. **Parler**, un appel en direct, démarre toujours sur le téléphone : l'appel au poignet n'est pas encore disponible.

## Vignettes et complications

**Vignettes.** Balayez vers la gauche depuis le cadran et touchez **+** pour en ajouter une :

| Vignette | Affiche | Bouton |
|---|---|---|
| **Vous attend** | Le nombre et la première demande | **Autoriser** pour un risque faible, **Ouvrir sur téléphone** pour ce que seul le téléphone peut traiter, sinon **Vérifier** |
| **Demander** | Le visage d'un bot et deux suggestions de demandes | **Parler** |
| **À venir** | La prochaine routine et la suivante | **Exécuter** |
| **Bot** | Un bot, où il en est, sa dernière ligne | **Demander** |

**Complications.** Touchez longuement le cadran pour en ajouter une :

- **Vous attend** : le nombre (texte court), ou la première demande (texte long).
- **Crédits** : la part de la période déjà utilisée.
- **Demander** : le visage d'un bot ; touchez pour lui demander quelque chose.

**Réglages → Montre** dans Casama sur votre téléphone montre comment ajouter chacune.

Un bot lancé depuis la montre s'affiche aussi sur le cadran pendant qu'il travaille, et disparaît une fois terminé. Sur Wear OS 7, c'est une Live Update.

Les vignettes et les complications s'actualisent à intervalles réguliers et chaque fois que l'app de la montre tourne. Celle qui n'a pas pu s'actualiser indique l'ancienneté de ses données. Les Wear Widgets ne sont pas encore disponibles ; les vignettes fonctionnent sur toutes les montres prises en charge. Le serveur n'envoie pas encore d'actualisations aux vignettes ni aux complications.

## Confidentialité

- Poignet baissé, les nombres, les noms des bots et les durées restent, et vos mots sont masqués. C'est le réglage **Masquer les détails poignet baissé** dans les **Réglages** de la montre, activé par défaut.
- **Afficher les détails sur la montre** dans Casama sur votre téléphone (**Réglages → Montre**) masque ce que les bots ont écrit sur toutes les montres : la montre n'affiche alors que des nombres et des noms de bots. Il est désactivé tant que le verrouillage de l'app est activé, jusqu'à ce que vous l'activiez.
- **Masquer le texte des réponses** (Réglages → Notifications) masque le texte des réponses sur la montre comme sur le téléphone.
- Rien d'un enregistrement n'est conservé sur la montre. Elle garde le dernier résumé et la dernière discussion affichés, et efface les deux quand vous la déconnectez.

## Retirer une montre

Dans Casama sur votre téléphone, ouvrez **Réglages → Montre**, trouvez la montre sous **Montres connectées** et touchez **Retirer**. Elle est déconnectée immédiatement. Vous pouvez aussi toucher **Déconnecter cette montre** sur la montre, ou vous déconnecter de Casama sur le téléphone. Les vignettes et complications d'une montre retirée affichent « Ouvrez Casama pour vous connecter ». Elle reste déconnectée jusqu'à ce que vous touchiez **Se connecter** sur la montre.

## Auto-hébergement

Une montre communique avec votre propre serveur : le serveur doit donc être joignable depuis la montre. Hors de chez vous, utilisez une adresse [Casama Link](./casama-link). Connectez-vous via le téléphone, car une montre ne peut pas découvrir seule l'adresse d'un serveur. L'adresse doit commencer par `https`, ou être en simple `http` sur votre réseau domestique (`localhost`, un nom en `.local`, ou une adresse comme `192.168.1.10`) ; avec toute autre adresse, la montre indique qu'elle ne peut pas joindre votre serveur au lieu de se connecter. Les notifications passent par le relais de Casama Cloud, comme pour le téléphone ; avec les notifications privées activées, elles ne contiennent aucun mot et la montre récupère le reste elle-même.

## Limites

- La montre n'est pas l'app complète. Il n'y a ni réglages des bots, ni Bibliothèque, ni facturation.
- Les approbations depuis la montre ne peuvent pas encore être désactivées pour tout un espace de travail. Chaque personne règle les siennes.
- C'est nouveau : cela n'a pas encore été testé sur toutes les montres.

## Voir aussi

- [Casama sur Apple Watch](./apple-watch)
- [Widgets et commandes](./widgets)
- [Les bots sur l'écran verrouillé](./lock-screen)
- [Notifications et attention](./attention)
