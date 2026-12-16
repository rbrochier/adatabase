CREATE TYPE type_depose AS ENUM ('À Domicile', 'Sur Place');

CREATE TYPE type_recyclage AS ENUM ('Pièces Détachées', 'Dechetterie');

CREATE TYPE mode_paiement AS ENUM ('Espèces', 'Carte Bancaire', 'Chèque');

CREATE TYPE cat_objet AS ENUM (
    'mobilier',
    'électroménager',
    'livres',
    'vaisselle',
    'textile',
    'jouets',
    'bricolage'
);

CREATE TYPE etat_objet AS ENUM ('bon état', 'à réparer', 'hors service');

CREATE TYPE statut_reparation AS ENUM ('Réussie', 'Echouée');

CREATE TYPE competence_benevole AS ENUM (
    'couture',
    'électricité',
    'menuiserie',
    'informatique',
    'vente',
    'administratif',
    'lutherie'
);
CREATE TABLE
    adherent (
        id_adherent INTEGER PRIMARY KEY,
        nom_adherent VARCHAR(50) NOT NULL,
        prenom_adherent VARCHAR(50) NOT NULL,
        tel_adherent VARCHAR(10) NOT NULL,
        mail_adherent VARCHAR(50) NOT NULL,
        date_adhesion DATE NOT NULL,
        nb_depots NUMERIC NOT NULL
    );

CREATE TABLE
    benevole (
        id_benevole INTEGER PRIMARY KEY,
        nom_benevole VARCHAR(50) NOT NULL,
        prenom_benevole VARCHAR(50) NOT NULL,
        tel_benevole VARCHAR(10) NOT NULL,
        mail_benevole VARCHAR(50) NOT NULL UNIQUE,
        competences competence_benevole NOT NULL,
        date_arrivee DATE NOT NULL
    );

CREATE TABLE
    depose (
        id INTEGER PRIMARY KEY,
        type type_depose NOT NULL,
        adherent_id INTEGER NOT NULL REFERENCES adherent (id_adherent),
        nb_objets INTEGER NOT NULL,
        date_depose DATE NOT NULL
    );

CREATE TABLE
    atelier (
        id_session INTEGER PRIMARY KEY,
        nom_atelier VARCHAR(50) NOT NULL,
        id_benevole INTEGER NOT NULL REFERENCES benevole (id_benevole),
        date_atelier DATE NOT NULL,
        duree_atelier INTERVAL NOT NULL,
        nb_places NUMERIC NOT NULL,
        nb_inscrits NUMERIC NOT NULL,
        nb_presences NUMERIC NOT NULL
    );

CREATE TABLE
    objet (
        id_objet INTEGER PRIMARY KEY,
        depose_id INTEGER NOT NULL REFERENCES depose (id),
        poids NUMERIC NOT NULL,
        etat etat_objet,
        categorie cat_objet
    );

CREATE TABLE
    reparation (
        id INTEGER PRIMARY KEY,
        objet_id INTEGER NOT NULL REFERENCES objet (id_objet),
        session_id INTEGER NOT NULL REFERENCES atelier (id_session),
        statut statut_reparation NOT NULL,
        temps_reparation NUMERIC NOT NULL
    );

CREATE TABLE
    boutique (
        id INTEGER PRIMARY KEY,
        objet_id INTEGER NOT NULL REFERENCES objet (id_objet),
        date_rayon DATE NOT NULL, 
        date_sortie DATE NOT NULL
    );

CREATE TABLE
    vente (
        id_facture INTEGER PRIMARY KEY,
        objet_id INTEGER NOT NULL REFERENCES objet (id_objet),
        prix_vente NUMERIC NOT NULL,
        date_vente TIMESTAMP NOT NULL,
        qte_vente INTEGER NOT NULL,
        montant_remise NUMERIC,
        reglement mode_paiement NOT NULL
    );

CREATE TABLE
    participation (
        adherent_id INTEGER NOT NULL REFERENCES adherent (id_adherent),
        session_id INTEGER NOT NULL REFERENCES atelier (id_session),
        present BOOLEAN NOT NULL,
        UNIQUE (adherent_id, session_id)
    );

CREATE TABLE
    recyclage (
        id INTEGER PRIMARY KEY,
        type type_recyclage NOT NULL,
        objet_id INTEGER NOT NULL REFERENCES objet (id_objet)
    );