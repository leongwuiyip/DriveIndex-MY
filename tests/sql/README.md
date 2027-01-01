# Purpose
Manual checks of schema constraints

# Prerequisites
PostgreSQL running and migration applied.

# Assumptions:
Fixture names aren't already present; the chosen invalid model ID is absent

# Execution command
``` bash
    docker compose exec -T db psql \
  -X -U <username> -d driveindex \
  -v ON_ERROR_STOP=off \
  --echo-all -P pager=off -f - \
  < tests/sql/verify_schema.sql
```

- Run from the repository root
- Replace <username> with own configured username before execution

# Expected outcomes
- One initial joined registration
- Four intentional constraint errors
    - Duplicate maker
    - Duplicate maker-model
    - Invalid model reference
    - Missing date
- Both BYD/Seal and Toyota/Seal
- Final counts of two registrations and two distinct IDs

# Recovery
Savepoints recover from intentional failures

# Cleanup
Final ROLLBACK removes fixture rows; identity sequences may still advance.

# Limitations
Results require manual inspection; exit status alone doesn't establish success.