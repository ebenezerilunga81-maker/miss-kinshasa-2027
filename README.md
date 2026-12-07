# MISS KINSHASA 2027
Plateforme du concours MISS KINSHASA 2027. Devise : CDF. Paiement prévu : Vodacom M-PESA RDC exclusivement.

## État
Site public et espace d'administration en cours de déploiement sur Render. L'administration permet de gérer les candidates, consulter les statistiques et les transactions. Les paiements restent désactivés jusqu'à validation du compte marchand et de l'intégration officielle Vodacom RDC.

## Configuration serveur
- DATABASE_URL : base PostgreSQL dédiée.
- ADMIN_USERNAME : identifiant administrateur.
- ADMIN_PASSWORD : mot de passe fort administrateur (le serveur le transforme en hash bcrypt au démarrage), ou ADMIN_PASSWORD_HASH déjà calculé.
- JWT_SECRET : secret aléatoire long (32 caractères minimum).

## Pages
- / : site public
- /admin.html : espace d'administration
- /api/health : santé technique
- /api/candidates : candidates et votes confirmés
- /api/admin/* : API protégée par jeton

Un retour navigateur ou une capture d'écran n'est jamais une preuve de paiement. Seule une notification serveur Vodacom authentifiée, vérifiée et idempotente pourra confirmer les votes.