/*
    Fichier de suppression pour PostgreSQL
    Description : Supprime tous les objets (Tables, Vues, Triggers, Fonctions),
    dans l'ordre inverse de leur création pour respecter les dépendances
*/

-- 1. SUPPRESSION DES TRIGGERS
-- Ils sont attachés à la table P10_episode.
DROP TRIGGER P10_TRG_CONFIRM_INSERT;
DROP TRIGGER P10_TRG_COMPTEUR_SERIE;

-- 2. SUPPRESSION DES VUES
-- Elles interrogent les tables, on les supprime avant les tables.
DROP VIEW P10_V_LISTE_SPINOFFS;
DROP VIEW P10_V_CASTING_COMPLET;
DROP VIEW P10_V_SERIES_STATS;

-- 3. SUPPRESSION DES FONCTIONS ET PROCÉDURES
-- A. Fonctions utilisées par les Triggers
DROP FUNCTION P10_AFFICHER_INFO_EPISODE;
DROP FUNCTION P10_AFFICHER_TOTAL_SERIE;

-- B. Procédures stockées
DROP PROCEDURE P10_AJOUTER_EPISODE;

-- C. Fonctions utilitaires
DROP FUNCTION P10_CALCUL_DUREE_TOTAL;
DROP FUNCTION P10_GET_CASTING;
DROP FUNCTION P10_ANALYSE_SAISONS;

-- 4. SUPPRESSION DES TABLES
-- Ordre : Tables d'association -> Tables "Enfants" -> Tables "Parents"

-- A. Tables d'association (N-N)
DROP TABLE P10_spinoff CASCADE CONSTRAINTS;
DROP TABLE P10_credit CASCADE CONSTRAINTS;

-- B. Tables enfants (dépendent de P10_saison et P10_personne)
DROP TABLE P10_episode CASCADE CONSTRAINTS;

-- C. Tables intermédiaires (dépendent de P10_serie)
DROP TABLE P10_saison CASCADE CONSTRAINTS;

-- D. Tables parents (entités fortes)
DROP TABLE P10_serie CASCADE CONSTRAINTS;
DROP TABLE P10_personne CASCADE CONSTRAINTS;