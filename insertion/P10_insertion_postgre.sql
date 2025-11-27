
-- 1. NETTOYAGE (Toujours nécessaire pour repartir propre)
TRUNCATE TABLE SpinOff, Credit, Episode, Saison, Serie, Personne RESTART IDENTITY CASCADE;

-- 2. Insertion SÉRIE
INSERT INTO Serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES
('Daredevil', 'Un avocat aveugle combat le crime dans Hell''s Kitchen.', '2015-04-10');

-- 3. Insertion Saison
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie)
VALUES ((SELECT serie_id, 1, '2015-04-10' 
            FROM serie 
                WHERE serie_titre = 'Daredevil' AND serie_date_sortie = '2015-04-10'));

-- 4. Insertion Episode
INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis)
VALUES ((SELECT saison_id, 1, 'blbalbbl', '00:52:00', 'blablablbal'
            FROM saison NATURAL JOIN serie
                WHERE serie_titre = 'Daredevil' AND serie_date_sortie = '2015-04-10'));

-- 5. Insertion SpinOff
INSERT INTO SpinOff VALUES(
    ((SELECT serie_id
            FROM serie 
                WHERE serie_titre = 'Daredevil' AND serie_date_sortie = '2015-04-10'),
    (SELECT serie_id 
            FROM serie 
                WHERE serie_titre = 'Defenders' AND serie_date_sortie = '201-04-10'))
);

-- 6. Insertion Personne
INSERT INTO Personne (personne_nom, personne_prenom)
VALUES(('Titi', 'Toto'));


-- 7. Insertion Credit
INSERT INTO Credit VALUES (
    (((SELECT episode_id
            FROM Episode NATURAL JOIN Saison NATURAL JOIN Serie
            WHERE serie_titre = 'Daredevil' 
                AND serie_date_sortie = '2015-04-10' 
                AND saison_num = 1
                AND episode_num = 1),
        SELECT personne_id, 'Acteur'
            FROM Personne
            WHERE personne_nom = 'Titi'
                AND personne_prenom = 'Toto'),
        ((), ))
)