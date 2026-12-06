# Casama Link

<img class="doc-art" src="/art/casama-link.webp" srcset="/art/casama-link-800.webp 800w, /art/casama-link.webp 1600w" sizes="(max-width: 760px) 100vw, 688px" width="1600" height="900" alt="Two lanterns far apart, at a house on a hill and on a boat at sea, joined by one thread of light.">

Casama Link relie un serveur Casama que vous hébergez vous-même à un espace de travail Casama Cloud. Il s'appelait auparavant Casama Connect, et sa partie payante Cloud Connect.

Il comporte deux parties. Vous pouvez utiliser l'une ou l'autre, ou les deux.

| Partie | Ce qu'elle apporte à votre serveur | Coût | Par où commencer |
| --- | --- | --- | --- |
| **Accès à distance** | Une adresse `https://….casama.link` joignable depuis votre téléphone sans nom de domaine ni port ouvert, la connexion en scannant un code, et les notifications dans les apps de l'App Store et de Google Play | Gratuit avec tous les forfaits. La vidéo en direct loin de l'ordinateur est disponible à partir de Plus. | [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access) |
| **Ordinateurs cloud et crédits** | Des ordinateurs de bots qui tournent sur Casama Cloud, et des appels de modèle payés avec les crédits Casama Cloud | Facturé à l'espace de travail cloud | [Ordinateurs cloud et crédits](/self-hosting/casama-link-cloud) |

Casama Link nécessite un compte Casama Cloud. Voir [S'inscrire](/guide/getting-an-invite).

Dans tous les cas, vos bots, discussions, mémoire et fichiers restent sur votre serveur. Casama Cloud garde une trace du serveur relié (son nom, son adresse et la date de son dernier contact) et transmet ce dont la partie utilisée a besoin : les notifications pour l'accès à distance, les commandes d'ordinateur et les appels de modèle pour la partie payante.

<ReelEmbed id="i2" />

## De quoi ai-je besoin ?

- **Mon serveur tourne sur mon Mac ou mon PC, et je veux l'utiliser depuis mon téléphone.** L'accès à distance. Exécutez `casama selfhost remote on`, ou choisissez **Utiliser sur votre téléphone** sous **Réglages → Casama Link** dans l'app de bureau.
- **Mon serveur a son propre nom de domaine, mais les notifications n'arrivent pas dans les apps des boutiques.** Seulement la partie notifications de l'accès à distance : `casama selfhost remote link`. Voir [Relier sans adresse](/self-hosting/remote-access#link-without-an-address).
- **Je ne veux pas héberger d'ordinateurs de bots ni gérer de clés de modèle.** Les ordinateurs cloud et les crédits.
- **La machine de mon serveur ne peut pas faire tourner d'ordinateurs de bots.** Les ordinateurs cloud donnent à ses bots un endroit où s'exécuter. Voir [Ordinateurs cloud et crédits](/self-hosting/casama-link-cloud).

## Clés

Chaque serveur relié détient une clé (`kcc_…`) dans `CASAMA_CLOUD_KEY`. Ce que la clé peut faire dépend de la façon dont elle a été créée :

| Créée par | Peut faire | Dépense des crédits |
| --- | --- | --- |
| La liaison (`casama selfhost remote on` ou `remote link`, ou l'app de bureau) | Détenir une adresse, envoyer des notifications | Non |
| **Nouvelle clé Casama Link** dans l'écran Facturation de Casama Cloud | Ordinateurs cloud, crédits de modèle | Oui |
| L'API (`POST /v1/orgs/{id}/link/keys` avec `scopes`) | N'importe quelle combinaison des quatre | Si elle inclut des ordinateurs ou des modèles |

Les propriétaires et les administrateurs d'un espace de travail voient leurs serveurs reliés et leurs clés dans Casama Cloud sous **Réglages → Facturation**, dans **Frais par serveur, serveurs Casama Link et clés**. Révoquer une clé empêche aussitôt ce serveur de l'utiliser, et supprime son adresse s'il en avait une.

## Voir aussi

- [Utiliser votre serveur sur votre téléphone](/self-hosting/remote-access)
- [Ordinateurs cloud et crédits](/self-hosting/casama-link-cloud)
- [Auto-hébergement](/self-hosting/)
- [Utilisation, budgets et forfaits](/guide/usage)
- [Confidentialité et sécurité](/guide/privacy)
