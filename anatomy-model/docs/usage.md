# Usage

1. Place raw data in data/raw/.
2. Implement ETL scripts in etl/scripts/.
3. Run etl/jobs/run_full_etl.sh to produce import-ready CSVs.
4. Use neo4j/cypher/*.cypher to import into Neo4j.
