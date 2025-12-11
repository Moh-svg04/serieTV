-- =============================================================================
-- TRIGGER 1 : PAR LIGNE
-- À chaque fois qu'un épisode est ajouté, 
-- le trigger va calculer combien d'épisodes contient la saison concernée à cet instant T et
-- l'inscrire dans ce journal.
-- =============================================================================

DROP TABLE IF EXISTS P10_journal_activite;

CREATE TABLE P10_journal_activite (
    id_log SERIAL PRIMARY KEY,
    nom_serie VARCHAR(100),
    saison_concernee INT,
    nombre_episodes_actuel INT,
    date_ajout TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. La Fonction du Trigger
CREATE OR REPLACE FUNCTION P10_TRACE_AJOUT_EPISODE() 
RETURNS TRIGGER AS $$
DECLARE
    v_nb_total INT;
    v_titre_serie VARCHAR;
BEGIN
    -- CALCUL 1 : Compter combien d'épisodes il y a maintenant dans cette saison
    SELECT COUNT(*) INTO v_nb_total
    FROM P10_episode
    WHERE saison_id = NEW.saison_id;

    -- Récupérer le nom de la série 
    SELECT S.serie_titre INTO v_titre_serie
    FROM P10_serie S
    JOIN P10_saison SA ON S.serie_id = SA.serie_id
    WHERE SA.saison_id = NEW.saison_id;

    -- Remplir la table de journal avec l'info calculée
    INSERT INTO P10_journal_activite (nom_serie, saison_concernee, nombre_episodes_actuel)
    VALUES (v_titre_serie, (SELECT saison_num FROM P10_saison WHERE saison_id = NEW.saison_id), v_nb_total);

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 3. Le Déclencheur (Trigger)
DROP TRIGGER IF EXISTS P10_TRG_JOURNAL ON P10_episode;

CREATE TRIGGER P10_TRG_JOURNAL
    AFTER INSERT ON P10_episode
    FOR EACH ROW
    EXECUTE FUNCTION P10_TRACE_AJOUT_EPISODE();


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


/*
pour le premier trigger on doit revoyer une information calculable ou une table regroupant des infos calcuclables  pour avoir tous les points sinon on aura correcte mais basique 
*/