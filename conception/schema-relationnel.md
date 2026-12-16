Boutique (**#objet_id**, DateRayon, DateSortie)

Adherents (**id_adherent**, NomAdherent, PrenomAdherent, TelAdherent, MailAdherent, DateAdhesion, NbDepots)

Atelier (**id_Session**, NomAtelier, DateAtelier, NbPlaces, NbInscrits, NbPresences, )

Benevoles (**id_benevole**, NomBenevole, PrenomBenevole, Compétence(s), DateArrivee)

Objets (**id_objet**, CatObjet, EtatObjet, PoidsObjet)

Depose (type, nbObjets, **#objet**, DateDepose, **depose_id**)

Ventes (**id_facture**, **#id_objet**, DateFacture, PrixVente QtéVente, MontantRemise, ModePaiement) R3 // ne m'a finalement pas servi pour l'exercice //

Reparations (**id**, **#id_objet**, **#id_session**, temps_reparation, reparateur, statut_reparation) R3

Participation (**#id_adherent**, **#id_session**) R3

Recyclage (**id**, type, **#id_objet**)
