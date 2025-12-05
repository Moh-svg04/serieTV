-- -----------------------------------------------------------------------------
-- 1. EXPRESSIONS RATIONNELLES (REGEXP) qui peut creer des mots de tete 
-- -----------------------------------------------------------------------------

/*
Cette requête sélectionne les épisodes dont le synopsis contiennent au moins un mot commencant par une majuscule et ayant deux consonnes identiques qui se suivent.
elle peut etre utile pour trouver les fautes de frappes dans les synopsis par exemple on peut ecrire "Mannipulation" sans faire expres 
*/

SELECT * 
FROM P10_episode 
WHERE REGEXP_LIKE(episode_synopsis, '[A-Z][a-z]*[[:alpha:]]*([^aeiouAEIOU])\1');



-- -----------------------------------------------------------------------------
-- 2. JOINTURES INTERNES
-- -----------------------------------------------------------------------------

-- --- REQUETE A : Elle fait une jointure entre Séries et leurs Saisons ---

/*
cette requete permet de determiner pour chaque serie la date de sortie de chacune de ses saisons

-- elle peut etre utiliser pour la afficher  chronologie de diffusion de chaque saison 
-- elle aide à repérer des anomalies d’insertion.
   Par exemple, la saison 2 ne peut pas avoir une date de sortie antérieure à la saison 1.
Cette requête sert donc d’outil de validation pour détecter des erreurs ou incohérences dans la base.
*/

-- a) Syntaxe 1 : INNER JOIN 

SELECT serie_titre, saison_num, saison_date_sortie
FROM P10_serie SE
JOIN P10_saison SA ON SE.serie_id = SA.serie_id;

-- a) Syntaxe 2 : NATURAL JOIN 
SELECT serie_titre, saison_num, saison_date_sortie
FROM P10_serie NATURAL JOIN P10_saison;

-- b) Version Jointure Externe 
SELECT serie_titre, saison_num, saison_date_sortie
FROM P10_serie SE
RIGHT OUTER JOIN P10_saison SA ON SE.serie_id = SA.serie_id;

/* On obtient le meme resultat car la contrainte de clé étrangère impose que chaque saison 
   soit liée à une série. Il n'existe pas de "Saison orpheline", donc chaque saison est en 
   relation avec une serie de notre table. */

-- c) Version Produit Cartésien
SELECT serie_titre, saison_num, saison_date_sortie
FROM P10_serie SE, P10_saison SA
WHERE SE.serie_id = SA.serie_id;


-- --- REQUETE B : Personnes et Crédits ---
/*
cette requete permet d'afficher les couples (personne, credits )
Elle permet de connaitre le role que chaque personne  peut  avoir peut importe l'episode 
*/

-- a) Syntaxe 1 : INNER JOIN 
SELECT personne_nom, personne_prenom, credit_type
FROM P10_personne P
JOIN P10_credit C ON P.personne_id = C.personne_id;

-- a) Syntaxe 2 : NATURAL JOIN 
SELECT personne_nom, personne_prenom, credit_type
FROM P10_personne 
NATURAL JOIN P10_credit ;

-- b) Version Jointure Externe 
SELECT personne_nom, personne_prenom, credit_type
FROM P10_personne P
LEFT OUTER JOIN P10_credit C ON C.personne_id = P.personne_id;

/* Ici, si on priorise la table Personne (LEFT). Comme toutes les personnes  présentes dans la base 
   n'ont pas forcément de crédit enregistré pour un épisode spécifique, cette requête affichera 
   des personnes  "au chômage" avec des valeurs NULL dans la colonne credit_type. Ce qui fait que on a un resultat different 
   de la jointure interne 
   */

-- C) version avec le produit cartesien    
SELECT P.personne_nom, P.personne_prenom, C.credit_type
FROM P10_personne P, P10_credit C 
WHERE P.personne_id=C.personne_id ;


-- d) Comparaison des temps d'execution :
/*
En utilisant EXPLAIN PLAN FOR , on constate que les temps d'exécution sont très proches de 0,1 ms, avec une variation de ±0,02 ms.

INNER JOIN vs LEFT JOIN : 
- Pour la requête A, les deux sont équivalents car toutes les saisons possèdent une série correspondante. 
- Pour la requête B, même si le LEFT JOIN peut générer des lignes supplémentaires, la différence de performance est minime (0.02 ms ) étant donné que la base de données est de taille modérée et que le volume supplémentaire n'est pas important. Ce résultat est donc logique.

Produit cartésien : 
- Bien que l’on pourrait s’attendre à des performances plus faibles, la requête s’exécute en ~0,8 ms. 
- On remarque que lorsqu’un produit cartésien est accompagné d’une clause WHERE, SQL le traduit en **Nested Loop INNER JOIN**, tandis qu’un produit cartésien sans condition devient un **Inner Hash Join**. 
- On en déduit que les performances d’un INNER JOIN et d’un produit cartésien avec WHERE sont équivalentes, car MySQL convertit automatiquement `produit cartésien + WHERE` en INNER JOIN. 

En conclusion : 
- Les INNER JOIN et NATURAL JOIN optimisés offrent des performances identiques sur notre exemple. 
- Le LEFT JOIN peut parfois réaliser des opérations supplémentaires inutiles (comme dans la requête B), ce qui peut légèrement impacter les performances.
*/


-- -----------------------------------------------------------------------------
-- 3. OPERATEURS ENSEMBLISTES (UNION, INTERSECT, EXCEPT)
-- -----------------------------------------------------------------------------

-- A) UNION
/*
cette requete permet de récupérer toutes les séries impliquées dans un spinoff (parent ou enfant)

elle permet donc de visualiser les réseaux de séries et leurs dérivations,
*/
SELECT serie_titre, serie_date_sortie 
FROM P10_serie INNER JOIN P10_spinoff ON serie_id = spinoff_parent
UNION
SELECT serie_titre, serie_date_sortie 
FROM P10_serie INNER JOIN P10_spinoff ON serie_id = spinoff_enfant;

-- B) INTERSECT
/*
-- Requete donnant les series qui sont sortie entre 2006 ET 2019 ET AUSSI entre 2016 et 2024
Elle permet d'afficher les  contenus qui ont été produits dans une période donee
Elle peut aussi etre utilser pour classer les series selon leurs periodes 
*/
SELECT serie_id, serie_titre, serie_date_sortie FROM P10_serie 
WHERE serie_date_sortie BETWEEN DATE '2007-01-01' AND DATE '2019-07-06'
INTERSECT
SELECT serie_id, serie_titre, serie_date_sortie FROM P10_serie 
WHERE serie_date_sortie BETWEEN DATE '2016-09-30' AND DATE '2024-06-13';



-- C)  MINUS
/*
    Les épisodes de 40 à 58 min, SAUF ceux qui font pile 44, 48, 42, etc.
    Permet de créer des listes d’épisodes selon des criteres de duree 
*/

SELECT episode_id, episode_titre, episode_duree
FROM P10_episode
-- Durées en minutes converties en type INTERVAL
WHERE episode_duree BETWEEN NUMTODSINTERVAL(40, 'MINUTE') AND NUMTODSINTERVAL(58, 'MINUTE')
MINUS
SELECT episode_id, episode_titre, episode_duree
FROM P10_episode
WHERE episode_duree IN (
    NUMTODSINTERVAL(44, 'MINUTE'),
    NUMTODSINTERVAL(48, 'MINUTE'),
    NUMTODSINTERVAL(42, 'MINUTE'),
    NUMTODSINTERVAL(50, 'MINUTE'),
    NUMTODSINTERVAL(52, 'MINUTE'),
    NUMTODSINTERVAL(57, 'MINUTE')
);



-- -----------------------------------------------------------------------------
-- 4. SOUS-REQUETES
-- -----------------------------------------------------------------------------

-- a) Clause WHERE avec opérateur =
/*
Cette requete recupere tous les crédits d'une personne spécifique.
Utile pour afficher toutes les fonctions qu’elle peut occuper : acteur, réalisateur, producteur, etc.
Permet d’analyser la polyvalence ou le rôle exact d’une personne dans les séries/épisodes.
*/

SELECT * FROM P10_credit 
WHERE personne_id = (
    SELECT personne_id FROM P10_personne 
    WHERE personne_nom = 'Fry' AND personne_prenom = 'Stephen John'
);


-- b) Clause WHERE avec opérateur IN

/*
Cette requête récupère toutes les séries ayant des spinoffs.
Utile pour identifier rapidement les séries qui sont à l'origine d'une ou plusieurs séries dérivées.
Permet d’analyser les franchises et la relation parent-enfant entre séries.
*/

SELECT * FROM P10_serie 
WHERE serie_id IN (SELECT spinoff_parent FROM P10_spinoff);


-- c) Clause FROM

/*
Cette requête calcule le nombre total d'épisodes par série, puis filtre celles ayant plus de 10 épisodes.
Utile pour identifier les séries les plus longues ou les plus complètes.
Permet d’analyser le volume des séries et le peut aussi ettre utile pour savoir si la serie est une mini-serie ou si
 au contraire c'est une serie plus classic .
*/

SELECT serie_id, serie_titre, total_episodes 
FROM (
    SELECT S.serie_id, S.serie_titre, COUNT(*) as total_episodes
    FROM P10_serie S
    JOIN P10_saison SA ON S.serie_id = SA.serie_id
    JOIN P10_episode E ON SA.saison_id = E.saison_id
    GROUP BY S.serie_id, S.serie_titre -- <<-- CORRECTION ICI
) CompteEpisodes
WHERE total_episodes > 10;



-- d) Sous-requête imbriquée dans une autre

/*
Cette requête identifie les séries contenant au moins un épisode dont le synopsis présente 
des consonnes doublées (motif complexe selon la regex).
Utile pour détecter des anomalies ou fautes de frappe dans les textes des serie spinoff en particulier .
*/

SELECT * FROM P10_serie 
WHERE serie_id IN (
    SELECT serie_id 
    FROM P10_saison 
    WHERE saison_id IN ( 
        SELECT saison_id 
        FROM P10_episode 
        WHERE REGEXP_LIKE(episode_synopsis, '[[:alpha:]]*([^aeiouAEIOU])\1')
    )
);



-- e) Sous-requête synchronisée

/*
Cette requête récupère les séries qui sont spinoff de plusieurs séries parentes (compte > 1).
Utile pour identifier les séries dérivées complexes et analyser les relations multiples dans les franchises.
Permet de visualiser les séries ayant plusieurs origines ca peut beaucoup aider surtout pour compredre l'univers 
marvel par exemple qui est tres tres riche .
*/

SELECT * FROM P10_serie S 
WHERE 1 < (
    SELECT COUNT(*) 
    FROM P10_spinoff SP 
    WHERE S.serie_id = SP.spinoff_enfant
);



-- f) Sous-requête avec opérateur ANY

/*
Cette requête sélectionne les épisodes dont la durée correspond à n'importe quelle durée 
comprise dans l’intervalle 44 à 55 minutes.
Utile pour filtrer des épisodes selon une plage de durées précise et analyser la répartition des durées.
*/

SELECT * FROM P10_episode
WHERE episode_duree = ANY(
    SELECT episode_duree
    FROM P10_episode
    -- Durées en minutes converties en type INTERVAL
    WHERE episode_duree BETWEEN NUMTODSINTERVAL(44, 'MINUTE') AND NUMTODSINTERVAL(55, 'MINUTE')
);



-- g) Sous-requête avec opérateur ALL

/*
Cette requête récupère les épisodes dont la durée est supérieure à tous les épisodes 
de la saison 1 de "Daredevil".
Utile pour identifier les épisodes exceptionnellement longs .
Permet par exemple de proposer à un utilisateur qui aime binge-watcher des
épisodes longs similaires à ceux qu’il a appréciés.
*/

SELECT episode_titre, episode_duree
FROM P10_episode
WHERE episode_duree > ALL (
    SELECT episode_duree
    FROM P10_episode
    NATURAL JOIN P10_saison
    NATURAL JOIN P10_serie
    WHERE serie_titre = 'Daredevil' AND saison_num = 1
);



-- -----------------------------------------------------------------------------
-- 5. JOINTURE vs SOUS-REQUETE
-- -----------------------------------------------------------------------------

/*
Ces deux requêtes récupèrent les séries qui sont des spinoffs.
Utile pour analyser les relations parent-enfant entre séries et visualiser l’ensemble des spinoffs.
*/

-- Version Sous-requête

SELECT serie_titre 
FROM P10_serie 
WHERE serie_id IN (SELECT spinoff_enfant FROM P10_spinoff);

-- Version Jointure

SELECT DISTINCT S.serie_titre 
FROM P10_serie S 
JOIN P10_spinoff SP ON S.serie_id = SP.spinoff_enfant;

-- Quel est la methode la plus efficace ? 
/*
Les SGBD sont optimisés pour les JOIN avec index sur les clés primaires/étrangères.
La sous-requête avec IN fait  un calcul intermédiaire.
Pour de petites bases,comme la notre  la différence est négligeable donc les deux sont 
equivalents en terme de performance . Toutefois  dès que le volume augmente, la jointure l’emporte en performance.
 */



-- -----------------------------------------------------------------------------
-- 6. FONCTIONS D'AGREGATION (SIMPLE)
-- -----------------------------------------------------------------------------

/*
Calcule le nombre total d'épisodes de toutes les séries.
Utile pour obtenir le volume  de la base en matiere d'episode.
*/

SELECT COUNT(*) AS total_episodes FROM P10_episode;

/*
Identifie la série la plus ancienne selon sa date de sortie.
Utile pour analyser l’historique des séries et suivre l’évolution de la production.

*/
SELECT MIN(serie_date_sortie) FROM P10_serie;



-- -----------------------------------------------------------------------------
-- 7. FONCTIONS D'AGREGATION AVEC GROUP BY
-- -----------------------------------------------------------------------------

/*
Calcule le nombre d'épisodes pour chaque saison.
Utile pour comparer la taille des saisons de notre base par exemple . trouver le min le max etc ...
*/

SELECT saison_id, COUNT(*) as nb_episodes 
FROM P10_episode 
GROUP BY saison_id;

/*
Compte le nombre de séries sorties chaque année.
Utile pour visualiser les périodes de forte activités .
*/
SELECT TO_CHAR(serie_date_sortie, 'YYYY') AS annee, COUNT(*)
FROM P10_serie
GROUP BY TO_CHAR(serie_date_sortie, 'YYYY');


-- -----------------------------------------------------------------------------
-- 8. CLAUSE HAVING
-- -----------------------------------------------------------------------------

/*
Filtre les séries ayant plus de 3 saisons après agrégation.
Utile pour identifier les séries longues ou les populaires . 
*/

SELECT S.serie_titre, COUNT(SA.saison_id) as nb_saisons
FROM P10_serie S
JOIN P10_saison SA ON S.serie_id = SA.serie_id
GROUP BY S.serie_id, S.serie_titre
HAVING COUNT(SA.saison_id) > 3;

/*
Filtre les saisons dont la durée moyenne des épisodes dépasse 55 minutes.
Utile pour détecter les saisons atypiques ou les saisons dont le plot est tres riche  .
*/

SELECT saison_id, 
    AVG(
        (EXTRACT(DAY FROM episode_duree) * 1440) + 
        (EXTRACT(HOUR FROM episode_duree) * 60) + 
        EXTRACT(MINUTE FROM episode_duree) + 
        (EXTRACT(SECOND FROM episode_duree) / 60)
    ) as duree_moyenne_minutes
FROM P10_episode
GROUP BY saison_id
HAVING AVG(
        (EXTRACT(DAY FROM episode_duree) * 1440) + 
        (EXTRACT(HOUR FROM episode_duree) * 60) + 
        EXTRACT(MINUTE FROM episode_duree) + 
        (EXTRACT(SECOND FROM episode_duree) / 60)
    ) > 55;



-- -----------------------------------------------------------------------------
-- 9. AUTO-JOINTURE
-- -----------------------------------------------------------------------------

/*
Compare les séries au sein de la même table pour trouver celles sorties la même année.
Utile pour analyser les sorties simultanées et les relations temporelles entre séries.
*/

SELECT A.serie_titre AS Serie_1, B.serie_titre AS Serie_2, TO_CHAR(A.serie_date_sortie, 'YYYY') AS Annee
FROM P10_serie A
JOIN P10_serie B ON TO_CHAR(A.serie_date_sortie, 'YYYY') = TO_CHAR(B.serie_date_sortie, 'YYYY')
WHERE A.serie_id < B.serie_id;



-- -----------------------------------------------------------------------------
-- 10. FENETRAGE (WINDOW FUNCTIONS)
-- -----------------------------------------------------------------------------

/*
 Rôle : Calculs avancés sur des lignes sans les regrouper.
 Utilité SI : Classements, progressions et cumuls.
*/

-- 1. ROW_NUMBER() : Numéroter les épisodes par durée
/*
Numérote les épisodes de chaque saison par durée décroissante.
Utile pour identifier l'episode le plus de chaque saison et en meme temps  trie les épisodes par longueur.
*/

SELECT episode_titre, saison_id, episode_duree, 
       ROW_NUMBER() OVER(PARTITION BY saison_id ORDER BY episode_duree DESC) as rang_duree 
FROM P10_episode;

-- 2. LAG() : Comparer avec l'épisode précédent

/*
Récupère la durée de l'épisode précédent dans chaque saison.
Utile pour analyser le rythme  et les variations de durée entre épisodes consécutifs .
Elle peut etre utiliser pour faire des calculs statiques 
*/

SELECT episode_titre, episode_num, episode_duree, 
       LAG(episode_duree, 1) OVER(PARTITION BY saison_id ORDER BY episode_num) as duree_precedente 
FROM P10_episode;

-- 3. SUM() OVER() : Durée cumulée
/*
Calcule la durée cumulée des épisodes par saison.
Utile pour informer l'utilisateur du temps total passé après un certain nombre d'épisodes.
Utile aussi pour les calculs statistiques 
*/

SELECT episode_titre, saison_id, episode_duree,
    NUMTODSINTERVAL(
        SUM(
            (EXTRACT(DAY FROM episode_duree) * 86400) + 
            (EXTRACT(HOUR FROM episode_duree) * 3600) + 
            (EXTRACT(MINUTE FROM episode_duree) * 60) + 
            EXTRACT(SECOND FROM episode_duree)
        ) OVER(PARTITION BY saison_id ORDER BY episode_num),
    'SECOND') as duree_cumulee_interval 
FROM P10_episode;
