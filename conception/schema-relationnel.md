Boutique (NomBoutique,**#IdObjet**, DateRayon)

Adherents (**NumAdherent**, NomAdherent, PrenomAdherent, TelAdherent, MailAdherent, DateAdhesion, NbDepots)

Atelier (**NumSession**, NomAtelier, DateAtelier, NbPlaces, NbInscrits, NbPresences, #IdBenevole)

Benevoles (**IdBenevole**, NomBenevole, PrenomBenevole, Compétence(s), DateArrivee)

Objets (**IdObjet**, CatObjet, EtatObjet, PoidsObjet)

Depose (type, nbObjets, **#objet**, DateDepose)

Ventes (**IdFacture**, **#IdObjet**, DateFacture, PrixVente QtéVente, MontantRemise, ModePaiement)

Reparations (**#IdObjet**, **#NumSession**, temps_reparation, reparateur)

Participation (**#NumAdherent**, **#NumSession**)

Recyclage (type, **#idObjet**)
