#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1

echo "[1/5] Verifying SHA-256 digests..."
sha256sum -c TABLE16_SHA256SUMS.txt --quiet
sha256sum -c D21_26_SHA256SUMS.txt --quiet
echo "  TABLE16 (55 distinct JSONs, 57 paths) and D21-26 JSONs: ALL OK"

if [[ "${1-}" == "--bessel-only" ]]; then
  echo "[2/5] Replaying d21-26 Bessel bounds (21-23, 25-26 + 24 control)..."
  python3 -Bu d21-26/verify_replay.py --bessel-only

  echo "[3/5] Replaying d27-32 Bessel bounds (27-32 + 24 control)..."
  (cd d27-32 && for d in 27 28 29 30 31 32 24; do python3 -Bu verify_bessel.py "$d" --replay; done)

  echo "[4/5] Replaying d33-38 Bessel bounds (33-38 + 24 control)..."
  (cd d33-38 && cc -O2 -fPIC -shared series.c -lgmp -o series.so && for d in 33 34 35 36 37 38 24; do python3 -Bu verify_bessel.py "$d" --replay; done)

  echo "[5/5] Replaying d39-42 Bessel bounds (39-42 + 24 control)..."
  (cd d39-44 && cc -O2 -Wall -Wextra -Werror -fPIC -shared series.c -lgmp -o series.so && for d in 39 40 41 42 24; do python3 -Bu verify_bessel.py "$d" --replay; done)

  echo "BESSEL-ONLY VERIFICATION PASS (all 21 stealth-radius dimensions 21-23, 25-42 + D=24 control)"
  exit 0
fi

echo "[2/5] Replaying d21-26 (primal + dual + bessel + 24 control)..."
python3 -Bu d21-26/verify_replay.py

echo "[3/5] Replaying d27-32 (all.sh --replay)..."
(cd d27-32 && bash all.sh --replay)

echo "[4/5] Replaying d33-38 (all.sh --replay)..."
(cd d33-38 && bash all.sh --replay)

echo "[5/5] Replaying d39-44 (all.sh --replay)..."
(cd d39-44 && bash all.sh --replay)

echo "FULL VERIFICATION PASS (all 23 common-weight dimensions 21-23, 25-44 + D=24 control)"
