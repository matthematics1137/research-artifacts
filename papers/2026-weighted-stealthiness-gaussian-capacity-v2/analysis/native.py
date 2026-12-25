"""Serialize the checked arrays and require a complete native traversal."""
from array import array
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
import sys

def compile_cover(exe):
    src=Path(__file__).with_name('cover.cpp')
    subprocess.run(['g++','-O3','-DNDEBUG','-std=c++20',
                    '-fsanitize=signed-integer-overflow','-fno-sanitize-recover=all',
                    str(src),'-o',str(exe)],check=True)

def certify(tables,d,upper,lower):
    if not __debug__:
        raise RuntimeError("Python checks required")
    with TemporaryDirectory() as td:
        name=Path(td)/'table'
        exe=Path(td)/'cover'
        if len(sys.argv)>2:
            if len(sys.argv)!=4 or sys.argv[2]!='--trust-local-build':
                raise ValueError("external executable requires --trust-local-build PATH")
            exe=Path(sys.argv[3]).resolve()
        else:
            compile_cover(exe)
        with name.open('wb') as f:
            def put(v):
                items=array('q',v)
                if items.itemsize!=8:
                    raise RuntimeError("64-bit table required")
                items.tofile(f)
            tables(put)
        with name.open('rb') as f:
            child=subprocess.run([exe],stdin=f,stdout=subprocess.PIPE)
        output=child.stdout.decode('ascii')
        print(output,end='',flush=True)
        child.check_returncode()
        label,opened,total,tested=output.splitlines()[-1].split()
        if (label,total)!=("unresolved","total"):
            raise ValueError("missing cover counters")
        count,unresolved=int(tested),int(opened)
        if unresolved or count<=0:
            raise ValueError("incomplete triangle cover")
        print("PASS",d,upper,lower,lower-upper,count,unresolved,flush=True)

