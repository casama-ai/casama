# Cartes en direct : météo, prix et plus

Demandez à un bot la météo, un prix, un taux de change ou l'heure quelque part, et il répond avec une **carte de données réelles** et une phrase, pas un paragraphe bricolé à partir de résultats de recherche. Chaque carte indique d'où viennent ses chiffres et de quand ils datent, et se met à jour toute seule pendant que vous la regardez.

<figure class="casama-shot"><img class="shot-light" src="/screens/casama-cards-v2-light.webp" alt="A three-day Kyoto plan as a map card with a tab for each day"><img class="shot-dark" src="/screens/casama-cards-v2-dark.webp" alt=""><figcaption>A card in the chat, with its source.</figcaption></figure>

## Ce que les bots affichent sous forme de cartes

<ReelStrip :ids="['a1', 'a11', 'a9', 'a7']" />

| Demandez | Vous obtenez |
|---|---|
| La météo maintenant, aujourd'hui, demain, un jour de la semaine ou la semaine | Une carte météo avec le ciel tel qu'il est, les prochaines heures, le risque de pluie, le vent, les UV et le coucher du soleil ; passez de Maintenant à Aujourd'hui, Demain et 7 jours |
| La qualité de l'air, le lever et le coucher du soleil, la lune | La qualité de l'air avec son niveau et ses polluants ; une carte soleil et lune avec l'heure dorée et la phase de la lune |
| Alertes météo (États-Unis) | Les alertes en vigueur, avec la conduite à tenir |
| Une action, un indice ou une crypto (AAPL, PSEi, Bitcoin) | Une carte de prix avec un graphique à parcourir du doigt, des périodes de 1 jour à 5 ans, les fourchettes du jour et de l'année ; plusieurs à la fois forment une liste de suivi |
| Les plus fortes variations, le marché du jour | Plus fortes hausses, plus fortes baisses et plus actifs ; grands indices, or, pétrole et bitcoin |
| Change de devises (USD en PHP) | Un convertisseur où saisir et inverser les montants, avec la tendance sur 30 jours |
| L'heure ailleurs, ou une heure de réunion sur plusieurs fuseaux | Une horloge mondiale qui continue de tourner |
| Jours fériés | Les prochains, avec les week-ends prolongés signalés |
| Séismes, typhons et tempêtes | Une carte et une liste, du plus proche au plus éloigné |
| Un mot, une personne, un lieu ou une chose | Une carte de dictionnaire (avec la prononciation) ou un résumé encyclopédique |
| Un livre | Sa couverture, son auteur, son année et sa note |
| Prix des vols à des dates précises (« vol le moins cher Manille-Tokyo du 12 au 19 mars ») | Une carte de tarifs avec de vrais prix, compagnies, horaires et escales ; une bande des jours autour de votre date ; tri et filtres (moins cher, plus rapide, direct, moment de la journée, compagnie, bagage inclus) ; touchez un tarif pour voir chaque vol et chaque escale ; **Réserver** ouvre la page de réservation |
| Le jour le moins cher pour voyager (« quand est-ce le moins cher pour Tokyo en mars ? ») | Un calendrier du mois avec le prix le plus bas de chaque jour, marqué bas, habituel ou élevé ; touchez un jour pour voir ses tarifs |
| Où aller (« où puis-je aller en avion depuis Manille pour moins de 8 000 ₱ en mars ? », « destinations les moins chères au Japon ») | Une carte et une liste des destinations les moins chères, un tarif par ville ; touchez une destination pour voir ses dates |
| Une option en détail (« parle-moi de la deuxième ») | Chaque vol, les escales entre eux, les bagages et tout ce qui mérite un second regard |
| Réserver maintenant ou attendre (« est-ce un bon prix pour Manille-Tokyo en mars ? ») | Une carte de tendance des prix : le tarif le plus bas actuel, la fourchette habituelle de Google Flights pour ce trajet avec la position du prix du jour, et l'évolution du prix. Elle compte comme une recherche Google Flights |
| Vos suivis de prix (« où en sont mes suivis de prix ? ») | Chaque voyage, hôtel ou produit suivi avec son prix actuel, son évolution, son prix cible et sa date de fin |
| Hébergements (« hôtels à Shinjuku du 12 au 15 mars à moins de 8 000 ₱ ») | Une carte d'hébergements avec de vrais prix issus de nombreux sites de réservation : photo, étoiles, note des clients, distance, le site le moins cher et ses conditions ; tri et filtres (moins cher, mieux noté, plus proche, annulation gratuite, petit-déjeuner), une carte avec des repères de prix, et comparaison de quatre hôtels côte à côte au maximum |
| Un hôtel (« combien coûte l'Hotel Gracery du 12 au 15 mars ? », « parle-moi du deuxième ») | Le prix de chaque site de réservation avec ses conditions (annulation gratuite, petit-déjeuner, paiement à l'hôtel), les équipements et une carte. Demandez des photos, des avis ou ce qu'il y a autour, et la page Google de l'hôtel est ajoutée, ce qui compte comme une recherche Google |
| Quand partir (« quand Tokyo est-elle la moins chère ? ») | Les prix des hôtels par mois pour les 3, 4 et 5 étoiles, avec le mois le moins cher signalé. Une prévision, pas des prix en direct |
| Des achats (« écouteurs sans fil à moins de 2 000 ₱ ») | Une carte de produits issus des magasins de votre pays : photo, prix, éventuelle remise, note et magasin ; tri et filtre par magasin ; comparaison de quatre produits au maximum |
| Où c'est le moins cher (« où le troisième est-il le moins cher ? ») | Un produit avec son prix, ses frais de livraison et le total dans chaque magasin, du moins cher au plus cher, avec ce que c'est et ce qu'en disent les acheteurs |
| Réserver un hébergement ou acheter quelque chose (« réserve le deuxième », ou **Réserver pour moi** sur la carte d'un hôtel, **Acheter pour moi** sur celle d'un produit) | Avant tout paiement, une carte **Vérifier avant de payer** indique ce que c'est, le vendeur, les dates ou la quantité et le total. Rien n'est payé tant que vous n'avez pas touché **Confirmer** ; **Modifier** ou **Annuler** arrête tout. Le bot effectue ensuite la réservation ou l'achat dans son navigateur |
| Une réservation ou une commande qu'il a passée, ou un e-mail de confirmation qu'il a lu | Une carte **Votre réservation** (site, arrivée et départ, numéro de confirmation à copier, montant payé) ou une carte de commande avec son numéro et son statut : commandée, expédiée, en cours de livraison, livrée |
| Le numéro de suivi d'un colis | Où il se trouve, d'après DHL ou un service de suivi quand le serveur en dispose ; sinon, des boutons **Suivre sur …** vers la page du transporteur, que le bot peut aussi ouvrir dans le navigateur de son ordinateur et lire pour vous |
| Scores et classements (NBA, EPL, LaLiga, F1 et plus) | Les matchs du jour avec les scores en direct, ou le classement |
| Un lien vers une recette, un produit, un film ou un événement | Une carte issue des données de la page elle-même : les vrais ingrédients d'une recette s'ajustent au nombre de portions choisi |

Les bots créent aussi des cartes à partir de ce qu'ils savent ou ont trouvé : recettes, comparaisons, pour et contre, étapes, chronologies, calculatrices de prêt, d'épargne, de pourboire et d'unités, dés et tirages au sort, traductions, contacts, quiz, étiquettes nutritionnelles et comptes à rebours. Celles-ci indiquent **Écrit par le bot ; peut contenir des erreurs** sauf si elles citent leur source.

Demandez un **résumé du matin** ou un **voyage en un coup d'œil** et plusieurs cartes s'assemblent dans une même grille. Votre résumé du matin quotidien commence par l'un d'eux.

Si vous citez un site précis ou demandez au bot d'utiliser votre propre navigateur (par exemple « via Google Flights » ou « ouvre-le dans mon navigateur »), le bot utilise ce que vous avez demandé au lieu de le remplacer par une carte en direct.

## Ce que vous pouvez faire avec une carte

- **Actualiser :** les cartes à l'écran se mettent à jour toutes seules (la météo toutes les demi-heures, les prix toutes les minutes pendant l'ouverture des marchés). Touchez le bouton d'actualisation pour avoir les données les plus récentes tout de suite. Cela n'utilise ni le bot ni vos crédits.
- **Autres vues :** touchez Aujourd'hui, Demain ou 7 jours sur une carte météo, ou de 1J à 5A sur un prix.
- **Menu ⋯ :** épinglez la carte à vos widgets (elle continue de s'y mettre à jour toute seule), copiez-la en texte, partagez-la en image ou signalez des données erronées.

**Les tarifs aériens** viennent d'abord de Kiwi.com, puis de Google Flights quand Kiwi ne trouve rien. Une recherche Kiwi est gratuite. Sur Casama Cloud, une recherche Google Flights qui trouve des tarifs coûte **0,05 $ de crédits** et apparaît dans l'utilisation de la réponse ; chaque forfait en inclut quelques-unes par jour (Gratuit 3, Plus 20, Pro 50, Max 100). Les tarifs sont vérifiés à nouveau sur le site de réservation avant que vous payiez, et Casama ne vend pas de billets.

Naviguer dans une carte de vols n'attend pas le bot. Touchez un autre jour sur la bande d'une carte de tarifs, un jour ou les flèches d'un calendrier, ou une destination sur la carte des destinations, et l'app interroge directement le serveur. C'est gratuit et cela prend environ une seconde. Ces recherches utilisent toujours Kiwi.com, jamais Google Flights. **Ouvrir dans la discussion** dans la feuille demande cette recherche au bot, pour obtenir une carte de tarifs que vous pouvez suivre.

Un calendrier sert pour un aller simple, ou pour un aller-retour d'une durée fixe (« pour 5 nuits ») : le prix de chaque jour correspond à un départ ce jour-là. Les prix d'un calendrier sont conservés jusqu'à 6 heures ; les tarifs du jour lui-même sont à jour.

L'exploration fonctionne pour « n'importe où » (vous pouvez préciser uniquement à l'étranger ou uniquement dans votre pays, et donner un budget) ou pour un seul pays. Les régions comme « Europe » ne sont pas prises en charge.

Un tarif peut comporter des avertissements : **Billets séparés** (compagnies différentes sur un même trajet d'un tarif Kiwi.com, si bien qu'une correspondance manquée peut ne pas être couverte ; demandez « sans billets séparés » pour les exclure), une escale de nuit, un changement d'aéroport, et une escale de moins d'une heure ou de plus de 8 heures.

Quand vous demandez des vols sans dire où ni quand, le bot affiche un court formulaire : lieux avec recherche d'aéroport (ou **Partout**), dates ou **Mois entier**, voyageurs et classe. **Modifier la recherche** sur n'importe quelle carte de vols ouvre le même formulaire prérempli. Vous pouvez aussi demander un budget, uniquement certaines compagnies ou sans elles, un moment de départ, un bagage en soute inclus dans le prix ou une durée de voyage maximale.

Quand Google Flights a répondu, la carte de tarifs affiche aussi l'historique des prix de Google pour le trajet sous forme de petit graphique.

**Les colis** sont recherchés via le service de DHL pour les numéros DHL, ce qui est gratuit. Pour les autres transporteurs, Casama Cloud interroge un service de suivi : une recherche qui trouve le colis coûte **0,02 $ de crédits**, une recherche qui ne trouve rien est gratuite, et redemander dans l'heure ou actualiser la carte ne coûte rien. Chaque forfait inclut quelques recherches payantes par jour (Gratuit 3, Plus 15, Pro 40, Max 80). Quand ce n'est pas disponible, la carte renvoie vers la page de suivi du transporteur.

**Suivre un prix :** touchez **Suivre le prix** sur une carte de tarifs, sur la carte d'un hôtel ou sur celle d'un produit, ou demandez au bot de le suivre. Vous pouvez fixer un prix à attendre, ou laisser vide pour toute baisse importante (10 % ou plus). Casama vérifie le trajet toutes les quelques heures, gratuitement, et vous envoie une notification quand le prix baisse, au plus une fois par jour. Un suivi s'arrête après la date de départ ou au bout de 60 jours ; arrêtez-le plus tôt sur la carte ou dans **Réglages > Cartes**. Les hôtels et les produits sont vérifiés deux fois par jour. Un produit est suivi sur Shopify, ou sur la page de son magasin ; si cette page ne peut pas être lue, la carte indique qu'il ne peut pas être suivi. Un espace de travail peut suivre 10 prix à la fois. La ligne de suivi de la carte et la carte des suivis montrent l'évolution du tarif depuis le début du suivi. Chaque personne ne voit que ses propres suivis, y compris dans une discussion partagée.

Certains liens de réservation peuvent être des liens d'affiliation. Dans ce cas, la carte indique que Casama peut toucher une commission ; le prix que vous payez reste le même.

Les cours boursiers ont environ 15 minutes de retard, et les cartes le précisent. Rien sur une carte n'est un conseil financier, et aucune carte n'achète ni ne vend quoi que ce soit.

## Ville de résidence et unités

Ouvrez **Réglages > Cartes** :

- **Ville de résidence** sert quand vous posez une question sans nommer de lieu (« va-t-il pleuvoir plus tard ? »). Seule une ville est conservée, jamais votre adresse. Sans elle, les bots utilisent la ville principale de votre fuseau horaire.
- **Unités** pour la température, le vent, la pluie et la distance. Tant que vous n'avez pas choisi, elles suivent votre fuseau horaire.
- **Rouge pour la hausse** affiche les hausses de prix en rouge, comme sur les marchés chinois, japonais et coréens.
- **Sources de données** liste les services derrière les cartes, avec leurs mentions.

## Confidentialité

Quand une carte est créée ou actualisée, le service de données ne reçoit que ce qui est recherché : un lieu arrondi à environ un kilomètre, un symbole boursier, une devise, un mot, un voyage (lieux, dates, nombre de voyageurs), un séjour (lieu, dates, personnes) ou ce que vous cherchez à acheter et votre pays. Il ne reçoit jamais votre nom, votre compte ni votre discussion. Consultez [Confidentialité et sécurité](/guide/privacy).

## Auto-hébergement

Les cartes en direct fonctionnent sans clé : la météo, les taux, les cryptos, les séismes, les tempêtes, les jours fériés et les références viennent de services publics gratuits. Les serveurs qui facturent leurs utilisateurs ont besoin de leurs propres clés pour quelques-uns d'entre eux, car certains services gratuits sont réservés à un usage non commercial. Consultez `LIVE_*` dans `.env.example`.

Les tarifs aériens fonctionnent sans clé via le serveur MCP de Kiwi.com. Pour ajouter Google Flights, définissez `LIVE_SERPAPI_KEY` (une clé SerpApi) et gardez `LIVE_SERPAPI_MONTHLY_CAP` sous la limite de votre forfait SerpApi ; `LIVE_FARES=off` désactive les tarifs. Les suivis de prix ne demandent rien de plus ; ils utilisent uniquement Kiwi.com. Pour gagner de l'argent sur les réservations, définissez `LIVE_FARES_AFFILIATE_URL` sur le lien de votre réseau d'affiliation avec `{url}` à l'emplacement de la page de réservation (`LIVE_FARES_AFFILIATE_HOSTS` liste les sites de réservation concernés, par défaut `kiwi.com`). Pour un bouton **Comparer sur Aviasales** sous chaque carte de tarifs, définissez `LIVE_FARES_COMPARE_URL` sur votre lien d'affiliation avec `{url}` à l'emplacement de la page de recherche Aviasales, par exemple un lien Travelpayouts `https://tp.media/r?marker=…&trs=…&p=4114&u={url}`.

Les prix des hôtels fonctionnent sans clé via le serveur MCP de trivago, et les prix des produits via le catalogue de Shopify. Avec `LIVE_SERPAPI_KEY` défini, Google Hotels répond quand trivago ne peut pas, et Google Shopping répond en premier aux recherches de produits (c'est la seule source qui couvre tous les magasins d'un pays) ; chaque recherche Google compte dans `LIVE_SERPAPI_MONTHLY_CAP` et, sur les serveurs qui facturent, coûte des crédits à l'espace de travail comme une recherche Google Flights. `LIVE_STAYS=off` et `LIVE_PRODUCTS=off` les désactivent ; `LIVE_STAYS_ORDER` et `LIVE_PRODUCTS_ORDER` fixent l'ordre (`trivago`, `google`, `shopify`). Shopify demande qui l'appelle : `LIVE_SHOPIFY_PROFILE_URL` désigne un fichier public qui le précise (celui de Casama par défaut). Les suivis de prix des hôtels et des produits n'utilisent que les sources gratuites. Pour gagner de l'argent sur les liens, définissez `LIVE_STAYS_COMPARE_URL` (un lien **Comparer sur Booking.com**, un lien d'affiliation avec `{url}`) ou `LIVE_PRODUCTS_AFFILIATE` (liens de magasins par hôte, en JSON) ; les cartes qui en ont un l'indiquent.

Le calendrier, la carte des destinations, la bande de jours et les touchers sur ces éléments ont besoin de Kiwi.com (par défaut). Un serveur réglé sur `LIVE_FARES_ORDER=serpapi` ne garde que la carte de tarifs et ses détails. Rien de nouveau à configurer.

Le suivi de colis fonctionne sans clé : la carte renvoie vers la page de suivi du transporteur. Pour un statut en direct, définissez `LIVE_DHL_KEY` (l'API Shipment Tracking gratuite de DHL sur developer.dhl.com, 250 appels par jour, pour les numéros DHL), `LIVE_SHIP24_KEY` (Ship24, tout transporteur ; son offre gratuite est de 100 appels par mois, gardez donc `LIVE_SHIP24_MONTHLY_CAP` sous la limite de votre offre) ou `LIVE_17TRACK_KEY` (17TRACK, payant, tout transporteur). Les bots peuvent aussi proposer le serveur MCP de suivi gratuit d'AfterShip pour un usage personnel.
