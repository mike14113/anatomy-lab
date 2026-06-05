# 🧬 Anatomy Lab — Full Environment Setup Checklist  
A deterministic, reproducible sequence for installing, starting, initializing, and verifying your full anatomy‑lab environment (Neo4j + PostGIS).

---

## 0. Required Folder Structure

Your project must contain:

```
anatomy-model/
  infra/
    docker-compose.yml
    neo4j/
      data/
      logs/
      import/
      schema/
        anatomy-init.cypher
    postgis/
      schema/
        anatomy-postgis-init.sql
```

Create missing folders:

```
mkdir -p infra/neo4j/data
mkdir -p infra/neo4j/logs
mkdir -p infra/neo4j/import
mkdir -p infra/neo4j/schema
mkdir -p infra/postgis/schema
```

---

## 1. Install Prerequisites (one time per machine)

### Install PostgreSQL client  
```
sudo apt update
sudo apt install postgresql-client -y
```

Ensure Docker Desktop is installed on Windows and WSL2 is enabled.

---

## 2. Start the Infrastructure (Neo4j + PostGIS)

From the `infra` folder:

```
docker compose up -d
```

Verify containers:

```
docker ps
```

You should see:

- infra-neo4j-1  
- infra-postgis-1  

---

## 3. Verify Neo4j Is Running

### 3.1 Check Bolt port  
```
nc -zv localhost 7688
```

### 3.2 Check HTTP port  
```
curl -I http://localhost:7475
```

### 3.3 Connect with cypher-shell  
If encryption enabled:

```
cypher-shell -u neo4j -p silversilver -a bolt://localhost:7688 --encryption=true
```

If encryption disabled:

```
cypher-shell -u neo4j -p silversilver -a bolt://localhost:7688
```

You should now be at a Bolt prompt.

---

## 4. Initialize Neo4j Schema (Anatomy Graph)

Your schema file must exist:

```
infra/neo4j/schema/anatomy-init.cypher
```

Run it:

```
cypher-shell -u neo4j -p silversilver -a bolt://localhost:7688 -f infra/neo4j/schema/init-anatomy-schema.cypher
```

This file contains:

- Graph schema (constraints + indexes)  
- Anatomy domain schema  
- Starter dataset  
- Query pack  

---

## 5. Initialize PostGIS Schema

Your SQL file must exist:

```
infra/postgis/schema/anatomy-postgis-init.sql
```

Run it:

```
psql -h localhost -U anatomy -d anatomy -f infra/postgis/schema/anatomy-postgis-init.sql
```

This file should create:

- PostGIS extensions  
- Spatial tables  
- Anatomy metadata tables  
- Starter rows  

---

## 6. Verify Neo4j Initialization

Inside cypher-shell:

### 6.1 Check constraints  
```
SHOW CONSTRAINTS;
```

### 6.2 Check starter nodes  
```
MATCH (n) RETURN labels(n), n LIMIT 20;
```

### 6.3 Run query pack  
```
MATCH (o:Organ)-[:PART_OF]->(s:System) RETURN o, s;
```

---

## 7. Verify PostGIS Initialization

Check PostGIS version:

```
psql -h localhost -U anatomy -d anatomy -c 'SELECT postgis_full_version();'
```

List tables:

```
psql -h localhost -U anatomy -d anatomy -c "\dt"
```

---

## 8. Full End‑to‑End Verification Checklist

### Neo4j
- [ ] `infra/neo4j/data` exists  
- [ ] `infra/neo4j/logs` exists  
- [ ] `infra/neo4j/schema/anatomy-init.cypher` exists  
- [ ] Bolt reachable  
- [ ] HTTP reachable  
- [ ] cypher-shell login works  
- [ ] constraints created  
- [ ] starter dataset loaded  
- [ ] query pack returns results  

### PostGIS
- [ ] `infra/postgis/schema/anatomy-postgis-init.sql` exists  
- [ ] psql login works  
- [ ] PostGIS extensions installed  
- [ ] tables created  
- [ ] starter rows loaded  

---

## 9. Reset Environment (optional)

### Reset Neo4j  
```
docker compose down
rm -rf infra/neo4j/data/*
rm -rf infra/neo4j/logs/*
docker compose up -d
```

### Reset PostGIS  
```
psql -h localhost -U anatomy -d anatomy -c "DROP SCHEMA public CASCADE; CREATE SCHEMA public;"
psql -h localhost -U anatomy -d anatomy -f infra/postgis/schema/anatomy-postgis-init.sql
```

---

## 10. Recreate Everything on a New Machine

Clone repo → create folders → run:

```
docker compose up -d
cypher-shell -u neo4j -p silversilver -a bolt://localhost:7688 -f infra/neo4j/schema/anatomy-init.cypher
psql -h localhost -U anatomy -d anatomy -f infra/postgis/schema/anatomy-postgis-init.sql
```

Your entire anatomy‑lab environment is now reproduced exactly.
