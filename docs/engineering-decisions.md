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