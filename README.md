# Validation Scheme Failures in Machine Learning Pipelines

Replication package for the Stage 2 Registered Report *Validation Scheme Failures in
Machine Learning Pipelines: An Exploratory Study of Taxonomy, Performance Distortion,
and Detectability* 

## Contents

| Path | What it holds |
|---|---|
| `data/rq2_export*/` | Weekly lag triangles, stratum-level notification lags and municipality metadata derived from SINAN, per disease. Raw SINAN microdata is not redistributed; `data/README.md` says how to obtain it. |
| `rq1/` | Coding workbook for the 34 derivation pipelines, the codebook, and the saturation figure. |
| `rq2/scripts/` | Experiment pipeline, analysis, bootstrap CIs and figures. |
| `rq2/outputs*/` | Per-stratum results, eligibility and exclusion records, delta tables and CIs. |
| `rq3/` | Evaluation set, locked ground truth with its SHA-256 fingerprint, per-pipeline tool runs, baselines and analysis. |
| `rq3/epileakcheck/` | EpiLeakCheck 0.3.2 (commit 1495f8f), the frozen version evaluated. |


## Reproducing

```
pip install -r requirements.txt
./run_all.sh
```

Python 3.13; pinned versions in `requirements.txt`. Model scores may differ in the third
decimal on other versions; the reported conclusions do not depend on them.


## Statistical conventions

Per stratum the reported value is the mean over horizons h = 1..4. A delta is the
less-correct scheme minus the more-correct one, so positive values mean the scheme that
commits the failure reports higher performance. Bootstrap 95% CIs resample strata with
replacement: 10,000 draws for medians and 2,000 for Cliff's delta, seed 20261106. The
stability check uses 1,000 draws, seed 20261107. Permutation tests flip signs within
strata, B = 5,000. Tests are descriptive; no family-wise correction was applied, and the
study is exploratory.

