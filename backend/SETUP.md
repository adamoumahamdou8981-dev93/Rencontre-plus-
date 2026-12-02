
# RENCONTRE PLUS — Configuration du backend

## 1. Objectif

Ce guide explique comment préparer le backend de RENCONTRE PLUS avec Supabase.

## 2. Créer le projet Supabase

1. Ouvrir https://supabase.com
2. Créer un compte personnel.
3. Créer un nouveau projet nommé `rencontre-plus`.
4. Choisir un mot de passe sécurisé pour la base de données.
5. Conserver ce mot de passe dans un endroit sûr.

## 3. Préparer la base de données

1. Ouvrir le projet Supabase.
2. Aller dans SQL Editor.
3. Examiner le fichier `schema.sql` du dépôt GitHub.
4. Vérifier les règles de sécurité et les politiques RLS avant toute exécution.
5. Exécuter le schéma uniquement après validation.

Attention : les données privées des utilisateurs doivent rester protégées. La date de naissance, les messages et les informations de paiement ne doivent pas être publiés.

## 4. Authentification

Prévoir :
- Inscription par e-mail.
- Vérification de l'adresse e-mail.
- Connexion sécurisée.
- Vérification du numéro de téléphone par SMS lorsque le fournisseur SMS sera configuré.
- Contrôle de l'âge minimum de 18 ans.

## 5. Configuration Flutter

L'application utilisera le paquet `supabase_flutter`.

Les paramètres nécessaires sont :
- URL du projet Supabase.
- Clé publique anon ou publishable du projet.

Ne jamais publier la clé service_role, un mot de passe, un code OTP ou une clé secrète.

## 6. Fonctionnalités à connecter

- Création et modification des profils.
- Photos de profil avec stockage sécurisé.
- Recherche et découverte.
- Favoris et correspondances.
- Messagerie privée.
- Blocage et signalement.
- Abonnements Premium.

## 7. Paiements

Les paiements Airtel Money, Wave et Visa nécessitent un prestataire marchand compatible et une vérification serveur.

Ne jamais stocker les numéros complets de carte bancaire ni les codes CVV.

## 8. Sécurité avant lancement

Avant toute mise en production :
- Tester les règles RLS.
- Protéger les données personnelles.
- Vérifier les accès administrateur côté serveur.
- Tester les inscriptions et les connexions.
- Tester les paiements en environnement de test.
- Effectuer un audit de sécurité.

## 9. État du projet

Le backend n'est pas encore déployé ni connecté à l'application.

Les étapes de configuration, d'intégration et de tests restent à effectuer.

