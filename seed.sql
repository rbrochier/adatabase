INSERT INTO
    adherent (
        id_adherent,
        nom_adherent,
        prenom_adherent,
        tel_adherent,
        mail_adherent,
        date_adhesion,
        nb_depots
    )
VALUES
    (
        1,
        'Brochier',
        'Richard',
        '0600090087',
        'rbrochier@gmail.com',
        '2026-09-28',
        10
    ),
    (
        2,
        'Ewins',
        'Sophie',
        '0700000001',
        'sewins@gmail.com',
        '2026-09-28',
        30
    ),
    (
        3,
        'Marcou',
        'Julien',
        '0766890088',
        'jm@hotmail.com',
        '2023-08-13',
        9
    );

INSERT INTO
    benevole (
        id_benevole,
        nom_benevole,
        prenom_benevole,
        tel_benevole,
        mail_benevole,
        competences,
        date_arrivee
    )
VALUES
    (
        1,
        'Martin',
        'Roland',
        '0178667755',
        'martin-roland@gmail.com',
        'couture',
        '2016-06-12'
    ),
    (
        2,
        'Martin',
        'Martine',
        '0766543655',
        'mmartin@gmail.com',
        'menuiserie',
        '2016-07-11'
    ),
    (
        3,
        'Gonzalez',
        'Juliette',
        '0644367288',
        'jg-gonza@outlook.fr',
        'informatique',
        '2017-01-18'
    );

INSERT INTO
    depose (id, type, adherent_id, nb_objets, date_depose)
VALUES
    (1, 'À Domicile', 3, 2, '2026-08-13'),
    (2, 'Sur Place', 1, 1, '2026-10-03'),
    (3, 'Sur Place', 2, 6, '2026-10-05'),
    (4, 'À Domicile', 3, 2, '2026-11-01'),
    (5, 'Sur Place', 1, 1, '2026-11-03'),
    (6, 'Sur Place', 2, 6, '2026-11-05'),
    (7, 'À Domicile', 3, 2, '2026-11-13'),
    (8, 'Sur Place', 1, 1, '2026-11-14'),
    (9, 'Sur Place', 2, 6, '2026-10-017'),
    (10, 'À Domicile', 3, 2, '2026-08-18'),
    (11, 'Sur Place', 1, 1, '2026-11-18'),
    (12, 'Sur Place', 2, 6, '2026-11-20'),
    (13, 'À Domicile', 3, 2, '2026-11-20'),
    (14, 'Sur Place', 1, 1, '2026-11-21'),
    (15, 'Sur Place', 2, 6, '2026-11-21');

INSERT INTO
    atelier (
        id_session,
        nom_atelier,
        id_benevole,
        date_atelier,
        duree_atelier,
        nb_places,
        nb_inscrits,
        nb_presences
    )
VALUES
    (
        1,
        'Réparation d''une lampe',
        3,
        '2026-10-10',
        '2 hours',
        8,
        2,
        2
    ),
    (
        2,
        'Retouches textile',
        1,
        '2026-10-17',
        '3 hours',
        6,
        2,
        1
    ),
    (
        3,
        'Remise en état de meubles',
        2,
        '2026-10-24',
        '4 hours',
        5,
        3,
        3
    );

INSERT INTO
    objet (id_objet, depose_id, poids, etat, categorie)
VALUES
    (1, 1, 12.5, 'à réparer', 'mobilier'),
    (2, 1, 3.2, 'bon état', 'vaisselle'),
    (3, 2, 1.8, 'à réparer', 'électroménager'),
    (4, 3, 0.6, 'bon état', 'livres'),
    (5, 3, 0.4, 'bon état', 'livres'),
    (6, 3, 2.1, 'bon état', 'textile'),
    (7, 3, 0.9, 'à réparer', 'jouets'),
    (8, 3, 5.0, 'hors service', 'électroménager'),
    (9, 3, 1.5, 'à réparer', 'textile'),
    (10, 4, 4.2, 'bon état', 'vaisselle'),
    (11, 4, 8.7, 'à réparer', 'mobilier'),
    (12, 4, 0.8, 'bon état', 'livres'),
    (13, 5, 3.4, 'hors service', 'électroménager'),
    (14, 5, 1.2, 'bon état', 'textile'),
    (15, 6, 0.5, 'à réparer', 'jouets'),
    (16, 6, 0.7, 'bon état', 'jouets'),
    (17, 6, 1.9, 'bon état', 'vaisselle'),
    (18, 7, 15.0, 'à réparer', 'mobilier'),
    (19, 8, 2.6, 'à réparer', 'électroménager'),
    (20, 8, 0.3, 'bon état', 'livres'),
    (21, 9, 1.4, 'bon état', 'textile'),
    (22, 9, 0.9, 'hors service', 'jouets'),
    (23, 10, 6.3, 'bon état', 'mobilier'),
    (24, 10, 2.2, 'à réparer', 'vaisselle'),
    (25, 11, 1.6, 'à réparer', 'électroménager');

INSERT INTO
    participation (adherent_id, session_id, present)
VALUES
    (1, 1, true),
    (2, 1, true),
    (2, 2, false),
    (3, 2, true),
    (1, 3, false),
    (2, 3, true),
    (3, 3, false);

INSERT INTO
    reparation (
        id,
        objet_id,
        session_id,
        statut,
        temps_reparation
    )
VALUES
    (1, 3, 1, 'Réussie', 45),
    (2, 9, 2, 'Réussie', 30),
    (3, 1, 3, 'Echouée', 90);

INSERT INTO
    recyclage (id, type, objet_id)
VALUES
    (1, 'Pièces Détachées', 8),
    (2, 'Dechetterie', 1);

INSERT INTO
    boutique (id, objet_id, date_rayon, date_sortie)
VALUES
    (1, 2, '2023-08-20', '2023-12-10'),
    (2, 3, '2026-10-11','2026-11-03'),
    (3, 4, '2026-10-06','2026-12-03'),
    (4, 5, '2026-10-06','2026-11-11'),
    (5, 6, '2026-10-06','2026-11-17'),
    (6, 9, '2026-10-18','2026-11-25');

INSERT INTO
    vente (
        id_facture,
        objet_id,
        prix_vente,
        date_vente,
        qte_vente,
        montant_remise,
        reglement
    )
VALUES
    (
        1,
        2,
        8.00,
        '2023-09-02 10:15',
        1,
        NULL,
        'Espèces'
    ),
    (
        2,
        4,
        3.00,
        '2026-10-12 15:30',
        1,
        0.50,
        'Carte Bancaire'
    ),
    (
        3,
        3,
        15.00,
        '2026-10-20 11:00',
        1,
        NULL,
        'Chèque'
    );