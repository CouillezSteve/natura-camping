MLD textuel



Notation : la **clé primaire est en gras** et chaque clé étrangère est précédée de **#**. Les 12 entités deviennent 12 relations et l'association CHOISIR, de type plusieurs-à-plusieurs, devient une 13e relation.



• UTILISATEUR (**id_utilisateur**, prenom, nom, email, mot_de_passe, telephone, role, date_creation)



• TYPE_HEBERGEMENT **(id_type**, nom, description, capacite_max, animaux_acceptes)



• HEBERGEMENT (**id_hebergement**, numero, **#id_type**)



• TARIF (**id_tarif**, date_debut, date_fin, prix_nuit, #id_type)



• OPTION_SEJOUR (**id_option**, nom, prix)



• CODE_PROMO (**id_code_promo**, code, pourcentage, date_fin)



• RESERVATION (**id_reservation**, date_arrivee, date_depart, nb_personnes, statut, prix_total, date_creation, #id_utilisateur, **#id_hebergement**, **#id_code_promo**)



• CHOISIR (#id_reservation, **#id_option**, quantite)



• PAIEMENT (**id_paiement**, montant, moyen, reference, statut, date_paiement, **#id_reservation**)



• PHOTO (**id_photo**, url, texte_alternatif, categorie, **#id_type**)



• AVIS (**id_avis**, note, commentaire, valide, date_creation, **#id_utilisateur**)



• ARTICLE (**id_article**, titre, contenu, categorie, date_publication)



• MESSAGE_CONTACT (**id_message**, nom, email, message, traite, date_envoi)