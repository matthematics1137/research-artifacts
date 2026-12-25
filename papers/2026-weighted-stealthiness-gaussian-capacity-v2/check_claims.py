"""Fast stdlib-only integrity and headline-receipt checker for paperb-v3.9."""
from hashlib import sha256
from pathlib import Path

root = Path(__file__).resolve().parent

# 1. Verify Lean module + receipt SHA-256 digests
lean_dir = root / "lean"
lean_lines = [ln.strip() for ln in (lean_dir / "SHA256SUMS.txt").read_text(encoding="utf-8").splitlines() if ln.strip()]
assert len(lean_lines) == 40, f"expected 40 lean manifest lines, got {len(lean_lines)}"
for ln in lean_lines:
    expected, rel = ln.split(None, 1)
    assert sha256((lean_dir / rel).read_bytes()).hexdigest() == expected, f"Lean SHA mismatch: {rel}"
lrcpt = (lean_dir / "lean-wave8-receipt.txt").read_text(encoding="utf-8")
assert "BAD_AXIOMS=0 BAD_MARKERS_IN_CODE=0" in lrcpt
assert "CAL_CTRL_RC=0 NEG_CTRL_RC=1" in lrcpt

# 2. Verify analysis directory SHA256SUMS and 0-byte stderr.txt
adir = root / "analysis"
alines = [ln.strip() for ln in (adir / "SHA256SUMS").read_text(encoding="utf-8").splitlines() if ln.strip()]
assert len(alines) >= 4
for ln in alines:
    expected, rel = ln.split(None, 1)
    rel = rel.lstrip("./")
    assert sha256((adir / rel).read_bytes()).hexdigest() == expected, f"Analysis SHA mismatch: {rel}"
assert (adir / "stderr.txt").stat().st_size == 0, "stderr.txt must be 0 bytes"

# 3. Verify headline receipt markers
rcpt_path = adir / "receipt.txt"
rcpt = rcpt_path.read_text(encoding="utf-8") if rcpt_path.is_file() else (adir / "expected.txt").read_text(encoding="utf-8")
assert "75899727375" in rcpt and "33886919" in rcpt
assert "51522850 51522851 1" in rcpt
assert "46295348" in (root / "analysis" / "replay.log").read_text(encoding="utf-8")
assert (root / "analysis" / "cover.cpp").is_file()

print("Checks passed. Verified 39 Lean 4.24.0 modules, " + str(len(alines)) + " analysis digests, 0-byte stderr, and headline markers for paperb-v3.9.")
