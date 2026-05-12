# Nutri Goal

Application de suivi nutritionnel et d'objectifs de santé.

## Description
Nutri Goal est une plateforme permettant aux utilisateurs de définir des objectifs de poids (perdre, maintenir ou gagner du poids) et de recevoir des recommandations personnalisées de régimes et d'activités physiques. L'application gère également un portefeuille virtuel pour l'achat de régimes "Gold" et propose un back-office pour l'administration des données.

## Stack Technique
- **Framework :** CodeIgniter 4 (PHP)
- **Base de données :** MySQL
- **Frontend :** HTML, CSS, JavaScript (Vanilla)

## Structure du Projet
- `app/` : Logique de l'application (Controllers, Models, Views, Config)
- `public/` : Fichiers accessibles publiquement (assets CSS/JS, index.php)
- `database/` : Scripts SQL d'initialisation et données de test
- `docs/` : Documentation et sujets du projet
- `writable/` : Fichiers temporaires, logs et sessions (ignorés par Git)

## Installation
1. Cloner le dépôt
2. Configurer le fichier `.env` avec les accès à la base de données
3. Importer le fichier `database/sql-final.sql` dans MySQL
4. Lancer le serveur avec `php spark serve`
