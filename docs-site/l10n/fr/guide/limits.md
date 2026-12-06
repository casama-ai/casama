# Limites

Chaque limite, délai d'expiration, budget et plafond par défaut de Casama, ce qui se passe quand une exécution ou un appel l'atteint, et si vous pouvez le modifier. Pour ce qui se passe quand une exécution en arrière-plan ou de discussion s'arrête sur une limite, voir [Quand une exécution atteint une limite](/guide/usage#when-a-run-hits-a-limit) ; pour les appels en direct, voir [Quand un appel en direct prend fin à cause d'une limite](#when-a-live-call-ends-for-a-limit).

## Exécutions, points réguliers et budgets

| Limite | Par défaut | Quand elle est atteinte | Modifiable ? | Détails |
| --- | --- | --- | --- | --- |
| Étapes par exécution | Selon le forfait : Gratuit 40, Plus 60, Pro 100, Max 150 ; 100 en auto-hébergement | Le bot indique où il en est arrivé, et l'exécution se termine avec `max_steps_exceeded` ; touchez **Continuer** pour poursuivre | Avec votre forfait | [Utilisation](/guide/usage#other-limits-on-every-run) |
| Étapes par point régulier (résumés et coups d'œil) | 8 (plus 8 000 caractères par lecture d'app) | Le point régulier se termine avec `max_steps_exceeded` ; les longs résultats d'app sont tronqués | Non (fixe) | [Routines](/guide/routines#check-ins) |
| Durée par exécution | 30 minutes | L'exécution se termine avec `wall_time_exceeded` | Non (fixe) | [Utilisation](/guide/usage#other-limits-on-every-run) |
| Budget par exécution du bot | $1 | L'exécution se termine avec `budget_exceeded` | Oui (CLI, API, ou un bot qui gère des bots) | [Utilisation](/guide/usage#bot-budgets) |
| Budget quotidien du bot | 10 $ (jour UTC) | Les exécutions en cours s'arrêtent et les nouvelles sont refusées (`daily_budget_exceeded`) jusqu'à minuit UTC | Oui (CLI, API, ou un bot qui gère des bots) | [Utilisation](/guide/usage#bot-budgets) |
| Appels d'app payants par exécution (compte Composio du serveur) | 40 appels | Les appels suivants s'arrêtent et le bot demande avant de continuer ; votre message suivant ouvre un nouveau quota. Les traitements en masse utilisent des outils par lots | Non (fixe) | [Connexions](/guide/connections#composio-and-pipedream) |
| Budget et durée des sous-agents | 20 % du budget restant du parent (min. 0,01 $) ; 10 min par défaut (jusqu'à 1 h) | Le sous-agent s'arrête et renvoie son état au parent | Le bot parent peut demander un budget inférieur ou fixer une durée allant jusqu'à 1 h | [Bots ensemble](/guide/bots-together#subagents) |
| Sous-agents en parallèle | Jusqu'à 5 à la fois (se partageant 40 % du budget restant) | Le bot attend la fin du lot avant d'en lancer d'autres | Non (fixe) | [Bots ensemble](/guide/bots-together#subagents) |
| Profondeur de délégation entre bots | 3 niveaux | Les délégations plus profondes, ou qui reviennent vers un bot déjà dans la chaîne, sont refusées | Non (fixe) | [Bots ensemble](/guide/bots-together#hand-a-task-to-another-bot) |
| Protection contre les boucles | 3e étape modifiante identique d'affilée bloquée ; 5 étapes échouées d'affilée mettent fin à l'exécution | L'exécution s'arrête avec `stuck_looping`, indique ce qu'elle a accompli et propose Continuer | Non (fixe) | [Autonomie](/guide/autonomy#the-loop-guard) |
| Approbation ou prise de contrôle de l'écran en attente | 24 heures | La demande expire et compte comme refusée ou ignorée | Non (fixe) | [Autonomie](/guide/autonomy#approvals) |
| Attente d'une app d'IA connectée (`ask_bot`) ou d'un agent A2A externe | 10 minutes | L'appelant reçoit `waiting_approval` ou un statut d'expiration | Non (fixe) | [MCP](/guide/mcp), [Bots ensemble](/guide/bots-together) |
| Exécutions simultanées par espace de travail | 5 exécutions actives (20 par worker) | Les exécutions en plus attendent dans la file jusqu'à ce qu'une place se libère | Auto-hébergé : `RUN_WORKSPACE_CONCURRENCY`, `RUN_CONCURRENCY` | [Configuration](/self-hosting/configuration#models-and-ai-gateway) |

## Outils, agents de code et ordinateurs

| Limite | Par défaut | Quand elle est atteinte | Modifiable ? | Détails |
| --- | --- | --- | --- | --- |
| Délai d'une commande shell | 10 minutes (le bot peut demander jusqu'à 1 heure) | La commande est arrêtée et renvoie une erreur de délai à l'exécution | Le bot peut fixer jusqu'à 3 600 s par commande | [Ordinateurs](/guide/computers#limits) |
| Délai d'une action du navigateur | 90 secondes | L'étape échoue avec une erreur du navigateur | Non (fixe) | [Ordinateurs](/guide/computers#the-browser-and-sign-ins) |
| Attente du verrou du navigateur entre discussions | 90 secondes | La deuxième discussion ou le deuxième bot continue sans le navigateur, ou vous dit qu'il attend | Non (fixe) | [Ordinateurs](/guide/computers#the-browser-and-sign-ins) |
| Délai d'une action sur le bureau | 60 secondes | L'étape échoue avec une erreur du bureau | Non (fixe) | [Ordinateurs](/guide/computers#limits) |
| Exécution d'un agent de code | 30 min sur un ordinateur ; 60 min dans le cloud | Le processus de l'agent ou la tâche cloud est arrêté | Le bot ou un agent personnalisé peut fixer de 1 à 120 min | [Agents de code](/guide/coding-agents#options-the-bot-can-set) |
| Commandes d'appoint des outils de code (installation, git diff) | 2 minutes | L'étape d'appoint échoue avec une erreur de délai | Non (fixe) | [Agents de code](/guide/coding-agents#limits) |
| Mise en veille d'un ordinateur inactif | 5 minutes sans utilisation | Le dossier personnel est enregistré et l'ordinateur s'arrête | Oui, par ordinateur : 5, 15, 30 ou 60 min | [Ordinateurs](/guide/computers#sleep-and-wake) |
| Pause automatique de la vue en direct | 5 minutes sans saisie ni travail du bot | Demande **Vous regardez toujours ?**, puis met le flux en pause pour que l'ordinateur puisse se mettre en veille | Non (fixe) | [Ordinateurs](/guide/computers#live-view) |
| Retour du contrôle depuis la vue en direct | 15 minutes sans saisie | Le contrôle revient automatiquement au bot | Non (fixe) | [Ordinateurs](/guide/computers#take-control-and-hand-back) |
| Reconnexion de la vue en direct | ~45 secondes | Repasse aux captures d'écran avec **Réessayer** | Non (fixe) | [Ordinateurs](/guide/computers#live-view) |
| Points de restauration | Automatiques à 10 min d'intervalle ; conserve les 20 derniers ou 7 jours | Les suppressions rapprochées ne créent pas de points auto en plus ; les plus anciens points sont supprimés | Le bot ou la personne peut enregistrer un point de restauration manuel à tout moment | [Ordinateurs](/guide/computers#restore-points) |
| Zip « Télécharger tous les fichiers » | 1 Go (`~/workspace`) | Les dossiers plus gros ne peuvent pas être zippés en un seul téléchargement | Non (fixe) | [Ordinateurs](/guide/computers#manage-a-computer) |
| Délai d'une commande ou d'une question du compagnon local | 10 minutes d'attente de votre réponse | La question expire et est considérée comme refusée | Non (fixe) | [Votre propre ordinateur](/guide/companion) |

## Voix, appels en direct et sonneries des bots

Les propriétaires de serveurs auto-hébergés peuvent modifier les limites d'appel et de sonnerie dans **Console d'administration → Services → Limites d'appel** (ou `GET`/`PUT /v1/admin/call-limits`).

| Limite | Par défaut | Quand elle est atteinte | Modifiable ? | Détails |
| --- | --- | --- | --- | --- |
| Raccrochage d'un appel silencieux | 60 secondes sans parole | L'app raccroche (en pause pendant qu'une tâche tourne ou que l'appel est en attente) | Console d'administration : `silence_seconds` (20 à 900 s) | [Voix](/guide/voice#the-call-screen) |
| Appel en direct le plus long | 60 minutes | Le bot prévient avant la fin, dit au revoir, et l'appel se ferme | Console d'administration : `max_call_minutes` (5 à 240 min) | [Voix](/guide/voice#the-call-screen) |
| Avertissement avant la limite | ~60 secondes avant la limite de durée ou de dépense | Le bot prévient en une courte phrase avant de conclure | Console d'administration : `warning_seconds` (15 à 300 s, au plus la moitié de la durée de l'appel) | [Voix](/guide/voice#the-call-screen) |
| Nettoyage des appels abandonnés | 60 secondes sans signal de vie de l'app | Le serveur met fin à l'appel et règle la facturation (`heartbeat_seconds` 15 s, de 5 à 60 s) | Console d'administration : `abandoned_seconds` (60 à 900 s) | [Voix](/guide/voice#the-call-screen) |
| Appels en direct facturables simultanés par espace de travail | 3 appels ouverts | Le nouvel appel est refusé avec `429 too_many_calls` | Non (fixe) | [Voix](/guide/voice) |
| Réserve au démarrage d'un appel en direct (Casama Cloud) | Au moins 2 minutes de crédits | L'appel est refusé (`out_of_credits`) avant la connexion | Ajouter des crédits ou passer à un forfait supérieur | [Voix](/guide/voice) |
| Délai de sonnerie d'un bot | 45 secondes | Arrête de sonner et envoie une notification d'appel manqué | Non (fixe) | [Voix](/guide/voice#when-a-bot-calls-you) |
| Plafond quotidien de sonneries des bots | 3 sonneries par jour, tous bots confondus | Arrête de sonner, envoie une notification et explique pourquoi au bot. Les sonneries qui n'ont atteint aucun appareil ne comptent pas | Console d'administration : `ring_daily_cap` (0 à 20 ; `0` désactive les sonneries) | [Voix](/guide/voice#when-a-bot-calls-you) |
| Délai entre sonneries par bot | 30 minutes entre deux sonneries | Le même bot attend avant de sonner à nouveau et envoie une notification à la place. Les sonneries qui n'ont atteint aucun appareil ne comptent pas | Console d'administration : `ring_cooldown_minutes` (0 à 1440 min) | [Voix](/guide/voice#when-a-bot-calls-you) |
| Passage des outils vocaux à la discussion | ~12 secondes | Les outils plus longs passent dans la discussion et le bot vous prévient quand c'est prêt | Non (fixe) | [Voix](/guide/voice#the-call-screen) |
| Contexte de l'appel et persona | 1 500 premiers caractères des instructions ; jusqu'à 20 tours précédents (~600 jetons) ; fenêtre glissante en direct d'environ 5 min | Les plus anciens tours en direct sont élagués (8 000 → 3 000 jetons) ; tout reste enregistré dans la discussion | Auto-hébergé : `VOICE_CONTEXT_TRIGGER_TOKENS`, `VOICE_CONTEXT_TARGET_TOKENS` | [Voix](/guide/voice#the-call-screen), [Configuration](/self-hosting/configuration#advanced-settings) |
| Extrait lu à voix haute | 4 000 caractères | Les réponses plus longues sont lues jusqu'à cette limite | Non (fixe) | [Voix](/guide/voice) |

## Quand un appel en direct se termine à cause d'une limite

Contrairement aux exécutions de discussion et de routine (qui s'arrêtent aussitôt avec un code d'échec décrit dans [Quand une exécution atteint une limite](/guide/usage#when-a-run-hits-a-limit)), un appel en direct essaie de se conclure proprement pour ne pas vous couper au milieu d'une phrase.

### Avant le début d'un appel

Sur Casama Cloud (ou tout serveur qui applique facturation et quotas), le démarrage d'un appel vérifie la marge disponible avant d'ouvrir la session. Si une limite est déjà atteinte, l'appel ne démarre pas :

- **Plus de crédits** (`out_of_credits`) : il reste à l'espace de travail moins de 2 minutes de réserve d'appel ; l'app ouvre la feuille des crédits ou des forfaits.
- **Limite quotidienne du forfait** (`cloud_daily_cap`) : l'espace de travail Casama Cloud a atteint son plafond quotidien de dépenses en modèles et en voix (remis à zéro à minuit UTC).
- **Quota mensuel de l'espace de travail** (`quota_exceeded`) : l'espace de travail auto-hébergé a atteint sa limite de dépenses mensuelle.
- **Budget quotidien du bot** (`daily_budget_exceeded`) : le bot a atteint son budget quotidien pour la journée UTC.
- **Trop d'appels ouverts** (`too_many_calls`) : 3 appels facturables sont déjà actifs dans l'espace de travail.

### Pendant l'appel

Sur les appels relayés (Casama Cloud, ou auto-hébergé avec `LIVE_CALL_RELAY=on`), le serveur vérifie le temps restant et la marge toutes les 20 secondes :

1. **Avertissement (~60 secondes restantes) :** le bot reçoit une consigne pour vous dire en une courte phrase que l'appel va bientôt atteindre sa limite.
2. **Au revoir et fermeture propre :** quand la limite est atteinte (ou qu'il reste moins de 20 secondes de marge), le bot dit au revoir en 1 ou 2 phrases, explique pourquoi et précise que tout ce qui a déjà commencé continue dans la discussion. Une fois la lecture terminée (30 secondes au plus), le serveur ferme l'appel proprement (l'app ne se reconnecte pas automatiquement), règle l'utilisation et publie la carte de récapitulatif de l'appel dans la discussion.

| Motif de fin (`end_reason`) | Pourquoi l'appel s'est terminé |
| --- | --- |
| `max_length` | Durée maximale d'appel atteinte (60 minutes par défaut) |
| `credits` | L'espace de travail n'a plus de crédits |
| `daily_cap` | Le forfait Casama Cloud a atteint sa limite de dépenses quotidienne (remise à zéro à minuit UTC) |
| `quota` | L'espace de travail a atteint son quota de dépenses mensuel |
| `bot_budget` | Le bot a atteint son budget quotidien (remis à zéro à minuit UTC) |
| `silent` | Raccrochage d'un appel silencieux (60 s sans parole ni tâche en cours) ou nettoyage d'un appel abandonné (60 s sans signal de vie de l'app) |
| `hung_up` | Vous (ou un autre appel qui l'a remplacé) avez mis fin à l'appel |

Pour les appels connectés directement à Gemini avec votre propre clé Google AI (`LIVE_CALL_RELAY=off`), le serveur n'est pas sur le chemin audio : l'app applique elle-même le raccrochage en cas de silence et la conclusion de l'appel le plus long, et le nettoyage des appels abandonnés du serveur gère les apps déconnectées.

## Notifications, espaces de travail et forfaits Casama Cloud

| Limite | Par défaut | Quand elle est atteinte | Modifiable ? | Détails |
| --- | --- | --- | --- | --- |
| Notifications proactives non urgentes | 5 par bot et par jour (fuseau horaire de la personne ; résumé non compris) | Les notifications normales en plus attendent dans votre boîte de réception jusqu'au prochain résumé du matin | Non (les notifications urgentes et les réponses ne comptent pas) | [Attention](/guide/attention#attention-rules-when-youre-busy) |
| Heures calmes | 22:00 à 07:00 | Les notifications non urgentes et les points réguliers programmés attendent la fin des heures calmes | Oui, dans Réglages ou par bot | [Attention](/guide/attention#set-quiet-hours) |
| Part des points réguliers dans la limite quotidienne (Casama Cloud) | 40 % pour l'ensemble des points réguliers | Les points réguliers s'arrêtent pour la journée afin de garder de la marge pour vos propres discussions | Non (fixe) | [Routines](/guide/routines#check-ins) |
| Codes et liens d'invitation à un espace de travail | Code : 48 heures ; invitation par e-mail : 7 jours ; lien personnalisé : 1, 7, 30 jours ou jamais (1, 5, 25 utilisations ou illimité) | Les invitations expirées sont rejetées ; après 10 tentatives erronées en 10 minutes, la saisie est bloquée | Les admins choisissent l'expiration et le nombre d'utilisations des liens personnalisés | [Espaces de travail](/guide/workspaces#invite-people) |
| Espaces de travail Casama Cloud par personne | Jusqu'à 5 espaces de travail possédés | La création d'un autre espace de travail est bloquée | Non (fixe) | [Utilisation](/guide/usage#plans) |
| Récompenses de parrainage | Jusqu'à 20 amis récompensés (2 $ de crédits chacun) ; code à saisir dans les 7 jours suivant l'inscription | Les invitations en plus ne rapportent pas de crédits | Non (fixe) | [Utilisation](/guide/usage#invite-friends) |
| Quotas des espaces de travail auto-hébergés | Illimité sauf si défini | Bloque les nouveaux bots ou les exécutions au-delà de la dépense mensuelle (`quota_exceeded`) | Console d'administration → **Espaces de travail** → **Modifier les quotas** | [Utilisation](/guide/usage#workspace-quotas) |
| Adresses e-mail des bots | Gratuit 1, Plus 2, Pro 5, Max 15 par espace de travail ; réservations par an : ce nombre plus 3 | La réservation d'une autre adresse est bloquée | Passer à un forfait supérieur, ou en libérer une | [L'adresse e-mail d'un bot](/guide/bot-email) |
| E-mails envoyés par les bots | Gratuit 20, Plus 50, Pro 150, Max 300 par jour ; vers de nouvelles personnes, aucun en Gratuit, puis 10, 30, 100 | L'envoi s'arrête pour la journée. Supprimer des e-mails envoyés ne remet pas le compteur à zéro | Non (fixe) | [L'adresse e-mail d'un bot](/guide/bot-email#writing-to-new-people) |
| Taille de la boîte mail d'un bot | Gratuit 100 Mo, Plus 500 Mo, Pro 1 Go, Max 2 Go par adresse, en comptant l'original de chaque e-mail et ses fichiers | Un avis à 90 % ; une fois pleine, les nouveaux e-mails sont refusés avec « mailbox full » | Supprimer d'anciens e-mails, ou passer à un forfait supérieur | [L'adresse e-mail d'un bot](/guide/bot-email#limits) |
| E-mails d'inconnus conservés | 30 jours | Supprimés automatiquement | Non (fixe) | [L'adresse e-mail d'un bot](/guide/bot-email) |
| L'original d'un e-mail (`.eml`) | 30 jours | Supprimé automatiquement ; le texte et les fichiers restent | Non (fixe) | [L'adresse e-mail d'un bot](/guide/bot-email#storage-and-deleting-mail) |

### Plafonds des forfaits Casama Cloud

| Forfait | Bots | Ordinateurs (en marche en même temps) | Heures d'ordinateur / mois | Limite quotidienne modèles et voix | Personnes | Stockage de la bibliothèque | Serveurs Casama Link |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Gratuit** | 3 | 1 (1) | 5 | $0.25 | 1 | 1 Go | 1 |
| **Plus** | 10 | 2 (1) | 30 | $5 | 1 | 10 Go | 1 |
| **Pro** | Illimité | 5 (2) | 100 | $10 | 3 (+ options payantes) | 50 Go | 3 |
| **Max** | Illimité | 10 (2) | 300 | $25 | 10 (+ options payantes) | 200 Go | 10 |

Consultez [Forfaits et crédits Casama Cloud](/guide/usage#casama-cloud-plans-and-credits) pour toutes les règles des forfaits, les allocations de l'essai et les plafonds de fréquence des points réguliers.

## Voir aussi

- [Utilisation, budgets et forfaits](/guide/usage)
- [Voix et appels](/guide/voice)
- [Ordinateurs](/guide/computers)
- [Agents de code](/guide/coding-agents)
- [Routines et déclencheurs](/guide/routines)
- [Autonomie et approbations](/guide/autonomy)
- [Configuration de l'auto-hébergement](/self-hosting/configuration)
