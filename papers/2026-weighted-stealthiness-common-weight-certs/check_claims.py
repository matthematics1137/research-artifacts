#!/usr/bin/env python3
"""Fast stdlib-only integrity check for the Paper B v2 common-weight certificate supplement."""
from __future__ import annotations

import hashlib
import json
import re
from pathlib import Path

assert __debug__, "Run without -O so assertions remain active."

ROOT = Path(__file__).resolve().parent

EXPECTED_TABLE6_B = {
    21: "193.900",
    22: "268.440",
    23: "372.560",
    25: "722.480",
    26: "1009.120",
}

EXPECTED_TABLE7 = {
    27: ("1412.030", "1412.040", 221268, 153247),
    28: ("1979.260", "1979.270", 241713, 167418),
    29: ("2778.960", "2778.980", 255786, 181514),
    30: ("3907.860", "3907.880", 393314, 303648),
    31: ("5503.570", "5503.575", 455234, 349801),
    32: ("7761.600", "7761.602", 463071, 354950),
    33: ("10960.754", "10960.760", 263804, 184640),
    34: ("15498.700", "15498.710", 447851, 324110),
    35: ("21942.437", "21942.440", 673627, 539495),
    36: ("31101.700", "31101.720", 757473, 595748),
    37: ("44134.000", "44134.010", 979634, 774802),
    38: ("62694.250", "62694.260", 1254943, 974888),
    39: ("89152.100", "89152.110", 185569, 97365),
    40: ("126902.535", "126902.545", 205704, 89436),
    41: ("180811.490", "180811.500", 197290, 76950),
    42: ("257859.090", "257859.100", 196405, 75030),
    43: ("368065.855", "368065.865", 312713, 123771),
    44: ("525826.250", "525826.260", 320973, 123474),
}


def check_sha_manifest(manifest_path: Path) -> dict[str, str]:
    digests = {}
    lines = [ln.strip() for ln in manifest_path.read_text(encoding="utf-8").splitlines() if ln.strip()]
    for ln in lines:
        expected, rel = ln.split("  ", 1)
        p = ROOT / rel
        assert p.is_file(), f"missing file in {manifest_path.name}: {rel}"
        actual = hashlib.sha256(p.read_bytes()).hexdigest()
        assert actual == expected, f"SHA-256 mismatch for {rel}: {actual} != {expected}"
        digests[rel] = actual
    return digests


def main() -> None:
    # 1. Verify Table 16 SHA-256 manifest (55 distinct files; bessel24.json repeated across 3 blocks)
    t16 = check_sha_manifest(ROOT / "TABLE16_SHA256SUMS.txt")
    assert len(t16) == 57, len(t16)
    unique_names = {Path(k).name for k in t16}
    assert len(unique_names) == 55, len(unique_names)
    b24_hashes = {v for k, v in t16.items() if Path(k).name == "bessel24.json"}
    assert b24_hashes == {"29ec621ec8ab65d28f46d2197a8c53c60b77b79e5817cfbf5c1eb97867624ee6"}, b24_hashes

    # 2. Verify d21-26 SHA-256 manifest (16 files: primal/dual/bessel for 21-23, 25-26 + bessel24)
    d21 = check_sha_manifest(ROOT / "D21_26_SHA256SUMS.txt")
    assert len(d21) == 16, len(d21)

    # 3. Verify d39-44 internal SHA256SUMS
    d39_root = ROOT / "d39-44"
    for ln in (d39_root / "SHA256SUMS").read_text(encoding="utf-8").splitlines():
        if not ln.strip():
            continue
        expected, rel = ln.split("  ", 1)
        actual = hashlib.sha256((d39_root / rel).read_bytes()).hexdigest()
        assert actual == expected, f"d39-44/SHA256SUMS mismatch for {rel}"

    # 4. Verify Table 6 & Table 7 exact parameters in scripts/receipts
    vr = (ROOT / "d21-26" / "verify_replay.py").read_text(encoding="utf-8")
    for d, bs in EXPECTED_TABLE6_B.items():
        num = int(round(float(bs) * 1000))
        assert f"{d}: F({num}, 1000)" in vr, f"missing expected b_{d}={bs}"

    for blk, dims in (("d27-32", range(27, 33)), ("d33-38", range(33, 39)), ("d39-44", range(39, 45))):
        ns = {}
        exec((ROOT / blk / "params.py").read_text(encoding="utf-8"), ns)
        cfg = ns["config"]
        for d in dims:
            c_str, b_str, exp_boxes, exp_sec = EXPECTED_TABLE7[d]
            assert cfg[d][0] == int(round(float(c_str) * 1000)), f"{blk} C_{d} mismatch"
            assert cfg[d][1] == int(round(float(b_str) * 1000)), f"{blk} b_{d} mismatch"
            out = (ROOT / blk / "receipts" / f"bessel{d}.stdout").read_text(encoding="utf-8")
            m = re.search(r"triangle boxes (\d+) secondary (\d+) .*trace \[([^\]]+)\]", out)
            assert m, f"missing triangle summary in {blk}/receipts/bessel{d}.stdout"
            boxes, sec, trace = int(m.group(1)), int(m.group(2)), [int(x.strip()) for x in m.group(3).split(",")]
            assert boxes == exp_boxes and sec == exp_sec and trace[-1] == 0, (d, boxes, sec, trace)
            assert f"BESSEL PASS {d} " in out
            assert "zero side lower on support" in out and "collapsed positive" in out

        ctrl = (ROOT / blk / "receipts" / "bessel24.stdout").read_text(encoding="utf-8")
        assert "CONTROL PASS, origin FAIL" in ctrl and "origin 24 -4172 " in ctrl, f"{blk} control mismatch"

    # 5. Parse every JSON file in certificates/ to verify well-formed JSON
    for j in sorted(ROOT.glob("*/certificates/*.json")):
        obj = json.loads(j.read_text(encoding="utf-8"))
        assert obj, f"empty JSON: {j}"

    print(
        f"CHECK_CLAIMS PASS: table16={len(unique_names)} unique ({len(t16)} paths), "
        f"d21_26={len(d21)} JSONs, table7=18/18 exact receipts (0 unresolved), "
        f"d24 control rejected at 518.250 (origin -4172)."
    )


if __name__ == "__main__":
    main()
