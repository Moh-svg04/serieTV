-- Fichier de création des triggers pour PostgreSQL

-- 1 Trigger pour chaque ligne édité avec fonction (table) P10_TRACE_AJOUT_EPISODE 

-- 1.1 Suppression de la Table préventive
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE P10_journal_activite CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

-- 1.2 Création de la table de stockage
CREATE TABLE P10_journal_activite (
    id_log NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom_serie VARCHAR2(100),
    saison_concernee NUMBER,
    nombre_episodes_actuel NUMBER,
    date_ajout TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
/

-- 1.3 La Fonction P10_TRACE_AJOUT_EPISODE, qui va afficher ligne par ligne, la réussite ou non, de l'insertion d'un épisode

-- 1.7 suppression préventive du trigger
-- 1.8 Creation du trigger de P10_TRACE_AJOUT_EPISODE pour chaque ligne édité
CREATE OR REPLACE TRIGGER P10_TRG_JOURNAL
    AFTER INSERT ON P10_episode
    FOR EACH ROW
DECLARE
    v_nb_total NUMBER;
    v_titre_serie VARCHAR2(255);
    v_saison_num NUMBER;
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    -- 1.4 compter combien d'épisodes il y a maintenant dans cette saison
    SELECT COUNT(*) INTO v_nb_total
    FROM P10_episode
    WHERE saison_id = :NEW.saison_id;

    -- 1.5 Récupérer le nom de la série pour l'affiche final
    SELECT S.serie_titre, SA.saison_num INTO v_titre_serie, v_saison_num
    FROM P10_serie S
    JOIN P10_saison SA ON S.serie_id = SA.serie_id
    WHERE SA.saison_id = :NEW.saison_id;

    -- 1.6 Remplir la table de journal avec l'info calculée
    INSERT INTO P10_journal_activite (nom_serie, saison_concernee, nombre_episodes_actuel)
    VALUES (v_titre_serie, v_saison_num, v_nb_total);

    COMMIT;
END;
/


-- 2. Trigger pour l'ensemble des lignes édités avec fonction P10_AFFICHER_TOTAL_SERIE 
-- la fonction P10_AFFICHER_TOTAL_SERIE qui affiche le nouveau total d'épisodes après une insertion
-- creation du trigger de P10_AFFICHER_TOTAL_SERIE pour l'ensemble des lignes édités
CREATE OR REPLACE TRIGGER P10_TRG_COMPTEUR_SERIE
    FOR INSERT ON P10_episode
    COMPOUND TRIGGER

    TYPE t_saison_list IS TABLE OF NUMBER INDEX BY PLS_INTEGER;
    v_saisons_touchees t_saison_list;
    v_idx PLS_INTEGER := 0;

    AFTER EACH ROW IS
    BEGIN
        v_idx := v_idx + 1;
        v_saisons_touchees(v_idx) := :NEW.saison_id;
    END AFTER EACH ROW;

    AFTER STATEMENT IS
        v_serie_rec_titre VARCHAR2(255);
        v_serie_rec_id NUMBER;
        v_total NUMBER;
    BEGIN
        FOR i IN 1 .. v_saisons_touchees.COUNT LOOP
            BEGIN
                SELECT S.serie_id, S.serie_titre INTO v_serie_rec_id, v_serie_rec_titre
                FROM P10_saison SA
                JOIN P10_serie S ON SA.serie_id = S.serie_id
                WHERE SA.saison_id = v_saisons_touchees(i)
                FETCH FIRST 1 ROWS ONLY;
                
                -- On compte le total d'épisode pour CHAQUE serie
                SELECT COUNT(*) INTO v_total
                FROM P10_episode E
                JOIN P10_saison S ON E.saison_id = S.saison_id
                WHERE S.serie_id = v_serie_rec_id;

                -- Affichage
                DBMS_OUTPUT.PUT_LINE('Mise à jour Série "' || v_serie_rec_titre || '" : contient maintenant ' || v_total || ' épisodes au total.');
            EXCEPTION
                WHEN NO_DATA_FOUND THEN NULL;
            END;
        END LOOP;
    END AFTER STATEMENT;
END P10_TRG_COMPTEUR_SERIE;
/



/*
    Tests Unitaires :
    Doit afficher les episodes ajoutés a la serie et le nouveaux nombres d'episodes dans la serie
*/
INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis)
VALUES 
    ((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre='Gen V' AND saison_num=1), 
     11, 'Test Unitaire A', INTERVAL '00:05:00' HOUR TO SECOND, 'Test A');

INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis)
VALUES 
    ((SELECT saison_id FROM P10_saison NATURAL JOIN P10_serie WHERE serie_titre='Gen V' AND saison_num=1), 
     12, 'Test Unitaire B', INTERVAL '00:05:00' HOUR TO SECOND, 'Test B');

