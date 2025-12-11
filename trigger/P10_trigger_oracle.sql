-- =============================================================================
-- TRIGGER 1 : PAR LIGNE
-- Objectif : Confirmer l'ajout ligne par ligne
-- =============================================================================

CREATE OR REPLACE TRIGGER P10_TRG_CONFIRM_INSERT
AFTER INSERT ON P10_episode
REFERENCING NEW AS NOUVEAU
FOR EACH ROW
DECLARE
    v_titre_serie VARCHAR2(255);
BEGIN
    -- On récupère le titre de la série liée à la saison
    SELECT S.serie_titre INTO v_titre_serie
    FROM P10_serie S
    JOIN P10_saison SA ON S.serie_id = SA.serie_id
    WHERE SA.saison_id = :NOUVEAU.saison_id;

    -- Affichage console
    DBMS_OUTPUT.PUT_LINE('Succès : Épisode ajouté à "' || v_titre_serie || '"');
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        NULL;
END;
/


-- =============================================================================
-- TRIGGER 2 : GLOBAL / COMPOUND
-- Objectif : Compter le total une seule fois à la fin de l'instruction
-- =============================================================================

CREATE OR REPLACE TRIGGER P10_TRG_COMPTEUR_SERIE
FOR INSERT ON P10_episode
REFERENCING NEW AS NOUVEAU
COMPOUND TRIGGER

    -- Tableau pour stocker les IDs des séries impactées par l'insertion
    TYPE t_list_ids IS TABLE OF NUMBER INDEX BY PLS_INTEGER;
    v_series_ids t_list_ids;
    v_idx NUMBER := 0;

    -- PHASE 1 : À chaque ligne insérée, on mémorise l'ID de la série
    AFTER EACH ROW IS
        v_id_serie_temp NUMBER;
    BEGIN
        SELECT serie_id INTO v_id_serie_temp
        FROM P10_saison
        WHERE saison_id = :NOUVEAU.saison_id;

        v_idx := v_idx + 1;
        v_series_ids(v_idx) := v_id_serie_temp;
    EXCEPTION
        WHEN OTHERS THEN NULL;
    END AFTER EACH ROW;

    -- PHASE 2 : Une fois tout inséré, on compte et on affiche
    AFTER STATEMENT IS
        v_total NUMBER;
        v_titre_serie VARCHAR2(255);
    BEGIN
        IF v_idx > 0 THEN
            FOR i IN 1 .. v_series_ids.COUNT LOOP
                -- On récupère le titre pour l'affichage
                SELECT serie_titre INTO v_titre_serie 
                FROM P10_serie WHERE serie_id = v_series_ids(i);

                -- On compte le nombre total d'épisodes actuel
                SELECT COUNT(*) INTO v_total
                FROM P10_episode E
                JOIN P10_saison S ON E.saison_id = S.saison_id
                WHERE S.serie_id = v_series_ids(i);

                DBMS_OUTPUT.PUT_LINE('--- [TRIGGER GLOBAL] Bilan Série "' || v_titre_serie || '" : Total = ' || v_total || ' épisodes. ---');
            END LOOP;
        END IF;
    END AFTER STATEMENT;

END;
/


-- =============================================================================
-- TESTS
-- =============================================================================

-- TEST A : INSERTION SIMPLE (1 ligne)
BEGIN
    INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis)
    VALUES (
        (SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre = 'Gen V' AND saison_num = 1),
        99, 
        'Test Unitaire Trigger Simple', 
        TO_DSINTERVAL('0 00:05:00'), 
        'Synopsis Test'
    );
    COMMIT;
END;
/
