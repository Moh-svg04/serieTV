-- =============================================================================
-- BLOC 1 : NETTOYAGE & STRUCTURE
-- =============================================================================

--- 1. NETTOYAGE
BEGIN
    DELETE FROM spinoff;
    DELETE FROM credit;
    DELETE FROM episode;
    DELETE FROM saison;
    DELETE FROM serie;
    DELETE FROM personne;
    COMMIT;
END;

-- 2. RÉINITIALISER LES COMPTEURS À 1
ALTER TABLE episode MODIFY (episode_id GENERATED AS IDENTITY (START WITH 1));
ALTER TABLE saison MODIFY (saison_id GENERATED AS IDENTITY (START WITH 1));
ALTER TABLE serie MODIFY (serie_id GENERATED AS IDENTITY (START WITH 1));

-- 2. INSERTION SÉRIES
INSERT INTO serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES ('Daredevil', 'Un avocat aveugle combat le crime dans Hell''s Kitchen.', DATE '2015-04-10');
INSERT INTO serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES ('Luke Cage', 'Un ancien prisonnier à la force surhumaine se bat pour Harlem.', DATE '2016-09-30');
INSERT INTO serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES ('The Defenders', 'Daredevil, Jessica Jones, Luke Cage et Iron Fist s''unissent.', DATE '2017-08-18');
INSERT INTO serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES ('Kingdom', 'Peter Kingdom est un avocat de campagne dans le Norfolk.', DATE '2007-04-22');
INSERT INTO serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES ('Kingdom', 'Dans la période Joseon, un prince fait face à une épidémie zombie.', DATE '2019-01-25');
INSERT INTO serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES ('The Boys', 'Des justiciers combattent des super-héros corrompus.', DATE '2019-07-26');
INSERT INTO serie (serie_titre, serie_synopsis, serie_date_sortie) VALUES ('Gen V', 'La vie des étudiants de la seule université pour super-héros.', DATE '2023-09-29');
COMMIT;

-- 3. INSERTION SAISONS
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'Daredevil'), 1, DATE '2015-04-10');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'Daredevil'), 2, DATE '2016-03-18');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'Daredevil'), 3, DATE '2018-10-19');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'Luke Cage'), 1, DATE '2016-09-30');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'Luke Cage'), 2, DATE '2018-06-22');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'The Defenders'), 1, DATE '2017-08-18');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'The Boys'), 1, DATE '2019-07-26');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'The Boys'), 2, DATE '2020-09-04');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'The Boys'), 3, DATE '2022-06-03');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'The Boys'), 4, DATE '2024-06-13');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'Gen V'), 1, DATE '2023-09-29');
-- Kingdom avec date
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22'), 1, DATE '2007-04-22');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22'), 2, DATE '2008-01-13');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22'), 3, DATE '2009-06-07');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25'), 1, DATE '2019-01-25');
INSERT INTO saison (serie_id, saison_num, saison_date_sortie) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25'), 2, DATE '2020-03-13');
COMMIT;


-- =============================================================================
-- BLOC 2 : DAREDEVIL S1 S2 S3
-- =============================================================================

-- DAREDEVIL S1
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 1, 'Into the Ring', TO_DSINTERVAL('0 00:53:00'), 'Matt Murdock et Foggy Nelson ouvrent leur cabinet.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 2, 'Cut Man', TO_DSINTERVAL('0 00:52:00'), 'Murdock commet une erreur fatale.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 3, 'Rabbit in a Snowstorm', TO_DSINTERVAL('0 00:51:00'), 'Murdock et Foggy défendent un client mystérieux.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 4, 'In the Blood', TO_DSINTERVAL('0 00:52:00'), 'Fisk consolide son pouvoir.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 5, 'World on Fire', TO_DSINTERVAL('0 00:54:00'), 'Fisk menace de déchirer Hell''s Kitchen.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 6, 'Condemned', TO_DSINTERVAL('0 00:49:00'), 'Daredevil est piégé après le plan de Fisk.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 7, 'Stick', TO_DSINTERVAL('0 00:50:00'), 'Une figure du passé de Murdock revient.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 8, 'Shadows in the Glass', TO_DSINTERVAL('0 00:53:00'), 'Le passé de Fisk est révélé.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 9, 'Speak of the Devil', TO_DSINTERVAL('0 00:58:00'), 'Daredevil affronte ses propres démons.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 10, 'Nelson v. Murdock', TO_DSINTERVAL('0 00:56:00'), 'L''amitié entre Matt et Foggy est testée.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 11, 'The Path of the Righteous', TO_DSINTERVAL('0 00:59:00'), 'Karen et Ben se rapprochent de la vérité.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 12, 'The Ones We Leave Behind', TO_DSINTERVAL('0 00:59:00'), 'Fisk cherche vengeance.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1), 13, 'Daredevil', TO_DSINTERVAL('0 00:54:00'), 'L''affrontement final entre Daredevil et Fisk.');
-- DAREDEVIL S2
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 1, 'Bang', TO_DSINTERVAL('0 00:52:00'), 'Une nouvelle menace émerge à Hell''s Kitchen.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 2, 'Dogs to a Gunfight', TO_DSINTERVAL('0 00:51:00'), 'Daredevil récupère d''une attaque.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 3, 'New York''s Finest', TO_DSINTERVAL('0 00:50:00'), 'Daredevil est piégé face au Punisher.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 4, 'Penny and Dime', TO_DSINTERVAL('0 00:59:00'), 'Karen découvre la vérité sur le Punisher.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 5, 'Kinbaku', TO_DSINTERVAL('0 00:55:00'), 'Une ancienne amante de Matt revient.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 6, 'Regrets Only', TO_DSINTERVAL('0 00:59:00'), 'Matt et Foggy risquent tout pour la justice.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 7, 'Semper Fidelis', TO_DSINTERVAL('0 00:57:00'), 'Le procès du siècle commence.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 8, 'Guilty as Sin', TO_DSINTERVAL('0 00:53:00'), 'Des révélations choquantes au tribunal.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 9, 'Seven Minutes in Heaven', TO_DSINTERVAL('0 00:59:00'), 'Wilson Fisk manipule la prison.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 10, 'The Man in the Box', TO_DSINTERVAL('0 00:52:00'), 'Murdock et Foggy sont pris entre deux feux.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 11, '.380', TO_DSINTERVAL('0 00:50:00'), 'Le Punisher reprend sa guerre.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 12, 'The Dark at the End of the Tunnel', TO_DSINTERVAL('0 00:58:00'), 'Daredevil doit sauver un vieil ami.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 2), 13, 'A Cold Day in Hell''s Kitchen', TO_DSINTERVAL('0 00:59:00'), 'Le final explosif de la saison.');
-- DAREDEVIL S3
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 1, 'Resurrection', TO_DSINTERVAL('0 00:53:00'), 'Matt Murdock est brisé physiquement.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 2, 'Please', TO_DSINTERVAL('0 00:50:00'), 'Matt cherche à comprendre sa mission.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 3, 'No Good Deed', TO_DSINTERVAL('0 00:50:00'), 'Fisk sort de prison sous surveillance.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 4, 'Blindsided', TO_DSINTERVAL('0 00:54:00'), 'Matt infiltre la prison pour des réponses.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 5, 'The Perfect Game', TO_DSINTERVAL('0 00:51:00'), 'Fisk manipule Dex.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 6, 'The Devil You Know', TO_DSINTERVAL('0 00:55:00'), 'Dex devient une arme pour Fisk.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 7, 'Aftermath', TO_DSINTERVAL('0 00:52:00'), 'La presse attaque Daredevil.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 8, 'Upstairs/Downstairs', TO_DSINTERVAL('0 00:51:00'), 'Dex et Fisk se rapprochent.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 9, 'Revelations', TO_DSINTERVAL('0 00:54:00'), 'Matt découvre les secrets de Nadeem.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 10, 'Karen', TO_DSINTERVAL('0 00:48:00'), 'Le passé de Karen est dévoilé.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 11, 'Reunion', TO_DSINTERVAL('0 00:53:00'), 'Dex chasse Matt et Karen.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 12, 'One Last Shot', TO_DSINTERVAL('0 00:56:00'), 'Un dernier plan légal pour arrêter Fisk.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 3), 13, 'A New Napkin', TO_DSINTERVAL('0 00:58:00'), 'Le combat final à trois.');

-- =============================================================================
-- BLOC 3 : Luke Cage & Defenders
-- =============================================================================
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 1, 'Moment of Truth', TO_DSINTERVAL('0 00:54:00'), 'Luke travaille discrètement.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 2, 'Code of the Streets', TO_DSINTERVAL('0 00:56:00'), 'Luke doit agir après une tragédie.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 3, 'Who''s Gonna Take the Weight?', TO_DSINTERVAL('0 00:52:00'), 'Luke s''attaque à Cottonmouth.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 4, 'Step in the Arena', TO_DSINTERVAL('0 00:56:00'), 'Les origines des pouvoirs de Luke.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 5, 'Just to Get a Rep', TO_DSINTERVAL('0 00:51:00'), 'Cottonmouth riposte contre Harlem.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 6, 'Suckas Need Bodyguards', TO_DSINTERVAL('0 00:52:00'), 'Scarfe décide de parler.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 7, 'Manifest', TO_DSINTERVAL('0 00:52:00'), 'Le passé politique de Mariah.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 8, 'Blowin'' Up the Spot', TO_DSINTERVAL('0 00:49:00'), 'Diamondback fait son entrée.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 9, 'DWYCK', TO_DSINTERVAL('0 00:57:00'), 'Luke est blessé et en fuite.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 10, 'Take It Personal', TO_DSINTERVAL('0 00:50:00'), 'Luke découvre la vérité sur Reva.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 11, 'Now You''re Mine', TO_DSINTERVAL('0 00:53:00'), 'Prise d''otage au Harlem''s Paradise.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 12, 'Soliloquy of Chaos', TO_DSINTERVAL('0 00:55:00'), 'Misty Knight cherche la vérité.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 1), 13, 'You Know My Steez', TO_DSINTERVAL('0 00:58:00'), 'Le combat final pour Harlem.');
-- LUKE CAGE S2
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 1, 'Soul Brother #1', TO_DSINTERVAL('0 00:56:00'), 'Luke est une célébrité à Harlem.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 2, 'Straighten It Out', TO_DSINTERVAL('0 00:55:00'), 'Bushmaster arrive en ville.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 3, 'Wig Out', TO_DSINTERVAL('0 00:54:00'), 'Luke s''inquiète pour son héritage.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 4, 'I Get Physical', TO_DSINTERVAL('0 00:52:00'), 'Luke se remet de sa défaite.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 5, 'All Souled Out', TO_DSINTERVAL('0 00:53:00'), 'Luke cherche des fonds légaux.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 6, 'The Basement', TO_DSINTERVAL('0 00:55:00'), 'Luke et Bushmaster s''affrontent encore.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 7, 'On and On', TO_DSINTERVAL('0 00:59:00'), 'Le chaos règne à Harlem.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 8, 'If It Ain''t Rough, It Ain''t Right', TO_DSINTERVAL('0 00:50:00'), 'Shades et Mariah font alliance.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 9, 'For Pete''s Sake', TO_DSINTERVAL('0 00:56:00'), 'Protection rapprochée pour Mariah.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 10, 'The Main Ingredient', TO_DSINTERVAL('0 00:54:00'), 'Danny Rand vient aider Luke.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 11, 'The Creator', TO_DSINTERVAL('0 00:56:00'), 'Le passé de Bushmaster révélé.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 12, 'Can''t Front on Me', TO_DSINTERVAL('0 00:54:00'), 'La guerre des gangs atteint son apogée.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Luke Cage' AND saison_num = 2), 13, 'They Reminisce Over You', TO_DSINTERVAL('0 00:58:00'), 'Luke prend une décision difficile.');
-- DEFENDERS
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 1, 'The H Word', TO_DSINTERVAL('0 00:50:00'), 'Les quatre héros enquêtent séparément.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 2, 'Mean Right Hook', TO_DSINTERVAL('0 00:44:00'), 'Les chemins des héros se croisent.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 3, 'Worst Behavior', TO_DSINTERVAL('0 00:42:00'), 'Les secrets de la Main sont révélés.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 4, 'Royal Dragon', TO_DSINTERVAL('0 00:45:00'), 'L''équipe se réfugie dans un restaurant.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 5, 'Take Shelter', TO_DSINTERVAL('0 00:49:00'), 'La Main menace les proches des héros.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 6, 'Ashes, Ashes', TO_DSINTERVAL('0 00:51:00'), 'L''Iron Fist est la clé.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 7, 'Fish in the Jailhouse', TO_DSINTERVAL('0 00:48:00'), 'La police arrête les Defenders.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Defenders' AND saison_num = 1), 8, 'The Defenders', TO_DSINTERVAL('0 00:44:00'), 'Le combat final sous Midland Circle.');


-- =============================================================================
-- BLOC 4 : KINGDOM
-- =============================================================================
-- KINGDOM (2007) S1
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1), 1, 'Episode 1', TO_DSINTERVAL('0 00:46:00'), 'Peter Kingdom gère les problèmes locaux.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1), 2, 'Episode 2', TO_DSINTERVAL('0 00:47:00'), 'Une noyade suspecte inquiète Peter.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1), 3, 'Episode 3', TO_DSINTERVAL('0 00:46:00'), 'Peter aide un père en deuil.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1), 4, 'Episode 4', TO_DSINTERVAL('0 00:46:00'), 'Un vieux professeur de Peter est accusé.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1), 5, 'Episode 5', TO_DSINTERVAL('0 00:47:00'), 'Un conflit de voisinage tourne mal.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1), 6, 'Episode 6', TO_DSINTERVAL('0 00:47:00'), 'Peter découvre des secrets sur son frère.');
-- KINGDOM (2007) S2
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 2), 1, 'Episode 1', TO_DSINTERVAL('0 00:46:00'), 'Le retour de Kingdom à Market Shipborough.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 2), 2, 'Episode 2', TO_DSINTERVAL('0 00:46:00'), 'Des druides causent des problèmes.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 2), 3, 'Episode 3', TO_DSINTERVAL('0 00:46:00'), 'Une affaire militaire délicate.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 2), 4, 'Episode 4', TO_DSINTERVAL('0 00:46:00'), 'Peter défend un groupe de naturistes.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 2), 5, 'Episode 5', TO_DSINTERVAL('0 00:46:00'), 'Un vol de chevaux de course.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 2), 6, 'Episode 6', TO_DSINTERVAL('0 00:46:00'), 'Une tempête menace la ville.');
-- KINGDOM (2007) S3
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 3), 1, 'Episode 1', TO_DSINTERVAL('0 00:46:00'), 'Peter souffre de pertes de mémoire.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 3), 2, 'Episode 2', TO_DSINTERVAL('0 00:46:00'), 'Lyle a des ennuis.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 3), 3, 'Episode 3', TO_DSINTERVAL('0 00:46:00'), 'Une dispute sur des droits de pêche.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 3), 4, 'Episode 4', TO_DSINTERVAL('0 00:46:00'), 'Peter aide un jeune garçon.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 3), 5, 'Episode 5', TO_DSINTERVAL('0 00:46:00'), 'Une épidémie mystérieuse.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 3), 6, 'Episode 6', TO_DSINTERVAL('0 00:46:00'), 'La fin des aventures de Peter Kingdom.');
-- KINGDOM (2019) S1
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1), 1, 'Episode 1', TO_DSINTERVAL('0 00:56:00'), 'Le prince Lee Chang enquête sur la maladie du roi.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1), 2, 'Episode 2', TO_DSINTERVAL('0 00:54:00'), 'L''épidémie se propage à Dongnae.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1), 3, 'Episode 3', TO_DSINTERVAL('0 00:55:00'), 'La nuit apporte la terreur.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1), 4, 'Episode 4', TO_DSINTERVAL('0 00:50:00'), 'Le prince cherche de l''aide vers Sangju.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1), 5, 'Episode 5', TO_DSINTERVAL('0 00:52:00'), 'Le groupe se prépare à l''attaque.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1), 6, 'Episode 6', TO_DSINTERVAL('0 00:44:00'), 'Une découverte sur la nature des zombies.');
-- KINGDOM (2019) S2
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 2), 1, 'Episode 1', TO_DSINTERVAL('0 00:45:00'), 'Le cauchemar continue à Sangju.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 2), 2, 'Episode 2', TO_DSINTERVAL('0 00:42:00'), 'Le prince infiltre le palais.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 2), 3, 'Episode 3', TO_DSINTERVAL('0 00:48:00'), 'Cho Hak-ju impose son pouvoir.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 2), 4, 'Episode 4', TO_DSINTERVAL('0 00:43:00'), 'La vérité sur la reine.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 2), 5, 'Episode 5', TO_DSINTERVAL('0 00:36:00'), 'Le chaos règne dans la capitale.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 2), 6, 'Episode 6', TO_DSINTERVAL('0 00:51:00'), 'La bataille finale pour le trône.');

-- =============================================================================
-- BLOC 5 : The Boys & Gen V
-- =============================================================================

-- THE BOYS S1
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 1, 'The Name of the Game', TO_DSINTERVAL('0 00:59:00'), 'Hughie rejoint Butcher après la mort de Robin.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 2, 'Cherry', TO_DSINTERVAL('0 00:59:00'), 'Les Boys capturent Translucent.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 3, 'Get Some', TO_DSINTERVAL('0 00:57:00'), 'A-Train fait la course.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 4, 'The Female of the Species', TO_DSINTERVAL('0 00:58:00'), 'Les Boys trouvent la Fille dans un sous-sol.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 5, 'Good for the Soul', TO_DSINTERVAL('0 00:59:00'), 'Enquête à l''Expo Believe.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 6, 'The Innocents', TO_DSINTERVAL('0 00:58:00'), 'Mesmer aide les Boys.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 7, 'The Self-Preservation Society', TO_DSINTERVAL('0 00:57:00'), 'Homelander découvre la trahison.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 1), 8, 'You Found Me', TO_DSINTERVAL('0 01:06:00'), 'La révélation finale sur Becca.');
-- THE BOYS S2
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 1, 'The Big Ride', TO_DSINTERVAL('0 00:58:00'), 'Les Boys sont fugitifs.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 2, 'Proper Preparation and Planning', TO_DSINTERVAL('0 00:59:00'), 'Butcher retrouve son équipe.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 3, 'Over the Hill with the Swords of a Thousand Men', TO_DSINTERVAL('0 01:00:00'), 'Poursuite en bateau avec The Deep.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 4, 'Nothing Like It in the World', TO_DSINTERVAL('0 00:58:00'), 'Road trip pour Hughie et Starlight.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 5, 'We Gotta Go Now', TO_DSINTERVAL('0 00:59:00'), 'Tournage du film Dawn of the Seven.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 6, 'The Bloody Doors Off', TO_DSINTERVAL('0 00:59:00'), 'Infiltration au centre Sage Grove.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 7, 'Butcher, Baker, Candlestick Maker', TO_DSINTERVAL('0 00:59:00'), 'Le procès contre Vought approche.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 2), 8, 'What I Know', TO_DSINTERVAL('0 01:03:00'), 'Affrontement final pour Ryan.');
-- THE BOYS S3
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 1, 'Payback', TO_DSINTERVAL('0 00:58:00'), 'Enquête sur l''arme qui a tué Soldier Boy.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 2, 'The Only Man in the Sky', TO_DSINTERVAL('0 00:57:00'), 'Homelander perd le contrôle.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 3, 'Barbary Coast', TO_DSINTERVAL('0 00:55:00'), 'Grace Mallory raconte l''histoire de Payback.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 4, 'Glorious Five Year Plan', TO_DSINTERVAL('0 00:59:00'), 'Voyage en Russie.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 5, 'The Last Time to Look on This World of Lies', TO_DSINTERVAL('0 00:58:00'), 'Hughie et Butcher utilisent le V temporaire.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 6, 'Herogasm', TO_DSINTERVAL('0 00:58:00'), 'L''infâme orgie des super-héros.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 7, 'Here Comes a Candle to Light You to Bed', TO_DSINTERVAL('0 00:59:00'), 'Le passé de Black Noir.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 3), 8, 'The Instant White-Hot Wild', TO_DSINTERVAL('0 01:04:00'), 'Bataille à la tour Vought.');
-- THE BOYS S4
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 1, 'Department of Dirty Tricks', TO_DSINTERVAL('0 00:59:00'), 'Les Boys cherchent à tuer Neuman.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 2, 'Life Among the Septics', TO_DSINTERVAL('0 00:58:00'), 'Ryan s''éloigne de son père.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 3, 'We''ll Keep the Red Flag Flying Here', TO_DSINTERVAL('0 00:59:00'), 'Homelander rassemble ses alliés.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 4, 'Wisdom of the Ages', TO_DSINTERVAL('0 00:57:00'), 'Firecracker manipule l''opinion.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 5, 'Beware the Jabberwock, My Son', TO_DSINTERVAL('0 00:58:00'), 'Les super-animaux sont lâchés.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 6, 'Dirty Business', TO_DSINTERVAL('0 00:59:00'), 'Infiltration chez Tek Knight.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 7, 'The Insider', TO_DSINTERVAL('0 00:59:00'), 'Le plan de Sister Sage.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 4), 8, 'Assassination Run', TO_DSINTERVAL('0 01:05:00'), 'Le jour de la certification présidentielle.');
-- GEN V S1
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 1, 'God U.', TO_DSINTERVAL('0 00:52:00'), 'Marie Moreau arrive à l''université Godolkin.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 2, 'First Day', TO_DSINTERVAL('0 00:48:00'), 'Mystères autour de Golden Boy.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 3, '#ThinkBrink', TO_DSINTERVAL('0 00:45:00'), 'Gala de charité et enquêtes.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 4, 'The Whole Truth', TO_DSINTERVAL('0 00:46:00'), 'Tek Knight vient enquêter sur le campus.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 5, 'Welcome to the Monster Club', TO_DSINTERVAL('0 00:49:00'), 'Les étudiants perdent la mémoire.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 6, 'Jumanji', TO_DSINTERVAL('0 00:47:00'), 'Voyage dans l''esprit de Cate.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 7, 'Sick', TO_DSINTERVAL('0 00:43:00'), 'Victoria Neuman visite le campus.');
INSERT INTO episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis) VALUES ((SELECT saison_id FROM saison NATURAL JOIN serie WHERE serie_titre = 'Gen V' AND saison_num = 1), 8, 'Guardians of Godolkin', TO_DSINTERVAL('0 00:44:00'), 'Révolte des sujets de test du Woods.');
COMMIT;


-- =============================================================================
-- BLOC 6 : PERSONNES , SPINOFFS, CREDITS, VALIDATION
-- =============================================================================
-- PERSONNES
INSERT INTO personne (personne_nom, personne_prenom) VALUES ('Cox', 'Charlie Thomas');
INSERT INTO personne (personne_nom, personne_prenom) VALUES ('D''Onofrio', 'Vincent');
INSERT INTO personne (personne_nom, personne_prenom) VALUES ('Colter', 'Mike');
INSERT INTO personne (personne_nom, personne_prenom) VALUES ('Fry', 'Stephen John');
INSERT INTO personne (personne_nom, personne_prenom) VALUES ('Ju', 'Ji-hoon');
INSERT INTO personne (personne_nom, personne_prenom) VALUES ('Urban', 'Karl-Heinz');
INSERT INTO personne (personne_nom, personne_prenom) VALUES ('Starr', 'Antony');
INSERT INTO personne (personne_nom, personne_prenom) VALUES ('Kripke', 'Eric');
INSERT INTO personne (personne_nom, personne_prenom) VALUES ('Sinclair', 'Jaz');
INSERT INTO personne (personne_nom, personne_prenom) VALUES ('Goddard', 'Drew');
COMMIT;


-- INSERTION SPINOFFS
INSERT INTO spinoff (spinoff_parent, spinoff_enfant) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'Daredevil'), (SELECT serie_id FROM serie WHERE serie_titre = 'The Defenders'));
INSERT INTO spinoff (spinoff_parent, spinoff_enfant) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'Luke Cage'), (SELECT serie_id FROM serie WHERE serie_titre = 'The Defenders'));
INSERT INTO spinoff (spinoff_parent, spinoff_enfant) VALUES ((SELECT serie_id FROM serie WHERE serie_titre = 'The Boys'), (SELECT serie_id FROM serie WHERE serie_titre = 'Gen V'));
COMMIT;

-- INSERTION CREDITS
INSERT INTO credit (episode_id, personne_id, credit_type) VALUES ((SELECT episode_id FROM episode NATURAL JOIN saison NATURAL JOIN serie WHERE serie_titre = 'Daredevil' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM personne WHERE personne_nom = 'Cox' AND personne_prenom = 'Charlie Thomas'), 'Acteur');
INSERT INTO credit (episode_id, personne_id, credit_type) VALUES ((SELECT episode_id FROM episode NATURAL JOIN saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2007-04-22' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM personne WHERE personne_nom = 'Fry' AND personne_prenom = 'Stephen John'), 'Acteur');
INSERT INTO credit (episode_id, personne_id, credit_type) VALUES ((SELECT episode_id FROM episode NATURAL JOIN saison NATURAL JOIN serie WHERE serie_titre = 'Kingdom' AND serie_date_sortie = DATE '2019-01-25' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM personne WHERE personne_nom = 'Ju' AND personne_prenom = 'Ji-hoon'), 'Acteur');
INSERT INTO credit (episode_id, personne_id, credit_type) VALUES ((SELECT episode_id FROM episode NATURAL JOIN saison NATURAL JOIN serie WHERE serie_titre = 'The Boys' AND saison_num = 1 AND episode_num = 1), (SELECT personne_id FROM personne WHERE personne_nom = 'Urban' AND personne_prenom = 'Karl-Heinz'), 'Acteur');
COMMIT;
S