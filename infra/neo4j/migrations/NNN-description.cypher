// ============================================================
// Migration NNN: <description>
// Created: <date>
// Applies to: Anatomy Graph Schema
// Safe to run multiple times (idempotent)

// Example:
// infra/neo4j/migrations/002-add-latin-name.cypher

// Run it:
//
// bash
// docker exec -it anatomy-lab-neo4j-1 \
//  cypher-shell -u neo4j -p silversilver \
//  -f /var/lib/neo4j/import/migrations/002-add-latin-name.cypher

// ============================================================

// ---------- Example: Add a label ----------
MATCH (o:Organ)
SET o:AnatomicalOrgan;

// ---------- Example: Add a property ----------
MATCH (o:Organ)
SET o.latinName = coalesce(o.latinName, null);

// ---------- Example: Add a relationship ----------
MATCH (o:Organ {id: 'organ-heart'})
MATCH (s:System {id: 'sys-circulatory'})
MERGE (o)-[:PART_OF]->(s);

// ---------- Example: Add an index ----------
CREATE INDEX organ_name_index IF NOT EXISTS
FOR (o:Organ) ON (o.name);

// ---------- Example: Add a constraint ----------
CREATE CONSTRAINT organ_id_unique IF NOT EXISTS
FOR (o:Organ) REQUIRE o.id IS UNIQUE;

