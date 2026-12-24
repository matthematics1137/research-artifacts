"""Fast stdlib-only integrity and spot checker for Paper A v2.1 artifact."""
from hashlib import sha256
from pathlib import Path

root = Path(__file__).resolve().parent

# 1. Verify all 11 pure Paper A Lean 4.24.0 modules + receipt SHA-256 digests
lean_dir = root / "lean"
sums_lines = [ln.strip() for ln in (lean_dir / "SHA256SUMS.txt").read_text(encoding="utf-8").splitlines() if ln.strip()]
assert len(sums_lines) == 12, f"expected 12 SHA lines (11 modules + receipt), got {len(sums_lines)}"
for ln in sums_lines:
    expected, rel = ln.split(None, 1)
    assert sha256((lean_dir / rel).read_bytes()).hexdigest() == expected, f"Lean SHA mismatch for {rel}"
lean_rcpt = (lean_dir / "lean-wave6-42mod-receipt.txt").read_text(encoding="utf-8")
assert "AXIOM_AUDIT: 841/841 checked, bad=0, missing=0, rc=0" in lean_rcpt
assert "WAVE6_42MOD_RC=0" in lean_rcpt
assert "CAL_CTRL_RC=0 NEG_CTRL_RC=1" in lean_rcpt
assert "'PaperA': 343" in lean_rcpt

# 2. Verify full interval certificate file and receipt
cert = root / "analysis" / "appendixA_cert.py"
rcpt_path = root / "results" / "appendixA_receipt.txt"
assert cert.is_file() and rcpt_path.is_file()
rcpt = rcpt_path.read_text(encoding="utf-8")
assert rcpt.rstrip().endswith("PASS"), "appendixA_receipt.txt did not end with PASS"
assert "0.000000000008856084710940" in rcpt
assert "harmonic 5.10 required and pct" in rcpt
assert "endpoint upper term (leading dropped for r<=0)" in rcpt

# 3. Headline arithmetic spot check
raw = 1.468801 * (5.258629e-8 ** 1.5) / 2.0
assert 8.856084710940e-12 < raw < 8.856084710941e-12
assert raw > 8.8560847e-12
print("Checks passed. 11 pure Paper A Lean 4.24.0 digests, Wave 6 receipt, appendixA_receipt (PASS), and headline arithmetic verified.")
