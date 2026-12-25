"""Quartic spline hull with a direct check of every sorted product."""
import ctypes as ct
from fractions import Fraction as Q
from itertools import combinations
from math import comb, prod, ceil
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
import park


def controls(knots):
    t = [Q(k,100) for k in [knots[0]]*3+knots+[knots[-1]]*3]
    p = []
    for i in range(len(t)-3):
        a = t[i:i+4]
        u,v,w,r = [sum(map(prod,combinations(a,j)))/comb(4,j) for j in range(1,5)]
        p.append((15000,*(int(15000*x) for x in (u,2*v-1,4*w-3*u,8*r-8*v+1))))
    return p


def coverage(knots,points):
    assert knots == list(range(-100,101,10)) and len(points)==24
    assert all(len(p)==5 and p[0]==15000 and all(type(x) is int for x in p) for p in points)
    # For a subinterval start with its five consecutive controls and
    # perform the four linear interpolation steps at each test point.
    t = [Q(k,100) for k in [knots[0]]*3+knots+[knots[-1]]*3]
    p = [[Q(x,den) for x in tail] for den,*tail in points]
    for j in range(len(knots)-1):
        for a in range(7):
            x=(t[j+3]*(6-a)+t[j+4]*a)/6
            c=p[j:j+5]
            for r in range(4):
                def interpolate(i):
                    left,right=t[j+i+r],t[j+i+4]
                    assert left<=t[j+3]<t[j+4]<=right
                    u=(x-left)/(right-left)
                    assert 0<=u<=1
                    return [(1-u)*b+u*d for b,d in zip(c[i],c[i+1],strict=True)]
                c=[interpolate(i) for i in range(4-r)]
            assert c==[[x,2*x*x-1,x*(4*x*x-3),2*(2*x*x-1)**2-1]]


def keys(n):
    return [(i,j,k,l) for i,j,k,l in park.indices(n,(3,2))
            if k+l<=3 and i+4*j+9*k+16*l<=64]


def prepare(data):
    points=controls(data['knots'])
    coverage(data['knots'],points)
    v=data['b']
    assert v[0]>0 and all(type(b) is int for b in v)
    diag=0
    for b,(i,j,k,l) in zip(v,keys(12),strict=True):
        assert i+4*j+9*k+16*l<16 or b<=0
        diag+=b*comb(12,i)*comb(12-i,j)*comb(12-i-j,k)*comb(12-i-j-k,l)
    ratio=Q(diag,v[0])
    assert 61654<ratio<=98304
    stages=[keys(n) for n in range(13)]
    lengths=[len(stage) for stage in stages]
    maps={}
    for n in range(1,13):
        loc={k:i for i,k in enumerate(stages[n])}
        maps[n]=[tuple(loc.get(q,len(loc)) for q in
                 [(i,j,k,l),(i+1,j,k,l),(i,j+1,k,l),(i,j,k+1,l),(i,j,k,l+1)])
                 for i,j,k,l in stages[n-1]]
        assert all(all(0<=q<=lengths[n] for q in row) for row in maps[n])
    # Uniform, componentwise bounds dominate every prefix, irrespective of order.
    shift=1<<14
    limits=[max(map(abs,col)) for col in zip(*points,strict=True)]
    mag=list(map(abs,v))
    err=[0]*len(v)
    peak=max(mag)
    for n in range(12,0,-1):
        assert max(mag)<2**63 and max(limits)<2**63
        def propagate(bounds):
            col=bounds+[0]
            return [sum(a*col[i] for a,i in zip(limits,row,strict=True)) for row in maps[n]]
        mag,err=propagate(mag),propagate(err)
        assert max(mag)<2**127
        if n>1:
            mag=[(b+shift-1)//shift for b in mag]
            err=[(b+shift-1+shift-1)//shift for b in err]
            peak=max(peak,max(mag))
    assert len(err)==1 and err[0]<2**63
    total=comb(12+len(points)-1,12)
    assert total<2**64 and sum(lengths)+13<2**31 and len(points)<2**31
    report=dict(diagonal=diag,ratio=str(ratio),lower=ceil(ratio),controls=len(points),
                total=total,coefficients=len(v),peak=peak,threshold=err[0])
    return (points,v,lengths,maps,report),report


class Point(ct.Structure):
    _fields_=[(name,ct.c_int64) for name in "uvwxy"]


class Row(ct.Structure):
    _fields_=[(name,ct.c_int32) for name in "abcde"]


def layout():
    for cls,kind,fields in [(Point,ct.c_int64,"uvwxy"),(Row,ct.c_int32,"abcde")]:
        assert cls._fields_==[(x,kind) for x in fields]
        assert ct.sizeof(cls)==5*ct.sizeof(kind)
        assert [getattr(cls,x).offset for x in fields]==[k*ct.sizeof(kind) for k in range(5)]


def verify(points,v,lengths,maps,report,*,edit=None):
    # The compiler runs synchronously, before the single-threaded traversal.
    layout()
    source=Path(__file__).resolve().with_name("contract.c")
    with TemporaryDirectory() as tmp:
        lib=Path(tmp)/"kernel.so"
        if edit is not None:
            payload=edit(source.read_text())
            source=Path(tmp)/"copy.c"
            source.write_text(payload)
        flags=["-fsanitize=undefined,signed-integer-overflow","-fno-sanitize-recover=all"]
        subprocess.run(["cc","-std=c11","-O3","-fPIC","-shared",*flags,
                        str(source),"-o",str(lib)],check=True)
        f=ct.CDLL(str(lib)).contract
        i,s=ct.c_int32,ct.c_int64
        f.argtypes=(ct.c_int,ct.POINTER(Point),ct.POINTER(i),ct.POINTER(Row),ct.POINTER(s),s)
        f.restype=ct.c_uint64
        def pack(kind,items):
            return (kind*len(items))(*items)
        table=[Row(*row) for n in range(1,13) for row in maps[n]]
        buffer=[0]*(sum(lengths[:-1])+12)+v+[0]
        count=f(len(points),pack(Point,[Point(*p) for p in points]),pack(i,lengths),
                pack(Row,table),pack(s,buffer),report["threshold"])
    assert count==report["total"],("products",count,report["total"])
    return count

