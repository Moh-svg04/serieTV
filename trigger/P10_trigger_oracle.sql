-- Active l'affichage pour voir les messages
SET SERVEROUTPUT ON;

-- =============================================================================
-- TRIGGER 1 : PAR LIGNE (FOR EACH ROW)
-- Objectif : Confirmer l'ajout de chaque épisode avec le titre de la série.
-- =============================================================================
CREATE OR REPLACE TRIGGER TRG_P10_CONFIRM_INSERT
AFTER INSERT ON P10_episode
FOR EACH ROW
DECLARE
    v_titre_serie VARCHAR2(255);
BEGIN
    -- On récupère le titre de la série liée à la saison de l'épisode
    SELECT S.serie_titre INTO v_titre_serie
    FROM P10_serie S
    JOIN P10_saison SA ON S.serie_id = SA.serie_id
    WHERE SA.saison_id = :NEW.saison_id;

    -- Affichage du message de confirmation
    DBMS_OUTPUT.PUT_LINE('>>> [LIGNE] Succès : Épisode "' || :NEW.episode_titre || '" ajouté à la série "' || v_titre_serie || '".');
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('>>> [LIGNE] Succès : Épisode ajouté (Série inconnue).');
END;
/

-- =============================================================================
-- TRIGGER 2 : GLOBAL (FOR EACH STATEMENT)
-- Objectif : Compter et afficher le total d'épisodes UNIQUEMENT pour la série modifiée.
-- Note : Sur Oracle, on utilise un "COMPOUND TRIGGER" pour faire ça proprement.
-- =============================================================================
CREATE OR REPLACE TRIGGER TRG_P10_COMPTEUR_SERIE
FOR INSERT ON P10_episode
COMPOUND TRIGGER

    -- On prépare une liste pour retenir les IDs des séries touchées par l'insertion
    TYPE t_list_ids IS TABLE OF NUMBER INDEX BY PLS_INTEGER;
    v_series_ids t_list_ids;
    v_idx NUMBER := 0;

    -- PHASE 1 : À chaque ligne insérée, on note l'ID de la série
    AFTER EACH ROW IS
        v_id_serie_temp NUMBER;
    BEGIN
        SELECT serie_id INTO v_id_serie_temp
        FROM P10_saison
        WHERE saison_id = :NEW.saison_id;

        v_idx := v_idx + 1;
        v_series_ids(v_idx) := v_id_serie_temp;
    EXCEPTION
        WHEN OTHERS THEN NULL; -- Sécurité
    END AFTER EACH ROW;

    -- PHASE 2 : Une fois tout fini, on compte et on affiche
    AFTER STATEMENT IS
        v_total NUMBER;
        v_titre_serie VARCHAR2(255);
    BEGIN
        -- On parcourt la liste des séries qu'on a notées
        IF v_idx > 0 THEN
            FOR i IN 1 .. v_series_ids.COUNT LOOP
                
                -- On récupère le nom et le total
                SELECT serie_titre INTO v_titre_serie 
                FROM P10_serie WHERE serie_id = v_series_ids(i);

                SELECT COUNT(*) INTO v_total
                FROM P10_episode E
                JOIN P10_saison S ON E.saison_id = S.saison_id
                WHERE S.serie_id = v_series_ids(i);

                -- On affiche le bilan
                DBMS_OUTPUT.PUT_LINE('--- [GLOBAL] Mise à jour Série "' || v_titre_serie || '" : contient maintenant ' || v_total || ' épisodes au total. ---');
            END LOOP;
        END IF;
    END AFTER STATEMENT;

END;
/