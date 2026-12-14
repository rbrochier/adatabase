Boutique (NomBoutique, #IdObjet, DateRayon)

Adherents (NumAdherent, NomAdherent, PrenomAdherent, TelAdherent, MailAdherent, DateAdhesion, NbDepots)

Atelier (NumSession, NomAtelier, DateAtelier, NbPlaces, NbInscrits, NbPresences #NumAdherent, #IdBenevole)

Benevoles (IdBenevole, NomBenevole, PrenomBenevole, Compétence(s), DateArrivee)

Objets (IdObjet, #NumAdherent CatObjet, EtatObjet, PoidsObjet)

Depose (type, nbObjets, #IdObjet, DateDepose)

Ventes (IdFacture, #IdAdherent, #IdObjet, DateFacture, PrixVente QtéVente, MontantRemise, ModePaiement)

Emploi du Temps (#IdBenevole, #NumSession)

Reparations (#IdObjet, #NumSession, DateDebut, DateFin)

Participation (#NumAdherent, #NumSession)

Collectes (NumCollecte, Type, NbObjets)

Recyclage (type, #idObjet)
