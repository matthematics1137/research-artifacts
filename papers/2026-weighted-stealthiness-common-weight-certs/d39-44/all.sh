#!/bin/bash
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
dir=receipts
if [[ ${1-} == --replay ]]; then dir=replayed; fi
mkdir -p "$dir"
cc -O2 -Wall -Wextra -Werror -fPIC -shared series.c -lgmp -o series.so
bash run.sh "$dir/environment" -c 'import sys,numpy,scipy,os;print(sys.version);print("NumPy",numpy.__version__,"SciPy",scipy.__version__);print({k:os.environ[k] for k in ("PYTHONDONTWRITEBYTECODE","OMP_NUM_THREADS","OPENBLAS_NUM_THREADS","MKL_NUM_THREADS","NUMEXPR_NUM_THREADS")})'
for d in $(python3 -c 'from params import settings;print(*reversed(settings))'); do
  for name in primal dual bessel; do
    bash run.sh "$dir/$name$d" "verify_$name.py" "$d" "$@"
  done
done
bash run.sh "$dir/bessel24" verify_bessel.py 24 "$@"
bash run.sh "$dir/points" audit_points.py "$dir"
bash run.sh "$dir/summary" summary.py "$dir"
bash run.sh "$dir/bounds" audit_bounds.py
sha256sum certificates/*.json > "$dir/coefficients.sha256"
if [[ "$dir" == replayed ]]; then
  cmp receipts/coefficients.sha256 replayed/coefficients.sha256
  bash run.sh receipts/comparison compare.py
fi
