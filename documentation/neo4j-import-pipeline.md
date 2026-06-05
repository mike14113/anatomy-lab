# Neo4j Data Import Pipeline  
A deterministic, reproducible workflow for populating the Anatomy Lab Neo4j database.

This pipeline describes how raw anatomical data moves through acquisition → normalization → staging → ingestion → validation → enrichment.  
It is designed for iterative development, versioned migrations, and clean integration with PostGIS.

---

## 1. Source Acquisition

Neo4j can ingest data from any structured or semi‑structured source. Common anatomy sources include:

### Structured Ontologies
- UMLS Metathesaurus  
- SNOMED CT  
- Foundational Model of Anatomy (FMA)  
- Uberon Anatomy Ontology  
- Human Phenotype Ontology (HPO)  
- Allen Brain Atlas (neuroanatomy)


- UMLS / Metathesaurus (requires license)
- SNOMED CT (clinical terminology)
- Foundational Model of Anatomy (FMA)
- Uberon (cross‑species anatomy ontology)
- Human Phenotype Ontology (HPO)
- Allen Brain Atlas (for neuroanatomy)
- Wikipedia / Wikidata (surprisingly good for high‑level systems/organs)

# Neo4j Data Import Pipeline  
A deterministic, reproducible workflow for populating the Anatomy Lab Neo4j database.

This pipeline describes how raw anatomical data moves through acquisition → normalization → staging → ingestion → validation → enrichment.  
It is designed for iterative development, versioned migrations, and clean integration with PostGIS.

---

## 1. Source Acquisition

Neo4j can ingest data from any structured or semi‑structured source. Common anatomy sources include:

### Structured Ontologies
- UMLS Metathesaurus  
- SNOMED CT  
- Foundational Model of Anatomy (FMA)  
- Uberon Anatomy Ontology  
- Human Phenotype Ontology (HPO)  
- Allen Brain Atlas (neuroanatomy)

### Open Knowledge Sources
- Wikidata  
- Wikipedia infoboxes  
- Open Anatomy Project

### Custom or Internal Sources
- CSV files  
- JSON files  
- Excel sheets  
- YAML  
- Hand‑curated lists  
- Outputs from PostGIS (e.g., region metadata)

### Spatial Sources (for linking to PostGIS)
- 3D Slicer segmentations  
- ITK‑Snap segmentations  
- DICOM RTSTRUCT  
- Meshes (OBJ, STL, PLY)

All sources feed into the normalization stage.

---

## 2. Normalization & Shaping

Raw data is cleaned and transformed into canonical, graph‑ready structures.

### Typical normalization tasks
- Standardize IDs (e.g., `organ-heart`, `sys-circulatory`)  
- Normalize names and synonyms  
- Map hierarchical relationships (System → Organ → Region)  
- Validate referential integrity  
- Remove duplicates  
- Map spatial references to PostGIS region IDs  
- Convert free‑text descriptions into structured fields

### Recommended tools
- Python (Pandas)  
- Bash + jq  
- Node.js  
- SQL (if staging in PostGIS first)

The output of this stage is clean, structured data ready for staging.

---

## 3. Staging (CSV or JSON)

Neo4j ingests best from CSV or JSON.  
Your staging directory should look like:

``````text
infra/neo4j/import/staging/
    systems.csv
    organs.csv
    regions.csv
    organ_region.csv


