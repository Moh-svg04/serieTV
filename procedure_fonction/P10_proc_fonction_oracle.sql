-- =============================================================================
-- 0. PRÉREQUIS : TYPES POUR LA FONCTION TABLE
-- =============================================================================

-- A. Nettoyage des types
BEGIN
    EXECUTE IMMEDIATE 'DROP TYPE P10_casting_tab FORCE';
    EXECUTE IMMEDIATE 'DROP TYPE P10_casting_row FORCE';
EXCEPTION WHEN OTHERS THEN NULL; 
END;
/

-- B. Création de l'objet Ligne
CREATE OR REPLACE TYPE P10_casting_row AS OBJECT (
    nom_acteur VARCHAR2(100),
    prenom_acteur VARCHAR2(100),
    role_joue VARCHAR2(50)
);
/

-- C. Création du tableau d'objets
CREATE OR REPLACE TYPE P10_casting_tab AS TABLE OF P10_casting_row;
/


-- =============================================================================
-- 1. PROCÉDURE D'ÉDITION (P10_AJOUTER_EPISODE)
-- =============================================================================
CREATE OR REPLACE PROCEDURE P10_AJOUTER_EPISODE(
    p_titre_serie IN VARCHAR2,
    p_num_saison IN NUMBER,
    p_num_episode IN NUMBER,
    p_titre_episode IN VARCHAR2,
    p_duree IN INTERVAL DAY TO SECOND, 
    p_synopsis IN CLOB
)
IS
    v_serie_id NUMBER;
    v_saison_id NUMBER;
BEGIN
    -- 1. Récupérer l'ID de la série
    BEGIN
        SELECT serie_id INTO v_serie_id 
        FROM P10_serie 
        WHERE serie_titre = p_titre_serie 
        FETCH FIRST 1 ROWS ONLY; 
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20001, 'Erreur : La série "' || p_titre_serie || '" n''existe pas.');
    END;

    -- 2. Chercher l'ID de la saison
    BEGIN
        SELECT saison_id INTO v_saison_id 
        FROM P10_saison 
        WHERE serie_id = v_serie_id AND saison_num = p_num_saison;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            -- 3. Si la saison n'existe pas, on la crée
            INSERT INTO P10_saison (serie_id, saison_num, saison_date_sortie)
            VALUES (v_serie_id, p_num_saison, SYSDATE)
            RETURNING saison_id INTO v_saison_id;
            
            DBMS_OUTPUT.PUT_LINE('Info : La saison ' || p_num_saison || ' a été créée automatiquement.');
    END;

    -- 4. Insérer l'épisode
    INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis)
    VALUES (v_saison_id, p_num_episode, p_titre_episode, p_duree, p_synopsis);

    DBMS_OUTPUT.PUT_LINE('Succès : Épisode "' || p_titre_episode || '" ajouté à la série "' || p_titre_serie || '".');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Une erreur inattendue est survenue : ' || SQLERRM);
        ROLLBACK;
END;
/


-- =============================================================================
-- 2. FONCTION RETOURNANT UNE VALEUR SIMPLE (P10_CALCUL_DUREE_TOTAL)
-- =============================================================================
CREATE OR REPLACE FUNCTION P10_CALCUL_DUREE_TOTAL(p_serie_id IN NUMBER)
RETURN INTERVAL DAY TO SECOND
IS
    v_duree_totale INTERVAL DAY TO SECOND;
BEGIN
    SELECT NUMTODSINTERVAL(SUM(
        EXTRACT(DAY FROM episode_duree) * 86400 +
        EXTRACT(HOUR FROM episode_duree) * 3600 +
        EXTRACT(MINUTE FROM episode_duree) * 60 +
        EXTRACT(SECOND FROM episode_duree)
    ), 'SECOND')
    INTO v_duree_totale
    FROM P10_episode E
    JOIN P10_saison S ON E.saison_id = S.saison_id
    WHERE S.serie_id = p_serie_id;

    IF v_duree_totale IS NULL THEN
        RETURN INTERVAL '0' SECOND;
    END IF;

    RETURN v_duree_totale;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur lors du calcul de la durée.');
        RETURN NULL;
END;
/


-- =============================================================================
-- 3. FONCTION RETOURNANT UN ENSEMBLE 
-- =============================================================================
CREATE OR REPLACE FUNCTION P10_GET_CASTING(p_serie_id IN NUMBER)
RETURN P10_casting_tab PIPELINED
IS
BEGIN
    FOR r IN (
        SELECT DISTINCT P.personne_nom, P.personne_prenom, C.credit_type
        FROM P10_personne P
        JOIN P10_credit C ON P.personne_id = C.personne_id
        JOIN P10_episode E ON C.episode_id = E.episode_id
        JOIN P10_saison S ON E.saison_id = S.saison_id
        WHERE S.serie_id = p_serie_id
        ORDER BY P.personne_nom
    ) LOOP
        PIPE ROW(P10_casting_row(r.personne_nom, r.personne_prenom, r.credit_type));
    END LOOP;
    RETURN;
EXCEPTION
    WHEN OTHERS THEN
         RETURN;
END;
/


-- =============================================================================
-- 4. PROCÉDURE AVEC CURSEUR (P10_ANALYSE_SAISONS)
-- =============================================================================
CREATE OR REPLACE PROCEDURE P10_ANALYSE_SAISONS(p_serie_titre IN VARCHAR2)
IS
    CURSOR cur_saisons (p_titre VARCHAR2) IS 
        SELECT SA.saison_num, COUNT(E.episode_id) as nb_episodes
        FROM P10_saison SA
        JOIN P10_serie SE ON SA.serie_id = SE.serie_id
        LEFT JOIN P10_episode E ON SA.saison_id = E.saison_id
        WHERE SE.serie_titre = p_titre
        GROUP BY SA.saison_num
        ORDER BY SA.saison_num; 
    v_serie_found BOOLEAN := FALSE;
BEGIN
    FOR r IN cur_saisons(p_serie_titre) LOOP
        v_serie_found := TRUE;
        DBMS_OUTPUT.PUT_LINE('Série : ' || p_serie_titre || ', Saison ' || r.saison_num || ' contient ' || r.nb_episodes || ' épisodes.');
    END LOOP;

    IF NOT v_serie_found THEN
        DBMS_OUTPUT.PUT_LINE('Aucune saison trouvée pour la série "' || p_serie_titre || '" (ou série inexistante).');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur curseur : ' || SQLERRM);
END;
/


-- =============================================================================
-- JEU DE TESTS
-- =============================================================================

-- 1. TEST PROCÉDURE (Ajout épisode)
BEGIN
    P10_AJOUTER_EPISODE(
        'The Boys', 
        4, 
        9, 
        'Bonus Episode', 
        TO_DSINTERVAL('0 00:10:00'),
        'Un court métrage bonus.'
    );
    COMMIT;
END;
/

-- Vérifie si l'épisode 9 a bien été créé
SELECT * FROM P10_episode 
WHERE episode_titre = 'Bonus Episode';

-- 2. TEST FONCTION SIMPLE (Durée totale)
SELECT P10_CALCUL_DUREE_TOTAL( 
    (SELECT serie_id FROM P10_serie WHERE serie_titre='The Boys' FETCH FIRST 1 ROWS ONLY) 
) FROM DUAL;


-- 3. TEST FONCTION TABLE (Casting)
SELECT * FROM TABLE(
    P10_GET_CASTING( (SELECT serie_id FROM P10_serie WHERE serie_titre='Daredevil' FETCH FIRST 1 ROWS ONLY) )
);


-- 4. TEST CURSEUR (Analyse)
BEGIN
    P10_ANALYSE_SAISONS('Luke Cage');
END;
/