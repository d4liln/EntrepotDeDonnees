Voici ma partie 2, le fichier bases_partie2.sql contient les bases production (remplie) et product_datamart (vide, schéma en étoile). Pour l'importation : MySQL Workbench → Server → Data Import → Import from Self-Contained File → Start Import.

Schéma en étoile : table des faits products, dimensions brands, categories, stocks.

J'ai fait :


création de la base production avec le script du Drive, puis remplissage avec le script d'insertion. Elle contient 4 tables : brands (9 lignes), categories (7), products (321) et stocks (939).
Reverse Engineer pour afficher le schéma entité-relation de production (image jointe).
transformation en schéma en étoile. La table des faits est products et les dimensions sont brands, categories et stocks. J'ai créé le data mart product_datamart dans Workbench (image du schéma jointe), et la table des faits products contient les clés étrangères brands_idbrands, categories_idcategories et stocks_idstocks, plus product_name, model_year et list_price. Les tables du data mart sont pour l'instant vides.