# OMOP Lite → Snowflake dbt project

This repository turns the University of Nottingham `omop-lite` synthetic 100 dataset into a Snowflake OMOP Lite database/schema using dbt. The upstream directory currently contains 18 files (17 `.csv` plus `CDM_SOURCE.tsv`).

Upstream dataset: https://github.com/Health-Informatics-UoN/omop-lite/tree/main/omop_lite/synthetic/100

## Architecture

```text
GitHub synthetic/100 files
        │
        ▼
seeds/synthetic_100/*
        │ dbt seed
        ▼
OMOP.OMOPLITE (seed landing tables)
        │
        ▼
models/omop_lite/{clinical,vocabulary,metadata}
        │
        ▼
OMOP.OMOPLITE (OMOP Lite tables)
```

The model directory hierarchy is deliberately mirrored in `dbt_project.yml`: `models -> omop_lite -> clinical|vocabulary|metadata`. Each branch inherits `+database: OMOP` and `+schema: OMOPLITE`, so the folder structure is the configuration boundary. A small `generate_schema_name` macro makes the configured schema exact (`OMOPLITE`) rather than dbt's default `<target_schema>_<custom_schema>`.

## Prerequisites

- Python 3.9+
- dbt Core with the Snowflake adapter (`pip install -r requirements.txt`)
- Snowflake access to create/use database `OMOP` and schema `OMOPLITE`
- A Snowflake warehouse and role with appropriate privileges

## Run

1. Copy `profiles.yml.example` to `~/.dbt/profiles.yml` and set the Snowflake environment variables.
2. Download the upstream files:

   `python scripts/download_synthetic_100.py`

3. Check connectivity:

   `dbt debug`

4. Load the local upstream files as Snowflake seed tables:

   `dbt seed --full-refresh`

5. Build the OMOP Lite tables:

   `dbt run`

6. Run tests:

   `dbt test`

Or run everything with `dbt build`.

## Important note about the upstream files

Although most upstream files have a `.csv` suffix, the repository serves them as tab-separated data. The project therefore sets the dbt seed `delimiter` to a tab. `CDM_SOURCE.tsv` is included as the metadata input and is downloaded locally as `CDM_SOURCE.csv` so dbt seed can ingest it.

## Snowflake target

The intended output is:

- Database: `OMOP`
- Schema: `OMOPLITE`
- Materialization: permanent tables

Credentials are intentionally not included in this repository.

## Generated model groups

### Clinical
`PERSON`, `CONDITION_OCCURRENCE`, `DEATH`, `DEVICES_EXPOSURE`, `DRUG_EXPOSURE`, `MEASUREMENT`, `OBSERVATION`, `SPECIMEN`

### Vocabulary
`CONCEPT`, `CONCEPT_ANCESTOR`, `CONCEPT_CLASS`, `CONCEPT_RELATIONSHIP`, `CONCEPT_SYNONYM`, `DOMAIN`, `DRUG_STRENGTH`, `RELATIONSHIP`, `VOCABULARY`

### Metadata
`CDM_SOURCE`

The models intentionally start as thin, transparent OMOP Lite table builders (`select *`). This preserves the upstream data while leaving a clean place to add Snowflake-specific casting, standardisation, constraints, incremental logic, or additional OMOP transformations later.
