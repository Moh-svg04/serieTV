-- =============================================================================
-- Description : Implémentation du modèle relationnel avec respect strict des
-- règles de transformation (R1, R2, R3) et de la forme normale BCNF.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- NETTOYAGE (DROP)
-- Suppression des tables dans l'ordre inverse des dépendances pour garantir
-- un nettoyage sans erreur de clés étrangères.
-- -----------------------------------------------------------------------------
DROP TABLE IF EXISTS P10_spinoff;
DROP TABLE IF EXISTS P10_credit;
DROP TABLE IF EXISTS P10_episode;
DROP TABLE IF EXISTS P10_saison;
DROP TABLE IF EXISTS P10_serie;
DROP TABLE IF EXISTS P10_personne;

-- -----------------------------------------------------------------------------
-- 1. TABLE SERIE
-- Description : Entité forte principale représentant la série.
-- Justification : Application de la règle R1 (Une entité devient une relation).
-- Types : 
--   - SERIAL : Pour l'auto-incrémentation de la clé primaire
--   - TEXT : Préféré à VARCHAR(n) pour les synopsis car pas de limite de caractères
-- -----------------------------------------------------------------------------
CREATE TABLE P10_serie (
    serie_id SERIAL PRIMARY KEY,
    serie_titre VARCHAR(255) NOT NULL,
    serie_synopsis TEXT NOT NULL,         -- Permet de stocker des résumés longs
    serie_date_sortie DATE NOT NULL       -- Essentiel pour le tri chronologique
);

-- -----------------------------------------------------------------------------
-- 2. TABLE SAISON
-- Description : Entité faible liée à une Série.
-- Justification : Règle R3 (Relation 1,N). L'association "Comprend" est de type 1,N.
-- La clé étrangère (serie_id) migre donc du côté de l'entité "P10_saison".
-- -----------------------------------------------------------------------------
CREATE TABLE P10_saison (
    saison_id SERIAL PRIMARY KEY,
    serie_id INT NOT NULL,
    saison_num INT NOT NULL,
    saison_date_sortie DATE NOT NULL,
    
    -- Contrainte d'intégrité référentielle
    CONSTRAINT fk_saison_serie 
        FOREIGN KEY (serie_id) 
        REFERENCES P10_serie(serie_id) 
        ON DELETE CASCADE -- Suppression en cascade : supprimer une série supprime ses saisons
);

-- -----------------------------------------------------------------------------
-- 3. TABLE EPISODE
-- Description : Entité liée à une P10_saison.
-- Justification : Règle R3 (Relation 1,N). L'association "Contient" est de type 1,N.
-- La clé étrangère (saison_id) migre du côté de l'entité "P10_episode".
-- -----------------------------------------------------------------------------
CREATE TABLE P10_episode (
    episode_id SERIAL PRIMARY KEY,
    saison_id INT NOT NULL,
    episode_num INT NOT NULL,
    episode_titre VARCHAR(255) NOT NULL,
    episode_duree TIME NOT NULL,          -- Type TIME pour stocker la durée (HH:MM:SS)
    episode_synopsis TEXT NOT NULL,       -- Type TEXT pour le résumé de l'épisode

    -- Contrainte d'intégrité référentielle
    CONSTRAINT fk_episode_saison 
        FOREIGN KEY (saison_id) 
        REFERENCES P10_saison(saison_id) 
        ON DELETE CASCADE
);

-- -----------------------------------------------------------------------------
-- 4. TABLE PERSONNE
-- Description : Entité simple recensant tous les intervenants (Acteurs, Réalisateurs...).
-- -----------------------------------------------------------------------------
CREATE TABLE P10_personne (
    personne_id SERIAL PRIMARY KEY,
    personne_nom VARCHAR(100) NOT NULL,
    personne_prenom VARCHAR(100) NOT NULL
);

-- -----------------------------------------------------------------------------
-- 5. TABLE CREDIT
-- Description : Table d'association entre P10_episode et P10_personne (Many-to-Many).
-- Justification : Règle R2 + Approche BCNF (recommandée page 7 du PDF).
-- La clé primaire est composite : (episode_id, personne_id, credit_type).
-- Cela permet à une P10_personne d'avoir plusieurs rôles (ex: Réalisateur ET Acteur) 
-- sur un même épisode sans violer l'intégrité de la base.
-- -----------------------------------------------------------------------------
CREATE TABLE P10_credit (
    episode_id INT NOT NULL,
    personne_id INT NOT NULL,
    credit_type VARCHAR(50) NOT NULL, -- Rôle : 'Acteur', 'Réalisateur', etc.œ

    -- Clé primaire composite
    PRIMARY KEY (episode_id, personne_id, credit_type),

    -- Clés étrangères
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
-- Description : Association Série vers Série (type Many-to-Many)
-- Justification : Règle R2. Une série peut avoir plusieurs spin-offs et 
-- un spin-off peut avoir plusieurs parents.
-- -----------------------------------------------------------------------------
CREATE TABLE P10_spinoff (
    spinoff_parent INT NOT NULL, -- Identifiant de la série "Mère"
    spinoff_enfant INT NOT NULL, -- Identifiant de la série "Fille" (le Spin-off)

    PRIMARY KEY (spinoff_parent, spinoff_enfant),

    CONSTRAINT fk_spinoff_parent 
        FOREIGN KEY (spinoff_parent) 
        REFERENCES P10_serie(serie_id) 
        ON DELETE CASCADE,

    CONSTRAINT fk_spinoff_enfant 
        FOREIGN KEY (spinoff_enfant) 
        REFERENCES P10_serie(serie_id) 
        ON DELETE CASCADE,

    -- Contrainte logique métier (mentionnée en limite page 8) :
    -- Une série ne peut pas être son propre spin-off.
    CONSTRAINT chk_no_self_spinoff CHECK (spinoff_parent <> spinoff_enfant)
);