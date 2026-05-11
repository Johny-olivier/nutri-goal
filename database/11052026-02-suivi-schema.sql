USE nutri_goal;

-- SUIVI DE POIDS
CREATE TABLE suivi_poids (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  utilisateur_id  INT NOT NULL,
  poids           DECIMAL(5,2) NOT NULL,
  date_suivi      DATE NOT NULL,
  FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- SUIVI DE CALORIES
CREATE TABLE suivi_calories (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  utilisateur_id  INT NOT NULL,
  calories        INT NOT NULL,
  date_suivi      DATE NOT NULL,
  FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- SUIVI D'ACTIVITES
CREATE TABLE suivi_activites (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  utilisateur_id  INT NOT NULL,
  nom_activite    VARCHAR(100) NOT NULL,
  valeur          VARCHAR(50) NOT NULL,
  date_activite   DATE NOT NULL,
  FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- RAPPELS
CREATE TABLE rappels (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  utilisateur_id  INT NOT NULL,
  message         VARCHAR(255) NOT NULL,
  date_rappel     DATETIME NOT NULL,
  est_lu          BOOLEAN DEFAULT FALSE,
  FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;