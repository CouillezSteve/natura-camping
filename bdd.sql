
CREATE DATABASE natura;
use natura;
CREATE USER 'natura'@'%' IDENTIFIED BY 'natura';
GRANT SELECT,UPDATE,INSERT,DELETE ON natura.* TO 'natura'@'%';
FLUSH PRIVILEGES;


-- Tables

CREATE TABLE utilisateur (
    id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
    prenom VARCHAR(50) NOT NULL,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    telephone VARCHAR(20),
    date_creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE admin (
    id_admin INT AUTO_INCREMENT PRIMARY KEY,
    prenom VARCHAR(50) NOT NULL,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    date_creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE type_hebergement (
    id_type INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(80) NOT NULL,
    description TEXT,
    capacite_max INT NOT NULL,
    animaux_acceptes BOOLEAN NOT NULL DEFAULT FALSE,
    CHECK (capacite_max > 0)
);


CREATE TABLE hebergement (
    id_hebergement INT AUTO_INCREMENT PRIMARY KEY,
    numero VARCHAR(10) NOT NULL UNIQUE,
    id_type INT NOT NULL,
    CONSTRAINT fk_appartenir FOREIGN KEY (id_type) REFERENCES type_hebergement(id_type)
);


CREATE TABLE tarif (
    id_tarif INT AUTO_INCREMENT PRIMARY KEY,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    prix_nuit DECIMAL(8,2) NOT NULL,
    id_type INT NOT NULL,
    CHECK (date_fin >= date_debut),
    CHECK (prix_nuit >= 0),
    CONSTRAINT fk_tarifer FOREIGN KEY (id_type) REFERENCES type_hebergement(id_type)
); 


CREATE TABLE option_sejour (
    id_option INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(80) NOT NULL,
    prix DECIMAL(8,2) NOT NULL,
    CHECK (prix >= 0)
);


CREATE TABLE code_promo (
    id_code_promo INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(30) NOT NULL UNIQUE,
    pourcentage INT NOT NULL,
    date_fin DATE NOT NULL,
    CHECK (pourcentage BETWEEN 1 AND 100)
);


CREATE TABLE reservation (
    id_reservation INT AUTO_INCREMENT PRIMARY KEY,
    date_arrivee DATE NOT NULL,
    date_depart DATE NOT NULL,
    nb_personnes INT NOT NULL,
    statut ENUM('en_attente', 'confirmee', 'annulee') NOT NULL DEFAULT 'en_attente',
    prix_total DECIMAL(8,2) NOT NULL,
    date_creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_utilisateur INT NOT NULL,
    id_hebergement INT NOT NULL,
    id_code_promo INT,
    CHECK (date_depart > date_arrivee),
    CHECK (nb_personnes >= 1),
    CHECK (prix_total >= 0),
    CONSTRAINT fk_effectuer FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur),
    CONSTRAINT fk_concerner FOREIGN KEY (id_hebergement) REFERENCES hebergement(id_hebergement),
    CONSTRAINT fk_utiliser FOREIGN KEY (id_code_promo) REFERENCES code_promo(id_code_promo)
);


CREATE TABLE paiement (
    id_paiement INT AUTO_INCREMENT PRIMARY KEY,
    montant DECIMAL(8,2) NOT NULL,
    moyen ENUM('stripe', 'paypal') NOT NULL,
    reference VARCHAR(255) NOT NULL,
    statut ENUM('reussi', 'echoue', 'rembourse') NOT NULL,
    date_paiement DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_reservation INT NOT NULL,
    CHECK (montant > 0),
    CONSTRAINT fk_regler FOREIGN KEY (id_reservation) REFERENCES reservation(id_reservation)
);


CREATE TABLE media (
    id_media INT AUTO_INCREMENT PRIMARY KEY,
    type ENUM('photo', 'video_360') NOT NULL DEFAULT 'photo',
    url VARCHAR(255) NOT NULL,
    texte_alternatif VARCHAR(255) NOT NULL,
    categorie VARCHAR(50) NOT NULL,
    id_type INT,
    CONSTRAINT fk_illustrer FOREIGN KEY (id_type) REFERENCES type_hebergement(id_type)
);


CREATE TABLE avis (
    id_avis INT AUTO_INCREMENT PRIMARY KEY,
    note INT NOT NULL,
    commentaire TEXT NOT NULL,
    date_creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_utilisateur INT NOT NULL,
    id_admin INT,
    CHECK (note BETWEEN 1 AND 5),
    CONSTRAINT fk_rediger FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur),
    CONSTRAINT fk_moderer FOREIGN KEY (id_admin) REFERENCES admin(id_admin)
);


CREATE TABLE article (
    id_article INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(150) NOT NULL,
    contenu TEXT NOT NULL,
    categorie ENUM('actualite', 'evenement', 'blog') NOT NULL,
    date_publication DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_admin INT NOT NULL,
    CONSTRAINT fk_publier FOREIGN KEY (id_admin) REFERENCES admin(id_admin)
);


CREATE TABLE message_contact (
    id_message INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    message TEXT NOT NULL,
    date_envoi DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_utilisateur INT,
    id_admin INT,
    CONSTRAINT fk_envoyer FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur),
    CONSTRAINT fk_traiter FOREIGN KEY (id_admin) REFERENCES admin(id_admin)
);


CREATE TABLE produit (
    id_produit INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    categorie VARCHAR(50) NOT NULL,
    unite VARCHAR(20),
    quantite INT NOT NULL DEFAULT 0,
    seuil_alerte INT NOT NULL DEFAULT 0,
    id_admin INT,
    CHECK (quantite >= 0),
    CHECK (seuil_alerte >= 0),
    CONSTRAINT fk_modifier FOREIGN KEY (id_admin) REFERENCES admin(id_admin)
);


CREATE TABLE employe (
    id_employe INT AUTO_INCREMENT PRIMARY KEY,
    prenom VARCHAR(50) NOT NULL,
    nom VARCHAR(50) NOT NULL,
    poste VARCHAR(80) NOT NULL
);

CREATE TABLE planning (
    id_planning INT AUTO_INCREMENT PRIMARY KEY,
    debut DATETIME NOT NULL,
    fin DATETIME NOT NULL,
    mission VARCHAR(150),
    id_admin INT NOT NULL,
    id_employe INT NOT NULL,
    CHECK (fin > debut),
    CONSTRAINT fk_planifier FOREIGN KEY (id_admin) REFERENCES admin(id_admin),
    CONSTRAINT fk_travailler FOREIGN KEY (id_employe) REFERENCES employe(id_employe)
);


CREATE TABLE choisir (
    id_reservation INT NOT NULL,
    id_option INT NOT NULL,
    quantite INT NOT NULL DEFAULT 1,
    PRIMARY KEY (id_reservation, id_option),
    CHECK (quantite >= 1),
    CONSTRAINT fk_choisir_reservation FOREIGN KEY (id_reservation) REFERENCES reservation(id_reservation) ON DELETE CASCADE,
    CONSTRAINT fk_choisir_option FOREIGN KEY (id_option) REFERENCES option_sejour(id_option)
);

-- Données d'exemples

INSERT INTO utilisateur (prenom, nom, email, mot_de_passe, telephone) VALUES
('Camille', 'Durand', 'camille.durand@exemple.fr', '$2b$10$FAUX_HACHAGE_A_REMPLACER_000000000000000000000001', '0600000001'),
('Lucas', 'Martin', 'lucas.martin@exemple.fr', '$2b$10$FAUX_HACHAGE_A_REMPLACER_000000000000000000000002', NULL);

INSERT INTO admin (prenom, nom, email, mot_de_passe) VALUES
('Sophie', 'Leroy', 'direction@natura-camping.exemple', '$2b$10$FAUX_HACHAGE_A_REMPLACER_000000000000000000000003');

INSERT INTO type_hebergement (nom, description, capacite_max, animaux_acceptes) VALUES
('Emplacement nature', 'Emplacement ombragé de 100 m² avec électricité', 6, TRUE),
('Mobil-home confort', 'Mobil-home 2 chambres avec terrasse', 4, FALSE),
('Chalet premium', 'Chalet 3 chambres avec spa privatif', 6, FALSE);

INSERT INTO hebergement (numero, id_type) VALUES
('E01', 1), ('E02', 1), ('M01', 2), ('M02', 2), ('C01', 3);

INSERT INTO tarif (date_debut, date_fin, prix_nuit, id_type) VALUES
('2027-04-01', '2027-06-30', 30.00, 1),
('2027-07-01', '2027-08-31', 48.00, 1),
('2027-04-01', '2027-06-30', 70.00, 2),
('2027-07-01', '2027-08-31', 120.00, 2),
('2027-04-01', '2027-06-30', 130.00, 3),
('2027-07-01', '2027-08-31', 210.00, 3);

INSERT INTO option_sejour (nom, prix) VALUES
('Animal de compagnie', 25.00),
('Location de vélos', 40.00),
('Petit-déjeuner du terroir', 12.00);

INSERT INTO code_promo (code, pourcentage, date_fin) VALUES
('ETE10', 10, '2027-08-31'),
('PRINTEMPS15', 15, '2027-06-30');

INSERT INTO reservation (date_arrivee, date_depart, nb_personnes, statut, prix_total, id_utilisateur, id_hebergement, id_code_promo) VALUES
('2027-07-10', '2027-07-17', 4, 'confirmee', 871.20, 1, 3, 1),
('2027-05-02', '2027-05-05', 2, 'en_attente', 90.00, 2, 1, NULL);

INSERT INTO choisir (id_reservation, id_option, quantite) VALUES
(1, 2, 2),
(1, 3, 4);

INSERT INTO paiement (montant, moyen, reference, statut, id_reservation) VALUES
(871.20, 'stripe', 'pi_EXEMPLE_0001', 'reussi', 1);

INSERT INTO media (type, url, texte_alternatif, categorie, id_type) VALUES
('photo', '/images/mobil-home-1.jpg', 'Mobil-home confort et sa terrasse', 'hebergements', 2),
('photo', '/images/piscine.jpg', 'Piscine chauffée du camping', 'installations', NULL),
('video_360', '/videos/visite-camping-360.mp4', 'Visite à 360° du camping', 'visite', NULL);

INSERT INTO avis (note, commentaire, id_utilisateur, id_admin) VALUES
(5, 'Séjour parfait, personnel adorable !', 1, 1),
(3, 'Très bien mais un peu bruyant le soir.', 2, NULL);

INSERT INTO article (titre, contenu, categorie, id_admin) VALUES
('Ouverture de la saison 2027', 'Le camping ouvre ses portes le 1er avril.', 'actualite', 1),
('Top 5 des balades autour du camping', 'Nos itinéraires préférés à faire à pied ou à vélo.', 'blog', 1);

INSERT INTO message_contact (nom, email, message, id_utilisateur, id_admin) VALUES
('Camille Durand', 'camille.durand@exemple.fr', 'Pouvez-vous garder un emplacement près de la piscine ?', 1, 1),
('Visiteur anonyme', 'visiteur@exemple.fr', 'Avez-vous de la place en août ?', NULL, NULL);

INSERT INTO produit (nom, categorie, unite, quantite, seuil_alerte, id_admin) VALUES
('Bouteille de gaz 13 kg', 'énergie', 'bouteille', 12, 5, 1),
('Papier toilette', 'entretien', 'paquet', 3, 10, NULL);

INSERT INTO employe (prenom, nom, poste) VALUES
('Hugo', 'Bernard', 'Accueil'),
('Inès', 'Petit', 'Ménage et entretien');

INSERT INTO planning (debut, fin, mission, id_employe, id_admin) VALUES
('2027-07-10 08:00:00', '2027-07-10 16:00:00', 'Accueil des arrivées', 1, 1),
('2027-07-10 09:00:00', '2027-07-10 17:00:00', 'Préparation des mobil-homes', 2, 1);
