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
    ),
    (
        4,
        'Benali',
        'Karim',
        '0612345678',
        'karim.benali@exemple.fr',
        '2026-03-02',
        4
    ),
    (
        5,
        'Nguyen',
        'Thao',
        '0623456789',
        'thao.nguyen@exemple.fr',
        '2025-11-20',
        12
    ),
    (
        6,
        'Dubois',
        'Paul',
        '0634567890',
        'paul.dubois@exemple.fr',
        '2026-10-08',
        1
    ),
    (
        7,
        'Diallo',
        'Aminata',
        '0645678901',
        'aminata.diallo@exemple.fr',
        '2024-05-14',
        18
    ),
    (
        8,
        'Moreau',
        'Inès',
        '0656789012',
        'ines.moreau@exemple.fr',
        '2026-11-12',
        0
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
    ),
    (
        4,
        'Lefèvre',
        'Nadia',
        '0611223344',
        'nadia.lefevre@exemple.fr',
        'menuiserie',
        '2019-03-04'
    ),
    (
        5,
        'Okafor',
        'Daniel',
        '0622334455',
        'daniel.okafor@exemple.fr',
        'vente',
        '2020-09-15'
    ),
    (
        6,
        'Roux',
        'Camille',
        '0633445566',
        'camille.roux@exemple.fr',
        'électricité',
        '2022-02-21'
    ),
    (
        7,
        'Haddad',
        'Samir',
        '0644556677',
        'samir.haddad@exemple.fr',
        'électricité',
        '2024-06-10'
    ),
    (
        8,
        'Petit',
        'Élodie',
        '0655667788',
        'elodie.petit@exemple.fr',
        'couture',
        '2026-10-01'
    );

;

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
        8,
        2,
        2
    ),
    (2, 'Retouches textile', 1, '2026-10-17', 6, 2, 1),
    (
        3,
        'Remise en état de meubles',
        2,
        '2026-10-24',
        5,
        3,
        3
    ),
    (
        4,
        'Petit électroménager',
        3,
        '2026-11-07',
        8,
        6,
        5
    ),
    (
        5,
        'Réparation de vélos',
        2,
        '2026-11-14',
        6,
        6,
        4
    ),
    (6, 'Couture et ourlets', 1, '2026-11-21', 6, 4, 4),
    (7, 'Jouets en bois', 2, '2026-11-28', 5, 2, 1),
    (
        8,
        'Diagnostic d''appareils',
        3,
        '2026-12-05',
        8,
        7,
        6
    ),
    (9, 'Retouches textile', 1, '2026-12-12', 6, 5, 3),
    (
        10,
        'Remise en état de meubles',
        2,
        '2026-12-19',
        5,
        3,
        0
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
    (25, 11, 1.6, 'à réparer', 'électroménager'),
    (26, 2, 4.8, 'hors service', 'électroménager'),
    (27, 4, 0.7, 'hors service', 'jouets'),
    (28, 5, 9.5, 'hors service', 'mobilier'),
    (29, 5, 1.3, 'hors service', 'électroménager'),
    (30, 6, 0.4, 'hors service', 'vaisselle'),
    (31, 7, 2.2, 'hors service', 'textile'),
    (32, 8, 6.1, 'hors service', 'électroménager'),
    (33, 9, 0.9, 'hors service', 'jouets'),
    (34, 10, 11.0, 'hors service', 'mobilier'),
    (35, 11, 3.7, 'hors service', 'électroménager');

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
    (3, 1, 3, 'Echouée', 90),
    (4, 7, 1, 'Réussie', 20),
    (5, 11, 2, 'Réussie', 75),
    (6, 15, 2, 'Echouée', 40),
    (7, 18, 3, 'Réussie', 120),
    (8, 19, 1, 'Echouée', 55),
    (9, 24, 2, 'Réussie', 35),
    (10, 25, 3, 'Réussie', 50),
    (11, 9, 3, 'Réussie', 15);

INSERT INTO
    recyclage (id, type, objet_id)
VALUES
    (1, 'Pièces Détachées', 8),
    (2, 'Dechetterie', 1),
    (7, 'Pièces Détachées', 26),
    (8, 'Dechetterie', 27),
    (9, 'Dechetterie', 28),
    (10, 'Pièces Détachées', 29),
    (11, 'Dechetterie', 30),
    (12, 'Dechetterie', 31),
    (13, 'Pièces Détachées', 32),
    (14, 'Dechetterie', 33),
    (15, 'Dechetterie', 34),
    (16, 'Pièces Détachées', 35);

INSERT INTO
    boutique (objet_id, date_rayon, date_sortie)
VALUES
    (2, '2023-08-20', '2023-12-10'),
    (3, '2024-10-11', '2026-11-03'),
    (4, '2025-10-06', '2026-12-03'),
    (5, '2026-01-06', '2026-11-11'),
    (6, '2026-09-06', '2026-11-17'),
    (7, '2026-09-18', '2026-11-25'),
    (8, '2026-01-10', NULL),
    (10, '2026-02-18', NULL),
    (20, '2026-05-30', NULL),
    (18, '2026-06-24', NULL);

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
    ),
    (
        4,
        5,
        2.00,
        '2026-10-25 14:10',
        1,
        NULL,
        'Espèces'
    ),
    (
        5,
        6,
        6.50,
        '2026-11-03 10:45',
        1,
        NULL,
        'Carte Bancaire'
    ),
    (
        6,
        1,
        45.00,
        '2026-11-07 16:20',
        1,
        5.00,
        'Chèque'
    ),
    (
        7,
        10,
        12.00,
        '2026-11-12 11:30',
        1,
        NULL,
        'Carte Bancaire'
    ),
    (
        8,
        12,
        2.50,
        '2026-11-14 09:50',
        1,
        NULL,
        'Espèces'
    ),
    (
        9,
        16,
        4.00,
        '2026-11-19 15:05',
        1,
        0.50,
        'Espèces'
    ),
    (
        10,
        17,
        7.00,
        '2026-11-22 17:40',
        1,
        NULL,
        'Carte Bancaire'
    ),
    (
        11,
        21,
        5.50,
        '2026-11-26 10:15',
        1,
        NULL,
        'Espèces'
    ),
    (
        12,
        23,
        35.00,
        '2026-11-29 14:00',
        1,
        3.00,
        'Carte Bancaire'
    ),
    (
        13,
        14,
        3.50,
        '2026-12-03 11:20',
        1,
        NULL,
        'Chèque'
    ),
    (
        14,
        20,
        1.50,
        '2026-12-08 16:35',
        1,
        NULL,
        'Espèces'
    ),
    (
        15,
        24,
        9.00,
        '2026-12-12 13:10',
        1,
        1.00,
        'Carte Bancaire'
    );