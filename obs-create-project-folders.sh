#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="${1:-anatomy-graph}"

echo "Creating project structure at: $ROOT_DIR"

mkdir -p "$ROOT_DIR"

# Top-level
mkdir -p "$ROOT_DIR"/{docs,infra,data/{raw,intermediate,import-ready},etl/{scripts,jobs,tests},neo4j/{cypher,examples},tools/{viz,flashcards},samples/{hand,it_band},neo4j/data,neo4j/logs,neo4j/import,neo4j/plugins,postgis/data,scripts}

# docs
cat > "$ROOT_DIR/docs/architecture.md" <<'MD'
# Architecture
(placeholder) High-level architecture notes.
MD

cat > "$ROOT_DIR/docs/data-sources.md" <<'MD'
# Data Sources
(placeholder) List of atlas, ontology, and licensing notes.
MD

cat > "$ROOT_DIR/docs/ontology-mapping.md" <<'MD'
# Ontology Mapping
(placeholder) Mapping rules between atlas labels and FMA.
MD

cat > "$ROOT_DIR/docs/usage.md" <<'MD'
# Usage
(placeholder) How to run ETL, import, and query examples.
MD

# infra
cat > "$ROOT_DIR/infra/docker-compose.yml" <<'YML'
version: '3.8'
services:
  neo4j:
    image: neo4j:5.11
  postgis:
    image: postgis/postgis:15-3.4
YML

cat > "$ROOT_DIR/infra/install.sh" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
echo "Infra install placeholder"
SH
chmod +x "$ROOT_DIR/infra/install.sh"

# data placeholders
touch "$ROOT_DIR/data/raw/.gitkeep"
touch "$ROOT_DIR/data/intermediate/.gitkeep"
touch "$ROOT_DIR/data/import-ready/.gitkeep"

# ETL scripts placeholders
cat > "$ROOT_DIR/etl/scripts/parse_fma.py" <<'PY'
#!/usr/bin/env python3
"""
parse_fma.py
Placeholder: parse FMA OWL into CSV node/relationship templates.
"""
def main():
    print("parse_fma placeholder")
if __name__ == "__main__":
    main()
PY
chmod +x "$ROOT_DIR/etl/scripts/parse_fma.py"

cat > "$ROOT_DIR/etl/scripts/extract_mesh_metadata.py" <<'PY'
#!/usr/bin/env python3
"""
extract_mesh_metadata.py
Placeholder: extract centroids, bbox, lengths from meshes/labels.
"""
def main():
    print("extract_mesh_metadata placeholder")
if __name__ == "__main__":
    main()
PY
chmod +x "$ROOT_DIR/etl/scripts/extract_mesh_metadata.py"

cat > "$ROOT_DIR/etl/scripts/map_labels_to_fma.py" <<'PY'
#!/usr/bin/env python3
"""
map_labels_to_fma.py
Placeholder: map atlas labels to FMA IDs using heuristics and overrides.
"""
def main():
    print("map_labels_to_fma placeholder")
if __name__ == "__main__":
    main()
PY
chmod +x "$ROOT_DIR/etl/scripts/map_labels_to_fma.py"

cat > "$ROOT_DIR/etl/scripts/build_import_csvs.py" <<'PY'
#!/usr/bin/env python3
"""
build_import_csvs.py
Placeholder: combine ontology + mesh metadata into import-ready CSVs.
"""
def main():
    print("build_import_csvs placeholder")
if __name__ == "__main__":
    main()
PY
chmod +x "$ROOT_DIR/etl/scripts/build_import_csvs.py"

# ETL jobs
cat > "$ROOT_DIR/etl/jobs/run_full_etl.sh" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
echo "Run full ETL placeholder"
# Example:
# python etl/scripts/parse_fma.py --input data/raw/fma.owl --out data/intermediate
SH
chmod +x "$ROOT_DIR/etl/jobs/run_full_etl.sh"

cat > "$ROOT_DIR/etl/tests/test_label_mapping.py" <<'PY'
# Placeholder unit test for label mapping
def test_placeholder():
    assert True
PY

# neo4j cypher templates
cat > "$ROOT_DIR/neo4j/cypher/create_constraints.cypher" <<'CYPHER'
CREATE CONSTRAINT node_id_unique IF NOT EXISTS
FOR (n:Structure) REQUIRE n.id IS UNIQUE;
CREATE INDEX name_index IF NOT EXISTS
FOR (n:Structure) ON (n.name);
CYPHER

cat > "$ROOT_DIR/neo4j/cypher/import_nodes.cypher" <<'CYPHER'
USING PERIODIC COMMIT 5000
LOAD CSV WITH HEADERS FROM 'file:///nodes.csv' AS row
MERGE (n:Structure {id: row.id})
SET n.name = row.name;
CYPHER

cat > "$ROOT_DIR/neo4j/cypher/import_relationships.cypher" <<'CYPHER'
USING PERIODIC COMMIT 5000
LOAD CSV WITH HEADERS FROM 'file:///relationships.csv' AS row
MATCH (a:Structure {id: row.start_id}), (b:Structure {id: row.end_id})
MERGE (a)-[r:REL {type: row.rel_type}]->(b);
CYPHER

# neo4j examples
cat > "$ROOT_DIR/neo4j/examples/query_hand.cypher" <<'CYPHER'
MATCH (hand:Structure {name: 'Hand'})
MATCH (s)-[:PART_OF*0..3]->(hand)
RETURN s.name, s.type, s.fma_id, s.centroid;
CYPHER

cat > "$ROOT_DIR/neo4j/examples/query_itband.cypher" <<'CYPHER'
MATCH (it:Structure {name: 'Iliotibial tract'})
OPTIONAL MATCH (it)-[r:ATTACHES_TO]->(m)
RETURN it, collect({rel:r, target:m.name});
CYPHER

# tools
cat > "$ROOT_DIR/tools/viz/export_subgraph.py" <<'PY'
#!/usr/bin/env python3
"""
export_subgraph.py
Placeholder: export subgraph JSON for Cytoscape/D3.
"""
def main():
    print("export_subgraph placeholder")
if __name__ == "__main__":
    main()
PY
chmod +x "$ROOT_DIR/tools/viz/export_subgraph.py"

cat > "$ROOT_DIR/tools/flashcards/generate_flashcards.py" <<'PY'
#!/usr/bin/env python3
"""
generate_flashcards.py
Placeholder: generate flashcards from node properties.
"""
def main():
    print("generate_flashcards placeholder")
if __name__ == "__main__":
    main()
PY
chmod +x "$ROOT_DIR/tools/flashcards/generate_flashcards.py"

# samples with CSV headers
cat > "$ROOT_DIR/samples/hand/nodes_sample.csv" <<'CSV'
id,name,fma_id,type,laterality,centroid_x,centroid_y,centroid_z,bbox,length_mm,definition
CSV

cat > "$ROOT_DIR/samples/hand/relationships_sample.csv" <<'CSV'
start_id,end_id,rel_type,contact_type,distance_mm,function_tag
CSV

cat > "$ROOT_DIR/samples/it_band/nodes_sample.csv" <<'CSV'
id,name,fma_id,type,laterality,centroid_x,centroid_y,centroid_z,bbox,length_mm,definition
CSV

cat > "$ROOT_DIR/samples/it_band/relationships_sample.csv" <<'CSV'
start_id,end_id,rel_type,contact_type,distance_mm,function_tag
CSV

# top-level files
cat > "$ROOT_DIR/README.md" <<'MD'
# Anatomy Graph Project
Scaffolded project for an anatomy graph database using Neo4j and atlas meshes.
MD

cat > "$ROOT_DIR/LICENSE" <<'TXT'
MIT License
(placeholder)
TXT

cat > "$ROOT_DIR/requirements.txt" <<'TXT'
rdflib
nibabel
trimesh
neo4j
pandas
TXT

# scripts helper
cat > "$ROOT_DIR/scripts/create_project_structure.sh" <<'SH'
#!/usr/bin/env bash
echo "This script was generated by the main create script. Use the top-level script instead."
SH
chmod +x "$ROOT_DIR/scripts/create_project_structure.sh"

# .gitkeep for empty dirs
find "$ROOT_DIR" -type d -empty -not -path "*/.git/*" -exec touch {}/.gitkeep \;

echo "Project scaffold created successfully."

cat <<'INFO'

Next steps
- Review docs/ and infra/ files and update credentials and licenses.
- Place FMA OWL and atlas meshes into data/raw/.
- Run etl/jobs/run_full_etl.sh after implementing ETL scripts.
INFO
