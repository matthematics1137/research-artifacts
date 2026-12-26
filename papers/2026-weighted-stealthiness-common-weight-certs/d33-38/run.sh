#!/bin/bash
set -eu
export PYTHONDONTWRITEBYTECODE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
cd "$(dirname "$0")"
name=$1
shift
/usr/bin/time -f '%e s %M KiB' -o "$name.time" timeout 240s python3 -Bu "$@" > "$name.stdout" 2>"$name.stderr" || { cat "$name".{stdout,stderr,time}; exit 1; }
cat "$name".{stdout,stderr,time}
