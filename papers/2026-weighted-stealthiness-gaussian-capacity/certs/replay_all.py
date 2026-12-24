"""Sequential Linux replay. Redirect stdout to receipt.txt and stderr separately."""
import os
import sys
import resource
import tempfile
import time
import hashlib
from pathlib import Path
from importlib.metadata import version
from shlex import join
if not __debug__ or os.getenv("PYTHONOPTIMIZE"):
    raise RuntimeError("Enable Python assertions")
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root/'marked17'))
from endpoints import dims
from replay import verify
keys=['OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','MKL_NUM_THREADS','NUMEXPR_NUM_THREADS']
os.environ.update(dict.fromkeys(keys,'1'))
peaks=[]

def run(folder,*args):
    command=['python3','-B','-u',*args]
    print('\n(cd',folder,'&&',join(command)+')',flush=True)
    start=time.monotonic()
    with tempfile.TemporaryFile(dir=root) as out:
        pid=os.fork()
        if pid==0:
            os.chdir(root/folder)
            os.dup2(out.fileno(),1)
            os.execv(sys.executable, command)
        _,status,usage=os.wait4(pid,0)
        out.seek(0)
        data=out.read().decode()
    print(data,end='')
    rc=os.waitstatus_to_exitcode(status)
    peaks.append(usage.ru_maxrss)
    print(f'child elapsed={time.monotonic()-start:.3f}s peak_RSS_KiB={peaks[-1]} RC={rc}',flush=True)
    assert rc == 0 and peaks[-1] < 500000
    return data

if __name__=='__main__':
    start=time.monotonic()
    print(' '.join(k+'=1' for k in keys),'python3 -B -u replay_all.py >receipt.txt 2>stderr.txt')
    print('Python',sys.version.split()[0])
    for name in ('numpy','scipy','mpmath'):
        print(name,version(name))
    for d in dims:
        for kind in ('cert','dual'):
            file=Path('marked17')/f'{kind}{d}.txt'
            print(hashlib.sha256((root/file).read_bytes()).hexdigest(),file)
    verify(run)
    run('stability','stability.py')
    for script in ('constants','period'):
        run('signed_period',script+'.py')
    for script in ('fixed_check','replay','pearson','rotation'):
        run('macro_fixed_p',script+'.py')
    parent=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    assert parent + max(peaks) < 500000
    print('parent peak KiB',parent,'largest child peak KiB',max(peaks))
    print(f'elapsed={time.monotonic()-start:.3f}s RC=0')
