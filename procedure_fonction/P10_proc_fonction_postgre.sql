-- =============================================================================
-- PROJET PARTIE 4 : PROGRAMMATION STOCKÉE (PL/pgSQL)
-- SGBD : PostgreSQL
-- =============================================================================

-- =============================================================================
-- 1. PROCÉDURE D'ÉDITION
-- Procédure P10_AJOUTER_EPISODE
-- Rôle : Ajoute un épisode. Crée la saison si elle n'existe pas.

-- =============================================================================

CREATE OR REPLACE PROCEDURE P10_AJOUTER_EPISODE(
    p_titre_serie VARCHAR,
    p_date_serie  DATE,          -- permet d'etre sûr d'avoir la bonne serie 
    p_num_saison  INT,
    p_num_episode INT,
    p_titre_ep    VARCHAR,
    p_duree       TIME,
    p_synopsis    TEXT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_serie_id INT;
    v_saison_id INT;
BEGIN
    -- 1. Récupérer l'ID de la série avec titre  ET DATE 
    SELECT serie_id INTO v_serie_id 
    FROM P10_serie 
    WHERE serie_titre = p_titre_serie 
      AND serie_date_sortie = p_date_serie; 

    -- GESTION ERREUR : Si aucune série n'est trouvée
    IF v_serie_id IS NULL THEN
        RAISE EXCEPTION 'Erreur : La série "%" sortie le % n''existe pas.', p_titre_serie, p_date_serie;
    END IF;

    -- 2. Chercher l'ID de la saison existante
    SELECT saison_id INTO v_saison_id 
    FROM P10_saison 
    WHERE serie_id = v_serie_id AND saison_num = p_num_saison;

    -- 3. Si la saison n'existe pas, on la crée
    IF v_saison_id IS NULL THEN
        INSERT INTO P10_saison (serie_id, saison_num, saison_date_sortie)
        VALUES (v_serie_id, p_num_saison, CURRENT_DATE)
        RETURNING saison_id INTO v_saison_id; 
        
        RAISE NOTICE 'Info : La saison % a été créée automatiquement.', p_num_saison;
    END IF;

    -- 4. Insérer l'épisode
    INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis)
    VALUES (v_saison_id, p_num_episode, p_titre_ep, p_duree, p_synopsis);

    RAISE NOTICE 'Succès : Épisode "%" ajouté à la série "%".', p_titre_ep, p_titre_serie;

EXCEPTION
    -- Gestion globale des erreurs
    WHEN OTHERS THEN
        RAISE NOTICE 'Une erreur est survenue : %', SQLERRM;
        ROLLBACK; -- Annule tout en cas de problème
END;
$$;


-- =============================================================================
-- 2. FONCTION RETOURNANT UNE VALEUR SIMPLE
-- Fonction P10_CALCUL_DUREE_TOTAL
-- Rôle : Calcule la durée totale de visionnage d'une série.
-- =============================================================================

CREATE OR REPLACE FUNCTION P10_CALCUL_DUREE_TOTAL(p_serie_id INT)
RETURNS INTERVAL
LANGUAGE plpgsql
AS $$
DECLARE
    v_duree_totale INTERVAL;
BEGIN
    -- Somme des durées. On cast 'TIME' en 'INTERVAL' pour pouvoir les additionner proprement.
    SELECT SUM(E.episode_duree::INTERVAL) 
    INTO v_duree_totale
    FROM P10_episode E
    JOIN P10_saison S ON E.saison_id = S.saison_id
    WHERE S.serie_id = p_serie_id;

    -- Si NULL (pas d'épisodes), on retourne 0
    RETURN COALESCE(v_duree_totale, '00:00:00'::INTERVAL);

EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Erreur lors du calcul de la durée pour la série %.', p_serie_id;
        RETURN NULL;
END;
$$;


-- =============================================================================
-- 3. FONCTION TABLE (Ensemble de valeurs)
-- Fonction P10_GET_CASTING
-- Rôle : Renvoie la liste des personnes ayant travaillé sur la série.
-- =============================================================================

CREATE OR REPLACE FUNCTION P10_GET_CASTING(p_serie_id INT)
RETURNS TABLE (
    nom_personne VARCHAR,
    prenom_personne VARCHAR,
    role_joue VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT DISTINCT P.personne_nom, P.personne_prenom, C.credit_type
    FROM P10_personne P
    JOIN P10_credit C ON P.personne_id = C.personne_id
    JOIN P10_episode E ON C.episode_id = E.episode_id
    JOIN P10_saison S ON E.saison_id = S.saison_id
    WHERE S.serie_id = p_serie_id
    ORDER BY P.personne_nom;
    
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Erreur lors de la récupération du casting : %', SQLERRM;
END;
$$;


-- =============================================================================
-- 4. FONCTION AVEC CURSEUR PARAMÉTRIQUE
-- Fonction P10_ANALYSE_SAISONS
-- Rôle : Parcourt les saisons d'une série ligne par ligne via un curseur pour afficher des stats.
-- =============================================================================

CREATE OR REPLACE FUNCTION P10_ANALYSE_SAISONS(p_serie_titre VARCHAR)
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
    -- Déclaration du curseur paramétrique
    cur_saisons CURSOR (p_titre VARCHAR) FOR 
        SELECT SA.saison_num, COUNT(E.episode_id) as nb_episodes
        FROM P10_saison SA
        JOIN P10_serie SE ON SA.serie_id = SE.serie_id
        LEFT JOIN P10_episode E ON SA.saison_id = E.saison_id
        WHERE SE.serie_titre = p_titre
        GROUP BY SA.saison_num
        ORDER BY SA.saison_num;
        
    v_saison_num INT;
    v_nb_episodes INT;
    v_serie_found BOOLEAN := FALSE;
BEGIN
    -- Ouverture du curseur avec le paramètre
    OPEN cur_saisons(p_serie_titre);

    LOOP
        -- Récupération ligne par ligne
        FETCH cur_saisons INTO v_saison_num, v_nb_episodes;
        
        -- Condition de sortie : plus de lignes
        EXIT WHEN NOT FOUND;

        v_serie_found := TRUE;
        
        -- Traitement (Ici un simple affichage console)
        RAISE NOTICE 'Série : %, Saison % contient % épisodes.', p_serie_titre, v_saison_num, v_nb_episodes;
    END LOOP;

    -- Fermeture
    CLOSE cur_saisons;

    IF NOT v_serie_found THEN
        RAISE NOTICE 'Aucune saison trouvée pour la série "%" (ou série inexistante).', p_serie_titre;
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Erreur curseur : %', SQLERRM;
END;
$$;



-- 1. Test Procédure : Ajout d'un épisode à "The Boys" (Il faut préciser la date now)
-- On utilise CALL pour une procédure
CALL P10_AJOUTER_EPISODE('The Boys', '2019-07-26', 4, 9, 'Episode Bonus', '00:15:00', 'Synopsis du bonus');

-- 2. Test Fonction Simple : Calcul durée totale pour The Boys
-- On fait un SELECT pour appeler une fonction
SELECT P10_CALCUL_DUREE_TOTAL( (SELECT serie_id FROM P10_serie WHERE serie_titre='The Boys' LIMIT 1) );

-- 3. Test Fonction Table : Casting de Daredevil
SELECT * FROM P10_GET_CASTING( (SELECT serie_id FROM P10_serie WHERE serie_titre='Daredevil' LIMIT 1) );

-- 4. Test Curseur : Analyse des saisons de Luke Cage
SELECT P10_ANALYSE_SAISONS('Luke Cage');


 

/*
--corrections

la table credit elle contient des acteurs realisateur etcc et le credit_type correspond a la fonction  donc on peut pas tous les appeler acteurs 
fallait modifier le commentaire qui explique ce que fait la fonction et le nom des variables 

et le truc des dates la 

*/