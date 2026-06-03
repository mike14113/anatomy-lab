MATCH (hand:Structure {name: 'Hand'})
MATCH (s)-[:PART_OF*0..3]->(hand)
WHERE s.type IN ['Bone','Muscle','Nerve','Artery','Vein','Ligament']
RETURN s.name, s.type, s.fma_id, s.centroid;
