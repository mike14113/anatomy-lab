USING PERIODIC COMMIT 5000
LOAD CSV WITH HEADERS FROM 'file:///relationships.csv' AS row
MATCH (a:Structure {id: row.start_id}), (b:Structure {id: row.end_id})
MERGE (a)-[r:REL {type: row.rel_type}]->(b)
SET r.contact_type = row.contact_type,
    r.distance_mm = toFloat(row.distance_mm),
    r.function_tag = row.function_tag;
