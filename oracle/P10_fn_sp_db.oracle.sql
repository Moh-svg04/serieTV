-- Fichier de creation des fonctions et des procedures des tables pour Oracle

/* 1. PROCÉDURE D'ÉDITION
Procédure P10_AJOUTER_EPISODE
Rôle : Ajoute un épisode.  Crée la saison si elle n'existe pas.
*/

CREATE OR REPLACE PROCEDURE P10_AJOUTER_EPISODE(
    p_titre_serie VARCHAR2,
    p_date_serie DATE,
    p_num_saison NUMBER,
    p_num_episode NUMBER,
    p_titre_ep VARCHAR2,
    p_duree INTERVAL DAY TO SECOND,
    p_synopsis CLOB
)
AS
    v_serie_id  NUMBER;
    v_saison_id NUMBER;
BEGIN
    -- 1. Récupérer l'ID de la série
    SELECT serie_id
    INTO v_serie_id
    FROM P10_serie
    WHERE serie_titre = p_titre_serie
      AND serie_date_sortie = p_date_serie;

    -- 2. Gestion de la saison (Récupération ou Création)
    BEGIN
        SELECT saison_id
        INTO v_saison_id
        FROM P10_saison
        WHERE serie_id = v_serie_id
          AND saison_num = p_num_saison;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            -- CORRECTION : On laisse l'ID se générer tout seul (pas de Sequence)
            INSERT INTO P10_saison (serie_id, saison_num, saison_date_sortie)
            VALUES (v_serie_id, p_num_saison, p_date_serie)
            RETURNING saison_id INTO v_saison_id;

            DBMS_OUTPUT.PUT_LINE('Info : La saison ' || p_num_saison || ' a été créée automatiquement.');
    END;

    -- 3. Ajout de l'épisode
    -- CORRECTION : On retire episode_id et la séquence, on laisse l'auto-incrément faire
    INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis)
    VALUES (v_saison_id, p_num_episode, p_titre_ep, p_duree, p_synopsis);

    DBMS_OUTPUT.PUT_LINE('Succès :  Épisode "' || p_titre_ep || '" ajouté à la série "' || p_titre_serie || '".');

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'Erreur : La série "' || p_titre_serie || '" n''existe pas.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur : ' || SQLERRM);
        ROLLBACK;
        RAISE;
END;
/
/* 2. FONCTION RETOURNANT UNE VALEUR SIMPLE
Fonction P10_CALCUL_DUREE_TOTAL
Rôle : Calcule la durée totale de visionnage d'une série.
 */
CREATE OR REPLACE FUNCTION P10_CALCUL_DUREE_TOTAL(p_serie_id NUMBER)
RETURN INTERVAL DAY TO SECOND
AS
    v_duree_totale INTERVAL DAY TO SECOND;
BEGIN
SELECT NUMTODSINTERVAL(SUM(EXTRACT(SECOND FROM E.episode_duree) + EXTRACT(MINUTE FROM E.episode_duree)*60 + EXTRACT(HOUR FROM E.episode_duree)*3600), 'SECOND')
INTO v_duree_totale
FROM P10_episode E
         JOIN P10_saison S ON E.saison_id = S. saison_id
WHERE S.serie_id = p_serie_id;

RETURN NVL(v_duree_totale, NUMTODSINTERVAL(0, 'SECOND'));

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur lors du calcul de la durée pour la série ' || p_serie_id || '.');
RETURN NULL;
END;
/


/* 3. FONCTION TABLE (Ensemble de valeurs)
Fonction P10_GET_CASTING
Rôle : Renvoie la liste des personnes ayant travaillé sur la série.
 */
CREATE OR REPLACE TYPE P10_casting_row AS OBJECT (
    nom_personne    VARCHAR2(100),
    prenom_personne VARCHAR2(100),
    role_joue       VARCHAR2(100)
);
/

CREATE OR REPLACE TYPE P10_casting_table AS TABLE OF P10_casting_row;
/

CREATE OR REPLACE FUNCTION P10_GET_CASTING(p_serie_id NUMBER)
RETURN P10_casting_table
AS
    v_result P10_casting_table;
BEGIN
    -- On sélectionne l'objet P10_casting_row A PARTIR d'une sous-requête déjà triée
    SELECT P10_casting_row(personne_nom, personne_prenom, credit_type)
    BULK COLLECT INTO v_result
    FROM (
        -- Sous-requête : On gère le DISTINCT et le ORDER BY sur les données brutes
        SELECT DISTINCT P.personne_nom, P.personne_prenom, C.credit_type
        FROM P10_personne P
        JOIN P10_credit C ON P.personne_id = C.personne_id
        JOIN P10_episode E ON C.episode_id = E.episode_id
        JOIN P10_saison S ON E.saison_id = S.saison_id
        WHERE S.serie_id = p_serie_id
        ORDER BY P.personne_nom
    );

    RETURN v_result;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20002, 'Erreur lors de la récupération du casting :  ' || SQLERRM);
END;
/

/* 4. FONCTION AVEC CURSEUR PARAMÉTRIQUE
Fonction P10_ANALYSE_SAISONS
Rôle : Parcourt les saisons d'une série ligne par ligne via un curseur pour afficher des stats.
 */
CREATE OR REPLACE PROCEDURE P10_ANALYSE_SAISONS(p_serie_titre VARCHAR2)
AS
    CURSOR cur_saisons (p_titre VARCHAR2) IS
SELECT SA.saison_num, COUNT(E.episode_id) as nb_episodes
FROM P10_saison SA
         JOIN P10_serie SE ON SA.serie_id = SE.serie_id
         LEFT JOIN P10_episode E ON SA.saison_id = E. saison_id
WHERE SE.serie_titre = p_titre
GROUP BY SA. saison_num
ORDER BY SA.saison_num;
v_saison_num  NUMBER;
v_nb_episodes NUMBER;
v_serie_found BOOLEAN := FALSE;
BEGIN
OPEN cur_saisons(p_serie_titre);

LOOP
FETCH cur_saisons INTO v_saison_num, v_nb_episodes;

EXIT WHEN cur_saisons%NOTFOUND;

v_serie_found := TRUE;

DBMS_OUTPUT.PUT_LINE('Série :  ' || p_serie_titre || ', Saison ' || v_saison_num || ' contient ' || v_nb_episodes || ' épisodes.');
END LOOP;

CLOSE cur_saisons;

IF NOT v_serie_found THEN
        DBMS_OUTPUT.PUT_LINE('Aucune saison trouvée pour la série "' || p_serie_titre || '" (ou série inexistante).');
END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur curseur : ' || SQLERRM);
IF cur_saisons%ISOPEN THEN
CLOSE cur_saisons;
END IF;
END;
/


-- Test Procédure :  Ajout d'un épisode à "The Boys"
BEGIN
P10_AJOUTER_EPISODE('The Boys', TO_DATE('2019-07-26', 'YYYY-MM-DD'), 4, 9, 'Episode Bonus', NUMTODSINTERVAL(15, 'MINUTE'), 'Synopsis du bonus');
END;
/

-- Test Fonction Simple :  Calcul durée totale pour The Boys
SELECT P10_CALCUL_DUREE_TOTAL((SELECT serie_id FROM P10_serie WHERE serie_titre = 'The Boys' AND ROWNUM = 1))
FROM DUAL;

-- Test Fonction Table : Casting de Daredevil
SELECT *
FROM TABLE(P10_GET_CASTING((SELECT serie_id FROM P10_serie WHERE serie_titre = 'Daredevil' AND ROWNUM = 1)));

-- Test Curseur :  Analyse des saisons de Luke Cage
BEGIN
P10_ANALYSE_SAISONS('Luke Cage');
END;
/
