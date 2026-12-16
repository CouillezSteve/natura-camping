# Natura Camping : MLD textuel

Notation : **gras** = clé primaire, `#` = clé étrangère. Les clés étrangères *facultatives* (peuvent rester vides) sont listées sous le MLD.

## Relations

- UTILISATEUR (**id_utilisateur**, prenom, nom, email, mot_de_passe, telephone, date_creation)
- ADMIN (**id_admin**, prenom, nom, email, mot_de_passe, date_creation)
- TYPE_HEBERGEMENT (**id_type**, nom, description, capacite_max, animaux_acceptes)
- HEBERGEMENT (**id_hebergement**, numero, #id_type)
- TARIF (**id_tarif**, date_debut, date_fin, prix_nuit, #id_type)
- OPTION_SEJOUR (**id_option**, nom, prix)
- CODE_PROMO (**id_code_promo**, code, pourcentage, date_fin)
- RESERVATION (**id_reservation**, date_arrivee, date_depart, nb_personnes, statut, prix_total, date_creation, #id_utilisateur, #id_hebergement, #id_code_promo)
- PAIEMENT (**id_paiement**, montant, moyen, reference, statut, date_paiement, #id_reservation)
- MEDIA (**id_media**, type, url, texte_alternatif, categorie, #id_type)
- AVIS (**id_avis**, note, commentaire, date_creation, #id_utilisateur, #id_admin)
- ARTICLE (**id_article**, titre, contenu, categorie, date_publication, #id_admin)
- MESSAGE_CONTACT (**id_message**, nom, email, message, date_envoi, #id_utilisateur, #id_admin)
- PRODUIT (**id_produit**, nom, categorie, unite, quantite, seuil_alerte, #id_admin)
- EMPLOYE (**id_employe**, prenom, nom, poste)
- PLANNING (**id_planning**, debut, fin, mission, #id_admin, #id_employe)
- CHOISIR (**#id_reservation**, **#id_option**, quantite)

### Clés étrangères facultatives (NULL autorisé)

- RESERVATION.id_code_promo
- MEDIA.id_type
- AVIS.id_admin
- MESSAGE_CONTACT.id_utilisateur
- MESSAGE_CONTACT.id_admin
- PRODUIT.id_admin

## Règles de passage MCD → MLD

| Association | Cardinalités | Traduction en MLD |
| --- | --- | --- |
| EFFECTUER | 0,n – 1,1 | #id_utilisateur ajouté dans RESERVATION |
| CONCERNER | 1,1 – 0,n | #id_hebergement ajouté dans RESERVATION |
| UTILISER | 0,n – 0,1 | #id_code_promo ajouté dans RESERVATION, facultatif (peut rester vide) |
| REGLER | 0,n – 1,1 | #id_reservation ajouté dans PAIEMENT |
| APPARTENIR | 1,1 – 0,n | #id_type ajouté dans HEBERGEMENT |
| TARIFER | 0,n – 1,1 | #id_type ajouté dans TARIF |
| ILLUSTRER | 0,n – 0,1 | #id_type ajouté dans MEDIA, facultatif (peut rester vide) |
| REDIGER | 0,n – 1,1 | #id_utilisateur ajouté dans AVIS |
| MODERER | 0,n – 0,1 | #id_admin ajouté dans AVIS, facultatif (peut rester vide) |
| PUBLIER | 0,n – 1,1 | #id_admin ajouté dans ARTICLE |
| ENVOYER | 0,n – 0,1 | #id_utilisateur ajouté dans MESSAGE_CONTACT, facultatif (peut rester vide) |
| TRAITER | 0,n – 0,1 | #id_admin ajouté dans MESSAGE_CONTACT, facultatif (peut rester vide) |
| MODIFIER | 0,n – 0,1 | #id_admin ajouté dans PRODUIT, facultatif (peut rester vide) |
| PLANIFIER | 0,n – 1,1 | #id_admin ajouté dans PLANNING |
| TRAVAILLER | 0,n – 1,1 | #id_employe ajouté dans PLANNING |
| CHOISIR | 0,n – 0,n | Nouvelle relation CHOISIR : clé primaire composée des deux clés étrangères, plus la propriété quantite |

## Contraintes à faire respecter dans l'API Node (non exprimables en SQL simple)

- Pas de double réservation : refuser si un autre séjour non annulé du même hébergement chevauche les dates (arrivée le jour d'un départ autorisée).
- `nb_personnes` ≤ `capacite_max` du type ; animaux acceptés seulement si `animaux_acceptes`.
- `prix_total` calculé côté serveur : nuits × tarif de la saison + options × quantité, moins le code promo valide.
- Pas de chevauchement de périodes de tarif pour un même type.
- Un avis n'est visible sur le site que si `id_admin` (modérateur) est renseigné.
- À chaque changement de stock, l'API renseigne `produit.id_admin` avec l'administrateur connecté.
- À la création d'un créneau de planning, l'API renseigne `planning.id_admin` avec l'administrateur connecté.
