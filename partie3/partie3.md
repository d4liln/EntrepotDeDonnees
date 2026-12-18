NAAMNA Dalil

Voici ma partie 3 : l'application du pipeline ETL avec Pentaho Data Integration (Spoon) pour alimenter le data mart `product_datamart` à partir de la base `production` (créée en partie 2).

Ce dossier inclut :
- `transformation_dimensions.ktr` : alimentation des 3 tables de dimensions
- `transformation_faits.ktr` : alimentation de la table des faits
- `execution_tache_integration.kjb` : tâche qui execute les deux transformations

Les captures sont dans `partie3/screens/` et sont numérotées dans l'ordre des étapes.

## 3.1 Connexion aux bases de données

Dans Spoon , j'ai crée une tâche puis j'ai crée 2 connexions de base de données: "production" et "production_datamart"
La connexion des 2 bdd sont bien établits(captures 01 et 02) et je les ai partagé.

## 3.2 Transformation des dimensions `transformation_dimensions.ktr`

On commence par les dimensions, sinon l'insertion des faits échoue à cause des clés étrangères. Trois flux en parallèle « Extraction depuis table » → « Insertion dans table », avec un « Filtrage lignes » sur le flux des stocks (capture 08).

| Dimension | Requête d'extraction (connexion production) | Correspondance champ table ← champ flux |
|---|---|---|
| brands | `SELECT DISTINCT b.brand_id, b.brand_name FROM production.brands b` | idbrands ← brand_id, brand_name ← brand_name |
| categories | `SELECT DISTINCT c.category_id, c.category_name FROM production.categories c` | idcategories ← category_id, category_name ← category_name |
| stocks | `SELECT DISTINCT s.stock_id, s.store_id, s.quantity FROM production.stocks s` | idstocks ← stock_id, store_id ← store_id, Quantity ← quantity |

- Prévisualisation des extractions : 9, 7 et 939 lignes (captures 04, 05).
- Insertions : connexion `product_datamart`, schéma cible `product_datamart`, « Sélectionner champs » coché, correspondance dans l'onglet Champs table (capture 06).
- Filtrage lignes sur les stocks : condition `quantity IS NOT NULL`, les lignes « vraies » vont vers l'insertion (capture 07). Il retire les lignes de stock incomplètes ; dans nos données il n'y en a pas, donc les 939 lignes passent.

## 3.3 Transformation des faits (`transformation_faits.ktr`)

Deux étapes : Extraction depuis table → Insertion dans table `products` (capture 12).

Requête d'extraction (jointure des 4 tables pour récupérer les clés des 3 dimensions) :

```sql
SELECT b.brand_id, c.category_id, s.stock_id,
       p.product_name, p.model_year, p.list_price
FROM production.products p
JOIN production.brands b     ON p.brand_id = b.brand_id
JOIN production.categories c ON p.category_id = c.category_id
JOIN production.stocks s     ON p.product_id = s.product_id
WHERE s.quantity IS NOT NULL
```

Le `WHERE` reprend le même filtre que la dimension stocks pour qu'aucun fait ne pointe vers un stock qui n'aurait pas été chargé. On obtient 939 lignes : une ligne de fait par produit et par magasin où il est en stock (captures 09, 10).

Correspondance des champs (capture 11) : brands_idbrands ← brand_id, categories_idcategories ← category_id, stocks_idstocks ← stock_id, product_name, model_year et list_price à l'identique.

## 3.4 Tâche d'exécution (`execution_tache_integration.kjb`)

Start → Integration dimension (transformation_dimensions.ktr) → Integration faits (transformation_faits.ktr) → Succès tâche. Les liens après les transformations sont conditionnés au succès, ce qui garantit l'ordre dimensions puis faits.

Résultat de l'exécution (captures 13 et 14) : toutes les entrées en succès, `Insertion products : Ecrites=939, Erreurs=0`, puis « L'exécution de la tâche a été achevée ».

## Vérification dans MySQL Workbench

Comptage des tables du data mart : brands 9, categories 7, stocks 939, products 939 (capture 15).
`SELECT * FROM product_datamart.products;` → 939 row(s) returned (capture 16), comme attendu dans le TP.

## Difficultés rencontrées

- Le lien SourceForge du TP ne fonctionne plus (les fichiers Pentaho CE ont été retirés), on a utilisé le zip Pentaho fourni.
- Le serveur MySQL était installé mais pas configuré (pas de service, rien sur le port 3306) : il a fallu passer par MySQL Installer → Reconfigure.
- Le bouton « Récupérer champs » de l'insertion reprend les noms des colonnes de la source (brand_id, stock_id…) alors que le data mart utilise d'autres noms (idbrands, brands_idbrands…) : il faut corriger la colonne « Champ table » à la main, sinon l'exécution échoue (colonne inconnue).
- Il ne faut pas cocher « Tronquer la table » sur les dimensions : MySQL refuse de vider une table référencée par une clé étrangère de la table des faits. Conséquence : pour relancer la tâche, il faut d'abord vider les tables à la main (faits puis dimensions), sinon on a des erreurs de doublons sur les clés primaires.

Le data mart est maintenant rempli, la partie suivante (création du cube OLAP) peut se faire.
