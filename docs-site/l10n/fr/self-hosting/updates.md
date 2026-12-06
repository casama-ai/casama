# Mises à jour et retour arrière

Une nouvelle version auto-hébergée sort avec les mises à jour serveur de Casama Cloud : un serveur auto-hébergé peut ainsi faire tourner ce que fait tourner Cloud. Une version fixe chaque image par son digest.

## Dans l'app de bureau

L'app vérifie chaque jour s'il existe une nouvelle version. Quand il y en a une, choisissez **Mettre à jour**. Elle :

1. Sauvegarde le serveur.
2. Récupère les nouvelles images.
3. Applique les migrations de la base de données et démarre la nouvelle version.
4. Attend que le serveur indique qu'il est en bonne santé.

Si la vérification de santé échoue, l'app revient aux images que vous utilisiez auparavant.

## Sur un serveur

```sh
casama selfhost update
```

Elle fait la même chose : sauvegarde, récupération, migration, démarrage, vérification de santé, et retour aux images précédentes si la vérification échoue. Vos réglages dans `.env` et vos données sont conservés.

Si vous avez installé à la main et n'utilisez pas la CLI, faites d'abord une sauvegarde, puis décompressez la nouvelle version par-dessus votre dossier d'installation et relancez `./install.sh`. Il conserve `.env`. Cette méthode ne revient pas d'elle-même à l'ancienne version.

Les exécutions survivent au redémarrage. Les exécutions qui attendent une approbation, une clé ou une reprise en main repartent, et le temps passé à attendre ne compte pas dans la limite de durée d'une exécution.

## Après une mise à jour

- Vérifiez le serveur avec `casama selfhost status` et la console d'administration.
- Les ordinateurs adoptent les nouvelles images d'ordinateur, avec leurs fichiers et leurs connexions, la prochaine fois qu'ils se mettent en veille puis se réveillent, ou qu'ils redémarrent.

## Si une mise à jour a été annulée

Votre serveur fait de nouveau tourner la version précédente. Un retour en arrière remet les images précédentes, pas la base de données : les changements de base de données déjà faits par la mise à jour restent. Si la version précédente ne démarre pas avec eux, restaurez la sauvegarde faite avant la mise à jour (ci-dessous). Lisez les journaux, corrigez ce qu'ils signalent et réessayez :

```sh
casama selfhost logs migrate api worker
```

La sauvegarde faite avant la mise à jour reste sur le disque. Pour remettre aussi les données, voir [Restaurer](/self-hosting/operations#restore).

## Versions

Une version ressemble à `2026.11.26-c20edba` : la date et le commit à partir duquel elle a été construite. `images.env`, dans votre dossier d'installation, enregistre celle que vous utilisez, sous `CASAMA_ENGINE_VERSION`. La version la plus récente est indiquée sur `https://github.com/casama-ai/casama/releases/download/selfhost-latest/manifest.json`.

## Voir aussi

- [Exploitation](/self-hosting/operations)
- [Licences](/self-hosting/licenses)
- [Dépannage](/self-hosting/troubleshooting)
