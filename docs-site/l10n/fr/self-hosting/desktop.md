# Installer sur votre ordinateur

L'app de bureau Casama peut faire tourner un serveur sur votre propre ordinateur en un clic. Pas besoin de terminal. Une licence personnelle est gratuite pour l'usage personnel d'une seule personne ; un usage professionnel nécessite une [licence professionnelle](/self-hosting/licenses).

<ReelEmbed id="i3b" />

## Quelles apps le permettent

| App | Exécuter sur cet ordinateur |
| --- | --- |
| Mac, téléchargée depuis [casama.ai/download](https://casama.ai/download) | Oui |
| App de bureau Windows | Oui |
| App de bureau Linux | Oui |
| Mac App Store | Non |
| iPhone, iPad, Android, web | Non. Elles se connectent à votre serveur, voir [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access) |

## Ce qu'il vous faut

- **Docker.** Docker Desktop sur Mac ou sur Windows (Windows utilise WSL 2), ou Docker avec Compose v2 sous Linux. L'app vous aide à l'installer.
- **Environ 10 Go d'espace disque libre.** Le premier téléchargement fait environ 2,5 Go ; une fois décompressées, les images occupent environ 10 Go. Les fichiers de vos bots prennent davantage de place avec le temps.
- **8 Go de mémoire ou plus.** Comptez environ 2 Go par ordinateur en marche.
- **Un compte Casama**, pour votre licence personnelle gratuite.
- **Un modèle :** votre propre clé de fournisseur, ou un modèle que vous faites tourner vous-même, par exemple dans Ollama.

## Mise en place

1. Ouvrez l'app. Sur l'écran de connexion, choisissez **Exécuter sur ce Mac** (**Exécuter sur cet ordinateur** sous Windows et Linux).
2. **Docker.** L'app cherche Docker. S'il manque, elle vous dirige vers l'installateur. La mise en place reprend dès que Docker tourne.
3. **Serveur.** L'app télécharge la dernière version d'auto-hébergement, écrit les réglages et de nouveaux secrets, récupère les images et démarre le serveur. Le premier démarrage prend quelques minutes.
4. **Licence.** Connectez-vous avec votre compte Casama pour obtenir votre licence personnelle gratuite. Si vous avez une clé professionnelle, saisissez-la à la place.
5. **Compte et modèle.** Créez le compte que vous utiliserez sur ce serveur, puis ajoutez une clé de modèle ou l'adresse d'un modèle local.
6. **Téléphone (facultatif).** Activez [Casama Link](/self-hosting/remote-access) et scannez le code avec votre téléphone.

Le serveur n'écoute que sur cet ordinateur. Si un port dont il a besoin est pris, l'app en choisit un autre.

Sous Linux, si Docker tourne mais que votre utilisateur n'a pas le droit de s'en servir, lancez `sudo usermod -aG docker $USER`, puis déconnectez-vous et reconnectez-vous.

## Le lancer plutôt depuis le terminal

La CLI installe la même version :

```sh
casama selfhost install --local
```

Voir [Installer sur un serveur](/self-hosting/server) pour toutes les étapes.

## Le garder à jour

L'app recherche une nouvelle version chaque jour. **Mettre à jour** fait une sauvegarde, installe la nouvelle version et revient à l'ancienne si la nouvelle ne démarre pas correctement. Voir [Mises à jour et retour en arrière](/self-hosting/updates).

## Voir aussi

- [Auto-hébergement](/self-hosting/)
- [Licences](/self-hosting/licenses)
- [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access)
- [Ce qui est envoyé chez nous](/self-hosting/what-goes-home)
- [Dépannage](/self-hosting/troubleshooting)
