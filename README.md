# Library Management SQL Database

A portfolio reconstruction of a 2023 SOF020 Database group assignment at Xiamen University Malaysia. My original responsibilities were SQL coding and contributing to requirements gathering. The original database design was collaborative.

## Scope
Catalogue search, user roles, physical and digital resources, borrowing, penalties and membership payments. This is a database demonstration, not a deployed library application.

## Run (MySQL 8.0)
Run the scripts in `sql/` in numerical order using a fresh local database. The access-control script requires an administrator account. All sample records are newly generated synthetic examples; no original personal records or passwords are included.

## Portfolio enhancements
The schema is reconstructed from the report and SQL inserts, with consistent identifiers, foreign keys, date checks, indexes, a catalogue view and analytical queries. The original report used 11 conceptual entities; the later inserts additionally distinguished user and resource subtypes. This reconstruction uses 16 tables. Role examples restrict access to the catalogue and financial records; application-level authentication and per-user authorization are outside scope. No payment gateway or automatic notifications are implemented. Penalties are recorded rather than automatically assessed.

## Relationships
```mermaid
erDiagram
 USER_ROLE ||--o{ LIBRARY_USER : assigns
 LIBRARY_USER ||--o| STUDENT : subtype
 LIBRARY_USER ||--o| LECTURER : subtype
 LIBRARY_USER ||--o| ADMIN : subtype
 AUTHOR ||--o{ RESOURCE : writes
 PUBLISHER ||--o{ RESOURCE : publishes
 CATEGORY ||--o{ RESOURCE : classifies
 RESOURCE_TYPE ||--o{ RESOURCE : describes
 RESOURCE ||--o| DIGITAL_RESOURCE : subtype
 RESOURCE ||--o| PHYSICAL_RESOURCE : subtype
 SHELF ||--o{ PHYSICAL_RESOURCE : locates
 LIBRARY_USER ||--o{ LOAN : borrows
 RESOURCE ||--o{ LOAN : borrowed
 PENALTY o|--o{ LOAN : incurs
 LIBRARY_USER ||--o| MEMBERSHIP_PAYMENT : pays
```
Subtype exclusivity is a design assumption, not enforced by the current schema. Original diagrams are not reproduced here; this diagram represents the reconstructed schema.

## Validation
MySQL execution has not been verified in this environment. Run the scripts locally before claiming reproducibility.
