-- =============================================================================
-- PARTIE 1 : INITIALISATION ET SAGA DAREDEVIL COMPLÈTE
-- SGBD : PostgreSQL
-- =============================================================================

-- 1. NETTOYAGE TOTAL (Remise à zéro des IDs pour garantir la suite)
TRUNCATE TABLE SpinOff, Credit, Episode, Saison, Serie, Personne RESTART IDENTITY CASCADE;

-- =============================================================================
-- SÉRIE 1 : DAREDEVIL (3 Saisons)
-- =============================================================================
INSERT INTO Serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES
('Daredevil', 'Un avocat aveugle combat le crime dans Hell''s Kitchen.', '2015-04-10'); -- ID 1

-- --- SAISON 1 (ID 1) ---
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie) VALUES (1, 1, '2015-04-10');

INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
(1, 1, 'Into the Ring', '00:52:00', 'Les débuts de Matt Murdock et Foggy Nelson.'),
(1, 2, 'Cut Man', '00:52:00', 'Murdock commet une erreur quasi fatale.'),
(1, 3, 'Rabbit in a Snowstorm', '00:51:00', 'Murdock défend un client mystérieux.'),
(1, 4, 'In the Blood', '00:52:00', 'Fisk consolide son pouvoir.'),
(1, 5, 'World on Fire', '00:55:00', 'Murdock affronte la mafia russe.'),
(1, 6, 'Condemned', '00:48:00', 'Daredevil est piégé par Fisk.'),
(1, 7, 'Stick', '00:50:00', 'Le mentor de Murdock revient.'),
(1, 8, 'Shadows in the Glass', '00:53:00', 'Le passé de Fisk est révélé.'),
(1, 9, 'Speak of the Devil', '00:58:00', 'Murdock rencontre Fisk pour la première fois.'),
(1, 10, 'Nelson v. Murdock', '00:57:00', 'Foggy découvre le secret de Matt.'),
(1, 11, 'The Path of the Righteous', '00:59:00', 'Karen Page creuse le passé de Fisk.'),
(1, 12, 'The Ones We Leave Behind', '00:59:00', 'Urich paie le prix fort.'),
(1, 13, 'Daredevil', '00:55:00', 'Le combat final pour Hell''s Kitchen.');

-- --- SAISON 2 (ID 2) - Introduction Punisher & Elektra ---
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie) VALUES (1, 2, '2016-03-18');

INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
(2, 1, 'Bang', '00:48:00', 'Un nouveau justicier massacre les gangs.'),
(2, 2, 'Dogs to a Gunfight', '00:49:00', 'Daredevil traque le Punisher.'),
(2, 3, 'New York''s Finest', '00:48:00', 'Discussion philosophique sur un toit.'),
(2, 4, 'Penny and Dime', '00:50:00', 'L''histoire tragique de Frank Castle.'),
(2, 5, 'Kinbaku', '00:55:00', 'Le retour d''Elektra Natchios.'),
(2, 6, 'Regrets Only', '00:58:00', 'Infiltration chez les Yakuza.'),
(2, 7, 'Semper Fidelis', '00:55:00', 'Le procès du siècle.'),
(2, 8, 'Guilty as Sin', '00:53:00', 'Stick révèle l''existence de la Main.'),
(2, 9, 'Seven Minutes in Heaven', '00:56:00', 'Fisk prend le contrôle de la prison.'),
(2, 10, 'The Man in the Box', '00:52:00', 'Daredevil sauve des victimes drainées de leur sang.'),
(2, 11, '.380', '00:49:00', 'La croisade de Frank continue.'),
(2, 12, 'The Dark at the End of the Tunnel', '00:54:00', 'Le secret du Black Sky.'),
(2, 13, 'A Cold Day in Hell''s Kitchen', '00:57:00', 'L''affrontement final avec la Main.');

-- --- SAISON 3 (ID 3) - Le retour de Fisk & Bullseye ---
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie) VALUES (1, 3, '2018-10-19');

INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
(3, 1, 'Resurrection', '00:53:00', 'Matt survit à l''effondrement de Midland Circle.'),
(3, 2, 'Please', '00:50:00', 'Fisk manipule le FBI.'),
(3, 3, 'No Good Deed', '00:49:00', 'Fisk sort de prison.'),
(3, 4, 'Blindsided', '00:54:00', 'Émeute en prison.'),
(3, 5, 'The Perfect Game', '00:50:00', 'Dex Poindexter devient une cible pour Fisk.'),
(3, 6, 'The Devil You Know', '00:55:00', 'Un faux Daredevil attaque le Bulletin.'),
(3, 7, 'Aftermath', '00:52:00', 'La ville se retourne contre Daredevil.'),
(3, 8, 'Upstairs/Downstairs', '00:51:00', 'Dex sombre.'),
(3, 9, 'Revelations', '00:54:00', 'La corruption est partout.'),
(3, 10, 'Karen', '00:48:00', 'Le passé sombre de Karen.'),
(3, 11, 'Reunion', '00:53:00', 'Dex attaque l''église.'),
(3, 12, 'One Last Shot', '00:57:00', 'Fisk épouse Vanessa.'),
(3, 13, 'A New Napkin', '00:59:00', 'Le combat à trois final.');

-- --- CASTING DAREDEVIL (IDs 1 à 10) ---
INSERT INTO Personne (personne_nom, personne_prenom) VALUES
('Cox', 'Charlie'),             -- ID 1 (Matt)
('Woll', 'Deborah Ann'),       -- ID 2 (Karen)
('Henson', 'Elden'),           -- ID 3 (Foggy)
('D''Onofrio', 'Vincent'),     -- ID 4 (Fisk)
('Dawson', 'Rosario'),         -- ID 5 (Claire Temple - LA CLE DU CROSSOVER)
('Glenn', 'Scott'),            -- ID 6 (Stick)
('Bernthal', 'Jon'),           -- ID 7 (Punisher - S2)
('Yung', 'Elodie'),            -- ID 8 (Elektra - S2)
('Bethel', 'Wilson'),          -- ID 9 (Bullseye - S3)
('Ayelet', 'Zurer');           -- ID 10 (Vanessa)

-- --- CRÉDITS DAREDEVIL (Sélection) ---
INSERT INTO Credit (episode_id, personne_id, credit_type) VALUES
-- S1 Pilot
(1, 1, 'Acteur'), (1, 2, 'Acteur'), (1, 3, 'Acteur'),
-- S1 Cut Man (Claire Temple)
(2, 5, 'Acteur'),
-- S2 (Punisher & Elektra)
(16, 7, 'Acteur'), -- New York's Finest
(18, 8, 'Acteur'), -- Kinbaku
-- S3 (Bullseye vs Daredevil)
(32, 9, 'Acteur'), -- The Devil You Know
(39, 4, 'Acteur'); -- Final Fisk

-- =============================================================================
-- PARTIE 2 : SAGA JESSICA JONES COMPLÈTE
-- =============================================================================

-- =============================================================================
-- SÉRIE 2 : JESSICA JONES (3 Saisons)
-- =============================================================================
INSERT INTO Serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES
('Jessica Jones', 'Une détective privée hantée par son passé traumatique.', '2015-11-20'); -- ID 2

-- --- SAISON 1 (ID 4) - Kilgrave ---
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie) VALUES (2, 1, '2015-11-20');

INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
(4, 1, 'AKA Ladies Night', '00:51:00', 'Jessica est engagée pour retrouver une étudiante.'),
(4, 2, 'AKA Crush Syndrome', '00:52:00', 'Jessica confronte le retour de Kilgrave.'),
(4, 3, 'AKA It''s Called Whiskey', '00:54:00', 'Jessica tente de se procurer de l''anesthésiant.'),
(4, 4, 'AKA 99 Friends', '00:49:00', 'Jessica découvre qui l''espionne.'),
(4, 5, 'AKA The Sandwich Saved Me', '00:50:00', 'Trish tente d''aider Jessica.'),
(4, 6, 'AKA You''re a Winner!', '00:54:00', 'Luke engage Jessica pour retrouver quelqu''un.'),
(4, 7, 'AKA Top Shelf Perverts', '00:51:00', 'Jessica élabore un plan désespéré.'),
(4, 8, 'AKA WWJD?', '00:50:00', 'Jessica vit avec Kilgrave.'),
(4, 9, 'AKA Sin Bin', '00:55:00', 'Jessica tente de faire avouer Kilgrave.'),
(4, 10, 'AKA 1,000 Cuts', '00:48:00', 'Hogarth commet une erreur.'),
(4, 11, 'AKA I''ve Got the Blues', '00:50:00', 'Jessica fouille les morgues.'),
(4, 12, 'AKA Take a Bloody Number', '00:53:00', 'Luke et Jessica s''allient.'),
(4, 13, 'AKA Smile', '00:52:00', 'La confrontation finale.');

-- --- SAISON 2 (ID 5) - Origines & IGH ---
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie) VALUES (2, 2, '2018-03-08');

INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
(5, 1, 'AKA Start at the Beginning', '00:53:00', 'Jessica enquête sur IGH.'),
(5, 2, 'AKA Freak Accident', '00:50:00', 'Trish devient obsédée.'),
(5, 3, 'AKA Sole Survivor', '00:54:00', 'Jessica confronte ses souvenirs.'),
(5, 4, 'AKA God Help the Hobo', '00:49:00', 'Un nouveau tueur apparaît.'),
(5, 5, 'AKA The Octopus', '00:55:00', 'Jessica finit en prison.'),
(5, 6, 'AKA Facetime', '00:52:00', 'Trish prend des drogues de combat.'),
(5, 7, 'AKA I Want Your Cray Cray', '00:54:00', 'Flashback sur le passé.'),
(5, 8, 'AKA Ain''t We Got Fun', '00:51:00', 'Jessica découvre qui est le tueur.'),
(5, 9, 'AKA Shark in the Bathtub', '00:50:00', 'Confrontation familiale.'),
(5, 10, 'AKA Pork Chop', '00:53:00', 'Jeri Hogarth manipule la situation.'),
(5, 11, 'AKA Three Lives and Counting', '00:48:00', 'Kilgrave revient hanter Jessica.'),
(5, 12, 'AKA Pray for My Patsy', '00:55:00', 'Le chaos s''installe.'),
(5, 13, 'AKA Playland', '00:59:00', 'Le destin de Trish et Jessica change.');

-- --- SAISON 3 (ID 6) - Salinger & Hellcat ---
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie) VALUES (2, 3, '2019-06-14');

INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
(6, 1, 'AKA The Perfect Burger', '00:51:00', 'Jessica aide de nouveaux clients.'),
(6, 2, 'AKA You''re Welcome', '00:48:00', 'Trish commence sa carrière de justicière.'),
(6, 3, 'AKA I Have No Spleen', '00:50:00', 'Jessica est ciblée par un psychopathe.'),
(6, 4, 'AKA Customer Service is Standing By', '00:49:00', 'Salinger manipule Jessica.'),
(6, 5, 'AKA I Wish', '00:53:00', 'Jessica et Trish font équipe.'),
(6, 6, 'AKA Sorry Face', '00:51:00', 'Enlèvement macabre.'),
(6, 7, 'AKA The Double Half-Wappinger', '00:55:00', 'Voyage pour enquêter sur Salinger.'),
(6, 8, 'AKA Camera Friendly', '00:47:00', 'Jessica est piégée médiatiquement.'),
(6, 9, 'AKA I Did Something Today', '00:54:00', 'Trish va trop loin.'),
(6, 10, 'AKA Hero Pants', '00:50:00', 'Le corps est découvert.'),
(6, 11, 'AKA Hellcat', '00:52:00', 'L''histoire du point de vue de Trish.'),
(6, 12, 'AKA A Lot of Worms', '00:56:00', 'Jessica doit arrêter Trish.'),
(6, 13, 'AKA Everything', '00:59:00', 'La fin d''Alias Investigations ?');

-- --- CASTING JESSICA JONES (IDs 11 à 16) ---
INSERT INTO Personne (personne_nom, personne_prenom) VALUES
('Ritter', 'Krysten'),         -- ID 11 (Jessica)
('Colter', 'Mike'),            -- ID 12 (Luke Cage - Intro ici)
('Taylor', 'Rachael'),         -- ID 13 (Trish)
('Tennant', 'David'),          -- ID 14 (Kilgrave)
('Moss', 'Carrie-Anne'),       -- ID 15 (Jeri Hogarth)
('McTeer', 'Janet');           -- ID 16 (Alisa Jones - S2)

-- --- CRÉDITS JESSICA JONES ---
INSERT INTO Credit (episode_id, personne_id, credit_type) VALUES
-- S1 Pilot
(40, 11, 'Acteur'), (40, 13, 'Acteur'), (40, 12, 'Acteur'), -- Luke Cage est là !
-- S1 Final (Claire Temple crossover)
(52, 5, 'Acteur'), -- Rosario Dawson ID 5
-- S2
(60, 16, 'Acteur'), -- Mère de Jessica
-- S3 (Trish devient Hellcat)
(76, 13, 'Acteur');

-- =============================================================================
-- PARTIE 3 : LE RESTE DE L'UNIVERS (Luke Cage, Iron Fist, Defenders, Punisher)
-- =============================================================================

-- =============================================================================
-- SÉRIE 3 : LUKE CAGE (2 Saisons)
-- =============================================================================
INSERT INTO Serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES
('Luke Cage', 'Le héros de Harlem à la peau impénétrable.', '2016-09-30'); -- ID 3

-- Saison 1 (ID 7)
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie) VALUES (3, 1, '2016-09-30');
INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
(7, 1, 'Moment of Truth', '00:54:00', 'Luke travaille profil bas.'),
(7, 2, 'Code of the Streets', '00:50:00', 'Luke sort de l''ombre.'),
(7, 3, 'Who''s Gonna Take the Weight?', '00:55:00', 'Luke attaque Cottonmouth.'),
(7, 4, 'Step in the Arena', '00:58:00', 'Origines des pouvoirs.'),
(7, 5, 'Just to Get a Rep', '00:50:00', 'La guerre commence.'),
(7, 6, 'Suckas Need Bodyguards', '00:52:00', 'Claire Temple arrive.'),
(7, 7, 'Manifest', '00:54:00', 'Mariah prend le pouvoir.'),
(7, 8, 'Blowin'' Up the Spot', '00:50:00', 'Diamondback attaque.'),
(7, 9, 'DWYCK', '00:55:00', 'Luke est blessé.'),
(7, 10, 'Take It Personal', '00:48:00', 'Misty enquête.'),
(7, 11, 'Now You''re Mine', '00:50:00', 'Prise d''otage.'),
(7, 12, 'Soliloquy of Chaos', '00:55:00', 'Alliances improbables.'),
(7, 13, 'You Know My Steez', '00:56:00', 'Combat final.');

-- Saison 2 (ID 8) - Bushmaster
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie) VALUES (3, 2, '2018-06-22');
INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
(8, 1, 'Soul Brother 1', '00:55:00', 'Luke est une célébrité.'),
(8, 10, 'The Main Ingredient', '00:56:00', 'Danny Rand (Iron Fist) vient aider Luke.'); -- Episode Crossover clé !

-- CAST Luke Cage (Nouveaux)
INSERT INTO Personne (personne_nom, personne_prenom) VALUES
('Ali', 'Mahershala'),         -- ID 17 (Cottonmouth)
('Missick', 'Simone'),         -- ID 18 (Misty Knight)
('Woodard', 'Alfre'),          -- ID 19 (Mariah)
('Shakir', 'Mustafa');         -- ID 20 (Bushmaster S2)

-- CREDITS LC
INSERT INTO Credit (episode_id, personne_id, credit_type) VALUES
(79, 12, 'Acteur'), (79, 17, 'Acteur'), -- Pilot LC
(84, 5, 'Acteur'), -- Claire Temple arrive Ep 6
(93, 20, 'Acteur'); -- Bushmaster S2

-- =============================================================================
-- SÉRIE 4 : IRON FIST (2 Saisons)
-- =============================================================================
INSERT INTO Serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES
('Iron Fist', 'L''arme vivante revient à New York.', '2017-03-17'); -- ID 4

-- Saison 1 (ID 9)
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie) VALUES (4, 1, '2017-03-17');
INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
(9, 1, 'Snow Gives Way', '00:56:00', 'Retour de Danny Rand.'),
(9, 2, 'Shadow Hawk Takes Flight', '01:01:00', 'Prouver son identité.'),
(9, 3, 'Rolling Thunder Cannon Punch', '00:58:00', 'Colleen Wing aide Danny.'),
(9, 6, 'Immortal Emerges from Cave', '00:53:00', 'Le tournoi de la Main.'),
(9, 13, 'Dragon Plays with Fire', '00:58:00', 'Danny affronte Harold.');

-- Saison 2 (ID 10) - Davos
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie) VALUES (4, 2, '2018-09-07');
INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
(10, 1, 'The Fury of Iron Fist', '00:52:00', 'Danny protège la ville.'),
(10, 10, 'A Duel of Iron', '00:50:00', 'Colleen hérite du pouvoir.');

-- CAST Iron Fist
INSERT INTO Personne (personne_nom, personne_prenom) VALUES
('Jones', 'Finn'),             -- ID 21 (Iron Fist)
('Henwick', 'Jessica');        -- ID 22 (Colleen Wing)

-- CREDITS IF
INSERT INTO Credit (episode_id, personne_id, credit_type) VALUES
(94, 21, 'Acteur'), (94, 22, 'Acteur'),
(98, 15, 'Acteur'); -- Jeri Hogarth (ID 15) apparaît dans IF

-- =============================================================================
-- SÉRIE 5 : THE DEFENDERS (1 Saison - Minisérie)
-- =============================================================================
INSERT INTO Serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES
('The Defenders', 'L''équipe se forme pour sauver NY.', '2017-08-18'); -- ID 5

-- Saison 1 (ID 11)
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie) VALUES (5, 1, '2017-08-18');
INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
(11, 1, 'The H Word', '00:51:00', 'Débuts séparés.'),
(11, 2, 'Mean Right Hook', '00:49:00', 'Rencontres.'),
(11, 3, 'Worst Behavior', '00:46:00', 'Le restaurant.'),
(11, 8, 'The Defenders', '00:52:00', 'Midland Circle.');

-- CAST Defenders (Méchants)
INSERT INTO Personne (personne_nom, personne_prenom) VALUES
('Weaver', 'Sigourney');       -- ID 23 (Alexandra)

-- CREDITS DEFENDERS (Le rassemblement)
INSERT INTO Credit (episode_id, personne_id, credit_type) VALUES
(105, 1, 'Acteur'), (105, 11, 'Acteur'), (105, 12, 'Acteur'), (105, 21, 'Acteur'), -- Les 4 héros
(105, 23, 'Acteur'), -- Alexandra
(105, 8, 'Acteur'); -- Elektra (ID 8)

-- =============================================================================
-- SÉRIE 6 : THE PUNISHER (2 Saisons - Spin-off direct DD)
-- =============================================================================
INSERT INTO Serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES
('The Punisher', 'Frank Castle découvre un complot militaire.', '2017-11-17'); -- ID 6

-- Saison 1 (ID 12)
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie) VALUES (6, 1, '2017-11-17');
INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
(12, 1, '3AM', '00:50:00', 'Frank tente de vivre caché.'),
(12, 13, 'Memento Mori', '00:55:00', 'Confrontation avec Billy Russo.');

-- Saison 2 (ID 13)
INSERT INTO Saison (serie_id, saison_num, saison_date_sortie) VALUES (6, 2, '2019-01-18');
INSERT INTO Episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
(13, 1, 'Roadhouse Blues', '00:52:00', 'Frank protège une ado.'),
(13, 13, 'The Whirlwind', '00:58:00', 'Fin de parcours pour Jigsaw.');

-- CREDITS Punisher
-- Frank Castle (ID 7) et Karen Page (ID 2) sont les principaux
INSERT INTO Credit (episode_id, personne_id, credit_type) VALUES
(109, 7, 'Acteur'), -- Punisher dans sa série
(109, 2, 'Acteur'); -- Karen Page apparaît beaucoup dans Punisher

-- =============================================================================
-- LIENS SPIN-OFFS (Univers Partagé)
-- =============================================================================
INSERT INTO SpinOff (spinoff_parent, spinoff_enfant) VALUES
(1, 5), -- Daredevil -> Defenders
(2, 5), -- Jessica Jones -> Defenders
(3, 5), -- Luke Cage -> Defenders
(4, 5), -- Iron Fist -> Defenders
(1, 6); -- Daredevil -> Punisher (Spin-off direct)