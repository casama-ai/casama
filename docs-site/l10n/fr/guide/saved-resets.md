# Recharges en réserve

Une recharge en réserve remet à niveau les crédits inclus de votre espace de travail. L'administrateur de votre serveur peut vous en offrir une après une panne ou en geste commercial. Elle ne peut être ni achetée ni gagnée.

Regardez sous le compteur de crédits dans **Utilisation** ou **Facturation**. Le message indique l'expiration exacte dans votre heure locale. Les propriétaires de l'espace de travail peuvent choisir **Utiliser la recharge** et vérifier le montant rechargé avant de confirmer. Les autres membres de l'espace de travail voient la recharge mais ne peuvent pas l'utiliser.

Une recharge complète l'allocation incluse ; l'utiliser quand le compteur est presque plein rapporte peu de crédits. Elle ne recharge jamais au-delà de ce que la période a réellement accordé, comme le montant réduit d'un essai, et un deuxième espace de travail gratuit qui ne reçoit pas de crédits gratuits n'en reçoit pas non plus avec une recharge. Elle ne touche pas aux crédits achetés. En cas de solde négatif, une partie de la recharge règle d'abord ce qui est dû. Les crédits rechargés expirent à la fin de la période de facturation en cours. Une recharge peut aussi lever le plafond de modèles du jour ou remettre à niveau les heures d'ordinateur du mois quand l'administrateur a inclus ces options. Un plafond quotidien levé s'applique partout : discussions, appels vocaux, Casama Link et points réguliers. Le propriétaire de l'espace de travail ne peut pas annuler la confirmation.

Une campagne en pause, un budget de campagne épuisé, l'allocation de la période de l'espace de travail, ou rien à recharger pour l'instant peuvent rendre une recharge momentanément indisponible ; la ligne sous le compteur indique pourquoi. Son expiration continue de courir. Si plusieurs recharges sont en réserve, la recharge disponible qui expire le plus tôt est utilisée en premier.

## Pour les propriétaires d'instance

Ouvrez **Admin → Recharges**. Activez les recharges en réserve, fixez l'allocation par période et la limite de recharges détenues, puis créez une campagne. Choisissez l'audience, le début et l'expiration, le pourcentage de recharge, un plafond par utilisation facultatif, un budget total facultatif et les notifications d'arrivée et de rappel. Prévisualisez le nombre de destinataires et l'exposition maximale en crédits avant d'enregistrer. Les nouvelles campagnes sont des brouillons ; choisissez **Programmer** pour les lancer.

Les filtres d'audience se combinent. Des listes de forfaits ou d'espaces de travail vides ne restreignent pas ces filtres. La liste des espaces de travail est figée au lancement de la campagne. Les espaces de travail qui détiennent déjà le nombre maximal sont ignorés. Aucune recharge n'est ajoutée à un espace de travail qui s'abonne après le lancement.

Les campagnes en brouillon et programmées sont entièrement modifiables. Après le lancement, l'audience et les réglages de recharge sont figés. Mettre en pause bloque l'utilisation, mais l'expiration continue de courir. Annuler arrête toutes les recharges non utilisées. Seuls les brouillons peuvent être supprimés. Pour modifier l'audience d'une campagne lancée, annulez-la et créez-en une autre.

Tant que les recharges en réserve sont désactivées, rien n'est distribué : une campagne programmée attend et se lance dès qu'elles sont activées (si elle n'a pas expiré), et une recharge ponctuelle est refusée.

Utilisez le champ d'identifiant de l'espace de travail pour offrir une recharge ponctuelle, charger l'historique, reprendre une recharge non utilisée ou annuler la partie non dépensée d'une recharge utilisée. **Copier en CSV** copie tout l'historique d'audit filtré. L'historique est conservé après la suppression d'un brouillon ou d'un espace de travail.

Les développeurs utilisent `scripts/limit-resets.sh METHOD ROUTE [JSON_FILE]` avec `CASAMA_API_URL` et `CASAMA_ACCESS_TOKEN_FILE` pointant vers un fichier de jeton de propriétaire d'instance. Cela utilise la même autorisation et la même piste d'audit que l'app. Ne mettez pas le jeton dans un argument de commande. Le point de terminaison `/v1/admin/limit-resets/events.csv` diffuse tout le journal filtré. Le point de terminaison JSON des événements accepte les filtres `campaign_id`, `org_id` et `limit` pour exporter un historique plus ciblé.

Le [bot d'administration](./workspaces.md#the-admin-bot) du propriétaire de l'instance peut aussi faire tout cela depuis une discussion. Il lit sans demander ; chaque modification attend l'approbation du propriétaire, et une campagne qu'il propose a toujours un budget total.

Les recharges en réserve sont masquées sur les serveurs où la facturation est désactivée.
