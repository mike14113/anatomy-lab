USING PERIODIC COMMIT 5000
LOAD CSV WITH HEADERS FROM 'file:///nodes.csv' AS row
MERGE (n:Structure {id: row.id})
SET n.name = row.name,
    n.fma_id = row.fma_id,
    n.type = row.type,
    n.laterality = row.laterality,
    n.centroid = point({x: toFloat(row.centroid_x), y: toFloat(row.centroid_y), z: toFloat(row.centroid_z)}),
    n.bbox = row.bbox,
    n.length_mm = toFloat(row.length_mm),
    n.definition = row.definition;
