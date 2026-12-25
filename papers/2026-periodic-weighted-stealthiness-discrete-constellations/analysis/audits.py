"""Structural checks, independent of the manifest."""
import inspect
import re
from pathlib import Path
import spline

ROOT=Path(__file__).resolve().parent
TAGS="V1 V2 V3 V4 V5 V6 G G2 G3 G4 G5 G6 P1 P2 P3 P4 1 2 3 4 W4 5 6 7 8 9 10 11 12 13 C1 C2 C3 C4 C5".split()


def documents(paper,guide,summary):
    tags=re.findall(r"\\tag\{([^}]+)\}",paper)
    assert tags==TAGS and len(tags)==len(set(tags))==35
    assert paper.count(r"\tag")==len(tags)
    assert "all four nine-dimensional polynomial files" in paper
    assert "at most two nonzero inner products $"+r"\langle u_k,h_i\rangle$" in paper
    assert r"since $d\le1$ and $D<2$" in paper
    anchor="#twelve-dimensions-and-a-seventh-degree-polynomial"
    assert anchor in paper[paper.index("**Theorem 2.**"):paper.index("### Interior frequencies")]
    assert paper.count("### Twelve dimensions and a seventh-degree polynomial")==1
    assert guide.count("Two dimension-eleven obstructions")==1
    parts=re.split(r"(?<=\.)\s+",guide)
    assert len(parts)==len(set(parts))
    assert summary.rstrip().endswith("T194_DONE")
    for doc in [paper,guide,summary]:
        assert "paperC_v7.md" not in doc
        for ref in re.findall(r"\]\(([^)]+)\)",doc):
            path,_,fragment=ref.partition("#")
            assert not path or ("/" not in path and (ROOT/path).is_file())
            if fragment:
                target=paper if not path or path=="paperC_v8.md" else (ROOT/path).read_text()
                anchors=[re.sub(r"[^\w -]","",line.lstrip("# ").lower()).replace(" ","-")
                         for line in target.splitlines() if line.startswith("#")]
                assert anchors.count(fragment)==1,fragment
    return len(tags)


def source(c,py,run):
    assert 'struct row {\n    int32_t a,b,c,d,e;' in c
    assert 'struct point {\n    small u,v,w,x,y;' in c
    assert '_Static_assert((((wide)-16385)>>14)==-2' in c
    assert '(((wide)-1)>>14)==-1' in c and '(((wide)16384)>>14)==1' in c
    assert 'out[i]=(small)(t>>14);' in c
    assert 'shift=1<<14' in py
    assert 'ct.POINTER(Point),ct.POINTER(i),ct.POINTER(Row)' in py
    assert 'pack(Point,[Point(*p) for p in points])' in py and 'pack(Row,table)' in py
    assert 'ubsan' not in py and 'ubsan=' not in run
    assert 'ubsan' not in inspect.signature(spline.verify).parameters
    assert 'flags=["-fsanitize=undefined,signed-integer-overflow","-fno-sanitize-recover=all"]' in py
    assert '"-shared",*flags' in py
    spline.layout()


def bundle():
    source(*[(ROOT/k).read_text() for k in ("contract.c","spline.py","ubsan.py")])
    return documents(*[(ROOT/k).read_text() for k in ("paperC_v8.md","proof.md","summary.md")])
