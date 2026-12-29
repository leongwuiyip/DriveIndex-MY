# Data Inspection and ETL

## Current Status
The script currently inspects a locally downloaded JPJ Parquet file. Automated downloading and PostgreSQL loading are not yet implemented.

## Purpose
The script checks for sample records, datatypes of each column, missing values in records, and capitalisation errors and trailing white spaces in record entries. This is to better understand the data being handled and potential challenges when cleaning up data while populating PostgreSQL.

## Prerequisites
- Python and an activated virtual environment
- Dependencies installed from requirements.txt
- The downloaded source file

## Input
- Expected pattern: data/raw/cars_<year>.parquet
- Format: Parquet
- Source: https://storage.data.gov.my/transportation/cars_2025.parquet 

## Running the Script
Run from the repository root:
```bash
python etl/inspect_data.py --year 2024
python etl/inspect_data.py --year 2025
```
- --year selects the file and expected registration year.
- Omitting it defaults to 2025
- the selected file must already exist locally


## Current Checks
- Registration count and sample records
- Column data types.
- Records outside the selected year.
- Missing-value counts for each column.
- Distinct vehicle types, fuel categories, and registration states
- Top five maker-model pairs by registration count.
- Model names differing only by capitalisation within the same maker
- Model names containing leading or trailing white spaces

## Output
Results are printed to the terminal
No database records or output files are currently created

## Current Limitations
- The source file must be downloaded manually.
- Naming checks currently inspect model names within each maker.
- Automated downloading and PostgreSQL loading are not implemented.

## Related Documentation
- [Dataset findings](../docs/data-understanding.md)
- [Engineering decisions](../docs/engineering-decisions.md)


