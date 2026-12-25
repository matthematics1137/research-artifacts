"""Verify the complete package, then compare transcripts from an isolated copy."""
import argparse
import os
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parent
MANIFEST = 'SHA256SUMS'

def check_files():
    items = sorted(ROOT.iterdir())
    if any(p.is_symlink() or not p.is_file() for p in items):
        raise RuntimeError('expected a flat directory of regular files')
    lines = (ROOT/MANIFEST).read_text('ascii').splitlines()
    files = [p.name for p in items if p.name != MANIFEST]
    if [s[66:] for s in lines] != files or any(s[64:66] != '  ' for s in lines):
        raise RuntimeError('manifest must cover each other file exactly once in name order')
    subprocess.run(['sha256sum','--strict','-c',MANIFEST],cwd=ROOT,check=True)
    token = bytes((119,105,116,110,101,115,115))
    hits = sum((p.name.encode().lower().count(token) + p.read_bytes().lower().count(token))
               for p in items)
    print('scan files',len(items),'pattern hits',hits,flush=True)
    if hits:
        raise RuntimeError('package scan failed')
    if (ROOT/'stderr.txt').stat().st_size:
        raise RuntimeError('expected empty stderr.txt')
    return files

def compare(files):
    env = os.environ.copy()
    for key in ('OMP','OPENBLAS','MKL','NUMEXPR','BLIS'):
        env[key+'_NUM_THREADS'] = '1'
    env['PYTHONDONTWRITEBYTECODE'] = '1'
    with TemporaryDirectory() as td:
        dest = Path(td)
        for name in files:
            if name not in ('replay.log','stderr.txt','mutation.log','receipt.log'):
                shutil.copyfile(ROOT/name,dest/name)
        def run(name,out):
            p=subprocess.run([sys.executable,'-B','-u',name],cwd=td,env=env,
                             stdout=out,stderr=subprocess.PIPE)
            if p.returncode or p.stderr:
                sys.stderr.buffer.write(p.stderr)
                raise RuntimeError(f'{name} failed with RC {p.returncode}')
        run('timing.py',None)
        with (dest/'mutation.log').open('wb') as f:
            run('mutation.py',f)
        for name in ('replay.log','stderr.txt','mutation.log'):
            if (dest/name).read_bytes()!=(ROOT/name).read_bytes():
                raise RuntimeError(f'different transcript in {name}')
            print('byte match',name)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--files-only',action='store_true',
                        help='check the manifest and byte scan only')
    args=parser.parse_args()
    files=check_files()
    if not args.files_only:
        compare(files)
