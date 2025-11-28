-- -----------------------------------------------------------------------------
-- NETTOYAGE
-- Utilisation de IF EXISTS pour éviter les erreurs lors de la première exécution.
-- -----------------------------------------------------------------------------
DROP TABLE IF EXISTS P10_spinoff;
DROP TABLE IF EXISTS P10_credit;
DROP TABLE IF EXISTS P10_episode;
DROP TABLE IF EXISTS P10_saison;
DROP TABLE IF EXISTS P10_serie;
DROP TABLE IF EXISTS P10_personne;

-- -----------------------------------------------------------------------------
-- 1. TABLE SERIE
-- -----------------------------------------------------------------------------
CREATE TABLE P10_serie (
    serie_id INT AUTO_INCREMENT PRIMARY KEY, -- auto-incrémentation
    serie_titre VARCHAR(255) NOT NULL,
    serie_synopsis TEXT NOT NULL,            -- TEXT permet de stocker jusqu'à 64Ko de caractères
    serie_date_sortie DATE NOT NULL
);

-- -----------------------------------------------------------------------------
-- 2. TABLE SAISON
-- Relation 1,N : La clé étrangère pointe vers P10_serie.
-- -----------------------------------------------------------------------------
CREATE TABLE P10_saison (
    saison_id INT AUTO_INCREMENT PRIMARY KEY,
    serie_id INT NOT NULL,
    saison_num INT NOT NULL,
    saison_date_sortie DATE NOT NULL,
    
    CONSTRAINT fk_saison_serie 
        FOREIGN KEY (serie_id) 
        REFERENCES P10_serie(serie_id) 
        ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 3. TABLE EPISODE
-- Relation 1,N : La clé étrangère pointe vers P10_saison.
-- -----------------------------------------------------------------------------
CREATE TABLE P10_episode (
    episode_id INT AUTO_INCREMENT PRIMARY KEY,
    saison_id INT NOT NULL,
    episode_num INT NOT NULL,
    episode_titre VARCHAR(255) NOT NULL,
    episode_duree TIME NOT NULL,           -- TIME (HH:MM:SS)
    episode_synopsis TEXT NOT NULL,

    CONSTRAINT fk_episode_saison 
        FOREIGN KEY (saison_id) 
        REFERENCES P10_saison(saison_id) 
        ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 4. TABLE PERSONNE
-- -----------------------------------------------------------------------------
CREATE TABLE P10_personne (
    personne_id INT AUTO_INCREMENT PRIMARY KEY,
    personne_nom VARCHAR(100) NOT NULL,
    personne_prenom VARCHAR(100) NOT NULL
);

-- -----------------------------------------------------------------------------
-- 5. TABLE CREDIT
-- Implémentation de la table d'association N-N avec approche BCNF.
-- -----------------------------------------------------------------------------
CREATE TABLE P10_credit (
    episode_id INT NOT NULL,
    personne_id INT NOT NULL,
    credit_type VARCHAR(50) NOT NULL,

    -- Clé primaire composite incluant le type de crédit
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
-- Association N-N réflexive sur la table P10_serie.
-- -----------------------------------------------------------------------------
CREATE TABLE P10_spinoff (
    spinoff_parent INT NOT NULL,
    spinoff_enfant INT NOT NULL,

    PRIMARY KEY (spinoff_parent, spinoff_enfant),

    CONSTRAINT fk_spinoff_parent 
        FOREIGN KEY (spinoff_parent) 
        REFERENCES P10_serie(serie_id) 
        ON DELETE CASCADE,

    CONSTRAINT fk_spinoff_enfant 
        FOREIGN KEY (spinoff_enfant) 
        REFERENCES P10_serie(serie_id) 
        ON DELETE CASCADE,

    -- Validation pour empêcher une série d'être son propre spin-off
    CONSTRAINT chk_no_self_spinoff CHECK (spinoff_parent <> spinoff_enfant)
);