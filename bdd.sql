CREATE DATABASE natura;

use natura;

CREATE USER 'natura'@'%' IDENTIFIED BY 'natura';

GRANT SELECT,UPDATE,INSERT,DELETE ON natura.* TO 'natura'@'%';

FLUSH PRIVILEGES;

-- Tables 

CREATE TABLE utilisateur (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    prenom          VARCHAR(50)  NOT NULL,
    nom             VARCHAR(50)  NOT NULL,
    mail           VARCHAR(150) NOT NULL UNIQUE,
    mot_de_passe    VARCHAR(255) NOT NULL,   -- haché avec bcrypt, jamais en clair
    telephone       VARCHAR(20),
    role            ENUM('client', 'admin') NOT NULL DEFAULT 'client',
    date_creation   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE type_hebergement (
    id                INT AUTO_INCREMENT PRIMARY KEY,
    nom               VARCHAR(80) NOT NULL,
    description       TEXT,
    capacite_max      INT NOT NULL,
    animaux_acceptes  BOOLEAN NOT NULL DEFAULT FALSE
);


CREATE TABLE hebergement (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    numero   VARCHAR(10) NOT NULL UNIQUE,
    type_id  INT NOT NULL,
    FOREIGN KEY (type_id) REFERENCES type_hebergement(id)
);


CREATE TABLE tarif (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    type_id     INT NOT NULL,
    date_debut  DATE NOT NULL,
    date_fin    DATE NOT NULL,               -- dernière nuit incluse
    prix_nuit   DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (type_id) REFERENCES type_hebergement(id)
);


CREATE TABLE option_sejour (
    id    INT AUTO_INCREMENT PRIMARY KEY,
    nom   VARCHAR(80) NOT NULL,
    prix  DECIMAL(8,2) NOT NULL              -- prix pour le séjour
);


CREATE TABLE code_promo (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    code         VARCHAR(30) NOT NULL UNIQUE,
    pourcentage  INT NOT NULL,
    date_fin     DATE NOT NULL,
    CHECK (pourcentage BETWEEN 1 AND 100)
);


CREATE TABLE reservation (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    utilisateur_id  INT NOT NULL,
    hebergement_id  INT NOT NULL,
    code_promo_id   INT NULL,                -- facultatif
    date_arrivee    DATE NOT NULL,
    date_depart     DATE NOT NULL,
    nb_personnes    INT NOT NULL,
    statut          ENUM('en_attente', 'confirmee', 'annulee') NOT NULL DEFAULT 'en_attente',
    prix_total      DECIMAL(8,2) NOT NULL,   -- calculé par Node.js
    date_creation   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (date_depart > date_arrivee),
    FOREIGN KEY (utilisateur_id) REFERENCES utilisateur(id),
    FOREIGN KEY (hebergement_id) REFERENCES hebergement(id),
    FOREIGN KEY (code_promo_id)  REFERENCES code_promo(id)
);


CREATE TABLE reservation_option (
    reservation_id  INT NOT NULL,
    option_id       INT NOT NULL,
    quantite        INT NOT NULL DEFAULT 1,
    PRIMARY KEY (reservation_id, option_id),
    FOREIGN KEY (reservation_id) REFERENCES reservation(id) ON DELETE CASCADE,
    FOREIGN KEY (option_id)      REFERENCES option_sejour(id)
);


CREATE TABLE paiement (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id  INT NOT NULL,
    montant         DECIMAL(8,2) NOT NULL,
    moyen           ENUM('stripe', 'paypal') NOT NULL,
    reference       VARCHAR(255) NOT NULL,   -- identifiant donné par Stripe / PayPal
    statut          ENUM('reussi', 'echoue', 'rembourse') NOT NULL,
    date_paiement   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (reservation_id) REFERENCES reservation(id)
);


CREATE TABLE photo (
    id                INT AUTO_INCREMENT PRIMARY KEY,
    type_id           INT NULL,              -- vide : photo générale du camping
    url               VARCHAR(255) NOT NULL,
    texte_alternatif  VARCHAR(255) NOT NULL, -- attribut alt (accessibilité)
    categorie         VARCHAR(50) NOT NULL,
    FOREIGN KEY (type_id) REFERENCES type_hebergement(id)
);


CREATE TABLE avis (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    utilisateur_id  INT NOT NULL,
    note            INT NOT NULL,
    commentaire     TEXT NOT NULL,
    valide          BOOLEAN NOT NULL DEFAULT FALSE,  -- validé par l'admin
    date_creation   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (note BETWEEN 1 AND 5),
    FOREIGN KEY (utilisateur_id) REFERENCES utilisateur(id)
);


CREATE TABLE article (
    id                INT AUTO_INCREMENT PRIMARY KEY,
    titre             VARCHAR(150) NOT NULL,
    contenu           TEXT NOT NULL,
    categorie         ENUM('actualite', 'evenement', 'blog') NOT NULL,
    date_publication  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE message_contact (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nom         VARCHAR(100) NOT NULL,
    email       VARCHAR(150) NOT NULL,
    message     TEXT NOT NULL,
    traite      BOOLEAN NOT NULL DEFAULT FALSE,
    date_envoi  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);


-- Données d'exemple 

INSERT INTO type_hebergement (nom, capacite_max, animaux_acceptes) VALUES
    ('Emplacement', 6, TRUE),
    ('Mobil-home', 6, TRUE),
    ('Lodge', 4, FALSE);

INSERT INTO hebergement (numero, type_id) VALUES
    ('E01', 1), ('E02', 1), ('M01', 2), ('M02', 2), ('L01', 3);

INSERT INTO tarif (type_id, date_debut, date_fin, prix_nuit) VALUES
    (1, '2027-04-01', '2027-06-30', 22), (1, '2027-07-01', '2027-08-31', 35),
    (2, '2027-04-01', '2027-06-30', 75), (2, '2027-07-01', '2027-08-31', 120),
    (3, '2027-04-01', '2027-06-30', 110), (3, '2027-07-01', '2027-08-31', 180);

INSERT INTO option_sejour (nom, prix) VALUES
    ('Animal', 20), ('Location de vélo', 40), ('Sortie kayak', 25);

INSERT INTO code_promo (code, pourcentage, date_fin) VALUES
    ('BIENVENUE10', 10, '2027-12-31');


INSERT INTO utilisateur (prenom, nom, email, mot_de_passe) VALUES
    ('Camille', 'Test', 'camille@example.test', 'a_remplacer');

INSERT INTO reservation
    (utilisateur_id, hebergement_id, date_arrivee, date_depart, nb_personnes, statut, prix_total)
VALUES
    (1, 3, '2027-07-10', '2027-07-17', 4, 'confirmee', 840);
