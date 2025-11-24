-- -----------------------------------------------------------------------------
-- NETTOYAGE
-- Utilisation de IF EXISTS pour éviter les erreurs lors de la première exécution.
-- -----------------------------------------------------------------------------
DROP TABLE IF EXISTS SpinOff;
DROP TABLE IF EXISTS Credit;
DROP TABLE IF EXISTS Episode;
DROP TABLE IF EXISTS Saison;
DROP TABLE IF EXISTS Serie;
DROP TABLE IF EXISTS Personne;

-- -----------------------------------------------------------------------------
-- 1. TABLE SERIE
-- -----------------------------------------------------------------------------
CREATE TABLE Serie (
    serie_id INT AUTO_INCREMENT PRIMARY KEY, -- auto-incrémentation
    serie_titre VARCHAR(255) NOT NULL,
    serie_synopsis TEXT NOT NULL,            -- TEXT permet de stocker jusqu'à 64Ko de caractères
    serie_date_sortie DATE NOT NULL
);

-- -----------------------------------------------------------------------------
-- 2. TABLE SAISON
-- Relation 1,N : La clé étrangère pointe vers Serie.
-- -----------------------------------------------------------------------------
CREATE TABLE Saison (
    saison_id INT AUTO_INCREMENT PRIMARY KEY,
    serie_id INT NOT NULL,
    saison_num INT NOT NULL,
    saison_date_sortie DATE NOT NULL,
    
    CONSTRAINT fk_saison_serie 
        FOREIGN KEY (serie_id) 
        REFERENCES Serie(serie_id) 
        ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 3. TABLE EPISODE
-- Relation 1,N : La clé étrangère pointe vers Saison.
-- -----------------------------------------------------------------------------
CREATE TABLE Episode (
    episode_id INT AUTO_INCREMENT PRIMARY KEY,
    saison_id INT NOT NULL,
    episode_num INT NOT NULL,
    episode_titre VARCHAR(255) NOT NULL,
    episode_duree TIME NOT NULL,           -- TIME (HH:MM:SS)
    episode_synopsis TEXT NOT NULL,

    CONSTRAINT fk_episode_saison 
        FOREIGN KEY (saison_id) 
        REFERENCES Saison(saison_id) 
        ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 4. TABLE PERSONNE
-- -----------------------------------------------------------------------------
CREATE TABLE Personne (
    personne_id INT AUTO_INCREMENT PRIMARY KEY,
    personne_nom VARCHAR(100) NOT NULL,
    personne_prenom VARCHAR(100) NOT NULL
);

-- -----------------------------------------------------------------------------
-- 5. TABLE CREDIT
-- Implémentation de la table d'association N-N avec approche BCNF.
-- -----------------------------------------------------------------------------
CREATE TABLE Credit (
    episode_id INT NOT NULL,
    personne_id INT NOT NULL,
    credit_type VARCHAR(50) NOT NULL,

    -- Clé primaire composite incluant le type de crédit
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
-- Association N-N réflexive sur la table Serie.
-- -----------------------------------------------------------------------------
CREATE TABLE SpinOff (
    spinoff_parent INT NOT NULL,
    spinoff_enfant INT NOT NULL,

    PRIMARY KEY (spinoff_parent, spinoff_enfant),

    CONSTRAINT fk_spinoff_parent 
        FOREIGN KEY (spinoff_parent) 
        REFERENCES Serie(serie_id) 
        ON DELETE CASCADE,

    CONSTRAINT fk_spinoff_enfant 
        FOREIGN KEY (spinoff_enfant) 
        REFERENCES Serie(serie_id) 
        ON DELETE CASCADE,

    -- Validation pour empêcher une série d'être son propre spin-off
    CONSTRAINT chk_no_self_spinoff CHECK (spinoff_parent <> spinoff_enfant)
);