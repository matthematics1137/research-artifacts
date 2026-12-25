"""Capture replay.py in a new log and record Linux wall time and peak process RSS."""
import hashlib
import os
from pathlib import Path
import resource
import subprocess
import sys
import time

os.chdir(Path(__file__).resolve().parent)
for key in ("OMP", "OPENBLAS", "MKL", "NUMEXPR", "BLIS"):
    os.environ[key + "_NUM_THREADS"] = "1"
clock = time.CLOCK_MONOTONIC
with open("replay.log", "wb") as out, open("stderr.txt", "wb") as err:
    start = time.clock_gettime_ns(clock)
    with subprocess.Popen([sys.executable, "-B", "-u", "replay.py"], stdout=subprocess.PIPE, stderr=err) as p:
        for line in p.stdout:
            out.write(line)
            if line.startswith(b"PASS") or line.startswith(b"dual"):
                out.flush()
                print(line.decode().rstrip(),flush=True)
        p.wait()
    elapsed = time.clock_gettime_ns(clock) - start
rss = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss
size = Path("stderr.txt").stat().st_size
lines = [
    f"RC={p.returncode} elapsed_ns={elapsed} peak_RSS_KiB={rss} stderr_bytes={size}",
    "clock=time.clock_gettime_ns(time.CLOCK_MONOTONIC) RSS=Linux_RUSAGE_CHILDREN.ru_maxrss",
    "OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1 BLIS_NUM_THREADS=1",
]
for file in ("replay.log", "stderr.txt"):
    lines.append(f"SHA256 {file} {hashlib.sha256(Path(file).read_bytes()).hexdigest()}")
text = "\n".join(lines) + "\n"
Path("receipt.log").write_text(text)
print(text, end="")
if p.returncode or size:
    raise SystemExit(1)
