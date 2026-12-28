# DriveIndex-MY Roadmap

## Current Focus
Inspect the 2025 registration dataset, verify the findings,
and document data-quality issues before designing the database.

## Milestone 1 — Repository Setup
- [x] Organise the repository structure.
- [x] Configure the Python virtual environment.
- [x] Configure .gitignore and stop tracking the virtual environment.
- [x] Record the current dependencies in requirements.txt.
- [x] Publish the repository to GitHub.

Complete when:
The repository contains clear project documentation, and another
developer can recreate the Python environment.

## Milestone 2 — Dataset Exploration
- [x] Complete and verify the 2025 inspection script.
- [x] Check row counts, data types, date coverage, and missing values.
- [x] Inspect fuel, vehicle-type, and state categories.
- [x] Investigate maker/model capitalisation and whitespace issues within each maker.
- [x] Document findings in data-understanding.md.
- [ ] Inspect the 2024 file and compare its structure with 2025.

Complete when:
The inspection can be rerun from the repository root, the documented
findings match its results, and potential cleaning issues are recorded.

## Milestone 3 — PostgreSQL and ETL
- [ ] Design the registrations table based on the observed data.
- [ ] Create and document the initial schema migration.
- [ ] Implement downloading and local caching of annual source files.
- [ ] Implement validation and loading through Psycopg.
- [ ] Make imports safe to rerun without increasing counts incorrectly.
- [ ] Ensure a failed reload preserves previously loaded data.
- [ ] Add pytest coverage for validation and loading behaviour.

Complete when:
Both selected years can be loaded, database totals match the source
files, and rerunning an import preserves the correct counts.

## Milestone 4 — First Working Dashboard Feature
- [ ] Write and verify SQL for the top-10 leaderboard.
- [ ] Expose the leaderboard through FastAPI.
- [ ] Test valid filters, invalid requests, and empty results.
- [ ] Learn the HTML, CSS, and JavaScript needed for a basic page.
- [ ] Request leaderboard data using fetch.
- [ ] Display results and handle loading, error, and empty states.

Complete when:
A user can change a filter in the browser and see results that match
an independently checked database query.

## Milestone 5 — Complete the MVP
- [ ] Define metric calculations and comparison-period rules.
- [ ] Implement the market snapshot.
- [ ] Implement monthly comparisons for two or three models.
- [ ] Implement fuel-category trends and the EV leaderboard.
- [ ] Implement model colour distribution and year-over-year trends.
- [ ] Add tests for calculations and important edge cases.
- [ ] Make the dashboard usable on smaller screens.

Complete when:
All Phase 1 features work with the selected dataset coverage,
and their calculations are documented and verified.

## Milestone 6 — Packaging and Deployment
- [ ] Containerise the application services.
- [ ] Configure Docker Compose with persistent PostgreSQL storage.
- [ ] Configure automated tests and linting in GitHub Actions.
- [ ] Measure storage and runtime requirements.
- [ ] Evaluate suitable free-tier deployment options.
- [ ] Deploy the dashboard and document how data is refreshed.
- [ ] Verify setup from a fresh checkout.
- [ ] Add screenshots, a demo link, and final setup instructions.

Complete when:
The documented setup is reproducible and the deployed dashboard
can demonstrate the completed MVP.

## Post-MVP Backlog
- Price versus popularity comparisons.
- Model specification comparisons.
- Investigate matching external records to JPJ maker/model names.

## Optional Stretch Goal
- Generic 3D vehicle previews with registered colour distributions.