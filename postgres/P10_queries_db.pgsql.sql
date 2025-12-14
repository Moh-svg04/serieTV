-- Fichier d'interrogation des tables pour PostgreSQL

-- 1. Cette requête sélectionne les épisodes dont le synopsis contiennent au moins un mot commencant par une majuscule
-- et ayant deux consonnes identiques qui se suivent.
SELECT *
FROM P10_episode
WHERE episode_synopsis ~ '[A-Z][a-z]*[[:alpha:]]*([^aeiouAEIOU])\1';



-- 2. Cette requête permet de determiner pour chaque série la date de sortie de chacune de ses saisons.
-- 2.1. Requête faisant la jointure entre P10_serie et P10_saison
-- 2.1.a.1 INNER JOIN
SELECT serie_titre, saison_num, saison_date_sortie
FROM P10_serie SE
         JOIN P10_saison SA ON SE.serie_id = SA.serie_id;
-- 2.1.a.2. NATURAL JOIN
SELECT serie_titre, saison_num, saison_date_sortie
FROM P10_serie
         NATURAL JOIN P10_saison;
-- 2.1.b RIGHT JOIN
SELECT serie_titre, saison_num, saison_date_sortie
FROM P10_serie SE
         RIGHT JOIN P10_saison SA ON SE.serie_id = SA.serie_id;
/* On obtient le meme résultat car la contrainte de clé étrangère impose que chaque saison
soit liée à une série. Il n'existe pas de "Saison orpheline", donc chaque saison est en
relation avec une serie de notre table. */
-- 2.1.c Produit cartésien
SELECT serie_titre, saison_num, saison_date_sortie
FROM P10_serie SE,
     P10_saison SA
WHERE SE.serie_id = SA.serie_id;


-- 2.2. Requête faisant la jointure entre P10_personne et P10_credit
-- 2.2.a.1 INNER JOIN
SELECT personne_nom, personne_prenom, credit_type
FROM P10_personne P
         JOIN P10_credit C USING (personne_id);
-- 2.2.a.2 NATURAL JOIN
SELECT personne_nom, personne_prenom, credit_type
FROM P10_personne
         NATURAL JOIN P10_credit;
-- 2.2.b RIGHT JOIN
SELECT personne_nom, personne_prenom, credit_type
FROM P10_personne P
         LEFT JOIN P10_credit C ON C.personne_id = P.personne_id;
/* On utilise un LEFT JOIN ici car il peut exister des personnes n'ayant pas de crédits associés.
Ainsi, on s'assure de récupérer toutes les personnes, même celles sans crédits. */
-- 2.2.c Produit cartésien
SELECT P.personne_nom, P.personne_prenom, C.credit_type
FROM P10_personne P,
     P10_credit C
WHERE P.personne_id = C.personne_id;

/* 2.d. Comparaison des temps d'execution :
En utilisant EXPLAIN ANALYZE, on constate que les temps d'exécution sont très proches de 0,1 ms, avec une variation de ±0,02 ms.

INNER JOIN vs LEFT JOIN :
- Pour la requête A, les deux sont équivalents car toutes les saisons possèdent une série correspondante.
- Pour la requête B, même si le LEFT JOIN peut générer des lignes supplémentaires, la différence de performance est minime étant donné que la base de données est de taille modérée et que le volume supplémentaire n'est pas important. Ce résultat est donc logique.

Produit cartésien :
- Bien que l’on pourrait s’attendre à des performances plus faibles, la requête s’exécute en ~0,8 ms.
- On remarque que lorsqu’un produit cartésien est accompagné d’une clause WHERE, SQL le traduit en **Nested Loop INNER JOIN**, tandis qu’un produit cartésien sans condition devient un **Inner Hash Join**.
- On en déduit que les performances d’un INNER JOIN et d’un produit cartésien avec WHERE sont équivalentes, car MySQL convertit automatiquement `produit cartésien + WHERE` en INNER JOIN.

En conclusion :
- Les INNER JOIN et NATURAL JOIN optimisés offrent des performances identiques sur notre exemple.
- Le LEFT JOIN peut parfois réaliser des opérations supplémentaires inutiles (comme dans la requête B), ce qui peut légèrement impacter les performances.
*/


/* 3.A. UNION
Cette requete permet de récupérer toutes les séries impliquées dans un spinoff (parent ou enfant).
*/
SELECT serie_titre, serie_synopsis, serie_date_sortie
FROM P10_serie
         INNER JOIN P10_spinoff ON serie_id = spinoff_parent

UNION

SELECT serie_titre, serie_synopsis, serie_date_sortie
FROM P10_serie
         INNER JOIN P10_spinoff ON serie_id = spinoff_enfant;

/* 3.B. INTERSECT
Cette requête donnant les series qui sont sortie entre 2006 ET 2019 ET AUSSI entre 2016 et 2024
Elle permet d'afficher les  contenus qui ont été produits dans une période donée.
Elle peut aussi être utilise pour classer les series selon leurs périodes.
 */
SELECT *
FROM P10_serie
WHERE serie_date_sortie BETWEEN '2007-01-01' AND '2019-07-06'

INTERSECT

SELECT *
FROM P10_serie
WHERE serie_date_sortie BETWEEN '2016-09-30' AND '2024-06-13';

/* 3.C. EXCEPT
Cette requête permet de récupérer les Les épisodes de 40 à 58 min,
SAUF ceux qui font pile 44, 48, 42, etc.
Elle permet de créer des listes d’épisodes selon des critères de durée
 */
SELECT episode_id, episode_titre, episode_duree
FROM P10_episode
WHERE episode_duree BETWEEN '00:40:00' AND '00:58:00'

EXCEPT

SELECT episode_id, episode_titre, episode_duree
FROM P10_episode
WHERE episode_duree IN ('00:44:00', '00:48:00', '00:42:00', '00:50:00', '00:52:00', '00:57:00');

-- 4. Sous-requêtes
/* 4.A. WHERE
Cette requete recupere tous les crédits d'une personne spécifique.
Utile pour afficher toutes les fonctions qu’elle peut occuper : acteur, réalisateur, producteur, etc.
Permet d’analyser la polyvalence ou le rôle exact d’une personne dans les séries/épisodes.
 */
SELECT *
FROM P10_credit
WHERE personne_id =
      (SELECT personne_id FROM P10_personne WHERE personne_nom = 'Fry' AND personne_prenom = 'Stephen John');

/* 4.B. WHERE avec opérateur IN
Cette requête récupère toutes les séries ayant des spinoffs.
Utile pour identifier rapidement les séries qui sont à l'origine d'une ou plusieurs séries dérivées.
Permet d’analyser les franchises et la relation parent-enfant entre séries.
 */
SELECT *
FROM P10_serie
WHERE serie_id IN (SELECT spinoff_parent FROM P10_spinoff);

/* 4.C. FROM
Cette requête calcule le nombre total d'épisodes par série, puis filtre celles ayant plus de 10 épisodes.
Utile pour identifier les séries les plus longues ou les plus complètes.
Permet d’analyser le volume des séries et le peut aussi ettre utile pour savoir si la serie est une mini-serie ou si
 au contraire c'est une serie plus classic .
*/
SELECT serie_id, serie_titre, total_episodes
FROM (SELECT S.serie_id, S.serie_titre, COUNT(*) as total_episodes
      FROM P10_serie S
               JOIN P10_saison SA ON S.serie_id = SA.serie_id
               JOIN P10_episode E ON SA.saison_id = E.saison_id
      GROUP BY S.serie_id) AS CompteEpisodes
WHERE total_episodes > 10;

/* 4.D. Sous-requêtes imbriquées
Cette requête identifie les séries contenant au moins un épisode dont le synopsis présente
des consonnes doublées (motif complexe selon la regex).
Utile pour détecter des anomalies ou fautes de frappe dans les textes des serie spinoff en particulier .
*/
SELECT *
FROM P10_serie
WHERE serie_id IN (SELECT serie_id
                   FROM P10_saison
                   WHERE saison_id IN (SELECT saison_id
                                       FROM P10_episode
                                       WHERE episode_synopsis ~ '[[:alpha:]]*([^aeiouAEIOU])\1'));

/* 4.E. Sous-requête synchronisée
Cette requête récupère les séries qui sont spinoff de plusieurs séries parentes (compte > 1).
Utile pour identifier les séries dérivées complexes et analyser les relations multiples dans les franchises.
Permet de visualiser les séries ayant plusieurs origines ca peut beaucoup aider surtout pour compredre l'univers
marvel par exemple qui est tres tres riche .
*/
SELECT *
FROM P10_serie S
WHERE 1 < (SELECT COUNT(*)
           FROM P10_spinoff SP
           WHERE S.serie_id = SP.spinoff_enfant);

/* 4.F. ANY
Cette requête récupère les séries qui sont spinoff de plusieurs séries parentes (compte > 1).
Utile pour identifier les séries dérivées complexes et analyser les relations multiples dans les franchises.
Permet de visualiser les séries ayant plusieurs origines ca peut beaucoup aider surtout pour compredre l'univers
marvel par exemple qui est tres tres riche .
*/
SELECT *
FROM P10_serie S
WHERE 1 < (SELECT COUNT(*)
           FROM P10_spinoff SP
           WHERE S.serie_id = SP.spinoff_enfant);

/* 4.G. ALL
Cette requête récupère les épisodes dont la durée est supérieure à tous les épisodes
de la saison 1 de "Daredevil".
Utile pour identifier les épisodes exceptionnellement longs .
Permet par exemple de proposer à un utilisateur qui aime binge-watcher des
épisodes longs similaires à ceux qu’il a appréciés.
*/
SELECT episode_titre, episode_duree
FROM P10_episode
WHERE episode_duree > ALL (SELECT episode_duree
                           FROM P10_episode
                                    NATURAL JOIN P10_saison
                                    NATURAL JOIN P10_serie
                           WHERE serie_titre = 'Daredevil'
                             AND saison_num = 1);

/* 5. Jointures OU Sous-requêtes ?
Ces deux requêtes récupèrent les séries qui sont des spinoffs.
Utile pour analyser les relations parent-enfant entre séries et visualiser l’ensemble des spinoffs.
*/
-- Version Sous-requête
SELECT serie_titre
FROM P10_serie
WHERE serie_id IN (SELECT spinoff_enfant FROM P10_spinoff);

-- Jointure
SELECT DISTINCT S.serie_titre
FROM P10_serie S
         JOIN P10_spinoff SP ON S.serie_id = SP.spinoff_enfant;

/* Quel est la methode la plus efficace ?
Les SGBD sont optimisés pour les JOIN avec index sur les clés primaires/étrangères.
La sous-requête avec IN fait  un calcul intermédiaire.
Pour de petites bases,comme la notre  la différence est négligeable donc les deux sont
equivalents en terme de performance . Toutefois  dès que le volume augmente, la jointure l’emporte en performance.
 */


-- Fonctions d'agrégations
/* 6.1. COUNT
Calcule le nombre total d'épisodes de toutes les séries.
Utile pour obtenir le volume  de la base en matiere d'episode.
*/
SELECT COUNT(*) AS total_episodes
FROM P10_episode;


/* 6.2. MIN
Identifie la série la plus ancienne selon sa date de sortie.
Utile pour analyser l’historique des séries et suivre l’évolution de la production.
*/
SELECT MIN(serie_date_sortie)
FROM P10_serie;

/* 7.1. GROUP BY
Calcule le nombre d'épisodes pour chaque saison.
Utile pour comparer la taille des saisons de notre base par exemple . trouver le min le max etc ...
*/
SELECT saison_id, COUNT(*) as nb_episodes
FROM P10_episode
GROUP BY saison_id;

/* 7.2.
Compte le nombre de séries sorties chaque année.
Utile pour visualiser les périodes de forte activités .
*/
SELECT EXTRACT(YEAR FROM serie_date_sortie) AS annee, COUNT(*)
FROM P10_serie
GROUP BY EXTRACT(YEAR FROM serie_date_sortie);

/* 8.1. HAVING
Filtre les séries ayant plus de 3 saisons après agrégation.
Utile pour identifier les séries longues ou les populaires .
*/
SELECT S.serie_titre, COUNT(SA.saison_id) as nb_saisons
FROM P10_serie S
         JOIN P10_saison SA ON S.serie_id = SA.serie_id
GROUP BY S.serie_id, S.serie_titre
HAVING COUNT(SA.saison_id) > 3;

/* 8.2.
Filtre les saisons dont la durée moyenne des épisodes dépasse 55 minutes.
Utile pour détecter les saisons atypiques ou les saisons dont le plot est tres riche  .
*/
SELECT saison_id, make_interval(secs => AVG(EXTRACT(EPOCH FROM episode_duree))) as duree_moyenne
FROM P10_episode
GROUP BY saison_id
HAVING AVG(EXTRACT(EPOCH FROM episode_duree)) > (55 * 60);

/* 9. Auto-jointure
Compare les séries au sein de la même table pour trouver celles sorties la même année.
Utile pour analyser les sorties simultanées et les relations temporelles entre séries.
*/
SELECT A.serie_titre AS Serie_1, B.serie_titre AS Serie_2, EXTRACT(YEAR FROM A.serie_date_sortie) AS Annee
FROM P10_serie A
         JOIN P10_serie B ON EXTRACT(YEAR FROM A.serie_date_sortie) = EXTRACT(YEAR FROM B.serie_date_sortie)
WHERE A.serie_id < B.serie_id;

/* 10. Fenêtrage (WINDOW FUNCTIONS)
Rôle : Calculs avancés sur des lignes sans les regrouper.
Utilité SI : Classements, progressions et cumuls.
*/
/* 10.1 ROW_NUMBER()
Numérote les épisodes de chaque saison par durée décroissante.
Utile pour identifier l'episode le plus de chaque saison et en meme temps  trie les épisodes par longueur.
*/
SELECT episode_titre, saison_id, episode_duree,
       ROW_NUMBER() OVER(PARTITION BY saison_id ORDER BY episode_duree DESC) as rang_duree
FROM P10_episode;

/* 2. LAG() : Comparer avec l'épisode précédent
Récupère la durée de l'épisode précédent dans chaque saison.
Utile pour analyser le rythme  et les variations de durée entre épisodes consécutifs .
Elle peut etre utiliser pour faire des calculs statiques
*/
SELECT episode_titre, episode_num, episode_duree,
       LAG(episode_duree, 1) OVER(PARTITION BY saison_id ORDER BY episode_num) as duree_precedente
FROM P10_episode;

/* 3. SUM() OVER() : Durée cumulée
Calcule la durée cumulée des épisodes par saison.
Utile pour informer l'utilisateur du temps total passé après un certain nombre d'épisodes.
Utile aussi pour les calculs statistiques
*/
SELECT episode_titre, saison_id, episode_duree,
       make_interval(secs => SUM(EXTRACT(EPOCH FROM episode_duree)) OVER(PARTITION BY saison_id ORDER BY episode_num)) as duree_cumulee
FROM P10_episode;