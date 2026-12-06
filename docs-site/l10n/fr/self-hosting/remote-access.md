# Utiliser votre serveur sur votre téléphone (Casama Link)

Un serveur Casama sur votre propre Mac ou PC ne répond normalement que sur cet ordinateur. Casama Link lui donne une adresse `https://` que votre téléphone peut joindre de n'importe où, sans nom de domaine, sans réglage du routeur et sans port ouvert. Vous vous connectez sur le téléphone en scannant un code, et les notifications arrivent dans les apps Casama de l'App Store et de Google Play.

Cette page vous mène d'un serveur sur votre ordinateur jusqu'à votre téléphone connecté à ce serveur, puis explique ce qui va où, ce que cela coûte et comment le désactiver. Casama Link peut aussi donner à un serveur auto-hébergé les ordinateurs et les crédits de modèles de Casama Cloud ; cette partie est payante et a sa propre page : [Ordinateurs et crédits cloud](/self-hosting/casama-link-cloud).

<ReelEmbed id="i2" />

## Avant de commencer

Il vous faut :

- **Un serveur sur cet ordinateur**, démarré par la mise en place **Exécuter sur ce Mac** de l'app de bureau ou installé avec `--local`. Voir [Installer sur votre ordinateur](/self-hosting/desktop) et [Installer sur un serveur](/self-hosting/server).
- **Votre compte sur ce serveur.** L'accès à distance refuse de s'activer tant que personne ne s'est inscrit, car il ferme les inscriptions et le premier compte appartiendrait sinon à la première personne qui trouve l'adresse.
- **Un compte Casama Cloud gratuit** sur lequel vous êtes propriétaire ou admin d'un espace de travail. Vous pouvez en créer un au moment d'approuver l'association : voir [S'inscrire](/guide/getting-an-invite).
- **Le port sortant 7844, en TCP et UDP.** Le conteneur `connector` l'utilise pour joindre Cloudflare. La plupart des réseaux domestiques l'autorisent. Certains réseaux d'entreprise et VPN, non.
- **Un Casama Cloud qui distribue des adresses.** La CLI et l'app utilisent `https://api.casama.ai`. Si ce cloud ne distribue pas d'adresses, l'association s'arrête avec « This Casama Cloud does not give out addresses. »

Un serveur qui a déjà son propre domaine en `https://` n'a pas besoin d'adresse. Il peut quand même [s'associer uniquement pour les notifications](#link-without-an-address).

## Mise en place

### 1. Activer l'accès à distance

**Dans l'app de bureau**, sur l'ordinateur qui fait tourner le serveur :

1. Ouvrez **Réglages**, puis **Casama Link** (sous Connexions). La ligne n'apparaît que pour le propriétaire de l'instance du serveur.
2. Choisissez **Utiliser sur votre téléphone**.
3. Votre navigateur ouvre la page **Lier un serveur** de Casama Cloud. Connectez-vous si on vous le demande, vérifiez qu'elle affiche le même code que l'app, choisissez l'espace de travail puis **Lier**.
4. L'app passe par **Lier ce serveur**, **Obtenir une adresse**, **Redémarrer le serveur** et **Connecter**. Le redémarrage prend environ une minute.
5. Une fois terminé, l'app affiche un QR code pour votre téléphone.

Le bouton **Utiliser sur votre téléphone** n'apparaît que lorsque l'app est connectée au serveur qu'elle a elle-même installé. Pour un serveur installé autrement, l'écran affiche la commande ci-dessous.

**Dans un terminal**, depuis le dossier d'installation du serveur :

```sh
casama selfhost remote on
```

La commande affiche un code et un lien, et ouvre le lien dans un navigateur. Approuvez-y le code (il est valable 15 minutes). La commande obtient ensuite l'adresse, redémarre la pile avec elle, attend jusqu'à trois minutes le connecteur, puis affiche l'adresse.

| Option            | Rôle                                                                        |
| ----------------- | ----------------------------------------------------------------------------------- |
| `--name <name>`   | Le nom de ce serveur dans Casama Cloud. Par défaut : le nom de la machine.              |
| `--invites`       | Permet aux personnes que vous invitez par e-mail de créer un compte. Voir [Qui peut s'inscrire](#who-can-sign-up). |
| `--no-invites`    | Ferme à nouveau les inscriptions.                                                               |
| `--relink`        | Associe à nouveau même quand le serveur a une clé, par exemple après sa révocation.         |
| `--no-browser`    | Affiche seulement le lien. Pratique en SSH.                                               |
| `--cloud <url>`   | Utilise un autre Casama Cloud (par défaut `CASAMA_CLOUD_URL`, puis `https://api.casama.ai`). |
| `-v`, `--verbose` | Affiche la sortie de l'installateur pendant le redémarrage du serveur.                              |

Vérifiez à tout moment :

```sh
casama selfhost remote status
```

La commande indique si l'adresse répond depuis l'extérieur et, sinon, où ça bloque : l'enregistrement chez Casama Cloud, le connecteur ou l'adresse elle-même.

### 2. Activer la connexion en deux étapes

L'adresse est joignable depuis tout Internet. Activez la connexion en deux étapes pour votre compte dans **Réglages → Connexion en deux étapes**, pour qu'un mot de passe deviné ne suffise pas. L'écran Casama Link vous le rappelle tant que ce n'est pas fait.

### 3. Se connecter sur votre téléphone

1. Installez Casama depuis l'App Store ou Google Play.
2. Scannez le code :
   - avec l'appareil photo du téléphone, puis ouvrez le lien, ou
   - sur l'écran de connexion de l'app, choisissez **Scanner un code depuis votre ordinateur**.
3. L'app demande de **se connecter à** l'adresse de votre serveur. Choisissez **Se connecter**.

Le code contient l'adresse du serveur et un code de connexion à usage unique. Il ne sert qu'une fois, pendant cinq minutes, et afficher un nouveau code annule l'ancien. Quiconque le scanne est connecté en votre nom : ne partagez donc pas de photo de ce code. Chaque fois qu'un code est utilisé, votre compte reçoit un avis « Nouvelle connexion ». Si votre compte a la connexion en deux étapes, le téléphone demande quand même la seconde étape.

Pour afficher de nouveau un code :

- dans l'app : **Réglages → Se connecter sur un autre appareil**, ou **Afficher le code de connexion** sur l'écran Casama Link, ou
- dans un terminal où la CLI est connectée : `casama pair`.

Les deux fonctionnent sur n'importe quel serveur Casama, Casama Cloud compris. Vous pouvez aussi saisir l'adresse à la main : sur l'écran de connexion du téléphone, choisissez **Plus d'options**, puis **Serveur**.

### 4. Garder l'ordinateur éveillé

Les téléphones n'atteignent le serveur que si l'ordinateur est allumé, éveillé et en ligne. Sur un Mac, activez **Garder ce Mac éveillé sur secteur** sur l'écran Casama Link. Le Mac reste alors éveillé tant que Casama est ouvert et que le chargeur est branché. Sur les autres systèmes, modifiez les réglages d'alimentation de l'ordinateur.

## Comment ça marche

```text
Phone ── https ──> Cloudflare edge ── tunnel ──> connector ──> Caddy ──> API, Auth, Pages
                   (*.casama.link)              (your computer, dials out on 7844)

Your server ── check-in every hour, notifications ──> Casama Cloud (control desk only)
```

1. **L'association.** Votre serveur demande un code à Casama Cloud. Un propriétaire ou admin d'espace de travail l'approuve, et le serveur récupère une clé (`kcc_…`) une seule fois. Cette clé peut détenir une adresse et envoyer des notifications. Elle ne peut pas consommer les crédits de l'espace de travail.
2. **L'adresse.** Casama Cloud crée un tunnel Cloudflare pour votre serveur et deux noms sur `casama.link` : `https://<12 random characters>.casama.link` pour l'app, et le même nom suivi de `-p` pour les [pages](/guide/pages) des bots, qui restent sur leur propre origine.
3. **Le connecteur.** Le conteneur `connector` (le `cloudflared` de Cloudflare, en version épinglée) maintient le tunnel ouvert. Il ne fait que des connexions sortantes, et rien sur votre ordinateur n'est publié sur le réseau. L'API récupère le secret du tunnel auprès de Casama Cloud et le transmet au connecteur via un volume Docker privé.
4. **Le trafic de votre téléphone** va vers la périphérie de Cloudflare, puis descend le tunnel jusqu'à votre ordinateur. Il ne passe jamais par les serveurs de Casama.
5. **Les signes de vie.** Toutes les heures, le serveur signale sa présence à Casama Cloud. Si le tunnel Cloudflare a été recréé, le serveur récupère le nouveau secret. Si le connecteur reste déconnecté cinq minutes, le serveur redemande le tunnel. Perdre le contact avec Casama Cloud ne fait jamais tomber une adresse qui fonctionne : le secret enregistré maintient le connecteur en marche.
6. **L'app sur l'ordinateur du serveur lui-même** continue d'utiliser l'adresse locale (`CASAMA_LOCAL_URL`, par exemple `http://localhost:8080`). Elle reste connectée et fonctionne sans Internet. Seuls les autres appareils utilisent l'adresse publique.

### Qui peut voir quoi

| Élément                     | Qui peut le voir                                                                                     |
| ------------------------ | -------------------------------------------------------------------------------------------------- |
| Vos conversations, fichiers et appels d'API | Votre serveur, et Cloudflare en transit : le TLS se termine à la périphérie de Cloudflare, comme pour tout site derrière le proxy Cloudflare, et le tunnel vers votre ordinateur est de nouveau chiffré. Les serveurs de Casama ne les transportent ni ne les stockent jamais. |
| Codes de connexion            | Uniquement votre serveur. Le code se trouve dans la partie du lien après `#`, que les navigateurs n'envoient pas à `casama.ai`, et le téléphone l'utilise auprès de votre serveur. Casama Cloud ne peut pas se connecter à votre serveur. |
| Notifications            | Casama Cloud les transmet à Firebase et à Apple, avec leur texte, sauf si **Notifications privées** est activé. Il ne stocke ni le texte ni les jetons des appareils. |
| Vidéo en direct à distance     | Le relais transmet une vidéo qu'il ne peut pas lire : WebRTC la chiffre entre l'ordinateur du bot et votre téléphone. |
| La fiche de votre serveur     | Casama Cloud conserve l'espace de travail auquel il est associé, son nom et son id, son adresse, la plateforme et la version qu'il déclare, et la date de son dernier signe de vie. |

Ce que Casama Cloud peut faire : il gère les tunnels et les noms `casama.link` dans son propre compte Cloudflare ; il peut donc désactiver une adresse ou la rediriger ailleurs. Il ne peut pas lire ce qui passe dans le tunnel. Si vous ne voulez aucun tiers sur le chemin, donnez plutôt au serveur votre propre nom de domaine ou utilisez un réseau privé comme un VPN.

## Qui peut s'inscrire

Activer l'accès à distance définit `DISABLE_SIGNUP=true`, car toute personne qui connaît l'adresse peut atteindre l'écran de connexion. Les personnes qui ont déjà un compte se connectent comme avant ; aux autres, l'app indique « Ce serveur n'accepte pas de nouveaux comptes. »

Pour laisser entrer d'autres personnes, activez **Laisser les personnes invitées s'inscrire** sur l'écran Casama Link (ou lancez `casama selfhost remote on --invites`). Seule une adresse e-mail avec une invitation en attente à un espace de travail de votre serveur peut alors créer un compte. Le hook d'inscription du serveur le vérifie avant la création du compte, et refuse l'inscription si la vérification ne peut pas s'exécuter. Le serveur redémarre pour changer ce réglage.

## Notifications

Les apps de l'App Store et de Google Play n'acceptent que les notifications envoyées avec la clé Firebase de Casama, et, sur iPhone, les sonneries d'appel envoyées avec la clé Apple de Casama. Un serveur associé qui n'a pas sa propre clé Firebase (`FCM_SERVICE_ACCOUNT`) confie donc ses notifications et ses sonneries d'appel à Casama Cloud, qui les transmet.

**Notifications privées** (sur l'écran Casama Link, propriétaire de l'instance uniquement) garde le texte sur votre serveur. Le téléphone affiche alors « Nouvelle activité », les sonneries d'appel affichent « Casama » au lieu du nom du bot, et l'app charge le reste depuis votre serveur quand vous l'ouvrez. Le réglage prend effet en quelques secondes, sans redémarrage.

La progression d'un bot sur l'écran verrouillé (une Activité en direct sur iPhone, ou la notification en direct d'Android) passe par le même chemin, pour rester à jour pendant que l'app est fermée. Avec Notifications privées activé, Casama Cloud reçoit seulement l'information que le bot travaille, a besoin de vous ou a terminé : le téléphone l'affiche avec ses propres mots, sans le nom du bot ni l'étape. Un serveur qui ne peut pas du tout envoyer de push met quand même à jour l'écran verrouillé tant que l'app est ouverte.

Sans association, un serveur auto-hébergé remplit quand même la boîte de réception de l'app ; il ne peut simplement pas envoyer de push aux apps des stores.

## Vue en direct loin de l'ordinateur

La vue en direct du bureau d'un bot est une vidéo qui passe par un relais. Le relais propre à votre serveur n'écoute que sur votre ordinateur, donc :

| Où vous regardez                           | Ce que vous obtenez                                                       |
| ----------------------------------------- | ------------------------------------------------------------------ |
| Sur l'ordinateur qui fait tourner le serveur       | La vidéo en direct, comme toujours. Pas besoin d'Internet.                         |
| Ailleurs, avec un forfait Casama Cloud Plus ou supérieur | La vidéo en direct via le relais de Casama Cloud, et vous pouvez prendre le contrôle. |
| Ailleurs, avec le forfait Gratuit                   | L'écran sous forme de capture environ une fois par seconde.                    |

« Ailleurs » inclut un téléphone sur le même Wi-Fi : il joint lui aussi le serveur par l'adresse publique. Le forfait est celui de l'espace de travail Casama Cloud auquel le serveur est associé. L'écran Casama Link (**Vue en direct à distance**) et `casama selfhost remote status` indiquent lequel s'applique.

Comment le relais est joint : votre téléphone s'y connecte directement. L'ordinateur d'un bot n'a aucune route vers Internet en dehors du proxy de sortie : avec l'accès à distance activé, le conteneur `turn` redirige donc un port de plus (3479, jamais publié) vers ce relais et nulle part ailleurs. Le relais n'accepte que des identifiants de courte durée que votre serveur obtient auprès de Casama Cloud. Ils durent jusqu'à 12 heures, et un serveur peut en demander au plus 24 fois par jour.

## Quand le téléphone ne peut pas joindre le serveur

Si le serveur cesse de répondre pendant que l'app est ouverte, une barre en haut de l'app affiche **Impossible de joindre votre serveur Casama**, ou **Votre serveur est hors ligne** quand Cloudflare a répondu mais pas votre ordinateur (l'ordinateur est en veille, éteint ou sans Internet). L'app vérifie de nouveau toutes les 10 secondes et quand vous la ramenez au premier plan, puis se recharge d'elle-même dès que le serveur répond. **Réessayer** vérifie aussitôt.

## Serveurs par forfait

Un espace de travail Casama Cloud peut associer ce nombre de serveurs en même temps :

| Forfait | Serveurs | Vidéo en direct loin de l'ordinateur |
| ---- | ------- | --------------------------------- |
| Gratuit | 1       | Non (captures d'écran)                  |
| Plus | 1       | Oui                               |
| Pro  | 3       | Oui                               |
| Max  | 10      | Oui                               |

L'adresse, la connexion par QR code et les notifications sont gratuites avec tous les forfaits. Voir [Utilisation, budgets et forfaits](/guide/usage).

## Limites

- Les envois via l'adresse sont limités à 100 Mo chacun, et une réponse doit commencer dans les 100 secondes. Ce sont les limites de Cloudflare.
- L'adresse est aléatoire, mais elle n'est pas secrète. Traitez le serveur comme un serveur public : un bon mot de passe et la connexion en deux étapes.
- Les notifications via Casama Cloud sont plafonnées à 2 000 appareils par heure et par serveur.
- Le tunnel d'un serveur qui ne s'est pas manifesté depuis 14 jours peut être mis de côté. L'adresse reste, et le tunnel revient dans la minute qui suit le redémarrage du serveur.
- Une adresse que vous avez désactivée, ou celle d'un serveur supprimé, garde son nom réservé pendant 90 jours.
- Les adresses utilisées pour de l'hameçonnage ou des logiciels malveillants sont supprimées. Signalez-en une sur [casama.link](https://casama.link/#report) ou à `security@casama.ai`.

## Le désactiver

Dans l'app : **Réglages → Casama Link → Désactiver**. Dans un terminal :

```sh
casama selfhost remote off
```

L'adresse cesse de répondre, le connecteur s'arrête, et le serveur ne répond de nouveau que sur cet ordinateur. Chaque réglage modifié par l'accès à distance reprend sa valeur précédente, inscriptions comprises. Le serveur reste associé : le réactiver lui redonne la même adresse.

Pour dissocier complètement le serveur, retirez-le dans votre espace de travail Casama Cloud : **Réglages → Facturation**, ouvrez **Frais par serveur, serveurs Casama Link et clés**, trouvez-le sous **Serveurs liés** et choisissez **Retirer**. Cela libère sa place sur le forfait, même quand le serveur est hors ligne ou n'existe plus.

## Associer sans adresse

Un serveur sur son propre nom de domaine a déjà une adresse, mais sans clé Firebase à lui, il ne peut pas envoyer de notifications aux apps des stores. Associez-le à Casama Cloud uniquement pour les notifications et les sonneries d'appel :

```sh
casama selfhost remote link
```

La commande affiche un code à approuver, enregistre la clé et redémarre le serveur. Rien ne change quant à qui peut joindre le serveur : pas d'adresse, pas de tunnel, et les inscriptions restent telles quelles. **Notifications privées** fonctionne de la même façon. `remote link` accepte `--name`, `--cloud`, `--relink`, `--no-browser` et `--verbose`.

## Ce qui est défini

`casama selfhost remote on` et l'app de bureau écrivent ces valeurs dans `.env`, puis relancent l'installateur, qui démarre le conteneur `connector` (profil Compose `link`). Vous ne devriez pas avoir à les modifier à la main.

| Nom                     | Ce qu'il contient                                                                 |
| ------------------------ | ----------------------------------------------------------------------------- |
| `CASAMA_REMOTE_ACCESS`   | `on` ou `off`. `on` démarre le connecteur et la redirection vers le relais.             |
| `CASAMA_CLOUD_URL`, `CASAMA_CLOUD_KEY` | Le lien vers Casama Cloud. Une clé d'association détient une adresse et envoie des notifications. Elle ne peut pas dépenser d'argent. |
| `CASAMA_INSTANCE_ID`     | L'id de ce serveur chez Casama Cloud. Le même id récupère la même adresse.      |
| `CASAMA_PUBLIC_URL`, `CASAMA_PAGES_URL` | L'adresse publique, et celle des pages des bots.               |
| `CASAMA_LOCAL_URL`       | L'adresse sur cet ordinateur, que sa propre app continue d'utiliser.                   |
| `DISABLE_SIGNUP`, `SIGNUP_INVITED_ONLY`, `SIGNUP_HOOK_ENABLED`, `SIGNUP_HOOK_URI` | Qui peut créer un compte. Voir [Qui peut s'inscrire](#who-can-sign-up). |
| `TRUSTED_CLIENT_IP_HEADER`, `AUTH_RATE_LIMIT_HEADER` | `cf-connecting-ip`, pour que les limites de débit comptent le véritable appelant. |
| `CASAMA_REMOTE_ACCESS_BEFORE` | Les valeurs d'avant, pour que la désactivation les restaure à l'identique.            |

`casama selfhost up`, `down` et `logs` ajoutent d'eux-mêmes le profil `link` tant que l'accès à distance est activé.

## Dépannage

Commencez par `casama selfhost remote status`, puis consultez [Accès à distance](/self-hosting/troubleshooting#remote-access-casama-link) dans Dépannage. La page suit le chemin de la requête : le téléphone, Cloudflare, le connecteur et Casama Cloud.

## Voir aussi

- [Présentation de Casama Link](/guide/casama-link)
- [Ordinateurs et crédits cloud](/self-hosting/casama-link-cloud)
- [Auto-hébergement](/self-hosting/)
- [Configuration](/self-hosting/configuration#casama-link)
- [Dépannage](/self-hosting/troubleshooting#remote-access-casama-link)
- [CLI](/develop/cli)
