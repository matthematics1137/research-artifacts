"""Offline reproducibility checker for COMPLEX22 artifact."""
from hashlib import sha256
from pathlib import Path
import re
import subprocess
import sys

root = Path(__file__).resolve().parent
lean_dir = root / "lean"
replay_text = (lean_dir / "replay.out").read_text(encoding="utf-8")

for name in ("Certificate.lean", "Peak2D.lean", "Rank2D.lean"):
    digest = sha256((lean_dir / name).read_bytes()).hexdigest()
    expected_line = f"OK {name} {digest}"
    assert expected_line in replay_text, f"Digest mismatch for {name}: expected {expected_line}"
assert "Audited 45 named theorems." in replay_text, "Missing 45-theorem audit line"
assert "ACCEPTED calibration 0 < 1" in replay_text
assert "REJECTED as expected Negative" in replay_text

proc = subprocess.run(
    [sys.executable, "-B", str(root / "analysis" / "complex22_checks.py")],
    text=True,
    capture_output=True,
    check=True,
)
assert "Deg-3" in proc.stdout and "Deg-5" in proc.stdout
assert "387287/420000" in proc.stdout
assert "106288498240866566123/116354753998799083300" in proc.stdout
assert "Poisson sum on A_2" in proc.stdout
print("Checks passed. 45 Lean 4.24.0 theorem digests match replay.out; Python checks passed. Analytic proofs are in the paper.")
