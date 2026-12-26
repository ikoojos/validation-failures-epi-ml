#!/usr/bin/env bash
# Re-runs the experiments from the exported data in data/. Analysis, figures and
# LaTeX generation are separate; see README.md for which script produces each table.
# Raw SINAN microdata is not redistributed here; see data/README.md for how to
# obtain it and regenerate data/rq2_export*/ with rq2_export_colab.py.
set -euo pipefail
cd "$(dirname "$0")"

echo "== RQ2: dengue =="
python rq2/scripts/rq2_pipeline.py     data/rq2_export               rq2/outputs

echo "== RQ2: chikungunya =="
python rq2/scripts/rq2_arbo_prepare.py data/rq2_export_chikungunya
python rq2/scripts/rq2_arbo_run.py     data/rq2_export_chikungunya   rq2/outputs_chikungunya

echo "== RQ2: zika (no eligible strata; eligibility files only) =="
python rq2/scripts/rq2_arbo_prepare.py data/rq2_export_zika

echo "== RQ3 =="
python rq3/scripts/rq3_lock.py                 # verify the ground-truth fingerprint
python rq3/scripts/naive_baseline.py           # keyword baseline over the evaluation set

echo "Done. Per-stratum results in rq2/outputs*/results.csv; baseline flags in rq3/runs/naive/."