#!/usr/bin/env bash

echo "=== Anatomy Lab Folder Sanity Check ==="

# ----------------------------------------
# 1. Verify we are in Linux filesystem
# ----------------------------------------
echo -n "Checking filesystem type... "
FSTYPE=$(df -T . | awk 'NR==2 {print $2}')

if [ "$FSTYPE" = "ext4" ] || [ "$FSTYPE" = "xfs" ] || [ "$FSTYPE" = "btrfs" ]; then
    echo "OK ($FSTYPE)"
else
    echo "ERROR: You are on $FSTYPE — this is a Windows/NTFS mount."
    echo "Move your project to /home/mikek/... before continuing."
    exit 1
fi

# ----------------------------------------
# 2. Ensure required folders exist
# ----------------------------------------
echo "Ensuring required folders exist..."
mkdir -p infra/neo4j/data
mkdir -p infra/neo4j/logs
mkdir -p infra/neo4j/import
mkdir -p infra/neo4j/schema
mkdir -p infra/postgis/data
mkdir -p infra/postgis/schema

# ----------------------------------------
# 3. Fix ownership for Neo4j folders
# ----------------------------------------
echo "Fixing Neo4j folder ownership..."
sudo chown -R "$USER":"$USER" infra/neo4j

# ----------------------------------------
# 4. Fix ownership for PostGIS data folder
# ----------------------------------------
echo "Fixing PostGIS folder ownership..."
sudo chown -R 999:999 infra/postgis/data

# ----------------------------------------
# 5. Verify PostGIS can write (inside container)
# ----------------------------------------
echo -n "Checking PostGIS write permissions inside container... "

docker exec infra-postgis-1 sh -c "touch /var/lib/postgresql/data/.permtest" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "OK"
    docker exec infra-postgis-1 rm /var/lib/postgresql/data/.permtest
else
    echo "ERROR: PostGIS cannot write to its data directory."
    echo "Check folder ownership and container status."
    exit 1
fi

# ----------------------------------------
# 6. Verify permissions
# ----------------------------------------
echo -n "Checking neo4j write permissions... "
touch infra/neo4j/data/.permtest 2>/dev/null

if [ -f infra/neo4j/data/.permtest ]; then
    echo "neo4j permissions OK"
    rm infra/neo4j/data/.permtest
else
    echo "ERROR: Cannot write to neo4j data folder."
    echo "Check permissions manually."
    exit 1
fi

echo "=== Folder sanity check complete ==="
