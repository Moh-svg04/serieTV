-- Fichier de création des tables pour Oracle

CREATE OR REPLACE PROCEDURE P10_drop_table_safe(table_name VARCHAR2) IS
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE ' || table_name || ' CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -942 THEN
            NULL;  -- Table n'existe pas, continuer
        ELSE
            RAISE;  -- Autre erreur, propager
        END IF;
END;
/
CREATE OR REPLACE PROCEDURE P10_drop_sequence_safe(p_seq_name VARCHAR2) IS
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE ' || p_seq_name;
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -2289 THEN
            NULL;  -- Séquence n'existe pas, continuer
        ELSE
            RAISE;  -- Autre erreur, propager
        END IF;
END;
/
BEGIN
    -- Supprimer les tables
    P10_drop_table_safe('P10_SPINOFF');
    P10_drop_table_safe('P10_CREDIT');
    P10_drop_table_safe('P10_EPISODE');
    P10_drop_table_safe('P10_SAISON');
    P10_drop_table_safe('P10_SERIE');
    P10_drop_table_safe('P10_PERSONNE');

    -- Supprimer les séquences
    P10_drop_sequence_safe('SEQ_SERIE_ID');
    P10_drop_sequence_safe('SEQ_SAISON_ID');
    P10_drop_sequence_safe('SEQ_EPISODE_ID');
    P10_drop_sequence_safe('SEQ_PERSONNE_ID');
END;
/
DROP PROCEDURE P10_drop_table_safe;
DROP PROCEDURE P10_drop_sequence_safe;

/*
 * TABLE : SERIE
 *
 * DESCRIPTION :
 *     Entité représentant une série télévisée.  Contient des informations de base
 *     telles que le titre, le synopsis et la date de sortie.
 *
 * RELATIONS :
 *     - Une série comprend plusieurs saisons (relation 1,N avec P10_saison).
 *     - Une série peut avoir zéro ou plusieurs spin-off(s) (relation 0,N avec elle-même via P10_spinoff).
 *     - Une série peut avoir une ou plusieurs série(s) mère(s) (relation 1,N avec elle-même via P10_spinoff).
 */
CREATE TABLE P10_serie
(
    serie_id          NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,     -- Clé primaire unique pour chaque série
    serie_titre       VARCHAR2(255) NOT NULL, -- Titre de la série
    serie_synopsis    CLOB          NOT NULL, -- Résumé (long) de la série
    serie_date_sortie DATE          NOT NULL  -- Date de sortie de la série
);


/*
 * TABLE : SAISON
 *
 * DESCRIPTION :
 *     Entité représentant une saison d'une série télévisée.  Chaque saison est
 *     liée à une série spécifique via une clé étrangère.  Contient des informations
 *     telles que le numéro de saison et la date de sortie.
 *
 * RELATIONS :
 *    - Une saison est comprise dans une seule série (relation 1,1 avec P10_serie).
 *    - Une saison contient un ou plusieurs épisode(s) (relation 1,N avec P10_episode).
 *
 * CONTRAINTES :
 *     - En cas de suppression d'une série, toutes ses saisons associées sont également.
 *     - Le numéro de saison doit être un entier positif ou nul (pour les episodes spéciaux).
 */
CREATE TABLE P10_saison
(
    saison_id          NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, -- Clé primaire unique pour chaque saison
    serie_id           NUMBER NOT NULL,    -- Clé étrangère vers P10_serie.serie_id
    saison_num         NUMBER NOT NULL,    -- Numéro de la saison
    saison_date_sortie DATE   NOT NULL,    -- Date de sortie de la saison
    -- Contrainte d'intégrité référentielle
    CONSTRAINT fk_saison_serie
        FOREIGN KEY (serie_id)
            REFERENCES P10_serie (serie_id)
                ON DELETE CASCADE,         -- Supprimer une série supprime ses saisons
    -- Contrainte de logique métier
    CONSTRAINT chk_saison_num_positif
        CHECK (saison_num >= 0)            -- Numéro de saison doit être positif ou nul
);

/*
 * TABLE : EPISODE
 *
 * DESCRIPTION :
 *     Entité représentant un épisode d'une saison d'une série télévisée.
 *     Chaque épisode est lié à une saison spécifique via une clé étrangère.
 *     Contient des informations telles que le numéro d'épisode, le titre,
 *     la durée et le synopsis.  Elle est référencée par les crédits des personnes
 *     impliquées dans l'épisode.
 *
 * RELATIONS :
 *    - Un épisode appartient à une seule saison (relation 1,1 avec P10_saison).
 *    - Un épisode crédite une ou plusieurs personne(s) créditée(s) (relation 1,N avec P10_credit).
 *
 * CONTRAINTES :
 *     - En cas de suppression d'une saison, tous ses épisodes associés sont également supprimés.
 *     - Le numéro d'épisode doit être un entier positif.
 */
CREATE TABLE P10_episode
(
    episode_id       NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,              -- Clé primaire unique pour chaque épisode
    saison_id        NUMBER                 NOT NULL, -- Clé étrangère vers P10_saison.saison_id
    episode_num      NUMBER                 NOT NULL, -- Numéro de l'épisode
    episode_titre    VARCHAR2(255)          NOT NULL, -- Titre de l'épisode
    episode_duree    INTERVAL DAY TO SECOND NOT NULL, -- Type TIME pour stocker la durée (HH:MM:SS)
    episode_synopsis CLOB                   NOT NULL, -- Résumé (long) de l'épisode
    -- Contrainte d'intégrité référentielle
    CONSTRAINT fk_episode_saison
        FOREIGN KEY (saison_id)
            REFERENCES P10_saison (saison_id)
                ON DELETE CASCADE,                    -- Supprimer une saison supprime ses épisodes
    -- Contrainte de logique métier
    CONSTRAINT chk_episode_num_positif
        CHECK (episode_num > 0)                       -- Numéro d'épisode doit être positif
);

/*
 * TABLE : PERSONNE
 *
 * DESCRIPTION :
 *     Entité représentant une personne impliquée dans une série télévisée,
 *     telle qu'un acteur ou un réalisateur. Contient des informations de base
 *     telles que le nom et le prénom.  Elle est référencée par les crédits
 *     associés aux épisodes.
 *
 * RELATIONS :
 *    - Une personne peut être créditée dans plusieurs épisodes (relation 1,N avec P10_credit).
 */
CREATE TABLE P10_personne
(
    personne_id     NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,    -- Clé primaire unique pour chaque personne
    personne_nom    VARCHAR2(100) NOT NULL, -- Nom de famille de la personne
    personne_prenom VARCHAR2(100) NOT NULL  -- Prénom (complet) de la personne
);

/*
 * TABLE: CREDIT
 *
 * DESCRIPTION :
 *     Association représentant le crédit d'une personne dans un épisode.
 *     Contient des informations sur le type de crédit (par exemple, acteur, réalisateur).
 *
 * RELATIONS (MANY-TO-MANY) :
 *    - Un épisode peut créditer plusieurs personnes (relation 1,N avec P10_episode).
 *    - Une personne peut être créditée dans plusieurs épisodes (relation 1,N avec P10_personne).
 *
 * CONTRAINTES :
 *     - En cas de suppression d'un épisode ou d'une personne, les crédits associés sont également supprimés.
 *     - La clé primaire est une combinaison de episode_id, personne_id et credit_type pour garantir l'unicité.
 */
CREATE TABLE P10_credit
(
    episode_id  NUMBER       NOT NULL, -- Clé étrangère vers P10_episode.episode_id
    personne_id NUMBER       NOT NULL, -- Clé étrangère vers P10_personne.personne_id
    credit_type VARCHAR2(50) NOT NULL, -- Type du crédit ('Acteur', 'Réalisateur', etc.)
    -- Clé primaire composite
    PRIMARY KEY (episode_id, personne_id, credit_type),
    -- Contraintes d'intégrité référentielle
    CONSTRAINT fk_credit_episode
        FOREIGN KEY (episode_id)
            REFERENCES P10_episode (episode_id)
                ON DELETE CASCADE, -- Supprimer un épisode supprime ses crédits
    CONSTRAINT fk_credit_personne
        FOREIGN KEY (personne_id)
            REFERENCES P10_personne (personne_id)
                ON DELETE CASCADE  -- Supprimer une personne supprime ses crédits
);

/*
 * TABLE:  SPINOFF
 *
 * DESCRIPTION :
 *     Association représentant la relation de spin-off entre deux séries.
 *
 * RELATIONS (MANY-TO-MANY) :
 *     - Une série peut avoir zéro ou plusieurs spin-off(s) (relation 0,N avec elle-même)
 *     - Une série peut avoir une ou plusieurs série(s) mère(s) (relation 1,N avec elle-même)
 *
 * CONTRAINTES :
 *     - En cas de suppression d'une série mère ou d'un spin-off, les relations associées sont également supprimées.
 *     - Une série ne peut pas être son propre spin-off.
 */
CREATE TABLE P10_spinoff
(
    spinoff_parent NUMBER NOT NULL,              -- Identifiant de la série "Mère"
    spinoff_enfant NUMBER NOT NULL,              -- Identifiant de la série "Fille" (le Spin-off)
    -- Clé primaire composite
    PRIMARY KEY (spinoff_parent, spinoff_enfant),
    -- Contraintes d'intégrité référentielle
    CONSTRAINT fk_spinoff_parent
        FOREIGN KEY (spinoff_parent)
            REFERENCES P10_serie (serie_id)
                ON DELETE CASCADE,               -- Supprimer une série mère supprime ses relations

    CONSTRAINT fk_spinoff_enfant
        FOREIGN KEY (spinoff_enfant)
            REFERENCES P10_serie (serie_id)
                ON DELETE CASCADE,               -- Supprimer un spin-off supprime ses relations
    -- Contrainte logique métier :
    CONSTRAINT chk_no_self_spinoff
        CHECK (spinoff_parent <> spinoff_enfant) -- Une série ne peut pas être son propre spin-off.
);


-- Initialisation des vues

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
GROUP BY S.serie_id, S.serie_titre;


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

-- Initialisation des procedures et fonctions


/* 1. PROCÉDURE D'ÉDITION
Procédure P10_AJOUTER_EPISODE
Rôle : Ajoute un épisode. Crée la saison si elle n'existe pas.
*/
CREATE OR REPLACE PROCEDURE P10_AJOUTER_EPISODE(
    -- Paramètres de la série ciblée
    p_titre_serie VARCHAR,
    p_date_serie DATE,
    -- Paramètres de la saison ciblée
    p_num_saison INT,
    -- Paramètres de l'épisode à ajouter
    p_num_episode INT,
    p_titre_ep VARCHAR,
    p_duree TIME,
    p_synopsis TEXT
)
    LANGUAGE plpgsql
AS
$$
DECLARE
    v_serie_id  INT;
    v_saison_id INT;
BEGIN
    -- 1. Récupérer l'ID de la série avec titre ET DATE
    SELECT serie_id
    INTO v_serie_id
    FROM P10_serie
    WHERE serie_titre = p_titre_serie
      AND serie_date_sortie = p_date_serie;

    -- GESTION ERREUR : Si aucune série n'est trouvée
    IF v_serie_id IS NULL THEN
        RAISE EXCEPTION 'Erreur : La série "%" sortie le % n''existe pas.', p_titre_serie, p_date_serie;
    END IF;

    -- 2. Chercher l'ID de la saison existante
    SELECT saison_id
    INTO v_saison_id
    FROM P10_saison
    WHERE serie_id = v_serie_id
      AND saison_num = p_num_saison;

    -- 3. Si la saison n'existe pas, on la crée
    IF v_saison_id IS NULL THEN
        INSERT INTO P10_saison (serie_id, saison_num, saison_date_sortie)
        VALUES (v_serie_id, p_num_saison, p_date_serie)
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
        RAISE WARNING 'Une erreur est survenue : %', SQLERRM;
        ROLLBACK; -- Annule tout en cas de problème
END;
$$;


/* 2. FONCTION RETOURNANT UNE VALEUR SIMPLE
Fonction P10_CALCUL_DUREE_TOTAL
Rôle : Calcule la durée totale de visionnage d'une série.
 */
CREATE OR REPLACE FUNCTION P10_CALCUL_DUREE_TOTAL(p_serie_id INT)
    RETURNS INTERVAL
    LANGUAGE plpgsql
AS
$$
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


/* 3. FONCTION TABLE (Ensemble de valeurs)
Fonction P10_GET_CASTING
Rôle : Renvoie la liste des personnes ayant travaillé sur la série.
 */
CREATE OR REPLACE FUNCTION P10_GET_CASTING(p_serie_id INT)
    RETURNS TABLE
            (
                nom_personne    VARCHAR,
                prenom_personne VARCHAR,
                role_joue       VARCHAR
            )
    LANGUAGE plpgsql
AS
$$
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


/* 4. FONCTION AVEC CURSEUR PARAMÉTRIQUE
Fonction P10_ANALYSE_SAISONS
Rôle : Parcourt les saisons d'une série ligne par ligne via un curseur pour afficher des stats.
 */
CREATE OR REPLACE FUNCTION P10_ANALYSE_SAISONS(p_serie_titre VARCHAR)
    RETURNS VOID
    LANGUAGE plpgsql
AS
$$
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
    v_saison_num  INT;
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


-- Initailisation des triggers 

-- 1 Trigger pour chaque ligne édité avec fonction (table) P10_TRACE_AJOUT_EPISODE 

-- 1.1 Suppression de la Table préventive
DROP TABLE IF EXISTS P10_journal_activite;

-- 1.2 Création de la table de stockage
CREATE TABLE P10_journal_activite (
    id_log SERIAL PRIMARY KEY,
    nom_serie VARCHAR(100),
    saison_concernee INT,
    nombre_episodes_actuel INT,
    date_ajout TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 1.3 La Fonction P10_TRACE_AJOUT_EPISODE, qui va afficher ligne par ligne, la réussite ou non, de l'insertion d'un épisode

CREATE OR REPLACE FUNCTION P10_TRACE_AJOUT_EPISODE() 
RETURNS TRIGGER AS $$
DECLARE
    v_nb_total INT;
    v_titre_serie VARCHAR;
BEGIN
    -- 1.4 compter combien d'épisodes il y a maintenant dans cette saison
    SELECT COUNT(*) INTO v_nb_total
    FROM P10_episode
    WHERE saison_id = NEW.saison_id;

    -- 1.5 Récupérer le nom de la série pour l'affiche final
    SELECT S.serie_titre INTO v_titre_serie
    FROM P10_serie S
    JOIN P10_saison SA ON S.serie_id = SA.serie_id
    WHERE SA.saison_id = NEW.saison_id;

    -- 1.6 Remplir la table de journal avec l'info calculée
    INSERT INTO P10_journal_activite (nom_serie, saison_concernee, nombre_episodes_actuel)
    VALUES (v_titre_serie, (SELECT saison_num FROM P10_saison WHERE saison_id = NEW.saison_id), v_nb_total);

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 1.7 suppression préventive du trigger
DROP TRIGGER IF EXISTS P10_TRG_JOURNAL ON P10_episode;

-- 1.8 Creation du trigger de P10_TRACE_AJOUT_EPISODE pour chaque ligne édité
CREATE TRIGGER P10_TRG_JOURNAL
    AFTER INSERT ON P10_episode
    FOR EACH ROW
    EXECUTE FUNCTION P10_TRACE_AJOUT_EPISODE();


-- 2. Trigger pour l'ensemble des lignes édités avec fonction P10_AFFICHER_TOTAL_SERIE 
-- la fonction P10_AFFICHER_TOTAL_SERIE qui affiche le nouveau total d'épisodes après une insertion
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

        -- On compte le total d'épisode pour CHAQUE serie
        SELECT COUNT(*) INTO v_total
        FROM P10_episode E
        JOIN P10_saison S ON E.saison_id = S.saison_id
        WHERE S.serie_id = v_serie_rec.serie_id;

        -- Affichage
        RAISE NOTICE 'Mise à jour Série "%" : contient maintenant % épisodes au total.', 
                     v_serie_rec.serie_titre, v_total;
    END LOOP;
    CLOSE cur_series_touchees;
    
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;


-- creation du trigger de P10_AFFICHER_TOTAL_SERIE pour l'ensemble des lignes édités
CREATE OR REPLACE TRIGGER P10_TRG_COMPTEUR_SERIE
    AFTER INSERT ON P10_episode
    REFERENCING NEW TABLE AS episodes_ajoutes -- On insere les episodes qu'on vient d'ajouter, pour pouvoir les trouver dans la fonction
    FOR EACH STATEMENT
    EXECUTE FUNCTION P10_AFFICHER_TOTAL_SERIE();


