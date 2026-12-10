# Aviation Intelligence & Flight Operations Analytics Platform

End-to-end US domestic aviation analytics platform integrating BTS on-time performance, OurAirports metadata, and Open-Meteo ERA5 weather reanalysis.

## Project Status

| Phase | Status |
|---|---|
| Phase 1 — Data source verification, profiling, airport mapping, weather PoC | ✅ Complete |
| Phase 2 — Database schema design | ⏳ Next |
| Phase 3 — Python ingestion | ⏳ |
| Phase 4 — Airflow orchestration | ⏳ |
| Phase 5 — dbt transformations | ⏳ |
| Phase 6 — SQL analytical investigations | ⏳ |
| Phase 7 — Metabase dashboards | ⏳ |
| Phase 8 — Docker Compose | ⏳ |
| Phase 9 — Documentation & portfolio presentation | ⏳ |

## Stack

Python · Pandas · PostgreSQL · Apache Airflow · dbt Core · Metabase OSS · Docker

## Documentation

- [Project Scope](docs/scope.md)
- [Data Dictionary](docs/data_dictionary.md)
- [Phase 1 Profiling Report](docs/profiling_report.md)

## Reproducing

Raw data files are not committed to the repo. Download from:

- **BTS On-Time Performance:** https://www.transtats.bts.gov/DL_SelectFields.aspx?gnoyr_VQ=FGJ
  - Filter: Year=2026, Period=August
  - Select the 30 fields listed in `docs/data_dictionary.md`
- **OurAirports:** `curl -O https://davidmegginson.github.io/ourairports-data/airports.csv`
- **Open-Meteo Archive API:** https://open-meteo.com/ (no key required)

Then regenerate the processed artifacts:

```bash
python profiling/extract_bts_airports.py
python profiling/build_airport_mapping.py
python profiling/verify_airport_mapping.py