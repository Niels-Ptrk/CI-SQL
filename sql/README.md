# CI-SQL — Schémas et requêtes Oracle (Staging)

Dépôt contenant les scripts DDL et requêtes de vérification de la base Oracle Free (`FREEPDB1`).

## Ordre d'application des scripts

1. `sql/001_init_staging.sql` — À exécuter sur la connexion **`oracle-free-staging`** (avec `F5` dans SQL Developer). Crée la table `velib_raw`, sa contrainte `UNIQUE (source, external_id, payload_hash)` et les commentaires de colonnes.
2. `sql/002_check_permissions.sql` — À exécuter successivement sur les trois connexions ci-dessous pour vérifier l'isolation du schéma `staging`.
3. `sql/003_check_ingestion.sql` — À exécuter sur **`oracle-free-staging`** après le lancement du pipeline d'ingestion.

## Vérification des frontières de sécurité (Partie 2.3)

| Connexion | Requête | Résultat obtenu | Explication |
| :--- | :--- | :--- | :--- |
| `oracle-free-staging` | `SELECT count(*) FROM velib_raw;` | `0` | La table appartient au schéma `staging`. |
| `oracle-free-admin` | `SELECT count(*) FROM staging.velib_raw;` | `0` | L'administrateur possède les droits sur tous les schémas. |
| `oracle-free-integration` | `SELECT count(*) FROM staging.velib_raw;` | `ORA-00942: table or view does not exist` | Isolation respectée : `integration` n'a aucun droit sur les données brutes. |