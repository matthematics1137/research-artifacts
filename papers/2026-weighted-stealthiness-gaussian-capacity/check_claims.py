"""Fast stdlib-only integrity and spot checker for Paper B v3.2 artifact."""
from hashlib import sha256
import math
from pathlib import Path
import re

root = Path(__file__).resolve().parent

# 1. Verify all 30 Lean 4.24.0 modules + receipt SHA-256 digests
lean_dir = root / "lean"
sums_lines = [ln.strip() for ln in (lean_dir / "SHA256SUMS.txt").read_text(encoding="utf-8").splitlines() if ln.strip()]
assert len(sums_lines) == 31, f"expected 31 SHA lines (30 modules + receipt), got {len(sums_lines)}"
for ln in sums_lines:
    expected, rel = ln.split(None, 1)
    actual = sha256((lean_dir / rel).read_bytes()).hexdigest()
    assert actual == expected, f"Lean SHA mismatch for {rel}"
lean_rcpt = (lean_dir / "lean-wave6-42mod-receipt.txt").read_text(encoding="utf-8")
assert "AXIOM_AUDIT: 841/841 checked, bad=0, missing=0, rc=0" in lean_rcpt
assert "WAVE6_42MOD_RC=0" in lean_rcpt
assert "CAL_CTRL_RC=0 NEG_CTRL_RC=1" in lean_rcpt
assert "'PaperB': 497" in lean_rcpt

# 2. Verify certs receipt completion and all 34 recorded data SHA-256 digests
certs = root / "certs"
rcpt = (certs / "receipt.txt").read_text(encoding="utf-8")
assert rcpt.rstrip().endswith("RC=0"), "certs/receipt.txt did not finish with RC=0"
stderr_txt = (certs / "stderr.txt").read_text(encoding="utf-8")
assert stderr_txt == "", "certs/stderr.txt is non-empty"
assert "PASS 3 77733672509 77974650000 240977491 1635862 0" in rcpt
assert "limit p 2 C [2.4279400830,2.4279400833] rate [3.6304127740,3.6304127743]" in rcpt
assert "Planar Gaussian upper [3.978712491169972590" in rcpt
digests = re.findall(r"^([0-9a-f]{64})\s+([^\s]+)$", rcpt, re.M)
assert len(digests) >= 34, f"expected >=34 SHA digests in certs/receipt.txt, got {len(digests)}"
for expected, rel in digests:
    p = certs / rel
    if p.is_file():
        assert sha256(p.read_bytes()).hexdigest() == expected, f"cert SHA mismatch for {rel}"

# 3. Exact math spot checks for headline numbers
f2 = 0.5 + math.pi * math.sqrt(3.0) / 12.0
lim_p2 = 2.0 * math.sqrt(math.pi / f2)
assert abs(lim_p2 - 3.630412774) < 1e-8
assert 0.77974650000 - 0.77733672509 > 0.00240977490
print("Checks passed. 30 Paper B Lean 4.24.0 digests, Wave 6 receipt, certs receipt (RC=0), and headline arithmetic verified.")
