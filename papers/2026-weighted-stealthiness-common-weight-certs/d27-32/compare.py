from common import root
from pathlib import Path
from decimal import Decimal
from fractions import Fraction
from params import config
import json
count=0
for d in config:
    for family in (['bessel'] if d==24 else ['primal','dual','bessel']):
        name=f'{family}{d}'
        data=json.loads((root/(name+'.json')).read_text())
        assert len(data)==2
        full=Path('receipts',name+'.stdout').read_text()
        replay=Path('replayed',name+'.stdout').read_text()
        assert replay and full.endswith(replay)
        print('identical proof output',name)
        count+=1
assert count==19
for folder in ['receipts','replayed']:
    lines=Path(folder,'summary.stdout').read_text().splitlines()[1:7]
    entries=[s.split(' | ') for s in lines]
    assert len(entries)==6 and all(len(row)==9 for row in entries)
    print(folder,'boxes',sum(int(row[6]) for row in entries),
          'wall s excluding control',sum(Decimal(row[7]) for row in entries),
          'max KiB',max(int(row[8]) for row in entries))
