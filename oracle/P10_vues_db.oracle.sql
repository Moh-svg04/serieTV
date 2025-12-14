-- Fichier de création des vues pour Oracle

-- 1. Vue : Statistiques des Séries (P10_V_SERIES_STATS) 
-- Cette vue affiche les données dispersées (Séries, Saisons, Épisodes) en un ensemble
-- Permet d'éviter de réécrire la jointure complexe

CREATE OR REPLACE VIEW P10_V_SERIES_STATS AS
SELECT 
    S.serie_titre, 
    COUNT(DISTINCT SA.saison_id) AS nb_saisons, 
    COUNT(E.episode_id) AS nb_episodes,
    S.serie_date_sortie AS date_de_sortie
FROM P10_serie S
LEFT JOIN P10_saison SA ON S.serie_id = SA.serie_id
LEFT JOIN P10_episode E ON SA.saison_id = E.saison_id
GROUP BY S.serie_id, S.serie_titre, S.serie_date_sortie;


-- 2. Vue : Casting Complet (P10_V_CASTING_COMPLET)
-- Cette vue affiche les informations complète du casting dans la serie choisie

CREATE OR REPLACE VIEW P10_V_CASTING_COMPLET AS
SELECT 
    S.serie_titre,
    P.personne_nom,
    P.personne_prenom,
    C.credit_type
FROM P10_serie S
JOIN P10_saison SA ON S.serie_id = SA.serie_id
JOIN P10_episode E ON SA.saison_id = E.saison_id
JOIN P10_credit C ON E.episode_id = C.episode_id
JOIN P10_personne P ON C.personne_id = P.personne_id;

-- 3. Vue : Spinoffs Lisibles (P10_V_LISTE_SPINOFFS)
-- Cette vue affiche liste des tous les spin-off 

CREATE OR REPLACE VIEW P10_V_LISTE_SPINOFFS AS
SELECT 
    Pere.serie_titre AS Serie_Originale,
    Fille.serie_titre AS Serie_Derivee
FROM P10_spinoff SP
JOIN P10_serie Pere ON SP.spinoff_parent = Pere.serie_id
JOIN P10_serie Fille ON SP.spinoff_enfant = Fille.serie_id;


/*
    Tests Unitaires :
*/
SELECT * FROM P10_V_SERIES_STATS;
SELECT * FROM P10_V_CASTING_COMPLET;
SELECT * FROM P10_V_LISTE_SPINOFFS;

