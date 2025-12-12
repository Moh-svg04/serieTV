-- Fichier d'alimentation des tables pour PostgreSQL

-- Vider les tables avant l'insertion des données
DELETE FROM P10_spinoff;
DELETE FROM P10_credit;
DELETE FROM P10_episode;
DELETE FROM P10_saison;
DELETE FROM P10_serie;
DELETE FROM P10_personne;


-- TABLE : SERIE
INSERT INTO P10_serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES
('Daredevil', 'Un avocat aveugle combat le crime dans Hell''s Kitchen.', DATE '2015-04-10'),
('Luke Cage', 'Un ancien prisonnier à la force surhumaine se bat pour Harlem.', DATE '2016-09-30'),
('The Defenders', 'Daredevil, Jessica Jones, Luke Cage et Iron Fist s''unissent.', DATE '2017-08-18'),
('Kingdom', 'Peter Kingdom est un avocat de campagne dans le Norfolk.', DATE '2007-04-22'),           -- Kingdom UK
('Kingdom', 'Dans la période Joseon, un prince fait face à une épidémie zombie.', DATE '2019-01-25'), -- Kingdom Corée
('The Boys', 'Des justiciers combattent des super-héros corrompus.', DATE '2019-07-26'),
('Gen V', 'La vie des étudiants de la seule université pour super-héros.', DATE '2023-09-29');


-- TABLE : SAISON
INSERT INTO P10_saison (serie_id, saison_num, saison_date_sortie) VALUES
-- Séries sans homonyme (recherche par titre)
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Daredevil'), 1, DATE '2015-04-10'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'The Boys'), 1, DATE '2019-07-26'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'The Boys'), 3, DATE '2022-06-03'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Luke Cage'), 2, DATE '2018-06-22'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'The Defenders'), 1, DATE '2017-08-18'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'The Boys'), 2, DATE '2020-09-04'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Daredevil'), 3, DATE '2018-10-19'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Luke Cage'), 1, DATE '2016-09-30'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'The Boys'), 4, DATE '2024-06-13'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Daredevil'), 2, DATE '2016-03-18'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Gen V'), 1, DATE '2023-09-29'),
-- Séries avec homonyme (recherche par titre et date de sortie)
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22'), 1, DATE '2007-04-22'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22'), 3, DATE '2009-06-07'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22'), 2, DATE '2008-01-13'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25'), 1, DATE '2019-01-25'),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25'), 2, DATE '2020-03-13');


-- TABLE : EPISODE
-- DAREDEVIL SAISON 1
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 1, 'Into the Ring', '00:53:00', 'Matt Murdock et Foggy Nelson ouvrent leur cabinet.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 2, 'Cut Man', '00:52:00', 'Murdock commet une erreur fatale en essayant de sauver un enfant.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 3, 'Rabbit in a Snowstorm', '00:51:00', 'Murdock et Foggy défendent un client mystérieux.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 4, 'In the Blood', '00:52:00', 'Fisk consolide son pouvoir.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 5, 'World on Fire', '00:54:00', 'Fisk menace de déchirer Hell''s Kitchen.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 6, 'Condemned', '00:49:00', 'Daredevil est piégé après le plan de Fisk.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 7, 'Stick', '00:50:00', 'Une figure du passé de Murdock revient.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 8, 'Shadows in the Glass', '00:53:00', 'Le passé de Fisk est révélé.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 9, 'Speak of the Devil', '00:58:00', 'Daredevil affronte ses propres démons.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 10, 'Nelson v. Murdock', '00:56:00', 'L''amitié entre Matt et Foggy est testée.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 11, 'The Path of the Righteous', '00:59:00', 'Karen et Ben se rapprochent de la vérité.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 12, 'The Ones We Leave Behind', '00:59:00', 'Fisk cherche vengeance.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 13, 'Daredevil', '00:54:00', 'L''affrontement final entre Daredevil et Fisk.');

-- DAREDEVIL SAISON 2
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 1, 'Bang', '00:52:00', 'Une nouvelle menace émerge à Hell''s Kitchen.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 2, 'Dogs to a Gunfight', '00:51:00', 'Daredevil récupère d''une attaque.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 3, 'New York''s Finest', '00:50:00', 'Daredevil est piégé face au Punisher.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 4, 'Penny and Dime', '00:59:00', 'Karen découvre la vérité sur le Punisher.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 5, 'Kinbaku', '00:55:00', 'Une ancienne amante de Matt revient.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 6, 'Regrets Only', '00:59:00', 'Matt et Foggy risquent tout pour la justice.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 7, 'Semper Fidelis', '00:57:00', 'Le procès du siècle commence.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 8, 'Guilty as Sin', '00:53:00', 'Des révélations choquantes au tribunal.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 9, 'Seven Minutes in Heaven', '00:59:00', 'Wilson Fisk manipule la prison.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 10, 'The Man in the Box', '00:52:00', 'Murdock et Foggy sont pris entre deux feux.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 11, '.380', '00:50:00', 'Le Punisher reprend sa guerre.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 12, 'The Dark at the End of the Tunnel', '00:58:00', 'Daredevil doit sauver un vieil ami.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 13, 'A Cold Day in Hell''s Kitchen', '00:59:00', 'Le final explosif de la P10_saison.');

-- DAREDEVIL SAISON 3
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 1, 'Resurrection', '00:53:00', 'Matt Murdock est brisé physiquement et spirituellement.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 2, 'Please', '00:50:00', 'Matt cherche à comprendre sa mission.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 3, 'No Good Deed', '00:50:00', 'Fisk sort de prison sous surveillance.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 4, 'Blindsided', '00:54:00', 'Matt infiltre la prison pour des réponses.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 5, 'The Perfect Game', '00:51:00', 'Fisk manipule Dex.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 6, 'The Devil You Know', '00:55:00', 'Dex devient une arme pour Fisk.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 7, 'Aftermath', '00:52:00', 'La presse attaque Daredevil.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 8, 'Upstairs/Downstairs', '00:51:00', 'Dex et Fisk se rapprochent.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 9, 'Revelations', '00:54:00', 'Matt découvre les secrets de Nadeem.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 10, 'Karen', '00:48:00', 'Le passé de Karen est dévoilé.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 11, 'Reunion', '00:53:00', 'Dex chasse Matt et Karen.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 12, 'One Last Shot', '00:56:00', 'Un dernier plan légal pour arrêter Fisk.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 13, 'A New Napkin', '00:58:00', 'Le combat final à trois.');

-- LUKE CAGE SAISON 1
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 1, 'Moment of Truth', '00:54:00', 'Luke travaille discrètement dans un salon de coiffure.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 2, 'Code of the Streets', '00:56:00', 'Luke doit agir après une tragédie.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 3, 'Who''s Gonna Take the Weight?', '00:52:00', 'Luke s''attaque aux places fortes de Cottonmouth.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 4, 'Step in the Arena', '00:56:00', 'Les origines des pouvoirs de Luke.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 5, 'Just to Get a Rep', '00:51:00', 'Cottonmouth riposte contre Harlem.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 6, 'Suckas Need Bodyguards', '00:52:00', 'Scarfe décide de parler.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 7, 'Manifest', '00:52:00', 'Le passé politique de Mariah.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 8, 'Blowin'' Up the Spot', '00:49:00', 'Diamondback fait son entrée.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 9, 'DWYCK', '00:57:00', 'Luke est blessé et en fuite.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 10, 'Take It Personal', '00:50:00', 'Luke découvre la vérité sur Reva.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 11, 'Now You''re Mine', '00:53:00', 'Prise d''otage au Harlem''s Paradise.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 12, 'Soliloquy of Chaos', '00:55:00', 'Misty Knight cherche la vérité.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 13, 'You Know My Steez', '00:58:00', 'Le combat final pour Harlem.');

-- LUKE CAGE SAISON 2
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 1, 'Soul Brother #1', '00:56:00', 'Luke est une célébrité à Harlem.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 2, 'Straighten It Out', '00:55:00', 'Bushmaster arrive en ville.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 3, 'Wig Out', '00:54:00', 'Luke s''inquiète pour son héritage.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 4, 'I Get Physical', '00:52:00', 'Luke se remet de sa défaite.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 5, 'All Souled Out', '00:53:00', 'Luke cherche des fonds légaux.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 6, 'The Basement', '00:55:00', 'Luke et Bushmaster s''affrontent encore.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 7, 'On and On', '00:59:00', 'Le chaos règne à Harlem.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 8, 'If It Ain''t Rough, It Ain''t Right', '00:50:00', 'Shades et Mariah font alliance.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 9, 'For Pete''s Sake', '00:56:00', 'Protection rapprochée pour Mariah.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 10, 'The Main Ingredient', '00:54:00', 'Danny Rand vient aider Luke.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 11, 'The Creator', '00:56:00', 'Le passé de Bushmaster révélé.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 12, 'Can''t Front on Me', '00:54:00', 'La guerre des gangs atteint son apogée.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 13, 'They Reminisce Over You', '00:58:00', 'Luke prend une décision difficile pour Harlem.');

-- DEFENDERS
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 1, 'The H Word', '00:50:00', 'Les quatre héros enquêtent séparément.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 2, 'Mean Right Hook', '00:44:00', 'Les chemins des héros se croisent.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 3, 'Worst Behavior', '00:42:00', 'Les secrets de la Main sont révélés.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 4, 'Royal Dragon', '00:45:00', 'L''équipe se réfugie dans un restaurant.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 5, 'Take Shelter', '00:49:00', 'La Main menace les proches des héros.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 6, 'Ashes, Ashes', '00:51:00', 'L''Iron Fist est la clé.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 7, 'Fish in the Jailhouse', '00:48:00', 'La police arrête les Defenders.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 8, 'The Defenders', '00:44:00', 'Le combat final sous Midland Circle.');

-- KINGDOM (2007) - SAISON 1
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1), 1, 'Episode 1', '00:46:00', 'Peter Kingdom gère les problèmes locaux.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1), 2, 'Episode 2', '00:47:00', 'Une noyade suspecte inquiète Peter.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1), 3, 'Episode 3', '00:46:00', 'Peter aide un père en deuil.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1), 4, 'Episode 4', '00:46:00', 'Un vieux professeur de Peter est accusé.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1), 5, 'Episode 5', '00:47:00', 'Un conflit de voisinage tourne mal.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1), 6, 'Episode 6', '00:47:00', 'Peter découvre des secrets sur son frère.');

-- KINGDOM (2007) - SAISON 2
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 2), 1, 'Episode 1', '00:46:00', 'Le retour de Kingdom à Market Shipborough.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 2), 2, 'Episode 2', '00:46:00', 'Des druides causent des problèmes.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 2), 3, 'Episode 3', '00:46:00', 'Une affaire militaire délicate.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 2), 4, 'Episode 4', '00:46:00', 'Peter défend un groupe de naturistes.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 2), 5, 'Episode 5', '00:46:00', 'Un vol de chevaux de course.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 2), 6, 'Episode 6', '00:46:00', 'Une tempête menace la ville.');

-- KINGDOM (2007) - SAISON 3
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 3), 1, 'Episode 1', '00:46:00', 'Peter souffre de pertes de mémoire.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 3), 2, 'Episode 2', '00:46:00', 'Lyle a des ennuis.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 3), 3, 'Episode 3', '00:46:00', 'Une dispute sur des droits de pêche.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 3), 4, 'Episode 4', '00:46:00', 'Peter aide un jeune garçon.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 3), 5, 'Episode 5', '00:46:00', 'Une épidémie mystérieuse.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 3), 6, 'Episode 6', '00:46:00', 'La fin des aventures de Peter Kingdom.');

-- KINGDOM (2019) - SAISON 1
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1), 1, 'Episode 1', '00:56:00', 'Le prince Lee Chang enquête sur la maladie du roi.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1), 2, 'Episode 2', '00:54:00', 'L''épidémie se propage à Dongnae.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1), 3, 'Episode 3', '00:55:00', 'La nuit apporte la terreur.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1), 4, 'Episode 4', '00:50:00', 'Le prince cherche de l''aide vers Sangju.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1), 5, 'Episode 5', '00:52:00', 'Le groupe se prépare à l''attaque.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1), 6, 'Episode 6', '00:44:00', 'Une découverte sur la nature des zombies.');

-- KINGDOM (2019) - SAISON 2
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 2), 1, 'Episode 1', '00:45:00', 'Le cauchemar continue à Sangju.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 2), 2, 'Episode 2', '00:42:00', 'Le prince infiltre le palais.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 2), 3, 'Episode 3', '00:48:00', 'Cho Hak-ju impose son pouvoir.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 2), 4, 'Episode 4', '00:43:00', 'La vérité sur la reine.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 2), 5, 'Episode 5', '00:36:00', 'Le chaos règne dans la capitale.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 2), 6, 'Episode 6', '00:51:00', 'La bataille finale pour le trône.');

-- THE BOYS SAISON 1
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 1, 'The Name of the Game', '00:59:00', 'Hughie rejoint Butcher après la mort de Robin.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 2, 'Cherry', '00:59:00', 'Les Boys capturent Translucent.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 3, 'Get Some', '00:57:00', 'A-Train fait la course.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 4, 'The Female of the Species', '00:58:00', 'Les Boys trouvent la Fille dans un sous-sol.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 5, 'Good for the Soul', '00:59:00', 'Enquête à l''Expo Believe.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 6, 'The Innocents', '00:58:00', 'Mesmer aide les Boys.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 7, 'The Self-Preservation Society', '00:57:00', 'Homelander découvre la trahison.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 8, 'You Found Me', '01:06:00', 'La révélation finale sur Becca.');

-- THE BOYS SAISON 2
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 1, 'The Big Ride', '00:58:00', 'Les Boys sont fugitifs.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 2, 'Proper Preparation and Planning', '00:59:00', 'Butcher retrouve son équipe.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 3, 'Over the Hill with the Swords of a Thousand Men', '01:00:00', 'Poursuite en bateau avec The Deep.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 4, 'Nothing Like It in the World', '00:58:00', 'Road trip pour Hughie et Starlight.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 5, 'We Gotta Go Now', '00:59:00', 'Tournage du film Dawn of the Seven.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 6, 'The Bloody Doors Off', '00:59:00', 'Infiltration au centre Sage Grove.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 7, 'Butcher, Baker, Candlestick Maker', '00:59:00', 'Le procès contre Vought approche.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 8, 'What I Know', '01:03:00', 'Affrontement final pour Ryan.');

-- THE BOYS SAISON 3
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 1, 'Payback', '00:58:00', 'Enquête sur l''arme qui a tué Soldier Boy.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 2, 'The Only Man in the Sky', '00:57:00', 'Homelander perd le contrôle.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 3, 'Barbary Coast', '00:55:00', 'Grace Mallory raconte l''histoire de Payback.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 4, 'Glorious Five Year Plan', '00:59:00', 'Voyage en Russie.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 5, 'The Last Time to Look on This World of Lies', '00:58:00', 'Hughie et Butcher utilisent le V temporaire.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 6, 'Herogasm', '00:58:00', 'L''infâme orgie des super-héros.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 7, 'Here Comes a Candle to Light You to Bed', '00:59:00', 'Le passé de Black Noir.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 8, 'The Instant White-Hot Wild', '01:04:00', 'Bataille à la tour Vought.');

-- THE BOYS SAISON 4
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 1, 'Department of Dirty Tricks', '00:59:00', 'Les Boys cherchent à tuer Neuman.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 2, 'Life Among the Septics', '00:58:00', 'Ryan s''éloigne de son père.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 3, 'We''ll Keep the Red Flag Flying Here', '00:59:00', 'Homelander rassemble ses alliés.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 4, 'Wisdom of the Ages', '00:57:00', 'Firecracker manipule l''opinion.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 5, 'Beware the Jabberwock, My Son', '00:58:00', 'Les super-animaux sont lâchés.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 6, 'Dirty Business', '00:59:00', 'Infiltration chez Tek Knight.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 7, 'The Insider', '00:59:00', 'Le plan de Sister Sage.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 8, 'Assassination Run', '01:05:00', 'Le jour de la certification présidentielle.');

-- GEN V SAISON 1
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 1, 'God U.', '00:52:00', 'Marie Moreau arrive à l''université Godolkin.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 2, 'First Day', '00:48:00', 'Mystères autour de Golden Boy.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 3, '#ThinkBrink', '00:45:00', 'Gala de charité et enquêtes.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 4, 'The Whole Truth', '00:46:00', 'Tek Knight vient enquêter sur le campus.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 5, 'Welcome to the Monster Club', '00:49:00', 'Les étudiants perdent la mémoire.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 6, 'Jumanji', '00:47:00', 'Voyage dans l''esprit de Cate.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 7, 'Sick', '00:43:00', 'Victoria Neuman visite le campus.'),
((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 8, 'Guardians of Godolkin', '00:44:00', 'Révolte des sujets de test du Woods.');

-- TABLE : PERSONNE
INSERT INTO P10_personne (personne_nom, personne_prenom) VALUES
('Cox', 'Charlie Thomas'),
('D''Onofrio', 'Vincent Phillip'),
('Colter', 'Michael Randal'),
('Fry', 'Stephen John'),
('Ju', 'Ji-hoon'),
('Urban', 'Karl-Heinz'),
('Starr', 'Antony'),
('Kripke', 'Eric'),
('Sinclair', 'Jasmine Sinclair'),
('Goddard', 'Andrew Brion Hogan'),
('Goldberg', 'Evan');

-- TABLE : SPIN-OFF
INSERT INTO P10_spinoff (spinoff_parent, spinoff_enfant) VALUES
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Daredevil'), (SELECT serie_id FROM P10_serie WHERE serie_titre = 'The Defenders')),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Luke Cage'), (SELECT serie_id FROM P10_serie WHERE serie_titre = 'The Defenders')),
((SELECT serie_id FROM P10_serie WHERE serie_titre = 'The Boys'), (SELECT serie_id FROM P10_serie WHERE serie_titre = 'Gen V'));

-- TABLE : CREDITS
INSERT INTO P10_credit (episode_id, personne_id, credit_type) VALUES
((SELECT episode_id FROM P10_episode NATURAL JOIN P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Daredevil' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM P10_personne WHERE personne_nom = 'Cox' AND personne_prenom = 'Charlie Thomas'), 'Acteur'),
((SELECT episode_id FROM P10_episode NATURAL JOIN P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM P10_personne WHERE personne_nom = 'Fry' AND personne_prenom = 'Stephen John'), 'Acteur'),
((SELECT episode_id FROM P10_episode NATURAL JOIN P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM P10_personne WHERE personne_nom = 'D''Onofrio' AND personne_prenom = 'Vincent Phillip'), 'Acteur'),
((SELECT episode_id FROM P10_episode NATURAL JOIN P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM P10_personne WHERE personne_nom = 'Colter' AND personne_prenom = 'Michael Randal'), 'Acteur'),
((SELECT episode_id FROM P10_episode NATURAL JOIN P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM P10_personne WHERE personne_nom = 'Ju' AND personne_prenom = 'Ji-hoon'), 'Acteur'),
((SELECT episode_id FROM P10_episode NATURAL JOIN P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM P10_personne WHERE personne_nom = 'Urban' AND personne_prenom = 'Karl-Heinz'), 'Acteur'),
((SELECT episode_id FROM P10_episode NATURAL JOIN P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM P10_personne WHERE personne_nom = 'Starr' AND personne_prenom = 'Antony'), 'Acteur'),
((SELECT episode_id FROM P10_episode NATURAL JOIN P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM P10_personne WHERE personne_nom = 'Kripke' AND personne_prenom = 'Eric'), 'Acteur'),
((SELECT episode_id FROM P10_episode NATURAL JOIN P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM P10_personne WHERE personne_nom = 'Sinclair' AND personne_prenom = 'Jasmine Sinclair'), 'Acteur'),
((SELECT episode_id FROM P10_episode NATURAL JOIN P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM P10_personne WHERE personne_nom = 'Goddard' AND personne_prenom = 'Andrew Brion Hogan'), 'Acteur'),
((SELECT episode_id FROM P10_episode NATURAL JOIN P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM P10_personne WHERE personne_nom = 'Goldberg' AND personne_prenom = 'Evan'), 'Réalisateur'),
((SELECT episode_id FROM P10_episode NATURAL JOIN P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'The Boys' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM P10_personne WHERE personne_nom = 'Goldberg' AND personne_prenom = 'Evan'), 'Scénariste');