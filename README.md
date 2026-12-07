# MISS KINSHASA 2027
Plateforme du concours MISS KINSHASA 2027. Devise : CDF. Paiement prévu : Vodacom M-PESA RDC exclusivement.

## État
Site public déployé sur Render. Espace d'administration ajouté pour gérer les candidates, consulter les statistiques et les transactions. Les votes sont payants uniquement. Les paiements restent désactivés jusqu'à validation du compte marchand et de l'intégration officielle Vodacom RDC.

## Configuration serveur
- DATABASE_URL : base PostgreSQL dédiée.
- ADMIN_USERNAME : identifiant administrateur.
- ADMIN_PASSWORD_HASH : hash bcrypt, jamais de mot de passe en clair.
- JWT_SECRET : secret aléatoire long (32 caractères minimum).

Générer un hash : `node -e "require('bcryptjs').hash(process.argv[1],12).then(console.log)" "VOTRE_MOT_DE_PASSE"`
Exécuter `schema.sql` sur la base dédiée.

## Pages
- / : site public
- /admin.html : espace d'administration
- /api/health : santé technique
- /api/candidates : candidates et votes confirmés
- /api/admin/* : API protégée par jeton

Un retour navigateur ou une capture d'écran n'est jamais une preuve de paiement. Seule une notification serveur Vodacom authentifiée, vérifiée et idempotente pourra confirmer les votes.