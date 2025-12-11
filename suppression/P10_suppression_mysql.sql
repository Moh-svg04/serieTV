-- =============================================================================
-- FICHIER : SUPPRESSION COMPLETE (RESET) - MYSQL
-- Description : Supprime tous les objets (Tables, Vues, Routines) proprement.
-- =============================================================================

-- 1. DÉSACTIVATION TEMPORAIRE DES CLÉS ÉTRANGÈRES
-- Cela permet de supprimer les tables sans bloquer sur les contraintes, 
-- même si l'ordre ci-dessous est déjà optimisé.
SET FOREIGN_KEY_CHECKS = 0;

-- 2. SUPPRESSION DES TRIGGERS
-- Note : En MySQL, supprimer la table supprime automatiquement les triggers associés.
-- Ces lignes sont présentes pour la forme et le nettoyage explicite si nécessaire.
DROP TRIGGER IF EXISTS P10_TRG_CONFIRM_INSERT;
DROP TRIGGER IF EXISTS P10_TRG_COMPTEUR_SERIE;

-- 3. SUPPRESSION DES VUES
DROP VIEW IF EXISTS P10_V_LISTE_SPINOFFS;
DROP VIEW IF EXISTS P10_V_CASTING_COMPLET;
DROP VIEW IF EXISTS P10_V_SERIES_STATS;

-- 4. SUPPRESSION DES PROCÉDURES ET FONCTIONS
-- Supprime les routines stockées si elles ont été créées
DROP PROCEDURE IF EXISTS P10_AJOUTER_EPISODE;
DROP PROCEDURE IF EXISTS P10_ANALYSE_SAISONS;
DROP FUNCTION IF EXISTS P10_CALCUL_DUREE_TOTAL;
-- Note : P10_GET_CASTING est souvent géré autrement en MySQL (pas de fonction table), 
-- mais on la supprime au cas où une procédure du même nom existerait.
DROP PROCEDURE IF EXISTS P10_GET_CASTING; 
DROP FUNCTION IF EXISTS P10_GET_CASTING;

-- 5. SUPPRESSION DES TABLES
-- Ordre logique : Association -> Enfants -> Parents

-- Tables d'association (Many-to-Many)
DROP TABLE IF EXISTS P10_spinoff;
DROP TABLE IF EXISTS P10_credit;

-- Tables enfants (entités faibles)
DROP TABLE IF EXISTS P10_episode;
DROP TABLE IF EXISTS P10_saison;

-- Tables parents (entités fortes)
DROP TABLE IF EXISTS P10_serie;
DROP TABLE IF EXISTS P10_personne;

-- 6. RÉACTIVATION DES CLÉS ÉTRANGÈRES
SET FOREIGN_KEY_CHECKS = 1;
