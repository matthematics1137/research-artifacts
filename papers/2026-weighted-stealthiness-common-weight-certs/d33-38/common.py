"""Portable exact coefficient records. Fresh discovery is the default."""
import json
from pathlib import Path
import sys
from fractions import Fraction

if not __debug__:
    raise RuntimeError('assertions required')
root=Path(__file__).resolve().parent/'certificates'
root.mkdir(exist_ok=True)
reuse='--replay' in sys.argv
def save(name,d,record):
    if not reuse:
        (root/f'{name}{d}.json').write_text(json.dumps(record,default=str,indent=1)+'\n')

def load(name,d):
    return json.loads((root/f'{name}{d}.json').read_text())
