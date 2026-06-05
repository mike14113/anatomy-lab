-- ============================================================
-- anatomy-postgis-init.sql
-- Fully idempotent initialization for Anatomy PostGIS DB
-- Safe to run repeatedly on container rebuilds
-- ============================================================

-- ---------- EXTENSIONS ----------
CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS postgis_topology;
CREATE EXTENSION IF NOT EXISTS fuzzystrmatch;
CREATE EXTENSION IF NOT EXISTS postgis_raster;

-- ---------- SCHEMA ----------
CREATE SCHEMA IF NOT EXISTS anatomy;

SET search_path TO anatomy, public;

-- ============================================================
-- TABLES (idempotent)
-- ============================================================

-- Systems
CREATE TABLE IF NOT EXISTS system (
    id          TEXT PRIMARY KEY,
    name        TEXT NOT NULL,
    description TEXT
);

-- Organs
CREATE TABLE IF NOT EXISTS organ (
    id          TEXT PRIMARY KEY,
    system_id   TEXT,
    name        TEXT NOT NULL,
    description TEXT,
    CONSTRAINT fk_organ_system
        FOREIGN KEY (system_id)
        REFERENCES system(id)
);

-- Regions (spatial)
CREATE TABLE IF NOT EXISTS region (
    id          TEXT PRIMARY KEY,
    name        TEXT NOT NULL,
    geom        GEOMETRY(MULTIPOLYGON, 4326)
);

-- Organ ↔ Region mapping
CREATE TABLE IF NOT EXISTS organ_region (
    organ_id  TEXT,
    region_id TEXT,
    PRIMARY KEY (organ_id, region_id),
    CONSTRAINT fk_or_organ
        FOREIGN KEY (organ_id)
        REFERENCES organ(id),
    CONSTRAINT fk_or_region
        FOREIGN KEY (region_id)
        REFERENCES region(id)
);

-- ============================================================
-- INDEXES (idempotent)
-- ============================================================

CREATE INDEX IF NOT EXISTS idx_system_name
    ON system (name);

CREATE INDEX IF NOT EXISTS idx_organ_name
    ON organ (name);

CREATE INDEX IF NOT EXISTS idx_region_geom
    ON region USING GIST (geom);

-- ============================================================
-- GEOMETRY VALIDATION TRIGGER (idempotent)
-- ============================================================

CREATE OR REPLACE FUNCTION enforce_valid_geometry()
RETURNS TRIGGER AS $$
BEGIN
    NEW.geom := ST_MakeValid(NEW.geom);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS region_geom_valid ON region;

CREATE TRIGGER region_geom_valid
BEFORE INSERT OR UPDATE ON region
FOR EACH ROW EXECUTE FUNCTION enforce_valid_geometry();

-- ============================================================
-- SEED DATA (idempotent)
-- ============================================================

INSERT INTO system (id, name, description)
VALUES ('sys-circulatory', 'Circulatory System', 'Blood and vessels')
ON CONFLICT (id) DO NOTHING;

INSERT INTO organ (id, system_id, name, description)
VALUES ('organ-heart', 'sys-circulatory', 'Heart', 'Pumps blood')
ON CONFLICT (id) DO NOTHING;

-- ============================================================
-- CLEANUP
-- ============================================================
RESET search_path;
