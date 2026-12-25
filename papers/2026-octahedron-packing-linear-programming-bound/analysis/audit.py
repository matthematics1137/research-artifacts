"""Verify the exact file list, hashes and byte-level constraints."""
import sys, hashlib, re
from pathlib import Path
if not __debug__:
    raise RuntimeError("enable assertions")
for target in sys.argv[1:] or [Path(__file__).resolve().parent]:
    root=Path(target)
    names=sorted(p.name for p in root.iterdir())
    assert set(names)==set("summary.md proof.md replay.py audit.py bernstein.cpp torus.cpp coeff.json gauss150.json gauss174.json period2.json period3.json period4.json period5.json period6.json period7.json period8.json receipt.txt stderr.txt SHA256SUMS".split())
    pattern=bytes([119,105,116,110,101,115,115])
    hits=0
    output=b''
    for name in names:
        p=root/name
        assert p.is_file() and not p.is_symlink()
        data=p.read_bytes()
        hits+=name.encode().lower().count(pattern)+data.lower().count(pattern)
        if name!='SHA256SUMS':
            output+=hashlib.sha256(data).hexdigest().encode()+b'  '+name.encode()+b'\n'
        if name.endswith('.md'):
            for path in re.findall(r'\]\(([^)]+)\)',data.decode()):assert path in names
    assert hits==0
    assert output==(root/'SHA256SUMS').read_bytes()
    assert (root/'stderr.txt').stat().st_size==0
    assert (root/'receipt.txt').read_bytes().endswith(b'T193_DONE\n')
    assert b'total rejected 125' in (root/'receipt.txt').read_bytes()
    assert b'certified upper 0.947849951725291' in (root/'receipt.txt').read_bytes()
    receipt=(root/'receipt.txt').read_bytes()
    assert len(re.findall(rb'shift [0-9]+ leaves [0-9]+ depth [0-9]+',receipt))==12
    assert b'fraction closed above 0.9811492142286990621386811' in receipt
    assert b'gain from v10 lower decimal above 0.000049731107943869252501745555664' in receipt
    assert b'gain from full v10 lower rational above 0.0000497311079438692525017455556642549023' in receipt
    assert b'v11 interval 0.947849951725290062242564350911324 0.947849951725290062242564350911325' in receipt
    assert not any(re.search(rb'@[a-z]+@', (root/p).read_bytes()) for p in ['summary.md','proof.md'])
    for n in range(2,9):
        assert ('continuous %dL period, unique L, optimum 18/19'%n).encode() in (root/'receipt.txt').read_bytes()
    assert (root/'summary.md').read_bytes().endswith(b'T193_DONE\n')
    print(root,len(names),'files, manifest exact, links OK, pattern hits',hits)
