MATCH (it:Structure {name: 'Iliotibial tract'})
OPTIONAL MATCH (it)-[r:ATTACHES_TO]->(m)
RETURN it.name AS it_name, collect({target: m.name, type: m.type, rel: type(r), distance: r.distance_mm});
