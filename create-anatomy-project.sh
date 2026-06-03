#!/usr/bin/env bash
set -euo pipefail

# create_anatomy_project.sh
# Idempotent project scaffold generator for the Anatomy Graph ETL project.
# Usage:
#   ./create_anatomy_project.sh            # create project at ./anatomy-graph
#   ./create_anatomy_project.sh /path/to/dir
#   ./create_anatomy_project.sh /path/to/dir --force   # overwrite placeholders

ROOT="${1:-anatomy-graph}"
FORCE=false
if [[ "${2:-}" == "--force" || "${3:-}" == "--force" ]]; then
  FORCE=true
fi

echo "Project root: $ROOT"
echo "Force overwrite: $FORCE"

# Helper to create directory
mkdir_p() {
  local d="$1"
  if [[ ! -d "$d" ]]; then
    mkdir -p "$d"
    echo "mkdir $d"
  fi
}

# Helper to write file only if missing or force=true
write_file() {
  local path="$1"
  local content="$2"
  local mode="${3:-0644}"
  if [[ -f "$path" && "$FORCE" == "false" ]]; then
    echo "skip existing $path"
    return
  fi
  echo "writing $path"
  mkdir -p "$(dirname "$path")"
  cat > "$path" <<'EOF'
'"__PLACEHOLDER__"'  # will be replaced by heredoc content
EOF
  # Replace placeholder with actual content safely
  printf "%s\n" "$content" > "$path"
  chmod "$mode" "$path"
}

# Directory layout
dirs=(
  "$ROOT"
  "$ROOT/docs"
  "$ROOT/infra"
  "$ROOT/neo4j/cypher"
  "$ROOT/neo4j/examples"
  "$ROOT/data/raw"
  "$ROOT/data/intermediate"
  "$ROOT/data/import-ready"
  "$ROOT/etl/scripts"
  "$ROOT/etl/jobs"
  "$ROOT/etl/tests"
  "$ROOT/tools/viz"
  "$ROOT/tools/flashcards"
  "$ROOT/samples/hand"
  "$ROOT/samples/it_band"
  "$ROOT/neo4j/data"
  "$ROOT/neo4j/logs"
  "$ROOT/neo4j/import"
  "$ROOT/neo4j/plugins"
  "$ROOT/postgis/data"
  "$ROOT/scripts"
)

for d in "${dirs[@]}"; do
  mkdir_p "$d"
done

# Top-level README and LICENSE
write_file "$ROOT/README.md" "# Anatomy Graph Project

Scaffolded project for an anatomy graph ETL pipeline using Neo4j and atlas meshes.

See docs/ for architecture and usage." 0644

write_file "$ROOT/LICENSE" "MIT License

Placeholder license. Replace with your chosen license." 0644

# docs
write_file "$ROOT/docs/architecture.md" "# Architecture

High-level architecture notes.

- Graph DB: Neo4j for relationships and path queries.
- Spatial store: PostGIS or node properties for centroids.
- Ontology: FMA for canonical identifiers.
- Atlas meshes: Visible Human / Open Anatomy for geometry." 0644

write_file "$ROOT/docs/data-sources.md" "# Data Sources

List atlas and ontology sources and licensing notes.

- FMA OWL: canonical anatomy ontology.
- Open Anatomy / HRA: 3D meshes and labels.
- Visible Human: volumetric slices for registration." 0644

write_file "$ROOT/docs/ontology-mapping.md" "# Ontology Mapping

Mapping rules between atlas labels and FMA IDs.

- Exact name match
- Synonym match
- Manual override CSV for ambiguous labels" 0644

write_file "$ROOT/docs/usage.md" "# Usage

1. Place raw data in data/raw/.
2. Implement ETL scripts in etl/scripts/.
3. Run etl/jobs/run_full_etl.sh to produce import-ready CSVs.
4. Use neo4j/cypher/*.cypher to import into Neo4j." 0644

# infra files
write_file "$ROOT/infra/docker-compose.yml" "version: '3.8'
services:
  neo4j:
    image: neo4j:5.11
    environment:
      NEO4J_AUTH: neo4j/neo4jpassword
    volumes:
      - ./neo4j/data:/data
      - ./neo4j/import:/var/lib/neo4j/import
    ports:
      - \"7474:7474\"
      - \"7687:7687\"

  postgis:
    image: postgis/postgis:15-3.4
    environment:
      POSTGRES_DB: anatomy
      POSTGRES_USER: anatomy
      POSTGRES_PASSWORD: anatomypass
    volumes:
      - ./postgis/data:/var/lib/postgresql/data
    ports:
      - \"5432:5432\"" 0644

write_file "$ROOT/infra/install.sh" "#!/usr/bin/env bash
set -euo pipefail
echo \"Bootstrap infra\"
docker compose up -d
echo \"Create Neo4j constraints after Neo4j is ready using neo4j/cypher/create_constraints.cypher\"" 0755

# ETL script placeholders
write_file "$ROOT/etl/scripts/parse_fma.py" "#!/usr/bin/env python3
\"\"\"parse_fma.py
Parse FMA OWL into CSV node and relationship templates.
\"\"\"
import sys
def main():
    print('parse_fma placeholder: implement rdflib parsing to extract classes and part_of relations')
if __name__ == '__main__':
    main()" 0755

write_file "$ROOT/etl/scripts/extract_mesh_metadata.py" "#!/usr/bin/env python3
\"\"\"extract_mesh_metadata.py
Extract centroids, bounding boxes, and representative lengths from meshes or label volumes.
\"\"\"
def main():
    print('extract_mesh_metadata placeholder: use nibabel/trimesh to compute centroids and bbox')
if __name__ == '__main__':
    main()" 0755

write_file "$ROOT/etl/scripts/map_labels_to_fma.py" "#!/usr/bin/env python3
\"\"\"map_labels_to_fma.py
Map atlas label IDs/names to FMA IDs using heuristics and manual overrides.
\"\"\"
def main():
    print('map_labels_to_fma placeholder: implement matching heuristics and override CSV support')
if __name__ == '__main__':
    main()" 0755

write_file "$ROOT/etl/scripts/build_import_csvs.py" "#!/usr/bin/env python3
\"\"\"build_import_csvs.py
Combine ontology nodes and mesh metadata into import-ready CSVs for Neo4j.
\"\"\"
def main():
    print('build_import_csvs placeholder: produce nodes.csv and relationships.csv in data/import-ready/')
if __name__ == '__main__':
    main()" 0755

# ETL jobs
write_file "$ROOT/etl/jobs/run_full_etl.sh" "#!/usr/bin/env bash
set -euo pipefail
echo \"Running full ETL pipeline (placeholders)\"
# Example commands:
# python etl/scripts/parse_fma.py --input data/raw/fma.owl --out data/intermediate
# python etl/scripts/extract_mesh_metadata.py --meshes data/raw/open-anatomy-meshes --out data/intermediate
# python etl/scripts/map_labels_to_fma.py --labels data/intermediate --out data/intermediate
# python etl/scripts/build_import_csvs.py --intermediate data/intermediate --out data/import-ready
echo \"ETL job placeholders executed\"" 0755

write_file "$ROOT/etl/jobs/run_region_etl.sh" "#!/usr/bin/env bash
set -euo pipefail
echo \"Run ETL for a specific region (e.g., Hand)\"
# Implement region-specific filtering in scripts" 0755

write_file "$ROOT/etl/tests/test_label_mapping.py" "# Placeholder unit test for label mapping
def test_placeholder():
    assert True" 0644

# Neo4j cypher templates
write_file "$ROOT/neo4j/cypher/create_constraints.cypher" "CREATE CONSTRAINT node_id_unique IF NOT EXISTS
FOR (n:Structure) REQUIRE n.id IS UNIQUE;

CREATE INDEX name_index IF NOT EXISTS
FOR (n:Structure) ON (n.name);" 0644

write_file "$ROOT/neo4j/cypher/import_nodes.cypher" "USING PERIODIC COMMIT 5000
LOAD CSV WITH HEADERS FROM 'file:///nodes.csv' AS row
MERGE (n:Structure {id: row.id})
SET n.name = row.name,
    n.fma_id = row.fma_id,
    n.type = row.type,
    n.laterality = row.laterality,
    n.centroid = point({x: toFloat(row.centroid_x), y: toFloat(row.centroid_y), z: toFloat(row.centroid_z)}),
    n.bbox = row.bbox,
    n.length_mm = toFloat(row.length_mm),
    n.definition = row.definition;" 0644

write_file "$ROOT/neo4j/cypher/import_relationships.cypher" "USING PERIODIC COMMIT 5000
LOAD CSV WITH HEADERS FROM 'file:///relationships.csv' AS row
MATCH (a:Structure {id: row.start_id}), (b:Structure {id: row.end_id})
MERGE (a)-[r:REL {type: row.rel_type}]->(b)
SET r.contact_type = row.contact_type,
    r.distance_mm = toFloat(row.distance_mm),
    r.function_tag = row.function_tag;" 0644

# Neo4j example queries
write_file "$ROOT/neo4j/examples/query_hand.cypher" "MATCH (hand:Structure {name: 'Hand'})
MATCH (s)-[:PART_OF*0..3]->(hand)
WHERE s.type IN ['Bone','Muscle','Nerve','Artery','Vein','Ligament']
RETURN s.name, s.type, s.fma_id, s.centroid;" 0644

write_file "$ROOT/neo4j/examples/query_itband.cypher" "MATCH (it:Structure {name: 'Iliotibial tract'})
OPTIONAL MATCH (it)-[r:ATTACHES_TO]->(m)
RETURN it.name AS it_name, collect({target: m.name, type: m.type, rel: type(r), distance: r.distance_mm});" 0644

# tools placeholders
write_file "$ROOT/tools/viz/export_subgraph.py" "#!/usr/bin/env python3
\"\"\"export_subgraph.py
Export subgraph JSON for Cytoscape or D3 from Neo4j queries.
\"\"\"
def main():
    print('export_subgraph placeholder')
if __name__ == '__main__':
    main()" 0755

write_file "$ROOT/tools/flashcards/generate_flashcards.py" "#!/usr/bin/env python3
\"\"\"generate_flashcards.py
Generate flashcards from node properties and relationships.
\"\"\"
def main():
    print('generate_flashcards placeholder')
if __name__ == '__main__':
    main()" 0755

# samples CSV headers
write_file "$ROOT/samples/hand/nodes_sample.csv" "id,name,fma_id,type,laterality,centroid_x,centroid_y,centroid_z,bbox,length_mm,definition" 0644
write_file "$ROOT/samples/hand/relationships_sample.csv" "start_id,end_id,rel_type,contact_type,distance_mm,function_tag" 0644
write_file "$ROOT/samples/it_band/nodes_sample.csv" "id,name,fma_id,type,laterality,centroid_x,centroid_y,centroid_z,bbox,length_mm,definition" 0644
write_file "$ROOT/samples/it_band/relationships_sample.csv" "start_id,end_id,rel_type,contact_type,distance_mm,function_tag" 0644

# scripts and requirements
write_file "$ROOT/scripts/create_project_structure.sh" "# helper wrapper
echo \"Use create_anatomy_project.sh instead.\"" 0755

write_file "$ROOT/requirements.txt" "rdflib
nibabel
trimesh
neo4j
pandas" 0644

# create the neo4j data volumes
mkdir -p ~/.local/share/anatomy/neo4j-data
mkdir -p ~/.local/share/anatomy/neo4j-logs
mkdir -p ~/.local/share/anatomy/neo4j-import


# mark success
echo "Scaffold generation complete."
echo "Next steps:"
echo " 1) Place FMA OWL and atlas meshes into $ROOT/data/raw/"
echo " 2) Implement ETL logic in $ROOT/etl/scripts/"
echo " 3) Run $ROOT/etl/jobs/run_full_etl.sh to produce import-ready CSVs"
echo " 4) Start infra with $ROOT/infra/install.sh and import CSVs with neo4j/cypher scripts"

exit 0
