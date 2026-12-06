# Paiements avec approbation

Un bot peut payer un commerçant pour vous, par exemple pour valider une commande sur un site web, avec une carte virtuelle à usage unique que vous approuvez à chaque fois. Les cartes proviennent du compte Stripe Issuing de votre espace de travail, et le bot ne voit jamais le numéro de carte.

## Configurer les paiements

Les propriétaires d'un espace de travail connectent les paiements une seule fois.

1. Dans Stripe, vérifiez que votre compte dispose d'Issuing.
2. Dans Casama, ouvrez **Réglages** → **Réglages de l'espace de travail** → **Paiements**.
3. Saisissez votre **Clé secrète Stripe (avec Issuing)**.
4. Dans Stripe, ajoutez un webhook pointant vers l'adresse affichée sous **Pointez un webhook Stripe ici**, pour les événements `issuing_authorization.request` et `issuing_authorization.created`. Collez son **Secret de signature du webhook** dans Casama.
5. Renseignez les informations du titulaire : **Nom sur les cartes**, e-mail, adresse et pays.
6. Fixez les plafonds (voir ci-dessous), puis touchez **Enregistrer**.

Casama vérifie la clé avant d'enregistrer, stocke la clé et le secret de signature chiffrés, et crée le titulaire dans votre compte Stripe.

## Plafonds de dépenses

| Limite                                 | Par défaut | Ce qu'il plafonne                                  |
| ------------------------------------- | ------- | --------------------------------------------- |
| **Plafond de l'espace de travail par mois (USD)**   | $500    | Les montants approuvés pour tous les bots ce mois-ci   |
| **Plafond par bot et par mois (USD)**     | $200    | Les montants approuvés pour chaque bot ce mois-ci      |

Les plafonds comptent les montants des cartes émises et utilisées pendant le mois calendaire en cours. Une demande qui dépasserait un plafond est refusée avant qu'aucune carte n'existe. La ligne **Paiements** indique le montant dépensé ce mois-ci.

## Comment se passe un paiement

1. Le bot demande à payer, en indiquant le commerçant, le montant, la devise et le motif.
2. Vous recevez une carte d'approbation indiquant le montant et le commerçant, par exemple « pour 89,50 $ ». Approuvez-la ou refusez-la.
3. Quand vous approuvez, Casama émet une carte virtuelle pour ce seul achat.
4. Le bot remplit le formulaire de paiement. Il reçoit des valeurs de substitution, pas les données de la carte, et Casama insère dans la page le vrai numéro, la date d'expiration et le code de sécurité.
5. Quand le commerçant débite la carte, Stripe demande à Casama de l'approuver en temps réel. Casama n'approuve que le bon débit, puis annule la carte.

::: warning Les paiements demandent toujours
Chaque paiement vous est d'abord soumis, quels que soient le niveau d'autonomie du bot, les autorisations « toujours autoriser » ou les règles d'action. Choisir « toujours autoriser » sur une approbation de paiement n'a aucun effet.
:::

## Règles des cartes

Chaque carte est :

- **À usage unique.** Après le premier débit approuvé, la carte est annulée.
- **Limitée au montant plus 5 %**, pour couvrir les taxes ou les petites différences.
- **Limitée à une heure.** Les cartes inutilisées sont annulées automatiquement.
- **Liée au commerçant.** Un débit n'est approuvé que si un mot distinctif du nom du commerçant approuvé apparaît dans le nom du commerçant du débit, que la devise correspond, que le montant reste dans les 5 % et que la carte est encore valide.

Certains achats ne sont jamais autorisés, et aucune règle ne peut assouplir cela. Casama les refuse avant qu'une carte n'existe, d'après le commerçant et le motif :

- Titres, actions et courtiers
- Cryptomonnaies
- Cartes cadeaux et cartes prépayées
- Transferts et virements d'argent
- Apps de paiement utilisées pour payer des particuliers

En dernier rempart, chaque carte bloque aussi ces catégories de commerçants : courtiers en valeurs mobilières, mandats, rechargements de cartes prépayées et de cartes cadeaux, virements, établissements financiers, retraits d'espèces et jeux d'argent.

## Garder les données de carte privées

Le bot ne manipule jamais que des valeurs de substitution. Casama ne les remplace que :

- dans les outils qui acceptent des secrets, comme remplir un formulaire web ou faire une requête HTTP,
- pour la carte émise pour cette même exécution, tant qu'elle est encore valide.

Les valeurs insérées sont effacées des sorties des outils : les données de carte n'atteignent donc jamais le modèle, la chronologie ni les journaux.

## Consulter les paiements

La section **Paiements** des réglages de l'espace de travail liste les cinq cartes les plus récentes, avec le montant, le commerçant, le statut et le motif. Les statuts sont notamment émise, utilisée, refusée, expirée et annulée.

## Limites

- Les paiements ne fonctionnent qu'avec votre propre compte Stripe Issuing. Les cartes émises par Casama sur Casama Cloud ne sont pas proposées.
- Seuls les propriétaires peuvent configurer les paiements et modifier les plafonds.
- Le plafond par bot s'applique à tous les bots. Aucun réglage ne permet encore de donner un plafond différent à un bot.
- Les plafonds mensuels sont fixés en dollars américains et comparés au montant demandé pour chaque carte, sans conversion de devise.
- La connexion à Stripe suit la documentation publique de l'API Stripe et a été testée avec un substitut, pas encore avec un vrai compte Issuing.

## Voir aussi

- [Autonomie et approbations](/guide/autonomy)
- [Apps et connexions](/guide/connections)
- [Utilisation et budgets](/guide/usage)
- [Confidentialité et données](/guide/privacy)
