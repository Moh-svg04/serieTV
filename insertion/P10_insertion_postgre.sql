
-- 1. NETTOYAGE (Toujours nécessaire pour repartir propre)
TRUNCATE TABLE spinoff, credit, episode, saison, serie, personne RESTART IDENTITY CASCADE;

-- 2. Insertion SÉRIE
INSERT INTO serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES
('Daredevil', 'Un avocat aveugle combat le crime dans Hell''s Kitchen.', '2015-04-10');

-- 3. Insertion saison
INSERT INTO saison (serie_id, saison_num, saison_date_sortie)
VALUES ((SELECT serie_id, 1, '2015-04-10' 
            FROM serie 
                WHERE serie_titre = 'Daredevil' AND serie_date_sortie = '2015-04-10'));

-- 4. Insertion episode
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis)
VALUES ((SELECT saison_id, 1, 'blbalbbl', '00:52:00', 'blablablbal'
            FROM saison NATURAL JOIN serie
                WHERE serie_titre = 'Daredevil' AND serie_date_sortie = '2015-04-10'));

-- 5. Insertion spinoff
INSERT INTO spinoff VALUES(
    ((SELECT serie_id
            FROM serie 
                WHERE serie_titre = 'Daredevil' AND serie_date_sortie = '2015-04-10'),
    (SELECT serie_id 
            FROM serie 
                WHERE serie_titre = 'Defenders' AND serie_date_sortie = '201-04-10'))
);

-- 6. Insertion personne
INSERT INTO personne (personne_nom, personne_prenom)
VALUES(('Titi', 'Toto'));


-- 7. Insertion credit
INSERT INTO credit VALUES (
    (((SELECT episode_id
            FROM episode NATURAL JOIN saison NATURAL JOIN serie
            WHERE serie_titre = 'Daredevil' 
                AND serie_date_sortie = '2015-04-10' 
                AND saison_num = 1
                AND episode_num = 1),
        SELECT personne_id, 'Acteur'
            FROM personne
            WHERE personne_nom = 'Titi'
                AND personne_prenom = 'Toto'),
        ((), ))
)