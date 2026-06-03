#!/usr/bin/env bash
set -euo pipefail
echo "Bootstrap infra"
docker compose up -d
echo "Create Neo4j constraints after Neo4j is ready using neo4j/cypher/create_constraints.cypher"
