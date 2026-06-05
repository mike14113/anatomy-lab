#  Anatomy Knowledge System

This is a knowledge system intended as a study tool.  it will generate flash cards and quizzes.  it can be queried to answer functional anatomy questions, such as the anatomy and behavior used in the IT band.

there are two databases used.  Neo4j is used to store connectivity between anatonmy units, e.g. which vains feed the brain and for categorization, e.g. what are the organs of the respiratory system.  

stretch goal is to capable of producing simple diagrams such as showing the bones in the hand with spatial integrity.

Expand the data model with class notes which will have higher precedence when generation flash cards and quizzes.

## Infrastructure setup

- link: install neo4j and postgregis
- initialize database schemas
- see migration and evolution

### ⭐ The Neo4j Data Import Pipeline (End‑to‑End)
The pipeline has five stages, and each one is deterministic and reproducible:

- Source acquisition
- Normalization + shaping
- Staging (CSV or JSON)
- Graph ingestion (Cypher or Bulk Loader)
- Post‑ingestion validation + enrichment

