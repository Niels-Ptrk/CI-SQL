-- ============================================================================
-- TP3 - Table propre et typée des lignes de bus SQY (couche integration)
-- À exécuter depuis la connexion : oracle-free-integration
-- ============================================================================

CREATE TABLE lignes_bus_sqy (
    id                 NUMBER GENERATED ALWAYS AS IDENTITY,
    ligne_id           NUMBER NOT NULL,
    nom_ligne          VARCHAR2(100) NOT NULL,
    reseau             VARCHAR2(100) NOT NULL,
    classement_ligne   VARCHAR2(50),
    pmr                NUMBER(1) NOT NULL,
    shape_len          NUMBER(12, 2) NOT NULL,
    source_ingested_at TIMESTAMP WITH TIME ZONE NOT NULL,
    updated_at         TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,

    CONSTRAINT pk_lignes_bus_sqy PRIMARY KEY (id),
    CONSTRAINT uq_lignes_bus_sqy_id UNIQUE (ligne_id),
    CONSTRAINT chk_lignes_bus_sqy_pmr CHECK (pmr IN (0, 1))
);

-- création de la table mart des bus par réseau de ligne 

CREATE TABLE mart_bus_par_reseau (
    reseau              VARCHAR2(150) PRIMARY KEY,
    nb_lignes_calculees NUMBER NOT NULL,
    nb_pmr              NUMBER NOT NULL,
    longueur_totale     NUMBER(14, 2) NOT NULL,
    updated_at          TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL
);