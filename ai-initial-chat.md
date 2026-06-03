
create a anatomy model/database: bones, nerves, organs, ligaments, veins/artery, muscles that can be used for studying anatomany in PT school.
stores connections and junctions of bones, nerves, ligaments and muscles.
able to query for anatomy of an area such has hand, foot, knee, shoulder, neck.
able to query for functional anatomy such organs, etc. that make of the respirtory system, cardovacular, or nervous system
generate study diagrams, for example, show me the anatomy of the IT band

would want to store as geographical like data so it maintains proper position within the body; i.e. bone length in forarmm vs legs.
be able to use the database to model anatomony dependencies, interactions pertaining to a specific function

generate study flash cards
generate visual study aids such as diagrams (simple node and junction type diagram)

perhaps neo4j is a good repository.  what other tools and datasource (e.g. Grey;s anatomny)?


## After folder creation - next steps

Next steps
- Review docs/ and infra/ files and update credentials and licenses.
- Place FMA OWL and atlas meshes into data/raw/.
- Run etl/jobs/run_full_etl.sh after implementing ETL scripts.