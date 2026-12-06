# Notes de réunion

Casama n'envoie pas de bot dans vos appels. À la place, un bot part des notes que votre app de réunion prend déjà, ou de votre agenda, et en fait un résumé, des décisions et des actions à mener que vous retrouverez plus tard.

## Connecter une app de notes

Connectez l'app qui enregistre ou transcrit vos réunions, puis confiez-la au bot. Celles-ci viennent de la [galerie ouverte](https://gallery.casama.ai/#app) et se connectent en un clic :

| App | Ce qu'un bot peut lire |
| --- | --- |
| Fireflies | Transcriptions et résumés de réunions |
| Granola | Notes et transcriptions de réunions |
| Circleback | Notes de réunion et actions à mener |
| Otter | Transcriptions et résumés de réunions |
| Fathom | Enregistrements, notes et résumés |
| tl;dv | Enregistrements et notes |
| MeetGeek | Enregistrements et résumés |
| Krisp | Notes et transcriptions de réunions |
| Plaud | Enregistrements, transcriptions et résumés |

1. Ouvrez **Réglages** → **Intégrations**, choisissez l'onglet **Parcourir** et cherchez votre app.
2. Connectez-la et choisissez les bots qui peuvent l'utiliser. Consultez [Apps et connexions](/guide/connections).

Vous pouvez aussi simplement demander à un bot de la connecter dans la discussion ; il affiche un bouton **Connecter**.

Sans app de notes, un bot peut quand même travailler à partir des événements de votre agenda et des notes que vous lui envoyez.

## Classer les notes du jour chaque soir

L'idée de routine **Notes de réunion** le fait pour vous chaque jour de semaine à 18 h :

- Elle rassemble les notes du jour depuis votre app de notes connectée, ou sinon depuis les événements d'agenda du jour et tout ce que vous avez envoyé au bot.
- Pour chaque réunion, elle rédige un résumé en trois lignes, les décisions et les actions à mener avec leurs responsables et leurs échéances.
- Elle enregistre un fichier Markdown par réunion dans le dossier de l'équipe, `shared/meetings/`, et les met en lien dans sa réponse.
- Elle vous demande avant d'envoyer quoi que ce soit à qui que ce soit.

Pour la mettre en place :

1. Ouvrez la discussion du bot, ouvrez le menu **Plus** et touchez **Profil du bot**, puis **Routines**.
2. Touchez **Nouvelle routine**, puis **Notes de réunion** sous **Idées**.
3. Modifiez les instructions ou l'heure si vous le souhaitez, puis touchez **Créer**.

Consultez [Routines](/guide/routines) pour modifier, mettre en pause et arrêter des routines.

## Juste après chaque réunion

Une routine de réunion peut aussi s'exécuter un certain temps après la fin de chaque réunion, par exemple « 5 minutes après la fin de chaque point quotidien », pour que les notes soient prêtes pendant que la réunion est encore fraîche.

Dans l'app, les routines **Réunions** comptent à partir du début de la réunion (jusqu'à **15 min** après). Pour compter à partir de la fin, créez la routine via l'[API](/develop/api) avec `anchor: "end"` sur son déclencheur d'agenda :

```json
{
  "bot_id": "…",
  "name": "Standup notes",
  "instructions": "Get this meeting's notes from my notes app and file them in shared/meetings/.",
  "trigger": "calendar_event",
  "calendar": {
    "integration_id": "…",
    "offset_minutes": 5,
    "anchor": "end",
    "title_match": "standup"
  }
}
```

Envoyez-la à `POST /v1/routines`. `offset_minutes` compte à partir de la fin : `5` correspond donc à cinq minutes après la fin de la réunion. Les autres filtres d'agenda fonctionnent comme dans l'app. Consultez [Déclencheurs de réunion](/guide/routines#meeting-triggers).

## Limites

- Casama n'a pas de bot de réunion qui rejoint les appels et les enregistre. Utilisez une app de notes pour cela.
- Compter à partir de la fin d'une réunion se règle uniquement via l'API ; l'app ne le propose pas encore.
- Les connexions aux apps de notes suivent la documentation publique de chaque éditeur et n'ont pas toutes été testées avec de vrais comptes.

## Voir aussi

- [Routines](/guide/routines)
- [Apps et connexions](/guide/connections)
- [Ordinateurs](/guide/computers)
- [Bibliothèque](/guide/library)
