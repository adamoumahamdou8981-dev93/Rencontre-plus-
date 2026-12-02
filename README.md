# RENCONTRE PLUS — Prototype V4

Version V4 ajoute les fondations du backend :
- schéma PostgreSQL Supabase et politiques RLS de départ ;
- fichier de configuration Flutter par variables de compilation ;
- guide de configuration et exigences de sécurité ;
- écrans Flutter de démonstration de la V3 conservés.

## Lancer le prototype UI
`flutter pub get`
`flutter run`

## Configuration backend (non activée automatiquement)
Voir `backend/SETUP.md` et `backend/schema.sql`.
Le projet Supabase doit être créé par le propriétaire. Il faut ensuite configurer URL et clé anon publique. La connexion réelle n'est pas encore activée dans les écrans.

## Tarifs décidés
- 2 000 F CFA / mois
- 5 000 F CFA / 3 mois
- 15 000 F CFA / an
- 7 jours d'essai, une seule fois par compte après vérification serveur.

## Paiements envisagés
Airtel Money, Wave et Visa via prestataire marchand sécurisé. Le numéro +227 89814261 a été communiqué comme référence de réception mais n'est pas une intégration de paiement vérifiée.

Ce projet n'est pas encore prêt pour une mise en production : il faut déployer le backend, écrire et tester les fonctions serveur, configurer les fournisseurs, faire un audit sécurité et tester l'application Android.
