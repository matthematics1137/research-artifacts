"""Build a portable archive with a manifest for every included file."""
from zipfile import ZipFile,ZIP_DEFLATED
from hashlib import sha256
from common import root
from params import settings
base=root.parent
def key(p):return str(p.relative_to(base))
files=sorted([p for p in base.iterdir() if p.suffix in ('.py','.sh','.md','.c')]+
             [p for folder in ('receipts','replayed','grids','certificates')
              for p in (base/folder).iterdir() if p.is_file()])
assert len(list(root.glob('*.json')))==1+3*len(settings)
manifest=base/'SHA256SUMS'
manifest.write_text(''.join(f'{sha256(p.read_bytes()).hexdigest()}  {key(p)}\n' for p in files))
with ZipFile(base/'t79.zip','w',compression=ZIP_DEFLATED) as z:
    for p in files+[manifest]:
        z.write(p,key(p))
with ZipFile(base/'t79.zip') as z:
    assert z.testzip() is None
    for p in files+[manifest]:
        assert z.read(key(p))==p.read_bytes()
print('verified',len(files)+1,'files',sha256((base/'t79.zip').read_bytes()).hexdigest())
