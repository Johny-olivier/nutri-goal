USE nutri_goal;

-- ADMINISTRATEURS
CREATE TABLE administrateurs (
  id                INT          PRIMARY KEY AUTO_INCREMENT,
  nom_complet       VARCHAR(100) NOT NULL,
  email             VARCHAR(100) UNIQUE NOT NULL,
  mot_de_passe      VARCHAR(255) NOT NULL,
  role              ENUM('super_admin', 'admin') DEFAULT 'admin',
  actif             BOOLEAN   DEFAULT TRUE,
  derniere_connexion TIMESTAMP NULL DEFAULT NULL,
  date_creation     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  date_modification TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;