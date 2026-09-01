#!/usr/bin/env python3
from pathlib import Path
from urllib.request import urlopen, Request

BASE = "https://raw.githubusercontent.com/Health-Informatics-UoN/omop-lite/refs/heads/main/omop_lite/synthetic/100"
FILES = ['CDM_SOURCE.tsv', 'CONCEPT.csv', 'CONCEPT_ANCESTOR.csv', 'CONCEPT_CLASS.csv', 'CONCEPT_RELATIONSHIP.csv', 'CONCEPT_SYNONYM.csv', 'CONDITION_OCCURRENCE.csv', 'DEATH.csv', 'DEVICES_EXPOSURE.csv', 'DOMAIN.csv', 'DRUG_EXPOSURE.csv', 'DRUG_STRENGTH.csv', 'MEASUREMENT.csv', 'OBSERVATION.csv', 'PERSON.csv', 'RELATIONSHIP.csv', 'SPECIMEN.csv', 'VOCABULARY.csv']
OUT = Path(__file__).resolve().parents[1] / "seeds" / "synthetic_100"
OUT.mkdir(parents=True, exist_ok=True)
for name in FILES:
    url=f"{BASE}/{name}"
    output_name = "CDM_SOURCE.csv" if name == "CDM_SOURCE.tsv" else name
    print(f"Downloading {name} -> {output_name}...")
    req=Request(url, headers={"User-Agent":"omop-lite-dbt-loader/1.0"})
    with urlopen(req) as r, open(OUT/output_name, "wb") as f:
        f.write(r.read())
print(f"Downloaded {len(FILES)} files to {OUT}")
