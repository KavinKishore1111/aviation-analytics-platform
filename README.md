# Aviation Intelligence & Flight Operations Analytics Platform

An end-to-end, containerized ELT analytics platform for US domestic aviation. Integrates BTS On-Time Performance, OurAirports metadata, and Open-Meteo ERA5 weather reanalysis. Orchestrated with Airflow, transformed with dbt, visualized with Metabase.

## Architecture & Data Flow

```text
[ BTS CSV ]      [ OurAirports CSV ]      [ Open-Meteo API ]
      │                   │                       │
      └───────────────────┼───────────────────────┘
                          ▼
                ┌───────────────────┐
                │  Python Loaders   │  ◄── Orchestrated by Apache Airflow
                │  (psycopg2 COPY)  │      • Dependencies (airports → flights)
                └─────────┬─────────┘      • Retries & backoff
                          │
                          ▼
         ┌─────────────────────────────────┐
         │       PostgreSQL (raw)          │
         │  raw.flights  raw.airports      │
         │  raw.weather                    │
         └────────────────┬────────────────┘
                          │
                          ▼  dbt Core (staging → intermediate → marts)
         ┌─────────────────────────────────┐
         │       PostgreSQL (marts)        │
         │  fact_flights  dim_airports     │
         │  mart_airline_performance       │
         │  mart_airport_performance       │
         └────────────────┬────────────────┘
                          │
                          ▼
         ┌─────────────────────────────────┐
         │           Metabase              │
         │  Executive · Airport · Weather  │
         └─────────────────────────────────┘
```         

## Stack

| Layer | Tool |
|---|---|
| Ingestion | Python, Pandas, psycopg2, requests |
| Orchestration | Apache Airflow 2.9.3 |
| Database | PostgreSQL 16 (Docker) |
| Transformation | dbt Core 1.7.4 |
| Visualization | Metabase OSS |
| Containerization | Docker Compose |


## Project Phases

| Phase | Status |
|---|---|
| Phase 1 — Data profiling, airport mapping (352/352), weather PoC | ✅ Complete |
| Phase 2 — Schema design: raw / staging / marts, 7 constraints, 13 indexes | ✅ Complete |
| Phase 3 — Python ingestion: 608,389 flights, 352 airports, 3,083,520 weather rows | ✅ Complete |
| Phase 4 — Airflow orchestration with dependencies and retries | ✅ Complete |
| Phase 5 — dbt: staging, intermediate, marts, 6 passing tests | ✅ Complete |
| Phase 6 — SQL investigations: airline rankings, weather correlation, airports | ✅ Complete |
| Phase 7 — Metabase dashboards with BTS-validated metrics | ✅ Complete |
| Phase 8 — One-command Docker Compose reproducibility | ✅ Complete |
| Phase 9 — Documentation & portfolio presentation | ✅ Complete |



## Quick Start

```bash
git clone https://github.com/KavinKishore1111/aviation-analytics-platform
cd aviation-analytics-platform
cp .env.example .env   # edit with your credentials
docker compose up -d
```

Then:
- **Airflow UI:** http://localhost:8080 (admin / admin)
- **Metabase:** http://localhost:3000
- **dbt docs:** `docker exec -it airflow-dbt-1 dbt docs serve --port 8081`

## Key Findings (August 2026)

- **Best on-time airline:** Envoy Air (MQ) — 78.70%
- **Worst on-time airline:** JetBlue (B6) — 59.75%
- **Worst major airport by delay:** ORD (Chicago O'Hare) — 27.50 min avg
- **Weather correlation:** No rain = 15.91 min avg delay; rain = 32.93 min
- **Delay cause:** Late aircraft and carrier delays account for the majority





## Data Honesty

- Weather is **ERA5 modeled reanalysis** at airport grid coordinates — not on-site station observation
- Weather ↔ delay relationships are **correlational, not causal**
- BTS delay cause codes are carrier-reported, populated only when `ARR_DEL15 = TRUE`; null means not applicable, never imputed

## Documentation

- [Project Scope](docs/scope.md)
- [Data Dictionary](docs/data_dictionary.md)
- [Phase 1 Profiling Report](docs/profiling_report.md)

## Reproducing Raw Data

Raw data files are not committed. Download from:

- **BTS On-Time Performance:** https://www.transtats.bts.gov/DL_SelectFields.aspx?gnoyr_VQ=FGJ
  - Filter: Year=2026, Period=August
  - Select the 30 fields listed in `docs/data_dictionary.md`
- **OurAirports:** `curl -O https://davidmegginson.github.io/ourairports-data/airports.csv`
- **Open-Meteo Archive API:** https://open-meteo.com/ (no key required)

Then regenerate processed artifacts:

```bash
python profiling/extract_bts_airports.py
python profiling/build_airport_mapping.py
python profiling/verify_airport_mapping.py
```