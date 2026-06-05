-- ============================================================
-- Migration NNN: <description>
-- Created: <date>
-- Applies to: anatomy schema
-- Safe to run multiple times (idempotent)

-- How to run this migration:
-- 1. Save this file as NNN-description.sql in the infra/postgis/migrations directory.
-- 2. Update the description, date, and any SQL statements as needed.
-- 3. Run the migration using the provided script or command that applies all pending migrations.

-- docker exec -it anatomy-lab-postgis-1 \
--   psql -U anatomy -d anatomy \
--   -f /var/lib/postgresql/import/migrations/002-add-latin-name.sql

-- ============================================================

SET search_path TO anatomy, public;

-- ---------- Example: Add a column ----------
ALTER TABLE organ
    ADD COLUMN IF NOT EXISTS latin_name TEXT;

-- ---------- Example: Add an index ----------
CREATE INDEX IF NOT EXISTS idx_organ_latin_name
    ON organ (latin_name);

-- ---------- Example: Add a new table ----------
CREATE TABLE IF NOT EXISTS tissue (
    id          TEXT PRIMARY KEY,
    name        TEXT NOT NULL,
    description TEXT
);

-- ---------- Example: Seed data ----------
INSERT INTO tissue (id, name)
VALUES ('tissue-epithelial', 'Epithelial Tissue')
ON CONFLICT (id) DO NOTHING;

RESET search_path;
