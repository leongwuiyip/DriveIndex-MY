## Decision: Store downloaded source files locally

Status: Accepted. Manual storage is in use; automated cache handling
is planned.

Raw source Parquet files are stored in data/raw/, using filenames
such as cars_2025.parquet. This directory is excluded from Git.

Reason:
Local copies support repeated inspection and imports without
repeated downloads.

Trade-offs:
Files consume local storage and may become outdated.

Planned behaviour:
Reuse existing files unless an explicit refresh is requested.
Record the source URL and download date for inspected files.

## Decision: Local PostgreSQL through Compose

Status: Accepted

Uses PostgreSQL. Named volume is used for persistent storage.

Reason:
It allows reproducible local setup without live hosting database for the current stage

Trade-offs:
Tedious setup when setting up the repo instead of instant linkage to a live hosted database

## Decision: Relational Schema

Status: Accepted

Store details of a record in separate lookup tables instead of a singular table. Main registration table reference IDs of lookup tables.

Reason:
Centralised category management and foreign-key consistency.
Increases scalability. It is easier to update the tables when new maker, models, states or fuel type is to be added to the schema.

Trade-offs:
Requires more complex SQL statement (high amount of JOINs) to inspect records, which cost more computational power.

## Decision: Keys and missing values

Status: Accepted

Primary Keys of each table are generated. All columns in the registrations table are nullable except the reg_id, date_reg, and source. This is because a record without date_reg or source is not a valid record. Each field in the other lookup tables are non-nullable.

Reason:
To ensure the database is clean and all records are well-defined

Trade-offs:
Potential Insert Errors or losing some valid records without registration dates.

## Decision Model-name handling

Status: Planned

Canonicalisation of model-names during ETL. Original source files remain unchanged.

Reason:
To map equivalent model spellings to one canonical model while preserving individual registration rows.

Trade-offs:
More checks during ETL and may fail for certain cases

## Decision: Repeated imports

Status: Planned

When there is an repeated import, the registrations from the same source file will be replaced within a transaction.

Reason:
To ensure the update and replacement of the records to be clean

Trade-offs:
Expensive computations