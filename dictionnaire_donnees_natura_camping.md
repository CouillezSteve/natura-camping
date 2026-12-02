# Dictionnaire de données – Camping 

Base de données du site de réservation : 12 entités, 9 associations.

- Les **identifiants** sont en gras dans la colonne Code.
- Taille : nombre de caractères ; pour un décimal, `8,2` = 8 chiffres dont 2 après la virgule.
- Types : Entier, Décimal, Texte, Texte long, Date, Date/heure, Booléen.

## Entités

### UTILISATEUR

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| **id_utilisateur** | Numéro du compte | Entier |  | Identifiant, numéro automatique |
| prenom | Prénom | Texte | 50 | Obligatoire |
| nom | Nom | Texte | 50 | Obligatoire |
| email | Adresse e-mail (sert à se connecter) | Texte | 150 | Obligatoire, unique |
| mot_de_passe | Mot de passe haché (bcrypt) | Texte | 255 | Obligatoire, jamais stocké en clair |
| telephone | Numéro de téléphone | Texte | 20 | Facultatif |
| role | Rôle sur le site | Texte | 10 | Obligatoire : client ou admin |
| date_creation | Date d'inscription | Date/heure |  | Obligatoire, date du jour par défaut |

### TYPE_HEBERGEMENT

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| **id_type** | Numéro du type | Entier |  | Identifiant, numéro automatique |
| nom | Nom du type | Texte | 80 | Obligatoire |
| description | Présentation du type | Texte long |  | Facultatif |
| capacite_max | Nombre maximal de personnes | Entier |  | Obligatoire, supérieur à 0 |
| animaux_acceptes | Animaux autorisés | Booléen |  | Obligatoire, faux par défaut |

### HEBERGEMENT

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| **id_hebergement** | Numéro de l'hébergement | Entier |  | Identifiant, numéro automatique |
| numero | Repère sur le plan (E01, M02...) | Texte | 10 | Obligatoire, unique |

### TARIF

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| **id_tarif** | Numéro du tarif | Entier |  | Identifiant, numéro automatique |
| date_debut | Premier jour d'application | Date |  | Obligatoire |
| date_fin | Dernier jour d'application | Date |  | Obligatoire, postérieure ou égale à date_debut |
| prix_nuit | Prix d'une nuit en euros | Décimal | 8,2 | Obligatoire, supérieur ou égal à 0 |

### OPTION_SEJOUR

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| **id_option** | Numéro de l'option | Entier |  | Identifiant, numéro automatique |
| nom | Nom de l'option | Texte | 80 | Obligatoire |
| prix | Prix de l'option pour le séjour, en euros | Décimal | 8,2 | Obligatoire, supérieur ou égal à 0 |

### CODE_PROMO

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| **id_code_promo** | Numéro du code promo | Entier |  | Identifiant, numéro automatique |
| code | Code à saisir | Texte | 30 | Obligatoire, unique |
| pourcentage | Réduction en pourcentage | Entier |  | Obligatoire, de 1 à 100 |
| date_fin | Dernier jour de validité | Date |  | Obligatoire |

### RESERVATION

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| **id_reservation** | Numéro de la réservation | Entier |  | Identifiant, numéro automatique |
| date_arrivee | Jour d'arrivée | Date |  | Obligatoire |
| date_depart | Jour de départ | Date |  | Obligatoire, postérieure à date_arrivee |
| nb_personnes | Nombre de personnes | Entier |  | Obligatoire, au moins 1, au plus la capacité du type |
| statut | État de la réservation | Texte | 15 | Obligatoire : en_attente, confirmee ou annulee |
| prix_total | Prix final en euros | Décimal | 8,2 | Obligatoire, calculé par l'API puis conservé pour figer le prix |
| date_creation | Date de la demande | Date/heure |  | Obligatoire, date du jour par défaut |

### PAIEMENT

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| **id_paiement** | Numéro du paiement | Entier |  | Identifiant, numéro automatique |
| montant | Somme payée en euros | Décimal | 8,2 | Obligatoire, supérieur à 0 |
| moyen | Prestataire de paiement | Texte | 10 | Obligatoire : stripe ou paypal |
| reference | Identifiant de la transaction chez le prestataire | Texte | 255 | Obligatoire |
| statut | Résultat du paiement | Texte | 15 | Obligatoire : reussi, echoue ou rembourse |
| date_paiement | Date et heure du paiement | Date/heure |  | Obligatoire, date du jour par défaut |

### PHOTO

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| **id_photo** | Numéro de la photo | Entier |  | Identifiant, numéro automatique |
| url | Adresse de l'image | Texte | 255 | Obligatoire |
| texte_alternatif | Description pour l'accessibilité (attribut alt) | Texte | 255 | Obligatoire |
| categorie | Catégorie de tri de la galerie | Texte | 50 | Obligatoire |

### AVIS

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| **id_avis** | Numéro de l'avis | Entier |  | Identifiant, numéro automatique |
| note | Note sur 5 | Entier |  | Obligatoire, de 1 à 5 |
| commentaire | Texte de l'avis | Texte long |  | Obligatoire |
| valide | Avis validé par un administrateur | Booléen |  | Obligatoire, faux par défaut |
| date_creation | Date de dépôt | Date/heure |  | Obligatoire, date du jour par défaut |

### ARTICLE

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| **id_article** | Numéro de l'article | Entier |  | Identifiant, numéro automatique |
| titre | Titre | Texte | 150 | Obligatoire |
| contenu | Texte de l'article | Texte long |  | Obligatoire |
| categorie | Rubrique | Texte | 15 | Obligatoire : actualite, evenement ou blog |
| date_publication | Date de publication | Date/heure |  | Obligatoire, date du jour par défaut |

### MESSAGE_CONTACT

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| **id_message** | Numéro du message | Entier |  | Identifiant, numéro automatique |
| nom | Nom de l'expéditeur | Texte | 100 | Obligatoire |
| email | Adresse e-mail de l'expéditeur | Texte | 150 | Obligatoire |
| message | Contenu du message | Texte long |  | Obligatoire |
| traite | Message traité par le camping | Booléen |  | Obligatoire, faux par défaut |
| date_envoi | Date et heure d'envoi | Date/heure |  | Obligatoire, date du jour par défaut |

## Associations

| Association | Entités et cardinalités | Lecture |
| --- | --- | --- |
| EFFECTUER | UTILISATEUR (0,n) – RESERVATION (1,1) | Un utilisateur effectue 0 à n réservations ; une réservation est effectuée par un seul utilisateur |
| CONCERNER | RESERVATION (1,1) – HEBERGEMENT (0,n) | Une réservation concerne un seul hébergement ; un hébergement peut être concerné par plusieurs réservations |
| APPARTENIR | HEBERGEMENT (1,1) – TYPE_HEBERGEMENT (0,n) | Un hébergement appartient à un seul type ; un type regroupe plusieurs hébergements |
| TARIFER | TYPE_HEBERGEMENT (0,n) – TARIF (1,1) | Un tarif concerne un seul type ; un type a plusieurs tarifs selon la saison |
| CHOISIR | OPTION_SEJOUR (0,n) – RESERVATION (0,n) | Une réservation comprend 0 à n options ; propriété portée : quantite |
| UTILISER | CODE_PROMO (0,n) – RESERVATION (0,1) | Une réservation utilise au plus un code promo ; un code peut servir plusieurs fois |
| REGLER | RESERVATION (0,n) – PAIEMENT (1,1) | Une réservation est réglée par 0 à n paiements ; un paiement règle une seule réservation |
| REDIGER | UTILISATEUR (0,n) – AVIS (1,1) | Un utilisateur rédige 0 à n avis ; un avis est rédigé par un seul utilisateur |
| ILLUSTRER | TYPE_HEBERGEMENT (0,n) – PHOTO (0,1) | Une photo illustre au plus un type ; une photo sans type est une photo générale du camping |

### CHOISIR : propriété portée

| Code | Désignation | Type | Taille | Règles |
| --- | --- | --- | --- | --- |
| quantite | Nombre d'exemplaires de l'option | Entier |  | Obligatoire, au moins 1 |
