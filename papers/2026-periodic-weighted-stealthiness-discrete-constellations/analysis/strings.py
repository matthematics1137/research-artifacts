"""Independent C++20 check of the relative signs and the cell counts."""
from pathlib import Path
from tempfile import TemporaryDirectory
from math import comb
import subprocess


def verify(edit=None):
    source=Path(__file__).resolve().with_name("strings.cpp")
    with TemporaryDirectory() as tmp:
        if edit is not None:
            payload=edit(source.read_text())
            source=Path(tmp)/"probe.cpp"
            source.write_text(payload)
        binary=Path(tmp)/"cases"
        flags=["-fsanitize=undefined,signed-integer-overflow","-fno-sanitize-recover=all"]
        subprocess.run(["c++","-std=c++20","-O2",*flags,str(source),"-o",str(binary)],check=True)
        p=subprocess.run([str(binary)],stdout=subprocess.PIPE,stderr=subprocess.PIPE)
        if p.stderr:
            raise RuntimeError(p.stderr.decode())
        assert p.returncode==0,("cell traversal",p.returncode)
        result=list(map(int,p.stdout.split()))
    assert result[:3]==[comb(6,i)*64**2 for i in (1,2,3)]
    # For a distant triple the six positions have three difference
    # patterns twice each. Fix the first target and divide by 3!.
    far=64*comb(6,2)*comb(4,2)//6
    assert result[3:]==[comb(64,3)-far,far,256*far]
    return dict(signs=result[:3],near=result[3],far=far,checks=result[5])
