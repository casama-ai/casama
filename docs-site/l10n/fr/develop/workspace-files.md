# Routines et compétences sous forme de fichiers

Chaque routine et chaque compétence d'un espace de travail peut exister sous forme de fichier Markdown. Exportez-les dans un dossier, modifiez-les dans n'importe quel éditeur, relisez les changements dans des pull requests, puis réimportez-les. Ou connectez un dépôt GitHub et laissez Casama synchroniser les deux côtés.

L'export, l'import et la synchronisation Git sont réservés aux propriétaires et aux admins de l'espace de travail, car les fichiers couvrent tous les bots de l'espace de travail.

## L'organisation du dossier

```text
casama-files/
├── casama.json                     which folder is which bot
├── invoicer/                       one folder per bot
│   ├── routines/
│   │   └── weekly-chase.md         one file per routine
│   └── skills/
│       └── dunning/
│           ├── SKILL.md            one folder per skill
│           └── templates/
│               └── reminder.md     files the skill uses
└── workspace/
    └── skills/
        └── house-style/
            └── SKILL.md            a skill every bot in the workspace has
```

Les dossiers des bots portent le nom du bot (en minuscules, avec des tirets). `workspace/` est réservé aux compétences partagées par tout l'espace de travail.

### casama.json

L'index qui relie les dossiers aux bots :

```json
{
  "format": "casama.files",
  "version": 1,
  "bots": {
    "invoicer": { "id": "5d0c1e6a-8b7f-4e8a-a1d2-3c4b5a6f7e80", "name": "Invoicer" }
  }
}
```

À l'import, un dossier est associé à un bot grâce à l'`id` de `casama.json`. Sans correspondance (ou sans `casama.json` du tout), Casama compare le nom du dossier aux noms des bots. Renommer un bot dans l'app ne casse pas le lien, tant que `casama.json` conserve son identifiant.

### Fichiers de routine

`<bot>/routines/<name>.md` : un front matter entre des lignes `---`, puis les instructions.

```markdown
---
id: 8c3e5f0a-2b1d-4c6e-9f7a-1d2c3b4a5e6f
name: Weekly chase
schedule: 0 9 * * 1
timezone: America/Chicago
trigger: schedule
enabled: true
notify: true
ends_at: null
max_runs: null
---

Check for overdue invoices and follow the dunning skill. Send me a short summary of who you
contacted.
```

| Champ | Obligatoire | Signification |
| --- | --- | --- |
| `id` | non | L'identifiant de la routine. Casama l'écrit à l'export ; omettez-le pour une nouvelle routine. |
| `name` | oui | Jusqu'à 120 caractères |
| `schedule` | pour les déclencheurs `schedule` | Une expression cron à 5 champs ; `null` pour les autres déclencheurs |
| `run_at` | pour les déclencheurs `once` | Le moment où une routine ponctuelle s'exécute, comme `2027-01-15T09:00:00.000Z`. Voir [Routines ponctuelles](#one-time-routines). |
| `timezone` | non | Un fuseau horaire IANA, comme `America/Chicago`. `UTC` par défaut. |
| `trigger` | non | `schedule` (par défaut), `once`, `webhook`, `github`, `calendar_event`, `message` ou `device` |
| `calendar`, `message`, `device` | pour ces déclencheurs | Les réglages du déclencheur. Voir [Déclencheurs d'événements](#event-triggers). |
| `enabled` | non | `true` (par défaut) ou `false` |
| `notify` | non | Vous prévenir ou non à chaque exécution : `true` (par défaut) ou `false` |
| `ends_at` | non | Le moment où la routine se désactive d'elle-même, ou `null` pour jamais. Pas pour `once`. |
| `max_runs` | non | Le nombre d'exécutions restantes avant qu'elle se désactive d'elle-même (de 1 à 10 000), ou `null` pour aucune limite. Pas pour `once`. |

Le corps qui suit le front matter contient les instructions : obligatoires, jusqu'à 20 000 caractères.

#### Routines ponctuelles

```markdown
---
name: Renew the passport
schedule: null
run_at: 2027-01-15T09:00:00.000Z
timezone: Asia/Manila
trigger: once
enabled: true
notify: true
---

Remind me to renew my passport and list the documents I need.
```

L'export écrit l'exécution prévue dans `run_at`, et `null` une fois que la routine s'est exécutée. À l'import, un `run_at` déplace l'exécution ; un `run_at` absent (ou `null`) conserve l'exécution prévue de la routine, pour que modifier les instructions ne l'annule pas. Activer une routine ponctuelle nécessite un `run_at` dans le futur. Passer `trigger` de `schedule` à `once` (ou l'inverse) fait passer la routine de récurrente à ponctuelle, comme dans l'app.

#### Déclencheurs d'événements

Les routines de calendrier, de message et d'appareil gardent leurs réglages sous une clé qui porte le nom du déclencheur : `calendar` pour `calendar_event`, `message` et `device`. L'export les écrit sur une seule ligne de JSON (qui est aussi du YAML) ; les champs sont les mêmes que les [champs `calendar`, `message` et `device`](/develop/api) de l'API :

```markdown
---
name: Arrive home
schedule: null
timezone: Asia/Manila
trigger: device
device: {"event":"arrive","place":"Home"}
enabled: true
notify: true
ends_at: null
max_runs: 20
---

Turn on the porch light routine and tell me what's on tonight.
```

À la main, une map indentée fonctionne aussi :

```yaml
trigger: message
message:
  channel_kind: email
  sender: "*@acme.com"
```

L'import les vérifie comme le fait l'API : une routine de message a besoin d'au moins un filtre, les arrivées et départs ont besoin d'un `place`, les routines de notification ont besoin d'une `app`, les routines de fichiers ont besoin d'un `folder`, et l'`integration_id` d'une routine de calendrier doit être un calendrier connecté dans cet espace de travail (une routine de calendrier venant d'un autre espace de travail doit donc d'abord changer d'identifiant). La synchronisation Git ne peut pas créer de routines d'appareil, car elles suivent le téléphone ou l'ordinateur d'une personne : importez-les depuis l'app ou la CLI.

#### Quand une routine se termine

`ends_at` et `max_runs` fonctionnent comme **Quand elle se termine** dans l'app et `PATCH /v1/routines/{id}` :

- L'export écrit les deux pour toutes les routines sauf `once`, avec `null` quand il n'y a pas de fin.
- À l'import, `null` supprime la fin et une clé absente la laisse telle quelle (les fichiers antérieurs à l'existence des fins ne les contiennent pas).
- Un `max_runs` modifié compte à partir de l'import : `max_runs: 3` signifie donc trois exécutions de plus. Un `max_runs` inchangé continue de compter.
- Une routine ne peut pas être activée (`enabled: true`) après son `ends_at` ni après avoir effectué ses `max_runs` exécutions. Le fichier est signalé dans `errors` et la routine reste désactivée jusqu'à ce que le fichier repousse la fin, augmente le nombre d'exécutions ou les supprime. Une routine en pause peut garder un `ends_at` passé : les exports de routines terminées se réimportent donc tels quels.

::: warning Déclencheurs webhook et GitHub
Un fichier ne peut pas créer de routine webhook ou GitHub, ni convertir une routine en l'un de ces types, car ils nécessitent un secret que seule l'app affiche. Créez-les dans l'app ou via l'API (voir [Webhooks](/develop/webhooks)) ; ensuite, leurs fichiers peuvent mettre à jour le nom, les instructions et les autres champs comme pour n'importe quelle routine.
:::

::: tip Changer de déclencheur
Un fichier peut faire passer une routine de `schedule` à `once` et inversement. Les routines de calendrier, de message, d'appareil, webhook et GitHub gardent leur type de déclencheur (leurs réglages peuvent changer) ; pour changer de type, créez une nouvelle routine.
:::

### Fichiers de compétence

`<bot>/skills/<name>/SKILL.md` pour la compétence d'un bot, ou `workspace/skills/<name>/SKILL.md` pour une compétence dont disposent tous les bots de l'espace de travail. C'est un `SKILL.md` [Agent Skills](https://agentskills.io) normal, plus l'`id` et l'`enabled` de Casama :

```markdown
---
name: dunning
description: Follow-up cadence for overdue invoices. Use when an invoice is past due.
id: 0f9e8d7c-6b5a-4c3d-2e1f-0a9b8c7d6e5f
enabled: true
---

1. Day 7: a friendly reminder, using templates/reminder.md.
2. Day 14: a firmer note with the invoice attached.
3. Day 30: tell me before sending anything else.
```

| Champ | Obligatoire | Signification |
| --- | --- | --- |
| `name` | oui | Lettres minuscules, chiffres, `-` et `_`, jusqu'à 63 caractères. Doit correspondre au nom du dossier. |
| `description` | oui | Quand utiliser la compétence. Casama en garde les 300 premiers caractères. |
| `id` | non | Écrit à l'export |
| `enabled` | non | `true` (par défaut) ou `false` |

Le corps contient les instructions de la compétence (jusqu'à 50 000 caractères). Tous les autres fichiers du dossier de la compétence l'accompagnent, pour que le bot les trouve sur son ordinateur. Les fichiers importés de cette façon ne sont pas marqués exécutables : lancez donc les scripts avec leur interpréteur (`bash scripts/check.sh`, `python3 tool.py`). Voir [Compétences](/guide/skills).

### Ce qui est exclu

L'export ignore les compétences installées par des [plugins](/develop/plugins) (modifiez plutôt le plugin) et les routines de points réguliers, que Casama gère pour vous. Les bots archivés ne sont pas exportés.

Les fichiers de routine ne contiennent pas le compteur d'exécutions d'une routine (combien de fois elle s'est exécutée sur ses `max_runs`), le secret d'un webhook ni la liste d'événements d'une routine GitHub ; ces éléments restent tels quels.

## Export

**Dans l'app :** Réglages de l'espace de travail → **Routines et compétences en fichiers** → **Exporter en fichiers** enregistre un ZIP.

**Avec la CLI :**

```sh
casama files export ./casama-files --org acme
```

**Avec l'API :** `POST /v1/orgs/{id}/files/export` renvoie les mêmes fichiers à la fois sous forme d'un ZIP et un par un, encodés en base64 :

```sh
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/export" \
  -H "authorization: Bearer $TOKEN" | jq -r .zip_base64 | base64 --decode > casama-files.zip
```

```json
{
  "zip_base64": "UEsDBBQ...",
  "count": 4,
  "files": [{ "path": "casama.json", "content_base64": "ewogICJmb3JtYXQi..." }]
}
```

## Import

**Dans l'app :** Réglages de l'espace de travail → **Routines et compétences en fichiers** → **Importer des fichiers**, choisissez un ZIP, vérifiez l'aperçu (nouveaux, modifiés et inchangés), puis **Appliquer**.

**Avec la CLI :**

```sh
casama files import ./casama-files --dry-run
casama files import ./casama-files
```

La CLI ignore les fichiers et dossiers dont le nom commence par `.`, comme `.git`.

**Avec l'API :** `POST /v1/orgs/{id}/files/import` accepte soit un ZIP, soit une liste de fichiers :

```sh
jq -n --arg zip "$(base64 < casama-files.zip | tr -d '\n')" '{zip_base64: $zip, dry_run: true}' |
curl -s -X POST "https://casama.example.com/v1/orgs/$ORG/files/import" \
  -H "authorization: Bearer $TOKEN" \
  -H "content-type: application/json" \
  -d @-
```

| Champ | Signification |
| --- | --- |
| `zip_base64` | Un ZIP du dossier, encodé en base64. Un ZIP dont tous les fichiers se trouvent dans un même dossier racine contenant `casama.json` fonctionne aussi. |
| `files` | À la place d'un ZIP : `[{ "path": "invoicer/routines/weekly-chase.md", "content_base64": "..." }]` |
| `dry_run` | `true` pour voir ce qui changerait sans rien modifier |

```json
{
  "created": ["invoicer/routines/month-end.md"],
  "updated": ["invoicer/skills/dunning/SKILL.md"],
  "deleted": [],
  "unchanged": 2,
  "errors": ["invoicer/routines/bad.md: \"0 9 * *\" isn't a valid cron schedule"],
  "dry_run": true
}
```

### Comment l'import décide

- **Correspondance.** Une routine est associée par son `id`, sinon par bot et par nom. Une compétence est associée par bot et par nom.
- **Modifications.** Un fichier modifié met à jour sa routine ou sa compétence ; un nouveau fichier en crée une. Changer une programmation ou un fuseau horaire déplace la prochaine exécution.
- **Rien n'est supprimé.** Supprimer un fichier puis importer laisse la routine ou la compétence en place. Supprimez-la dans l'app. (La synchronisation Git est différente ; voir ci-dessous.)
- **Les fichiers incorrects sont ignorés.** Chaque fichier est vérifié : front matter, cron, fuseau horaire, noms, réglages du déclencheur, fins (comme ci-dessus), et correspondance entre le dossier d'une compétence et son nom. Les problèmes sont listés dans `errors`, et les autres fichiers s'appliquent quand même. La CLI se termine avec le code 1 en cas d'erreurs.
- **Les compétences de plugins restent telles quelles.** Un fichier visant une compétence issue d'un plugin est signalé comme une erreur.

## Synchronisation Git

La synchronisation Git conserve les routines et compétences d'un espace de travail dans un dépôt GitHub, dans les deux sens. Modifiez une routine dans l'app et Casama commite le changement ; poussez un changement vers le dépôt et Casama l'applique.

### La configurer

1. **Ajoutez un jeton GitHub.** Dans les secrets de l'espace de travail, ajoutez un secret nommé `GITHUB_TOKEN`, autorisé pour l'hôte `api.github.com`, avec un jeton qui peut pousser vers le dépôt et ouvrir des pull requests.
2. **Connectez le dépôt.** Dans Réglages de l'espace de travail → **Routines et compétences en fichiers** → **Synchronisation Git**, saisissez le dépôt (`owner/name`), la branche (`main` par défaut) et, en option, un dossier du dépôt. Ou utilisez l'API :

   ```sh
   curl -s -X PUT "https://casama.example.com/v1/orgs/$ORG/git-sync" \
     -H "authorization: Bearer $TOKEN" \
     -H "content-type: application/json" \
     -d '{"repo": "acme/casama-config", "branch": "main", "path": "bots"}'
   ```

3. **Ajoutez le webhook.** La première configuration renvoie une `webhook_url` et un `webhook_secret`, affichés cette seule fois. Dans **Settings → Webhooks** du dépôt, ajoutez un webhook pour les événements push avec cette payload URL et ce secret, et le content type `application/json`. Voir [Webhook de synchronisation Git](/develop/webhooks#git-sync-webhook).

Le webhook est facultatif, mais il fait arriver les changements du dépôt en moins d'une minute au lieu de 10 minutes.

### Comment fonctionne la synchronisation

Chaque synchronisation compare trois versions de chaque fichier : celle de la dernière synchronisation, celle que Casama a maintenant, et celle que la branche a maintenant.

| Modifié dans | Résultat |
| --- | --- |
| Casama uniquement | Casama commite le changement sur la branche |
| Le dépôt uniquement | Casama vérifie le fichier et l'applique. Un fichier incorrect est signalé, puis réessayé une fois corrigé. |
| Les deux | Casama garde sa version et ouvre une pull request avec celle-ci sur une branche `casama/sync-...`. La fusionner met les deux côtés d'accord. |

- **Délais.** Les changements dans Casama se synchronisent en une minute environ. Casama vérifie aussi le dépôt toutes les 10 minutes, et un webhook de push lui fait vérifier à la minute suivante. **Synchroniser** dans l'app (ou `POST /v1/orgs/{id}/git-sync/run`) fait de même.
- **Mêmes règles que l'import.** La synchronisation Git applique les fichiers du dépôt avec les vérifications ci-dessus : un push ne peut donc pas non plus activer une routine après sa fin ou à court d'exécutions.
- **Suppressions.** Contrairement à l'import, la synchronisation Git supprime une routine ou une compétence quand vous retirez son fichier du dépôt (uniquement les fichiers qui portent un `id`).
- **Changement d'emplacement.** Changer de dépôt, de branche ou de dossier fait tout repartir de zéro, comme lors d'une première synchronisation.

`GET /v1/orgs/{id}/git-sync` affiche l'état : `last_synced_at`, `last_commit`, `last_error` (fichiers incorrects et autres problèmes) et `open_pr_url` quand une pull request vous attend. `has_token` indique si le secret `GITHUB_TOKEN` est en place. `DELETE /v1/orgs/{id}/git-sync` arrête la synchronisation et laisse le dépôt tel quel.

## Limites

| Élément | Limite |
| --- | --- |
| Nom de la routine | 120 caractères |
| Instructions de la routine | 20 000 caractères |
| Nom de la compétence | 63 caractères |
| Description de la compétence | 300 caractères conservés |
| Corps de la compétence | 50 000 caractères conservés |
| Fichiers dans la liste `files` d'un import via l'API | 5,000 |
| Qui | Propriétaires et admins de l'espace de travail |

## Voir aussi

- [Routines](/guide/routines)
- [Compétences](/guide/skills)
- [Webhooks](/develop/webhooks)
- [Format des modèles de bots](/develop/bot-templates) : un bot sous forme de fichier partageable
- [CLI](/develop/cli#routines-and-skills-as-files-files)
