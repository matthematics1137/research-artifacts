"""Replay all seventeen rows in sequence. Elapsed time stays outside the transcript."""
import hashlib
from fractions import Fraction as F
import os
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
import sys

if not __debug__:
    raise RuntimeError("Python checks must be enabled")
sys.dont_write_bytecode = True
os.chdir(Path(__file__).resolve().parent)
for key in ("OMP", "OPENBLAS", "MKL", "NUMEXPR", "BLIS"):
    os.environ[key + "_NUM_THREADS"] = "1"
os.environ["PYTHONDONTWRITEBYTECODE"] = "1"
from endpoints import checks, dims, lower, old, prior_lower, scale
from native import compile_cover


def run(name, d, *args):
    cmd = [sys.executable, "-B", "-u", name + ".py", str(d), *map(str,args)]
    proc = subprocess.run(cmd, capture_output=True)
    transcript = proc.stdout.decode()
    print(transcript, end="")
    print(name, d, "RC", proc.returncode, "stderr_bytes", len(proc.stderr), flush=True)
    if proc.stderr:
        sys.stderr.buffer.write(proc.stderr)
    if proc.returncode or proc.stderr:
        raise RuntimeError(f"check failed for {name} {d}")
    return transcript.splitlines()


def integers(filename):
    return [list(map(int, line.split())) for line in Path(filename).read_text().splitlines()]


def check_cover(d, output):
    label, *fields = output[-1].split()
    assert label == "PASS"
    dim, upper, lp, gap, nodes, unresolved = map(int, fields)
    assert dim == d and lp == lower[d] and 0 < upper < scale(d)
    assert gap == lp - upper > 0
    if d in old:
        assert lp == prior_lower[d]
        if d == 3:
            assert upper < 75900000000 < old[d]
        elif d == 50:
            assert upper < old[d] and gap >= 30
        else:
            assert upper == old[d]
    if d in checks:
        end, index, pad, p3, inc = checks[d]
        assert f"scalar endgrid {end} max_y_tri_index {index}" in output
        guards = [line.split() for line in output if line.startswith("guards ")]
        assert len(guards) == 1
        g = guards[0]
        assert g[0:3] == ["guards", str(d), "angle"] and g[4]=="pad"
        assert g[9::2] == ["P3","displacement","MVT","increment"] and len(g)==17
        x = F(g[3])
        assert x == F(-32767999999999,32768000000000)
        curve = -(-10**12 // (8 * 4000**2 * (d+2)**2))
        assert list(map(int, g[5:9])) == [curve, 1, 1, curve+2] and pad == curve+2
        assert int(g[10]) == p3 and F(g[12]) == x+1 == F(1,32000**3)
        B = 10**(9 if d==54 else 8)
        assert F(g[14]) == F(B*p3,32000**5)
        assert int(g[16]) == inc == int(F(g[14])*32000**2)+2
    assert output[-2] == f"unresolved {unresolved} total {nodes}"
    levels = []
    for line in output:
        if line.startswith("width "):
            fields = line.split()
            assert fields[::2] == ["width", "tested", "split_or_open"]
            width, tested, split = map(int, fields[1::2])
            assert 0 <= split <= tested
            if levels:
                assert tested <= 8 * levels[-1][-1]
            levels.append([d, width, tested, split])
    assert [row[1] for row in levels] == [1 << i for i in range(10 if d>7 else 9, -1, -1)]
    assert levels[-1][-1] == unresolved == 0
    assert sum(row[2] for row in levels) == nodes > 0
    if d in old:
        print("scale", scale(d), "gains", d, "upper reduction", old[d]-upper, "LP increase", lp-prior_lower[d])
    return [d, upper, lp, gap, nodes, unresolved], levels


files = [Path("cover.cpp"), Path("expected.txt"), Path("levels.txt")]
for pattern in ("*.py", "cert*.txt", "dual*.txt"):
    files.extend(Path(".").glob(pattern))
for file in sorted(files):
    print("SHA256", file, hashlib.sha256(file.read_bytes()).hexdigest())
print("OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1 BLIS_NUM_THREADS=1", flush=True)
expected = integers("expected.txt")
tree = integers("levels.txt")
assert len(expected) == len(dims) and len(tree) == sum(10 if d<=7 else 11 for d in dims)
rows, widths = [], []
with TemporaryDirectory() as td:
    exe = Path(td) / 'cover'
    compile_cover(exe)
    print("cover.cpp -O3 -DNDEBUG -std=c++20 -fsanitize=signed-integer-overflow -fno-sanitize-recover=all", flush=True)
    for index in [*range(1,len(dims)),0]:
        d=dims[index]
        dual = run("dual_high" if d>7 else "dual3" if d==3 else "dual",d)
        if d == 3:
            assert dual[0] == "dual dimension 3" and dual[-1] == "PASSED = True"
        row, levels = check_cover(d, run("boxes_high" if d>7 else "boxes", d, "--trust-local-build", exe))
        rows.append(row)
        widths.extend(levels)
        assert row == expected[index] and levels == [r for r in tree if r[0]==d]
rows.sort(key=lambda r:r[0])
widths.sort(key=lambda r:r[0])
assert rows==expected and widths==tree
print("d U L gap triangle_nodes unresolved scale")
for row in rows:
    print(*row,scale(row[0]))
print("PASS total triangle nodes", sum(r[-2] for r in rows),
      "unresolved", sum(r[-1] for r in rows), "RC=0 stderr_bytes=0")

