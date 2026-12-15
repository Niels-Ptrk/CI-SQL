-- ============================================================================
-- TP3 - Table des rejets qualité (quarantaine) dans staging
-- À exécuter depuis la connexion : oracle-free-staging
-- ============================================================================

CREATE TABLE rejets (
    id          NUMBER GENERATED ALWAYS AS IDENTITY,
    source      VARCHAR2(100) NOT NULL,
    endpoint    VARCHAR2(500) NOT NULL,
    external_id VARCHAR2(200),
    raison      VARCHAR2(500) NOT NULL,
    run_id      VARCHAR2(100) NOT NULL,
    payload     JSON NOT NULL,
    rejected_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,

    CONSTRAINT pk_rejets PRIMARY KEY (id)
);