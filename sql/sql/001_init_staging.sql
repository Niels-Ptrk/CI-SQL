-- ============================================================================
-- TP1 - Initialisation de la table de staging brute pour Vélib' Métropole
-- À exécuter IMPÉRATIVEMENT depuis la connexion : oracle-free-staging
-- ============================================================================

CREATE TABLE velib_raw (
    id           NUMBER GENERATED ALWAYS AS IDENTITY,
    source       VARCHAR2(100) NOT NULL,
    endpoint     VARCHAR2(500) NOT NULL,
    external_id  VARCHAR2(200) NOT NULL,
    ingested_at  TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id       VARCHAR2(100) NOT NULL,
    payload      JSON NOT NULL,
    payload_hash VARCHAR2(64) NOT NULL,

    CONSTRAINT pk_velib_raw PRIMARY KEY (id),
    CONSTRAINT uq_velib_raw_dedup UNIQUE (source, external_id, payload_hash)
);

-- Commentaires de documentation (dictionnaire de données Oracle)
COMMENT ON TABLE velib_raw IS 'Données brutes Vélib'' Métropole (statut temps réel des stations) en couche staging.';

COMMENT ON COLUMN velib_raw.id IS 'Identifiant technique auto-incrémenté (clé primaire).';
COMMENT ON COLUMN velib_raw.source IS 'Nom logique de la source/API (ex: velib_metropole).';
COMMENT ON COLUMN velib_raw.endpoint IS 'URL complète appelée sans clé ni secret.';
COMMENT ON COLUMN velib_raw.external_id IS 'Identifiant métier de la station dans l''API (champ station_id).';
COMMENT ON COLUMN velib_raw.ingested_at IS 'Horodatage UTC/avec fuseau de l''insertion en base, généré par Oracle.';
COMMENT ON COLUMN velib_raw.run_id IS 'Identifiant unique de l''exécution du pipeline ETL.';
COMMENT ON COLUMN velib_raw.payload IS 'Objet JSON brut d''une station tel que renvoyé par l''API, sans transformation.';
COMMENT ON COLUMN velib_raw.payload_hash IS 'Empreinte SHA-256 (64 caractères hexadécimaux) du payload JSON pour détecter les doublons.';