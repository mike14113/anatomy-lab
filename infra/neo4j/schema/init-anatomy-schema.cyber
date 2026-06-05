/* ============================================================
   ANATOMY-LAB — IDEMPOTENT NEO4J SCHEMA INITIALIZATION
   Safe to run multiple times. No duplicates. No destructive ops.
   ============================================================ */


/* ============================================================
   1. GRAPH SCHEMA (constraints + indexes)
   ============================================================ */

CREATE CONSTRAINT system_id IF NOT EXISTS
FOR (s:System)
REQUIRE s.id IS UNIQUE;

CREATE CONSTRAINT organ_id IF NOT EXISTS
FOR (o:Organ)
REQUIRE o.id IS UNIQUE;

CREATE CONSTRAINT region_id IF NOT EXISTS
FOR (r:Region)
REQUIRE r.id IS UNIQUE;

CREATE CONSTRAINT bone_id IF NOT EXISTS
FOR (b:Bone)
REQUIRE b.id IS UNIQUE;

CREATE CONSTRAINT muscle_id IF NOT EXISTS
FOR (m:Muscle)
REQUIRE m.id IS UNIQUE;

CREATE CONSTRAINT nerve_id IF NOT EXISTS
FOR (n:Nerve)
REQUIRE n.id IS UNIQUE;

CREATE CONSTRAINT vessel_id IF NOT EXISTS
FOR (v:Vessel)
REQUIRE v.id IS UNIQUE;

CREATE INDEX organ_name IF NOT EXISTS
FOR (o:Organ)
ON (o.name);


/* ============================================================
   2. DOMAIN NODES (idempotent MERGE)
   ============================================================ */

/* Systems */
MERGE (s:System {id: "cardiovascular"}) SET s.name = "Cardiovascular System";
MERGE (s:System {id: "respiratory"})    SET s.name = "Respiratory System";
MERGE (s:System {id: "nervous"})        SET s.name = "Nervous System";
MERGE (s:System {id: "musculoskeletal"}) SET s.name = "Musculoskeletal System";

/* Organs */
MERGE (o:Organ {id: "heart"}) SET o.name = "Heart";
MERGE (o:Organ {id: "lungs"}) SET o.name = "Lungs";
MERGE (o:Organ {id: "brain"}) SET o.name = "Brain";

/* Bones */
MERGE (b:Bone {id: "femur"})   SET b.name = "Femur";
MERGE (b:Bone {id: "humerus"}) SET b.name = "Humerus";

/* Muscles */
MERGE (m:Muscle {id: "biceps_brachii"})   SET m.name = "Biceps Brachii";
MERGE (m:Muscle {id: "iliotibial_band"})  SET m.name = "Iliotibial Band";

/* Nerves */
MERGE (n:Nerve {id: "sciatic_nerve"}) SET n.name = "Sciatic Nerve";

/* Vessels */
MERGE (v:Vessel {id: "aorta"})            SET v.name = "Aorta";
MERGE (v:Vessel {id: "pulmonary_artery"}) SET v.name = "Pulmonary Artery";


/* ============================================================
   3. RELATIONSHIPS (idempotent MERGE)
   ============================================================ */

/* Systems → Organs */
MATCH (s:System {id: "cardiovascular"}), (o:Organ {id: "heart"})
MERGE (o)-[:PART_OF]->(s);

MATCH (s:System {id: "respiratory"}), (o:Organ {id: "lungs"})
MERGE (o)-[:PART_OF]->(s);

MATCH (s:System {id: "nervous"}), (o:Organ {id: "brain"})
MERGE (o)-[:PART_OF]->(s);

/* Muscles → Bones */
MATCH (m:Muscle {id: "biceps_brachii"}), (b:Bone {id: "humerus"})
MERGE (m)-[:ATTACHES_TO]->(b);

/* IT band → Femur */
MATCH (m:Muscle {id: "iliotibial_band"}), (b:Bone {id: "femur"})
MERGE (m)-[:ATTACHES_TO]->(b);

/* Nerves → Muscles */
MATCH (n:Nerve {id: "sciatic_nerve"}), (m:Muscle {id: "iliotibial_band"})
MERGE (n)-[:INNERVATES]->(m);

/* Vessels → Organs */
MATCH (v:Vessel {id: "aorta"}), (o:Organ {id: "heart"})
MERGE (v)-[:SUPPLIES]->(o);

MATCH (v:Vessel {id: "pulmonary_artery"}), (o:Organ {id: "lungs"})
MERGE (v)-[:SUPPLIES]->(o);


/* ============================================================
   4. QUERY PACK (safe to re-run)
   ============================================================ */

/* List all systems */
MATCH (s:System) RETURN s ORDER BY s.name;

/* Organs + their systems */
MATCH (o:Organ)-[:PART_OF]->(s:System)
RETURN o.name AS organ, s.name AS system;

/* IT band attachments */
MATCH (m:Muscle {id: "iliotibial_band"})-[r:ATTACHES_TO]->(b:Bone)
RETURN m, r, b;

/* Innervation of IT band */
MATCH (n:Nerve)-[:INNERVATES]->(m:Muscle {id: "iliotibial_band"})
RETURN n, m;

/* Blood supply to heart */
MATCH (v:Vessel)-[:SUPPLIES]->(o:Organ {id: "heart"})
RETURN v, o;

/* Full graph overview */
MATCH (n)-[r]->(m)
RETURN n, r, m;
