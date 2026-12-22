"""Replay script for COMPLEX22 Lean 4.24.0 + Mathlib v4.24.0 pilot.

Run with Lean 4.24.0 on PATH, supplying the pinned mathlib4 checkout directory:
    python3 -B replay.py /path/to/mathlib4
"""
from datetime import datetime, timezone
from hashlib import sha256
from pathlib import Path
import json, os, re, shutil, subprocess, sys, tempfile

LEAN = '797c613eb9b6d4ec95db23e3e00af9ac6657f24b'
MATHLIB = 'f897ebcf72cd16f89ab4577d0c826cd14afaafc7'
FILES = ['Certificate', 'Peak2D', 'Rank2D']
AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}
src = Path(__file__).resolve().parent
lib = Path(sys.argv[1]).resolve(strict=True)
env = dict(os.environ, LEAN_NUM_THREADS='2')
env.pop('LEAN_PATH', None)


def require(ok, msg):
    if not ok:
        raise RuntimeError(msg)


def read(cwd, *args):
    return subprocess.check_output(args, cwd=cwd, env=env, text=True).strip()


def checkout(path, pin):
    require(read(path, 'git', 'rev-parse', 'HEAD') == pin, 'revision mismatch ' + path.name)
    require(not read(path, 'git', 'status', '--porcelain', '--untracked-files=no'), 'modified ' + path.name)
    print(path.name, pin)


def compile_lean(folder, name, control=False):
    p = subprocess.run(['lean', '-j2', '-o', name + '.olean', name + '.lean'], text=True,
                       cwd=folder, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if control:
        require(p.returncode != 0 and 'unsolved goals' in p.stdout and 'False' in p.stdout,
                'unexpected negative control response ' + p.stdout[:400])
        print('REJECTED as expected', name, p.stdout.strip())
    else:
        require(p.returncode == 0 and not re.search(r'(warning|error):', p.stdout), p.stdout[:2000])
    return p.stdout


print('Start UTC', datetime.now(timezone.utc).isoformat())
require(read(lib, 'lean', '-g') == LEAN, 'wrong compiler')
print(read(lib, 'lean', '--version'), LEAN)
checkout(lib, MATHLIB)
for pkg in json.loads((lib / 'lake-manifest.json').read_text())['packages']:
    checkout(lib / '.lake' / 'packages' / pkg['name'], pkg['rev'])
search = read(lib, 'lake', 'env', 'printenv', 'LEAN_PATH')
paths = [str((lib / x).resolve()) for x in search.split(os.pathsep) if x]
print('Trusted dependencies from the prepared Lean and mathlib builds. Fresh project output.')
with tempfile.TemporaryDirectory(prefix='complex22-proof-') as tmp:
    work = Path(tmp)
    require(read(work, 'lean', '-g') == LEAN, 'wrong compiler in temporary directory')
    (work / 'lean-toolchain').write_text((lib / 'lean-toolchain').read_text())
    env['LEAN_PATH'] = os.pathsep.join([tmp] + paths)
    names = []
    for name in FILES:
        source = name + '.lean'
        shutil.copyfile(src / source, work / source)
        body = (work / source).read_text()
        require(not re.search(r'\b(sorry|admit|unsafe|native_decide|axiom)\b', body), 'forbidden form in ' + source)
        names.extend(re.findall(r'^theorem\s+(\w+)', body, re.M))
        compile_lean(work, name)
        print('OK', source, sha256((work / source).read_bytes()).hexdigest())
    require(len(names) > 0 and len(names) == len(set(names)), 'duplicate or empty theorem list')
    imports = ''.join('import ' + f + '\n' for f in FILES)
    (work / 'Audit.lean').write_text(imports + ''.join(
        '#print axioms Complex22Check.' + n + '\n' for n in names))
    out = compile_lean(work, 'Audit')
    seen = set()
    for name, axioms in re.findall(
        r"'Complex22Check\.(\w+)' (?:depends on axioms:\s*\[([^\]]*)\]|does not depend on any axioms)", out
    ):
        require(name not in seen and {s.strip() for s in axioms.split(',') if s.strip()} <= AXIOMS, 'check ' + name)
        seen.add(name)
    require(seen == set(names), 'missing axiom evidence ' + str(set(names) - seen) + ' ' + out[:300])
    print(out.rstrip())
    print('Audited', len(names), 'named theorems. Allowed subset of', ', '.join(sorted(AXIOMS)))
    pos = imports + 'example : (0:ℝ) < 1 := by norm_num\n'
    (work / 'Calibration.lean').write_text(pos)
    compile_lean(work, 'Calibration')
    print('ACCEPTED calibration 0 < 1')
    (work / 'Negative.lean').write_text(pos.replace('<', '>'))
    compile_lean(work, 'Negative', True)
    print('OK. Pilot theorems verified unconditionally; paper-level open nodes tracked in lemma-dag.json.')
print('Finish UTC', datetime.now(timezone.utc).isoformat())
