| Location | Responsibility |
| --- | --- |
| README.md | Project overview, status, and instructions |
| .gitignore | Excludes local files |
| requirements.txt | Records Python dependencies and versions |
| .env.example | Documents configuration variable names using example values, such as database connection settings|
| docs/ | Holds learning notes, roadmap, design explanation |
| etl/ | Contains the Python code that reads, validates, prepares, and loads JPJ data. |
| migrations/ | Holds numbered SQL files that define changes to the database structure. |
| backend/ | Contains FastAPI application and database-querying code.|
| frontend/ | Contians the browser interface. |
| tests/ | Holds automated tests for Python code. |
| compose.yaml | Defines how application services run together through Docker Compose. |

