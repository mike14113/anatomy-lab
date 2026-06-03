CREATE CONSTRAINT node_id_unique IF NOT EXISTS
FOR (n:Structure) REQUIRE n.id IS UNIQUE;

CREATE INDEX name_index IF NOT EXISTS
FOR (n:Structure) ON (n.name);
