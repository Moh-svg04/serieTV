-- =============================================================================
-- TRIGGER 1 : PAR LIGNE (FOR EACH ROW)
-- Objectif : Confirmer l'ajout
-- =============================================================================

-- A. La Fonction
CREATE OR REPLACE FUNCTION P10_AFFICHER_INFO_EPISODE() RETURNS TRIGGER AS $$
DECLARE
    -- On déclare des variables pour stocker les valeurs de la nouvelle ligne
    titre_serie VARCHAR;
BEGIN
    -- On récupère le titre de la série
    SELECT S.serie_titre INTO titre_serie
    FROM P10_serie S
    JOIN P10_saison SA ON S.serie_id = SA.serie_id
    WHERE SA.saison_id = NEW.saison_id;

    -- Affichage
    RAISE NOTICE 'Épisode "%" ajouté à la série "%".', NEW.episode_titre, titre_serie;

    RETURN NEW; -- Obligatoire pour valider l'insertion
END;
$$ LANGUAGE plpgsql;

-- B. Le Déclencheur
DROP TRIGGER IF EXISTS P10_TRG_CONFIRM_INSERT ON P10_episode;

CREATE TRIGGER P10_TRG_CONFIRM_INSERT
    AFTER INSERT ON P10_episode
    FOR EACH ROW
    EXECUTE FUNCTION P10_AFFICHER_INFO_EPISODE();


-- =============================================================================
-- 2. TRIGGER GLOBAL (FOR EACH STATEMENT)
-- Objectif : Compter le total d'épisodes modifiées
-- =============================================================================

-- A. La Fonction
CREATE OR REPLACE FUNCTION P10_AFFICHER_TOTAL_SERIE() RETURNS TRIGGER AS $$
DECLARE
    -- Curseur pour parcourir les séries impactées (si on ajoute des épisodes à plusieurs séries d'un coup)
    cur_series_touchees CURSOR FOR 
        SELECT DISTINCT S.serie_id, S.serie_titre
        FROM episodes_ajoutes E_NEW
        JOIN P10_saison SA ON E_NEW.saison_id = SA.saison_id
        JOIN P10_serie S ON SA.serie_id = S.serie_id;
        
    v_serie_rec RECORD;
    v_total INT;
BEGIN
    -- On boucle sur chaque série qui vient de recevoir un nouvel épisode
    OPEN cur_series_touchees;
    LOOP
        FETCH cur_series_touchees INTO v_serie_rec;
        EXIT WHEN NOT FOUND;

        -- On compte le total pour CHAQUE serie
        SELECT COUNT(*) INTO v_total
        FROM P10_episode E
        JOIN P10_saison S ON E.saison_id = S.saison_id
        WHERE S.serie_id = v_serie_rec.serie_id;

        -- Affichage ciblé
        RAISE NOTICE '--- Mise à jour Série "%" : contient maintenant % épisodes au total. ---', 
                     v_serie_rec.serie_titre, v_total;
    END LOOP;
    CLOSE cur_series_touchees;
    
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;


-- B. Le Déclencheur 
DROP TRIGGER IF EXISTS P10_TRG_COMPTEUR_SERIE ON P10_episode;

CREATE TRIGGER P10_TRG_COMPTEUR_SERIE
    AFTER INSERT ON P10_episode
    REFERENCING NEW TABLE AS episodes_ajoutes -- On insere les episodes qu'on vient d'ajouter, pour pouvoir les trouver dans la fonction
    FOR EACH STATEMENT
    EXECUTE FUNCTION P10_AFFICHER_TOTAL_SERIE();


-- =============================================================================
-- 3. Tests Unitaires
-- Objectif : doit afficher les episodes ajoutés a la serie et le nouveaux nombres d'episodes dans la serie
-- =============================================================================

INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis)
VALUES 
    ((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre='Gen V' AND saison_num=1), 
     11, 'Test Unitaire A', '00:05:00', 'Test A'),
    ((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre='Gen V' AND saison_num=1), 
     12, 'Test Unitaire B', '00:05:00', 'Test B');