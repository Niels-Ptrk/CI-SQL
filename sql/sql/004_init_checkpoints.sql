CREATE TABLE checkpoints (
    source       VARCHAR2(100) NOT NULL,
    cursor_value VARCHAR2(1000),
    updated_at   TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT pk_checkpoints PRIMARY KEY (source)
);
COMMENT ON TABLE checkpoints IS 'Mémorisation de l''avancement des connecteurs (URL de page suivante ou watermark).';
COMMENT ON COLUMN checkpoints.source IS 'Nom unique du connecteur / pipeline (ex: github_issues).';
COMMENT ON COLUMN checkpoints.cursor_value IS 'Dernière position validée et commitée (URL suivante, numéro de page ou timestamp).';
COMMENT ON COLUMN checkpoints.updated_at IS 'Date de dernière mise à jour du checkpoint.';