CREATE TABLE github_issues_raw (
    id           NUMBER GENERATED ALWAYS AS IDENTITY,
    source       VARCHAR2(100) NOT NULL,
    endpoint     VARCHAR2(500) NOT NULL,
    external_id  VARCHAR2(200) NOT NULL,
    ingested_at  TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id       VARCHAR2(100) NOT NULL,
    payload      JSON NOT NULL,
    payload_hash VARCHAR2(64) NOT NULL,
    CONSTRAINT pk_github_issues_raw PRIMARY KEY (id),
    CONSTRAINT uq_github_issues_raw_dedup UNIQUE (source, external_id, payload_hash)
);
COMMENT ON TABLE github_issues_raw IS 'Données brutes des issues GitHub en couche staging.';
COMMENT ON COLUMN github_issues_raw.id IS 'Identifiant technique auto-incrémenté (clé primaire).';
COMMENT ON COLUMN github_issues_raw.source IS 'Nom de la source (github_issues).';
COMMENT ON COLUMN github_issues_raw.endpoint IS 'URL appelée pour cette page, sans token ni secret.';
COMMENT ON COLUMN github_issues_raw.external_id IS 'Identifiant unique de l''issue dans l''API GitHub (champ id).';
COMMENT ON COLUMN github_issues_raw.ingested_at IS 'Horodatage d''insertion en base.';
COMMENT ON COLUMN github_issues_raw.run_id IS 'Identifiant de l''exécution du connecteur.';
COMMENT ON COLUMN github_issues_raw.payload IS 'Objet JSON brut d''une issue GitHub.';
COMMENT ON COLUMN github_issues_raw.payload_hash IS 'Empreinte SHA-256 du payload JSON pour détecter les doublons.';