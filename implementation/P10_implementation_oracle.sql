-- =============================================================================
-- Description : Implémentation du modèle relationnel avec respect strict des
-- règles de transformation (R1, R2, R3) et de la forme normale BCNF.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- NETTOYAGE
-- Comme Oracle ne supporte pas "DROP TABLE IF EXISTS". 
-- On utilise des blocs PL/SQL anonymes pour gérer l'exception si la table n'existe pas.
-- -----------------------------------------------------------------------------
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE P10_spinoff CASCADE CONSTRAINTS PURGE';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE P10_credit CASCADE CONSTRAINTS PURGE';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE P10_episode CASCADE CONSTRAINTS PURGE';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE P10_saison CASCADE CONSTRAINTS PURGE';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE P10_serie CASCADE CONSTRAINTS PURGE';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE P10_personne CASCADE CONSTRAINTS PURGE';
EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- -----------------------------------------------------------------------------
-- 1. TABLE SERIE
-- Particularités Oracle : Utilisation de IDENTITY et CLOB pour le texte long.
-- -----------------------------------------------------------------------------
CREATE TABLE P10_serie (
    serie_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    serie_titre VARCHAR2(255) NOT NULL, -- VARCHAR2 est le standard Oracle
    serie_synopsis CLOB NOT NULL,       -- CLOB (Character Large Object) remplace TEXT
    serie_date_sortie DATE NOT NULL
);

-- -----------------------------------------------------------------------------
-- 2. TABLE SAISON
-- -----------------------------------------------------------------------------
CREATE TABLE P10_saison (
    saison_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    serie_id NUMBER NOT NULL,
    saison_num NUMBER NOT NULL,
    saison_date_sortie DATE NOT NULL,
    CONSTRAINT fk_saison_serie
        FOREIGN KEY (serie_id)
        REFERENCES P10_serie(serie_id) 
        ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 3. TABLE EPISODE
-- Particularité : Utilisation de INTERVAL pour la durée car Oracle n'a pas de type TIME pur
-- qui convient bien pour une durée (TIME sert généralement à une heure de la journée).
-- -----------------------------------------------------------------------------
CREATE TABLE P10_episode (
    episode_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    saison_id NUMBER NOT NULL,
    episode_num NUMBER NOT NULL,
    episode_titre VARCHAR2(255) NOT NULL,
    episode_duree INTERVAL DAY TO SECOND NOT NULL, -- Type approprié pour une durée
    episode_synopsis CLOB NOT NULL,                 -- CLOB pour le résumé

    CONSTRAINT fk_episode_saison 
        FOREIGN KEY (saison_id) 
        REFERENCES P10_saison(saison_id) 
        ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 4. TABLE PERSONNE
-- -----------------------------------------------------------------------------
CREATE TABLE P10_personne (
    personne_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    personne_nom VARCHAR2(100) NOT NULL,
    personne_prenom VARCHAR2(100) NOT NULL
);

-- -----------------------------------------------------------------------------
-- 5. TABLE CREDIT
-- Clé primaire composite (BCNF) pour gérer les rôles multiples.
-- -----------------------------------------------------------------------------
CREATE TABLE P10_credit (
    episode_id NUMBER NOT NULL,
    personne_id NUMBER NOT NULL,
    credit_type VARCHAR2(50) NOT NULL,

    PRIMARY KEY (episode_id, personne_id, credit_type),

    CONSTRAINT fk_credit_episode 
        FOREIGN KEY (episode_id) 
        REFERENCES P10_episode(episode_id) 
        ON DELETE CASCADE,

    CONSTRAINT fk_credit_personne 
        FOREIGN KEY (personne_id) 
        REFERENCES P10_personne(personne_id) 
        ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 6. TABLE SPINOFF
-- -----------------------------------------------------------------------------
CREATE TABLE P10_spinoff (
    spinoff_parent NUMBER NOT NULL,
    spinoff_enfant NUMBER NOT NULL,

    PRIMARY KEY (spinoff_parent, spinoff_enfant),

    CONSTRAINT fk_spinoff_parent 
        FOREIGN KEY (spinoff_parent)
        REFERENCES P10_serie(serie_id) 
        ON DELETE CASCADE,

    CONSTRAINT fk_spinoff_enfant 
        FOREIGN KEY (spinoff_enfant) 
        REFERENCES P10_serie(serie_id) 
        ON DELETE CASCADE,
    -- Contrainte CHECK pour la logique métier (limite P10_serie principale different de P10_serie P10_spinoff)
    CONSTRAINT chk_no_self_spinoff CHECK (spinoff_parent <> spinoff_enfant)
);
