# Natura Camping : dictionnaire de données

Déduit du front React (`frontend/`) et du cahier des charges. **16 entités, 16 associations, 17 tables.**

**Lecture** : le *code* est le nom de la colonne en base. Les identifiants (`id_...`) sont des entiers auto-incrémentés. Les clés étrangères n'apparaissent pas ici : elles naissent des associations (voir le MLD).

## UTILISATEUR

*Personne ayant un compte client*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_utilisateur | Numéro du compte | Entier |  | Identifiant, numéro automatique |
| prenom | Prénom | Texte | 50 | Obligatoire |
| nom | Nom | Texte | 50 | Obligatoire |
| email | Adresse e-mail (sert à se connecter) | Texte | 150 | Obligatoire, unique |
| mot_de_passe | Mot de passe haché (bcrypt) | Texte | 255 | Obligatoire, jamais stocké en clair |
| telephone | Numéro de téléphone | Texte | 20 | Facultatif |
| date_creation | Date d'inscription | Date/heure |  | Obligatoire, date du jour par défaut |

## ADMIN

*Membre de l'équipe du camping qui accède à l'espace /admin (compte distinct des clients)*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_admin | Numéro du compte administrateur | Entier |  | Identifiant, numéro automatique |
| prenom | Prénom | Texte | 50 | Obligatoire |
| nom | Nom | Texte | 50 | Obligatoire |
| email | Adresse e-mail (sert à se connecter) | Texte | 150 | Obligatoire, unique |
| mot_de_passe | Mot de passe haché (bcrypt) | Texte | 255 | Obligatoire, jamais stocké en clair |
| date_creation | Date de création du compte | Date/heure |  | Obligatoire, date du jour par défaut |

## TYPE_HEBERGEMENT

*Catégorie d'hébergement (emplacement, mobil-home, chalet)*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_type | Numéro du type | Entier |  | Identifiant, numéro automatique |
| nom | Nom du type | Texte | 80 | Obligatoire |
| description | Présentation du type | Texte long |  | Facultatif |
| capacite_max | Nombre maximal de personnes | Entier |  | Obligatoire, supérieur à 0 |
| animaux_acceptes | Animaux autorisés | Booléen |  | Obligatoire, faux par défaut |

## HEBERGEMENT

*Emplacement ou logement précis du camping*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_hebergement | Numéro de l'hébergement | Entier |  | Identifiant, numéro automatique |
| numero | Repère sur le plan (E01, M02...) | Texte | 10 | Obligatoire, unique |

## TARIF

*Prix par nuit d'un type d'hébergement sur une période (saison)*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_tarif | Numéro du tarif | Entier |  | Identifiant, numéro automatique |
| date_debut | Premier jour d'application | Date |  | Obligatoire |
| date_fin | Dernier jour d'application | Date |  | Obligatoire, postérieure ou égale à date_debut |
| prix_nuit | Prix d'une nuit en euros | Décimal | 8,2 | Obligatoire, supérieur ou égal à 0 |

## OPTION_SEJOUR

*Supplément proposé à la réservation (animal, activité)*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_option | Numéro de l'option | Entier |  | Identifiant, numéro automatique |
| nom | Nom de l'option | Texte | 80 | Obligatoire |
| prix | Prix de l'option pour le séjour, en euros | Décimal | 8,2 | Obligatoire, supérieur ou égal à 0 |

## CODE_PROMO

*Code de réduction saisi lors de la réservation*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_code_promo | Numéro du code promo | Entier |  | Identifiant, numéro automatique |
| code | Code à saisir | Texte | 30 | Obligatoire, unique |
| pourcentage | Réduction en pourcentage | Entier |  | Obligatoire, de 1 à 100 |
| date_fin | Dernier jour de validité | Date |  | Obligatoire |

## RESERVATION

*Séjour réservé par un utilisateur*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_reservation | Numéro de la réservation | Entier |  | Identifiant, numéro automatique |
| date_arrivee | Jour d'arrivée | Date |  | Obligatoire |
| date_depart | Jour de départ | Date |  | Obligatoire, postérieure à date_arrivee |
| nb_personnes | Nombre de personnes | Entier |  | Obligatoire, au moins 1, au plus la capacité du type |
| statut | État de la réservation | Texte | 15 | Obligatoire : en_attente, confirmee ou annulee |
| prix_total | Prix final en euros | Décimal | 8,2 | Obligatoire, calculé par l'API puis conservé pour figer le prix |
| date_creation | Date de la demande | Date/heure |  | Obligatoire, date du jour par défaut |

## PAIEMENT

*Transaction effectuée en ligne (aucun numéro de carte n'est stocké)*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_paiement | Numéro du paiement | Entier |  | Identifiant, numéro automatique |
| montant | Somme payée en euros | Décimal | 8,2 | Obligatoire, supérieur à 0 |
| moyen | Prestataire de paiement | Texte | 10 | Obligatoire : stripe ou paypal |
| reference | Identifiant de la transaction chez le prestataire | Texte | 255 | Obligatoire |
| statut | Résultat du paiement | Texte | 15 | Obligatoire : reussi, echoue ou rembourse |
| date_paiement | Date et heure du paiement | Date/heure |  | Obligatoire, date du jour par défaut |

## MEDIA

*Photo ou vidéo 360° de la galerie*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_media | Numéro du média | Entier |  | Identifiant, numéro automatique |
| type | Nature du média | Texte | 10 | Obligatoire : photo ou video_360 |
| url | Adresse du fichier | Texte | 255 | Obligatoire |
| texte_alternatif | Description pour l'accessibilité (attribut alt) | Texte | 255 | Obligatoire |
| categorie | Catégorie de tri de la galerie | Texte | 50 | Obligatoire |

## AVIS

*Témoignage laissé par un client*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_avis | Numéro de l'avis | Entier |  | Identifiant, numéro automatique |
| note | Note sur 5 | Entier |  | Obligatoire, de 1 à 5 |
| commentaire | Texte de l'avis | Texte long |  | Obligatoire |
| date_creation | Date de dépôt | Date/heure |  | Obligatoire, date du jour par défaut |

## ARTICLE

*Actualité, événement ou article de blog*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_article | Numéro de l'article | Entier |  | Identifiant, numéro automatique |
| titre | Titre | Texte | 150 | Obligatoire |
| contenu | Texte de l'article | Texte long |  | Obligatoire |
| categorie | Rubrique | Texte | 15 | Obligatoire : actualite, evenement ou blog |
| date_publication | Date de publication | Date/heure |  | Obligatoire, date du jour par défaut |

## MESSAGE_CONTACT

*Message envoyé par le formulaire de contact*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_message | Numéro du message | Entier |  | Identifiant, numéro automatique |
| nom | Nom de l'expéditeur | Texte | 100 | Obligatoire |
| email | Adresse e-mail de l'expéditeur | Texte | 150 | Obligatoire |
| message | Contenu du message | Texte long |  | Obligatoire |
| date_envoi | Date et heure d'envoi | Date/heure |  | Obligatoire, date du jour par défaut |

## PRODUIT

*Produit en stock géré dans l'espace /admin/stocks (le dernier administrateur qui l'a modifié est conservé)*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_produit | Numéro du produit | Entier |  | Identifiant, numéro automatique |
| nom | Nom du produit | Texte | 100 | Obligatoire, unique |
| categorie | Famille de produit (entretien, énergie, accueil...) | Texte | 50 | Obligatoire |
| unite | Unité de comptage (bouteille, kg, pièce...) | Texte | 20 | Facultatif |
| quantite | Quantité en stock | Entier |  | Obligatoire, supérieur ou égal à 0, 0 par défaut |
| seuil_alerte | Quantité sous laquelle une alerte s'affiche | Entier |  | Obligatoire, supérieur ou égal à 0, 0 par défaut |

## EMPLOYE

*Membre du personnel planifié dans /admin/planning (sans compte de connexion)*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_employe | Numéro de l'employé | Entier |  | Identifiant, numéro automatique |
| prenom | Prénom | Texte | 50 | Obligatoire |
| nom | Nom | Texte | 50 | Obligatoire |
| poste | Fonction (accueil, ménage, entretien...) | Texte | 80 | Obligatoire |

## PLANNING

*Créneau de travail d'un employé, créé par un administrateur*

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| id_planning | Numéro du créneau | Entier |  | Identifiant, numéro automatique |
| debut | Début du créneau | Date/heure |  | Obligatoire |
| fin | Fin du créneau | Date/heure |  | Obligatoire, postérieure à debut |
| mission | Tâche prévue | Texte | 150 | Facultatif |

## Associations

| Association | Entité 1 (min,max) | Entité 2 (min,max) | Lecture |
| --- | --- | --- | --- |
| EFFECTUER | UTILISATEUR (0,n) | RESERVATION (1,1) | Un utilisateur effectue 0 à n réservations ; une réservation est effectuée par un seul utilisateur |
| CONCERNER | RESERVATION (1,1) | HEBERGEMENT (0,n) | Une réservation concerne un seul hébergement ; un hébergement peut être concerné par plusieurs réservations |
| UTILISER | CODE_PROMO (0,n) | RESERVATION (0,1) | Une réservation utilise au plus un code promo ; un code peut servir plusieurs fois |
| REGLER | RESERVATION (0,n) | PAIEMENT (1,1) | Une réservation est réglée par 0 à n paiements ; un paiement règle une seule réservation |
| APPARTENIR | HEBERGEMENT (1,1) | TYPE_HEBERGEMENT (0,n) | Un hébergement appartient à un seul type ; un type regroupe plusieurs hébergements |
| TARIFER | TYPE_HEBERGEMENT (0,n) | TARIF (1,1) | Un tarif concerne un seul type ; un type a plusieurs tarifs selon la saison |
| ILLUSTRER | TYPE_HEBERGEMENT (0,n) | MEDIA (0,1) | Un média illustre au plus un type ; un média sans type est un média général du camping |
| REDIGER | UTILISATEUR (0,n) | AVIS (1,1) | Un utilisateur rédige 0 à n avis ; un avis est rédigé par un seul utilisateur |
| MODERER | ADMIN (0,n) | AVIS (0,1) | Un administrateur modère 0 à n avis ; un avis modéré est affiché sur le site, un avis non modéré reste en attente |
| PUBLIER | ADMIN (0,n) | ARTICLE (1,1) | Un administrateur publie 0 à n articles ; un article est publié par un seul administrateur |
| ENVOYER | UTILISATEUR (0,n) | MESSAGE_CONTACT (0,1) | Un utilisateur envoie 0 à n messages ; un message est envoyé par au plus un utilisateur (aucun pour un visiteur sans compte) |
| TRAITER | ADMIN (0,n) | MESSAGE_CONTACT (0,1) | Un administrateur traite 0 à n messages ; un message est traité par au plus un administrateur, un message non traité reste en attente |
| MODIFIER | ADMIN (0,n) | PRODUIT (0,1) | Un administrateur modifie 0 à n produits ; un produit garde le dernier administrateur qui a modifié son stock (vide tant que personne ne l'a modifié) |
| PLANIFIER | ADMIN (0,n) | PLANNING (1,1) | Un administrateur planifie 0 à n créneaux ; un créneau est créé par un seul administrateur |
| TRAVAILLER | EMPLOYE (0,n) | PLANNING (1,1) | Un employé a 0 à n créneaux ; un créneau est attribué à un seul employé |
| CHOISIR | RESERVATION (0,n) | OPTION_SEJOUR (0,n) | Une réservation comprend 0 à n options ; propriété portée : quantite |

### Propriété portée par CHOISIR

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| quantite | Nombre d'exemplaires de l'option | Entier |  | Obligatoire, au moins 1 |
