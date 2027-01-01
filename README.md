# DriveIndex-MY

DriveIndex-MY is a dashboard for exploring Malaysian car registration trends using official JPJ open data published through data.gov.my. The planned application combines a Python ETL pipeline, PostgreSQL database, FastAPI backend, and interactive web dashboard. 

## Project Status
Stage 3: Local PostgreSQL setup and initial schema verified.

## Overview
Who is it for?
- Potential buyers: Explore car registration popularity and trends. Budget comparisons are planned for a future release
- Researchers: Explore patterns in Malaysian car registrations to support further research
- Market analysts: Use registration trends to support exploratory market analysis

What questions does it answer?
- Which models have the most registrations within a selected period
- How does a model's registration volume change over time?
- How do registration trends differ across fuel categories?
- How has the share of electric vehicle registrations changed?

Learning Objective
The goal of this project is to build and understand an end-to-end application, while practising version control and technical skills. This also acts as an opportunity for me to explore AI-assisted workflow without sacrificing raw technical implementation. The role of AI in this learning journey is purely to support planning, explanations, debugging and review stages. This project is built under the guidance of AI (Claude, Codex)

## Key Features

### Implemented Features
No application features implemented yet.

### MVP — Planned Features
- **Market snapshot:** Total registrations, leading model, EV and hybrid share, and latest complete month versus the previous month.
- **Model and maker leaderboards:** Top 10 models or makers, filterable by date range, fuel category, and vehicle type.
- **Monthly model comparisons:** Compare monthly registration counts for two or three selected maker–model pairs.
- **Fuel-category trends and EV leaderboard:** Compare registration trends across fuel categories and rank electric models.
- **Model breakdown:** Explore colour distribution and year-over-year registration volumes for a selected maker–model pair.

### Post-MVP
- Price vs. Popularity Comparison
- Model Spec Comparison

### Optional
- 3D Body & Colour Preview

## Architecture
JPJ Parquet files -> Python ETL -> PostgreSQL -> FastAPI -> Web dashboard

## Tech Stack

| Component | Proposed Choice | Status |
| --- | --- | --- |
| Data Processing | pandas + PyArrow | In Use |
| Database | PostgreSQL | Configured locally |
| Database access | Psycopg + SQL | Planned |
| Database Schema Changes | Numbered SQL migration files | Initial migration implemented |
| Frontend | To be decided | Under evaluation |
| Charts | To be decided | Under evaluation |
| Styling | CSS | Planned |
| Frontend API requests | fetch | Planned |
| Backend API | FastAPI | Planned |
| Environment | venv | Configured |
| Dependencies | requirements file with pinned versions | Configured |
| Testing | pytest | Planned |
| Code checks | linting, tool to be decided | Under evaluation |
| Deployment | To be decided | Under evaluation |


## Dataset
The official dataset source: https://data.gov.my/data-catalogue/registration_transactions_car

- Source fields

| Field | Meaning |
| --- | --- | 
| date_reg | Registration date |
| type | Vehicle type |
| maker | Vehicle manufacturer |
| model | Vehicle model |
| colour | Registered colour category |
| fuel | Fuel category |
| state | State or registered channel recorded by JPJ |

- Sample row

| date_reg | type | maker | model | colour | fuel | state |
| --- | --- | --- | --- | --- | --- | --- |
| 2025-01-01 | motokar | BYD | Seal | white | electric | Rakan Niaga |

- Source format
Parquet

- Years 
Current plan: 2024 - 2025

- How data is downloaded and refreshed
Planned data ingestion: Download and cache the selected annual Parquet files locally. The ETL will reuse cached files unless an explicit refresh is requested, validate the data, and load it into PostgreSQL.

- Caveats
This dataset records car registrations, which may occur on different dates from purchases. Unregistered vehicles are excluded. Registration counts support analysis of registration trends and should be interpreted carefully when discussing sales or market demand.

## Getting Started
[ETL inspection setup](etl/README.md)

### Creating the Schema Tables
1. Prequisites: Docker with its engine running, Python, and [dependencies](requirements.txt)

2. Creating .env from .env.example
```bash
cp -n .env.example .env
```
Open .env in your editor and replace the example values with your local configuration

3. Starting PostgreSQL
```bash
docker compose up -d db
```

4. Applying the initial migration.
```bash
docker compose exec -T db psql \
  -U <username> \
  -d driveindex \
  -v ON_ERROR_STOP=1 \
  --single-transaction \
  -f - \
  < migrations/001_create_registrations.sql
```
Replace ```<username>```, including the bracker, with own configured username before execution

5. Connecting through psql.
```bash
docker compose exec db psql -U <username> -d driveindex
```

Replace <username> with own configured username before execution

6. Stopping the service while preserving its named volume.
\q
Enter while in psql service to exit psql.

```bash
docker compose stop db
```
Used to stop PostgreSQL service.

#### Tables
- Registrations
- Vehicle Types
- Fuel Types
- Makers
- Maker Models
- Registration States

Migration [Link](/migrations/001_create_registrations.sql)

## Testing
[Manual SQL schema verification](tests/sql/README.md) is available. Automated pytest coverage is planned.

## Roadmap
See the [project roadmap](docs/roadmap.md)

## Engineering Decisions
See the [engineering decisions](docs/engineering-decisions.md)

## License and Attribution

### Source data
Source: Road Transport Department Malaysia (JPJ), published through
[data.gov.my](https://data.gov.my/data-catalogue/registration_transactions_car).

The source dataset is licensed under the Creative Commons Attribution
4.0 International License (CC BY 4.0).

### Project code
A license for the project code has not yet been selected. 