#!/usr/bin/env bash
set -euo pipefail

PROJECT="anatomy-lab"

echo "=== Anatomy Lab Infra Health Check ==="
echo

# -----------------------------
# 1. Check Docker Compose status
# -----------------------------
echo "[1] Checking running containers..."
docker compose ps
echo

# -----------------------------
# 2. Check Neo4j container
# -----------------------------
NEO4J_CID=$(docker ps --filter "name=${PROJECT}-neo4j-1" --format "{{.ID}}")

if [ -z "$NEO4J_CID" ]; then
  echo "[!] Neo4j container not running"
else
  echo "[2] Neo4j container running: $NEO4J_CID"
  echo "    Checking Bolt port..."
  nc -zv localhost 7688 && echo "    ✔ Bolt reachable" || echo "    ✘ Bolt unreachable"

  echo "    Checking Neo4j version..."
  docker exec -it "$NEO4J_CID" cypher-shell -u neo4j -p silversilver "RETURN 1;" >/dev/null \
    && echo "    ✔ Cypher-shell OK" \
    || echo "    ✘ Cypher-shell failed"
fi
echo

# -----------------------------
# 3. Check PostGIS container
# -----------------------------
POSTGIS_CID=$(docker ps --filter "name=${PROJECT}-postgis-1" --format "{{.ID}}")

if [ -z "$POSTGIS_CID" ]; then
  echo "[!] PostGIS container not running"
else
  echo "[3] PostGIS container running: $POSTGIS_CID"

  echo "    Checking PostGIS version..."
#  docker exec -it "$POSTGIS_CID" psql -U anatomy -d anatomy -c "SELECT postgis_full_version();" >/dev/null \
  docker exec "$POSTGIS_CID" psql -U anatomy -d anatomy -c "SELECT postgis_full_version();" >/dev/null \
    && echo "    ✔ PostGIS responding" \
    || echo "    ✘ PostGIS query failed"
fi
echo

# -----------------------------
# 4. Check volume mounts
# -----------------------------
echo "[4] Checking volume mounts..."

check_mount() {
  local cid=$1
  local path=$2
  local label=$3

  docker exec "$cid" test -d "$path" \
    && echo "    ✔ $label mounted" \
    || echo "    ✘ $label missing"
}

if [ -n "$NEO4J_CID" ]; then
  check_mount "$NEO4J_CID" "/var/lib/neo4j/data" "Neo4j data"
  check_mount "$NEO4J_CID" "/var/lib/neo4j/logs" "Neo4j logs"
  check_mount "$NEO4J_CID" "/var/lib/neo4j/import" "Neo4j import"
fi

if [ -n "$POSTGIS_CID" ]; then
  check_mount "$POSTGIS_CID" "/var/lib/postgresql/data" "PostGIS data"
fi
echo

# -----------------------------
# 5. Check internal Docker network
# -----------------------------
echo "[5] Checking Docker network..."

NETWORK="${PROJECT}_default"

docker network inspect "$NETWORK" >/dev/null 2>&1 \
  && echo "    ✔ Network exists: $NETWORK" \
  || echo "    ✘ Network missing: $NETWORK"

echo
echo "=== Health Check Complete ==="
