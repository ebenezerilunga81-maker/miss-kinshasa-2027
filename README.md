# MISS KINSHASA 2027
Plateforme web de concours et de vote payant, en français.

## Stack
- Node.js 20 / Express
- PostgreSQL
- Frontend responsive
- Intégration prévue : Vodacom M-PESA RDC

## Démarrage
1. Copier .env.example vers .env et renseigner DATABASE_URL.
2. Installer les dépendances : npm install
3. Exécuter schema.sql dans la base PostgreSQL.
4. Lancer : npm start

## Déploiement Render
- Runtime : Node
- Build : npm install
- Start : npm start
- Region suggérée : Frankfurt
- Ajouter DATABASE_URL dans les variables d'environnement.

## Paiements
Les paiements réels restent désactivés tant que le compte marchand Vodacom M-PESA RDC, les identifiants API, les URL de callback et le parcours de vérification officiel ne sont pas fournis et testés. Ne jamais considérer une simple redirection navigateur ou une capture d'écran comme preuve de paiement. Les callbacks devront être authentifiés, la référence fournisseur unique et le traitement idempotent.

## Sécurité
Ne jamais committer les secrets, clés API ou mots de passe dans Git.
