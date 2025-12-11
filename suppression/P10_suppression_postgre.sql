-- =============================================================================
-- FICHIER : SUPPRESSION COMPLETE (RESET) - POSTGRESQL
-- Description : Supprime tous les objets (Tables, Vues, Triggers, Fonctions)
--               dans l'ordre inverse de leur création pour respecter les dépendances.
-- =============================================================================

-- 1. SUPPRESSION DES TRIGGERS
-- Ils sont attachés à la table P10_episode.
DROP TRIGGER IF EXISTS P10_TRG_CONFIRM_INSERT ON P10_episode;
DROP TRIGGER IF EXISTS P10_TRG_COMPTEUR_SERIE ON P10_episode;

-- 2. SUPPRESSION DES VUES
-- Elles interrogent les tables, on les supprime avant les tables.
DROP VIEW IF EXISTS P10_V_LISTE_SPINOFFS;
DROP VIEW IF EXISTS P10_V_CASTING_COMPLET;
DROP VIEW IF EXISTS P10_V_SERIES_STATS;

-- 3. SUPPRESSION DES FONCTIONS ET PROCÉDURES
-- A. Fonctions utilisées par les Triggers
DROP FUNCTION IF EXISTS P10_AFFICHER_INFO_EPISODE;
DROP FUNCTION IF EXISTS P10_AFFICHER_TOTAL_SERIE;

-- B. Procédures stockées
DROP PROCEDURE IF EXISTS P10_AJOUTER_EPISODE;

-- C. Fonctions utilitaires
DROP FUNCTION IF EXISTS P10_CALCUL_DUREE_TOTAL;
DROP FUNCTION IF EXISTS P10_GET_CASTING;
DROP FUNCTION IF EXISTS P10_ANALYSE_SAISONS;

-- 4. SUPPRESSION DES TABLES
-- Ordre : Tables d'association -> Tables "Enfants" -> Tables "Parents"

-- A. Tables d'association (N-N)
DROP TABLE IF EXISTS P10_spinoff;
DROP TABLE IF EXISTS P10_credit;

-- B. Tables enfants (dépendent de P10_saison et P10_personne)
DROP TABLE IF EXISTS P10_episode;

-- C. Tables intermédiaires (dépendent de P10_serie)
DROP TABLE IF EXISTS P10_saison;

-- D. Tables parents (entités fortes)
DROP TABLE IF EXISTS P10_serie;
DROP TABLE IF EXISTS P10_personne;

-- Confirmation de fin
DO $$
BEGIN
    RAISE NOTICE 'Nettoyage PostgreSQL terminé avec succès.';
END $$;