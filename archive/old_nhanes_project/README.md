# Archive: old_nhanes_project

This folder preserves files from the original `nhanes-project` local working directory, which was an earlier iteration of this analysis before it was consolidated into `nhanes-metal-nutrition-biomarkers`.

## Contents

| Item | Description |
|------|-------------|
| `data/codebook/` | Migrated to `../../data/codebook/` in the main project |
| Raw data files (`data/raw/*.rds`) | Local-only; gitignored. Re-downloadable via `Rscript R/01_download_data.R` |
| Processed data (`data/processed/*.rds`, `.csv`) | Local-only; gitignored. Reproducible from scripts |
| `outputs/report/output_inventory.csv` | Inventory of outputs generated during initial analysis run |

## Status

This folder is an archive for reference. The main analysis lives in the parent project root.
The `nhanes-project` local folder can be safely deleted after confirming all valuable assets have been migrated.

## What Was Migrated

- `data/codebook/missingness_report.csv` → `../../data/codebook/missingness_report.csv`
- `data/codebook/variable_inspection.csv` → `../../data/codebook/variable_inspection.csv`
- R scripts, outputs, docs, and report were already present in the main project in their polished forms

## What Was Not Migrated (Local Only)

- Raw NHANES RDS files in `data/raw/` — gitignored; re-download with `R/01_download_data.R`
- Processed dataset RDS/CSV files — gitignored; reproducible from the pipeline
- `.Rproj.user/` and session-specific artifacts
