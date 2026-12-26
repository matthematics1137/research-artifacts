from common import root
from pathlib import Path
from decimal import Decimal
from fractions import Fraction
from params import config,settings
import json
count=0
for d in [24,*settings]:
    for family in (['bessel'] if d==24 else ['primal','dual','bessel']):
        name=f'{family}{d}'
        data=json.loads((root/(name+'.json')).read_text())
        assert len(data)==2
        full=Path('receipts',name+'.stdout').read_text()
        replay=Path('replayed',name+'.stdout').read_text()
        assert replay and full.endswith(replay)
        print('identical proof output',name)
        count+=1
assert count==1+3*len(settings)
for folder in ['receipts','replayed']:
    lines=Path(folder,'summary.stdout').read_text().splitlines()[1:1+len(settings)]
    entries=[s.split(' | ') for s in lines]
    assert len(entries)==len(settings) and all(len(row)==9 for row in entries)
    print(folder,'boxes',sum(int(row[6]) for row in entries),
          'wall s excluding control',sum(Decimal(row[7]) for row in entries),
          'max KiB',max(int(row[8]) for row in entries))
assert Path('receipts/bounds.stdout').read_bytes()==Path('replayed/bounds.stdout').read_bytes()
assert Path('receipts/points.stdout').read_bytes()==Path('replayed/points.stdout').read_bytes()
for folder in ['receipts','replayed']:
    assert all(p.stat().st_size==0 for p in Path(folder).glob('*.stderr'))
    assert len(list(Path(folder).glob('*.time')))>=count+4
    print(folder,"secondary",sum(int(s.split()[4]) for p in Path(folder).glob('bessel*.stdout') for s in p.read_text().splitlines() if s.startswith("triangle boxes")))
    print(folder,"points",sum(int(s.split()[3]) for s in Path(folder,'points.stdout').read_text().splitlines() if s.startswith("POINTS PASS")))
    totals=[0]*10
    for d in settings:
        def fields(name,prefix):
            text=Path(folder,f"{name}{d}.stdout").read_text().splitlines()
            line,=[s for s in text if s.startswith(prefix)]
            return line.split()
        primal=fields('primal','PRIMAL PASS')
        radial=fields('bessel','origin ')
        dual=fields('dual','DUAL PASS')
        compact=fields('dual','compact leaves')
        trace=fields('bessel','triangle boxes ')
        assert trace[-1]=='0]'
        row=primal[3:5]+radial[4:6]+dual[4:6]+compact[4:6]+[compact[-1],trace[2]]
        assert len(row)==len(totals)
        totals=[a+int(b) for a,b in zip(totals,row)]
    print(folder,"primal leaves, radial leaves, spatial and frequency entries, G and S leaves, S nodes, boxes",*totals)
    for timing in Path(folder).glob('*.time'):
        if timing.stem=="comparison": continue
        assert int(timing.read_text().split()[2])<750000
