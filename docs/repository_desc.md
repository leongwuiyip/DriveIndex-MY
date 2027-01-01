| Location | Responsibility | Current Status |
| --- | --- | --- |
| README.md | Project overview, status, and instructions | Implemented |
| .gitignore | Excludes local files | Implemented |
| requirements.txt | Records Python dependencies and versions | Implemented |
| .env.example | Documents configuration variable names using example values, such as database connection settings| Configuration template |
| docs/ | Holds learning notes, roadmap, design explanation | Implemented |
| etl/ | Inspect source data; eventually download, validate, and load it | Inspection Implemented|
| migrations/ | Define database structure changes | Initial schema implemented |
| backend/ | Serve dashboard data through FastAPI | Placeholder |
| frontend/ | Display hte dashboard | Placeholder |
| tests/ | Verify application behaviour | Manual SQL verification implemented; pytest files remain placeholders |
| compose.yaml | Coordinate application services | Local PostgreSQL service configured |

