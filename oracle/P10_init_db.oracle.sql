-- Fichier de création des tables pour Oracle

CREATE OR REPLACE PROCEDURE drop_table_safe(table_name VARCHAR2) IS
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
CREATE OR REPLACE PROCEDURE drop_sequence_safe(p_seq_name VARCHAR2) IS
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
    drop_table_safe('P10_SPINOFF');
    drop_table_safe('P10_CREDIT');
    drop_table_safe('P10_EPISODE');
    drop_table_safe('P10_SAISON');
    drop_table_safe('P10_SERIE');
    drop_table_safe('P10_PERSONNE');

    -- Supprimer les séquences
    drop_sequence_safe('SEQ_SERIE_ID');
    drop_sequence_safe('SEQ_SAISON_ID');
    drop_sequence_safe('SEQ_EPISODE_ID');
    drop_sequence_safe('SEQ_PERSONNE_ID');
END;
/
DROP PROCEDURE drop_table_safe;
DROP PROCEDURE drop_sequence_safe;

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
CREATE SEQUENCE seq_serie_id START WITH 1 INCREMENT BY 1;

CREATE TABLE P10_serie
(
    serie_id          NUMBER PRIMARY KEY,     -- Clé primaire unique pour chaque série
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
CREATE SEQUENCE seq_saison_id START WITH 1 INCREMENT BY 1;

CREATE TABLE P10_saison
(
    saison_id          NUMBER PRIMARY KEY, -- Clé primaire unique pour chaque saison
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
CREATE SEQUENCE seq_episode_id START WITH 1 INCREMENT BY 1;

CREATE TABLE P10_episode
(
    episode_id       NUMBER PRIMARY KEY,              -- Clé primaire unique pour chaque épisode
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
CREATE SEQUENCE seq_personne_id START WITH 1 INCREMENT BY 1;

CREATE TABLE P10_personne
(
    personne_id     NUMBER PRIMARY KEY,    -- Clé primaire unique pour chaque personne
    personne_nom    VARCHAR(100) NOT NULL, -- Nom de famille de la personne
    personne_prenom VARCHAR(100) NOT NULL  -- Prénom (complet) de la personne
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