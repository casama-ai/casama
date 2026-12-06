# Enseigner en montrant

Au lieu d'écrire des instructions, vous pouvez montrer à un bot comment faire une tâche. Faites-la vous-même une fois sur l'ordinateur avec bureau du bot pendant que Casama enregistre chaque étape, et le bot transforme l'enregistrement en [compétence](/guide/skills) réutilisable. Vous pouvez aussi enregistrer les étapes sous forme de séquence qui s'exécute sans le modèle, plus rapide et moins chère pour les tâches qui ne changent pas.

## Avant de commencer

- Le bot a besoin d'un [ordinateur](/guide/computers) avec bureau. Sur un ordinateur sans interface graphique, utilisez d'abord **Passer en mode Bureau**.
- L'apprentissage se fait dans la vue en direct, et uniquement pendant que vous avez le contrôle.

## Enseigner une tâche

1. Ouvrez l'ordinateur du bot et touchez **Ouvrir la vue en direct**.
2. Touchez **Prendre le contrôle**.
3. Ouvrez **Plus** (**⋯**) et touchez **Enseigner une tâche**. Sur un ordinateur d'équipe, choisissez **Quel bot doit apprendre ceci ?**
4. Une bannière rouge **Enregistrement** apparaît. Faites la tâche comme d'habitude. La bannière affiche la dernière étape enregistrée.
5. Si vous tapez quelque chose de sensible ailleurs que dans un champ de mot de passe, touchez **Marquer comme secret** juste après l'avoir tapé, donnez-lui un **Nom** comme `EMPLOYEE_ID`, et touchez **Enregistrer**.
6. Touchez **Arrêter** quand vous avez terminé.

Le bot rédige ensuite un brouillon de compétence à partir de votre enregistrement dans une nouvelle discussion appelée « Teach: draft a skill », et l'app ouvre l'écran **Nouvelle compétence** pendant qu'il travaille (« Rédaction d'une compétence à partir de votre enregistrement… »).

## Vérifier et enregistrer la compétence

L'écran **Nouvelle compétence** affiche le brouillon du bot :

- **Nom (minuscules, tirets)** et **Description en une ligne**,
- **Instructions**, avec une section Entrées et une section Critères de réussite,
- **Ce que vous avez montré** : les étapes enregistrées, avec les secrets affichés par leur nom uniquement.

Vérifiez les étapes, les entrées et les critères de réussite, puis choisissez :

| Bouton | Rôle |
| --- | --- |
| **Enregistrer** | Ajoute la compétence au bot. |
| **Enregistrer et essayer** | Ajoute la compétence et ouvre une discussion qui demande au bot de l'utiliser tout de suite. |
| **Enregistrer aussi la séquence** | Enregistre aussi l'enregistrement sous forme de séquence (voir ci-dessous). |
| **Ignorer** | Supprime l'enregistrement : chaque étape, instantané et capture d'écran qu'il contient. |

Si le bot n'a pas pu rédiger de brouillon, l'écran l'indique. Vous pouvez quand même rédiger la compétence vous-même à partir des étapes enregistrées, ou l'ignorer.

## Ce qui est enregistré

| Vous faites | Enregistré comme |
| --- | --- |
| Clic | Une étape, à cette position. |
| Saisie | Une étape, jusqu'à ce que vous cliquiez, appuyiez sur une touche spéciale ou fassiez une pause de 1,5 seconde. |
| Défilement | Regroupé en une étape, comme la saisie. |
| Touches spéciales et raccourcis | Leur propre étape, comme `Tab` ou `Ctrl+c`. |

Après chaque étape, Casama capture l'état de l'écran : l'instantané d'accessibilité du bureau (ou du navigateur du bot), l'adresse du navigateur et une capture d'écran. Ce qu'il ne peut pas capturer est ignoré.

## Confidentialité et secrets

La vue en direct tient normalement tout ce que vous faites à l'écart du bot. L'apprentissage est la seule exception, et Casama le rend évident :

- L'enregistrement ne fonctionne que pendant que vous avez le contrôle, et chaque étape le vérifie à nouveau. Si vous perdez le contrôle, l'enregistrement s'arrête.
- La bannière rouge **Enregistrement** avec **Arrêter** reste à l'écran tout du long.
- Le texte saisi dans un champ de mot de passe n'est jamais stocké. L'étape devient une valeur de substitution nommée comme `{{secret:PASSWORD}}`, et le bot demande la valeur quand il utilise la compétence.
- **Marquer comme secret** supprime de l'enregistrement le dernier texte saisi et le transforme en entrée secrète nommée. Vous ne pouvez marquer des secrets qu'avant **Arrêter**, car **Arrêter** envoie l'enregistrement au modèle.
- Vos enregistrements ne sont visibles que par vous. Le début d'un enregistrement est consigné dans le journal d'audit de l'espace de travail.
- Un seul enregistrement à la fois par ordinateur.

Le bot reçoit l'enregistrement sous forme de texte : les étapes regroupées par adresse de page, chacune avec le début de l'instantané d'écran qui la suit. Les captures d'écran sont conservées pour vous mais ne sont pas envoyées au modèle.

## Séquences

Une séquence est un ensemble enregistré d'étapes dans le navigateur ou sur le bureau que le bot exécute telles quelles, sans appeler le modèle. C'est plus rapide et moins cher que de laisser le bot retrouver la marche à suivre à chaque fois. Si une étape ne fonctionne plus, le bot reprend la main à partir de cette étape et peut mettre à jour la séquence.

Chaque étape peut comporter :

- **Des paramètres** pour les valeurs qui changent d'une exécution à l'autre, avec des valeurs par défaut.
- **Des secrets** sous forme de valeurs de substitution `{{secret:NAME}}`, chacun limité au site auquel il appartient.
- **Des cibles** trouvées par le rôle et le libellé d'un élément plutôt que par leur position, pour que l'étape fonctionne encore quand la page se recharge.
- **Des vérifications**, comme « l'adresse contient… » ou « l'écran affiche… ».

### Enregistrer une séquence

- **À partir d'un enregistrement d'apprentissage :** touchez **Enregistrer aussi la séquence** sur l'écran **Nouvelle compétence**. Les clics deviennent des clics à la position enregistrée, le texte saisi devient un paramètre avec ce que vous avez tapé comme valeur par défaut (les secrets restent des valeurs de substitution), et chaque adresse de page devient une vérification.
- **À partir d'une discussion :** après une tâche du bot dans le navigateur ou sur le bureau, demandez-lui d'enregistrer les étapes suivies sous forme de séquence. Il enregistre les étapes avec des cibles, des vérifications et des paramètres, et refuse de stocker en clair le texte saisi dans les champs de mot de passe.

### Exécuter une séquence

1. Ouvrez **Profil du bot → Avancé → Séquences** du bot.
2. Touchez **Exécuter** sur la séquence.
3. Vérifiez les valeurs qu'elle remplit, puis exécutez-la. La discussion de l'exécution s'ouvre.

Le bot peut aussi exécuter une séquence lui-même pendant une discussion. Chaque séquence indique son nombre d'étapes, le nombre de fois où elle a été exécutée et combien d'exécutions ont eu besoin d'aide.

### Quand une étape échoue

Un élément manquant, une vérification en échec ou une erreur d'outil arrête la séquence à cette étape. Le bot apprend où et pourquoi elle s'est arrêtée, ainsi que ce qui a déjà été fait, et continue à partir de là avec le modèle. Il peut ensuite proposer de mettre à jour la séquence. L'exécution d'une séquence passe quand même par vos règles d'approbation habituelles.

Pour supprimer une séquence, utilisez **Supprimer** dans **Profil du bot → Avancé → Séquences**.

## Limites

- L'apprentissage nécessite un ordinateur avec bureau et la vue en direct.
- Les clics issus d'un enregistrement d'apprentissage sont des positions à l'écran, pas des éléments : ce sont donc généralement eux qui nécessitent en premier l'aide du bot quand un écran change. Les séquences que le bot enregistre depuis une discussion utilisent des éléments à la place.
- Les captures d'écran d'un enregistrement ne sont pas encore envoyées au modèle.
- Les éléments des gestionnaires de mots de passe ne sont pas encore pris en charge dans les séquences.

## Voir aussi

- [Compétences](/guide/skills)
- [Ordinateurs](/guide/computers)
- [Autonomie et approbations](/guide/autonomy)
- [Routines](/guide/routines)
