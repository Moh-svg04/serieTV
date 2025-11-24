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
   EXECUTE IMMEDIATE 'DROP TABLE SpinOff CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Credit CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Episode CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Saison CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Serie CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN
   EXECUTE IMMEDIATE 'DROP TABLE Personne CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- -----------------------------------------------------------------------------
-- 1. TABLE SERIE
-- Particularités Oracle : Utilisation de IDENTITY et CLOB pour le texte long.
-- -----------------------------------------------------------------------------
CREATE TABLE Serie (
    serie_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    serie_titre VARCHAR2(255) NOT NULL, -- VARCHAR2 est le standard Oracle
    serie_synopsis CLOB NOT NULL,       -- CLOB (Character Large Object) remplace TEXT
    serie_date_sortie DATE NOT NULL
);

-- -----------------------------------------------------------------------------
-- 2. TABLE SAISON
-- -----------------------------------------------------------------------------
CREATE TABLE Saison (
    saison_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    serie_id NUMBER NOT NULL,
    saison_num NUMBER NOT NULL,
    saison_date_sortie DATE NOT NULL,
    
    CONSTRAINT fk_saison_serie
        FOREIGN KEY (serie_id)
        REFERENCES Serie(serie_id) 
        ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 3. TABLE EPISODE
-- Particularité : Utilisation de INTERVAL pour la durée car Oracle n'a pas de type TIME pur
-- qui convient bien pour une durée (TIME sert généralement à une heure de la journée).
-- -----------------------------------------------------------------------------
CREATE TABLE Episode (
    episode_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    saison_id NUMBER NOT NULL,
    episode_num NUMBER NOT NULL,
    episode_titre VARCHAR2(255) NOT NULL,
    episode_duree INTERVAL DAY TO SECOND NOT NULL, -- Type approprié pour une durée
    episode_synopsis CLOB NOT NULL,                 -- CLOB pour le résumé

    CONSTRAINT fk_episode_saison 
        FOREIGN KEY (saison_id) 
        REFERENCES Saison(saison_id) 
        ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 4. TABLE PERSONNE
-- -----------------------------------------------------------------------------
CREATE TABLE Personne (
    personne_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    personne_nom VARCHAR2(100) NOT NULL,
    personne_prenom VARCHAR2(100) NOT NULL
);

-- -----------------------------------------------------------------------------
-- 5. TABLE CREDIT
-- Clé primaire composite (BCNF) pour gérer les rôles multiples.
-- -----------------------------------------------------------------------------
CREATE TABLE Credit (
    episode_id NUMBER NOT NULL,
    personne_id NUMBER NOT NULL,
    credit_type VARCHAR2(50) NOT NULL,

    PRIMARY KEY (episode_id, personne_id, credit_type),

    CONSTRAINT fk_credit_episode 
        FOREIGN KEY (episode_id) 
        REFERENCES Episode(episode_id) 
        ON DELETE CASCADE,

    CONSTRAINT fk_credit_personne 
        FOREIGN KEY (personne_id) 
        REFERENCES Personne(personne_id) 
        ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 6. TABLE SPINOFF
-- -----------------------------------------------------------------------------
CREATE TABLE SpinOff (
    spinoff_parent NUMBER NOT NULL,
    spinoff_enfant NUMBER NOT NULL,

    PRIMARY KEY (spinoff_parent, spinoff_enfant),

    CONSTRAINT fk_spinoff_parent 
        FOREIGN KEY (spinoff_parent)
        REFERENCES Serie(serie_id) 
        ON DELETE CASCADE,

    CONSTRAINT fk_spinoff_enfant 
        FOREIGN KEY (spinoff_enfant) 
        REFERENCES Serie(serie_id) 
        ON DELETE CASCADE,

    -- Contrainte CHECK pour la logique métier (limite serie principale different de serie spinoff)
    CONSTRAINT chk_no_self_spinoff CHECK (spinoff_parent <> spinoff_enfant)
);