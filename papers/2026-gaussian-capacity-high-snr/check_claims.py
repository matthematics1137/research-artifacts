"""Recompute Table 1, verify its transcription and run the arithmetic checks.

Run from the artifact directory with Python 3.11 or later and no -O flag.
The additional --designs switch requires NumPy and SciPy.
"""
from contextlib import redirect_stdout
from decimal import Decimal, ROUND_CEILING, localcontext
import argparse
from hashlib import sha256
from io import StringIO
from math import isclose
from pathlib import Path
import re
import runpy
import sys

BASE = Path(__file__).resolve().parent
if not __debug__:
    raise SystemExit("Run without -O so assertions stay active.")


def counts(sigma, log_inverse, digits):
    """Use the direct ratio r from the paper to evaluate Eq. (10)."""
    with localcontext() as ctx:
        ctx.prec = digits
        power = Decimal(sigma)**2
        L = Decimal(log_inverse)
        rho = (1 + 2*power).sqrt()
        d = rho / (1 + power)
        r = (rho-1) / (rho+1)
        E = -2*r.ln()

        def up(x):
            return int(x.to_integral_value(rounding=ROUND_CEILING))

        necessary = up((L + Decimal("0.46").ln()) / E)
        sufficient = up((L + L.ln()/2 + Decimal(20).ln()) / E)
        peak = up(4*(sufficient*d+1))
        assert Decimal("0.46") * r**(2*(necessary-1)) > (-L).exp()
        upper = 20*(sufficient*d).sqrt() * r**(2*sufficient)
        assert sufficient*d >= 8 and upper <= (-L).exp()
        if (sigma, log_inverse) == (64, 16):
            assert upper < Decimal("8.68e-8")
        return necessary, sufficient, peak


def table():
    tex = (BASE / "paper/uniform-gaussian.tex").read_text(encoding="utf-8")
    rows = tex.split(r"\midrule")[1].split(r"\bottomrule")[0].strip().splitlines()
    assert len(rows) == 4
    print("RMS   L   minimum levels (lower)   sufficient levels   peak budget")
    for row in rows:
        s, L, low, high, peak = (int(t.strip(" \\")) for t in row.split("&"))
        assert counts(s, L, 84) == counts(s, L, 130) == (low, high, peak)
        print(f"{s:3d} {L:3d} {low:24d} {high:19d} {peak:13d}")


def verify_files():
    sums = (BASE / "SHA256SUMS").read_text().splitlines()
    for line in sums:
        expected, name = line.split("  ", 1)
        path = (BASE/name).resolve()
        assert path.is_relative_to(BASE)
        assert sha256(path.read_bytes()).hexdigest() == expected, name
    print(f"{len(sums)} file digests match SHA256SUMS.")


def replay(script):
    result = StringIO()
    with redirect_stdout(result):
        runpy.run_path(str(BASE / "analysis" / (script+".py")), run_name="__main__")
    expected = (BASE / "results" / (script+".txt")).read_text(encoding="utf-8")
    a, b = result.getvalue().split(), expected.split()
    assert len(a) == len(b), script
    for value, ref in zip(a, b):
        if value == ref:
            continue
        if re.fullmatch(r"-?\d+", ref):
            raise ValueError(f"Integer mismatch in {script}: {value} != {ref}")
        # Permit last-place differences between numerical libraries.
        assert isclose(float(value), float(ref), rel_tol=2e-5, abs_tol=1e-35), (script, value, ref)
    print(f"{script} agrees with results/{script}.txt")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--designs", action="store_true", help="also integrate 13 example constellations")
    args = parser.parse_args()
    sys.path.insert(0, str(BASE / "analysis"))
    verify_files()
    table()
    for name in ["constants", "peak", "rank"] + (["designs"] if args.designs else []):
        replay(name)
    print("Checks passed. The analytic proofs are in the paper.")
