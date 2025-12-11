
-- =============================================================================
-- 1. Procédure d'Édition

-- Procédure P10_AJOUTER_EPISODE qui permet d'ajouter un épisode
-- Vérifie si la saison existe. Si non, elle la crée automatiquement
-- =============================================================================

CREATE OR REPLACE PROCEDURE P10_AJOUTER_EPISODE(
    p_titre_serie VARCHAR,
    p_num_saison INT,
    p_num_episode INT,
    p_titre_episode VARCHAR,
    p_duree TIME,
    p_synopsis TEXT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_serie_id INT;
    v_saison_id INT;
BEGIN
    -- 1. Récupérer l'ID de la série
    SELECT serie_id INTO v_serie_id 
    FROM P10_serie 
    WHERE serie_titre = p_titre_serie 
    LIMIT 1; -- Au cas où il y a des doublons (Kingdom), on prend le premier

    -- GESTION EXCEPTION : Si la série n'existe pas, on arrête tout
    IF v_serie_id IS NULL THEN
        RAISE EXCEPTION 'Erreur : La série "%" n''existe pas.', p_titre_serie;
    END IF;

    -- 2. Chercher l'ID de la saison
    SELECT saison_id INTO v_saison_id 
    FROM P10_saison 
    WHERE serie_id = v_serie_id AND saison_num = p_num_saison;

    -- 3. Si la saison n'existe pas, on la crée (date par défaut = aujourd'hui)
    IF v_saison_id IS NULL THEN
        INSERT INTO P10_saison (serie_id, saison_num, saison_date_sortie)
        VALUES (v_serie_id, p_num_saison, CURRENT_DATE)
        RETURNING saison_id INTO v_saison_id;
        
        RAISE NOTICE 'Info : La saison % a été créée automatiquement.', p_num_saison;
    END IF;

    -- 4. Insérer l'épisode
    INSERT INTO P10_episode (saison_id, episode_num, episode_titre, episode_duree, episode_synopsis)
    VALUES (v_saison_id, p_num_episode, p_titre_episode, p_duree, p_synopsis);

    RAISE NOTICE 'Succès : Épisode "%" ajouté à la série "%".', p_titre_episode, p_titre_serie;

EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Une erreur inattendue est survenue : %', SQLERRM;
        ROLLBACK;
END;
$$;


-- =============================================================================
-- 2. Retourne la duree total d'une serie

-- Fonction P10_CALCUL_DUREE_TOTAL qui prend un ID de série et renvoie sa durée totale (somme de tous les épisodes)
-- =============================================================================


CREATE OR REPLACE FUNCTION P10_CALCUL_DUREE_TOTAL(p_serie_id INT)
RETURNS INTERVAL
LANGUAGE plpgsql
AS $$
DECLARE
    v_duree_totale INTERVAL;
BEGIN
    -- On fait la somme des durées en passant par les jointures
    SELECT SUM(E.episode_duree::INTERVAL) -- Cast en interval pour sommer correctement
    INTO v_duree_totale
    FROM P10_episode E
    JOIN P10_saison S ON E.saison_id = S.saison_id
    WHERE S.serie_id = p_serie_id;

    -- Si la série n'a pas d'épisodes, on retourne 0
    IF v_duree_totale IS NULL THEN
        RETURN '00:00:00'::INTERVAL;
    END IF;

    RETURN v_duree_totale;

EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Erreur lors du calcul de la durée.';
        RETURN NULL;
END;
$$;


-- =============================================================================
-- 3. Retourne l'ensemble du casting d'une serie

-- Fonction P10_GET_CASTING qui renvoie la liste des acteurs d'une série sous forme de tableau.
-- Plus flexible qu'une VUE car on peut passer un paramètre l'id de la série
-- =============================================================================


CREATE OR REPLACE FUNCTION P10_GET_CASTING(p_serie_id INT)
RETURNS TABLE (
    nom_acteur VARCHAR,
    prenom_acteur VARCHAR,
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

    -- Gestion d'erreur vide : Si aucun résultat, la fonction renvoie juste un tableau vide, 
    -- ce qui est le comportement standard attendu.
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Erreur lors de la récupération du casting : %', SQLERRM;
END;
$$;


-- =============================================================================
-- 4. Fonction/Procédure avec Curseur Paramétrique

-- Fonction P10_ANALYSE_SAISONS qui parcourt les saisons d'une série ligne par ligne pour afficher des stats.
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


-- 1. TEST PROCÉDURE (Ajout épisode)
-- Ajout d'un épisode à "The Boys", saison 4, episode 9 (qui n'existe pas encore)
CALL P10_AJOUTER_EPISODE('The Boys', 4, 9, 'Bonus Episode', '00:10:00', 'Un court métrage bonus.');

-- 2. TEST FONCTION SIMPLE (Durée totale)
-- On cherche l'ID de The Boys d'abord, ou on met l'ID 6 (si c'est bien lui)
SELECT P10_CALCUL_DUREE_TOTAL( (SELECT serie_id FROM P10_serie WHERE serie_titre='The Boys' LIMIT 1) );

-- 3. TEST FONCTION TABLE (Casting)
SELECT * FROM P10_GET_CASTING( (SELECT serie_id FROM P10_serie WHERE serie_titre='Daredevil' LIMIT 1) );

-- 4. TEST CURSEUR (Analyse)
SELECT P10_ANALYSE_SAISONS('Luke Cage');
-- Regarde dans l'onglet "Messages" ou "Sortie" pour voir les RAISE NOTICE.