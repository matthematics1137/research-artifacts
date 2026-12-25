"""Run boundary probes without instrumentation and exercise a full native table."""
from array import array
from itertools import combinations_with_replacement, product
from pathlib import Path
from struct import pack
import subprocess
import sys
from tempfile import TemporaryDirectory

from native import compile_cover

HERE = Path(__file__).resolve().parent
HI, S = 2**63 - 1, 2**34
LO = -HI-1
RANGE = 'integer exceeds signed 64 bit range'
INDEX = 'integer exceeds index range'
PROBE = r'''
#define main cover_main
#include "cover.cpp"
#undef main
int main() try {
 I op=read1(),a=read1(),b=read1(),c=read1();
 I v=0;
 switch(op){
  case 0: v=add64(a,b);break;
  case 1: v=sub64(a,b);break;
  case 2: v=B(a).mag();break;
  case 3: v=(B(a)+B(b)).h;break;
  case 4: v=(B(a)-B(b)).l;break;
  case 5: v=(B(a)*B(b)).l;break;
  case 6: v=(B(a)/B(b)).h;break;
  case 7: v=fl(H(a)*S+b,c);break;
  case 8: v=ce(H(a)*S+b,c);break;
  case 9: v=as_int(H(a)+b);break;
  case 10:
   profiles=2;
   read_angular();
   v=angularBasis.at(0).a[0][0].h;
   break;
  case 11: v=narrow(face_loss({B(a),B(c),B(b)},c));break;
  case 12:
   for(I i=0;i<a;i++){
    I op2=read1(),l=read1(),h=read1(),u=read1(),w=read1();
    try {
     B r=op2==5?B(l,h)*B(u,w):B(l,h)/B(u,w);
     printf("%ld %ld\n",long(r.l),long(r.h));
    } catch(Failure e){puts(e.msg);}
   }
   return 0;
  case 13: {
   local::Ball f(a,b);
   local::Arg x{B(c)};
   v=local::madd(f,x,local::Ball()).e;
   break;
  }
  case 14:
   profiles=12;
   angularBasis.resize(31);
   local::init();
   break;
  default: fail("unknown probe");
 }
 printf("%ld\n",long(v));
 return 0;
} catch(Failure e){
 puts(e.msg);
 return 1;
}
'''
NAMES = ('add64','sub64','mag','interval+','interval-','*','/','fl','ce',
         'as_int','read_angular','triangle-face','corners','local-radius','angular-grid')

def probes(exe):
    def check(op,a,b,c,want,extra=()):
        args=(op,a,b,c,*extra)
        p=subprocess.run([exe],input=pack('='+'q'*len(args),*args),capture_output=True)
        status=int(isinstance(want,str))
        if (p.returncode,p.stdout,p.stderr)!=(status,f'{want}\n'.encode(),b''):
            raise RuntimeError((NAMES[op],args,want,p))
        print('PASS',NAMES[op],a,b,c,'RC',status,want)
    for op,sign in ((0,1),(1,-1),(3,1),(4,-1)):
        check(op,HI,sign,0,RANGE)
        check(op,-HI,-sign,0,RANGE)     # exactly INT64_MIN
        check(op,-HI,-2*sign,0,RANGE)
        check(op,HI-1,sign,0,HI)
        check(op,1-HI,-sign,0,-HI)
    check(2,LO,0,0,RANGE)
    check(2,-HI,0,0,HI)
    for op,b in ((5,S+1),(6,S-1)):
        for a in (-HI,HI):
            check(op,a,b,0,RANGE)
            check(op,a,S,0,a)
    check(5,-1,1,0,-1)
    check(6,1,S+1,0,1)
    check(6,1,0,0,'nonpositive interval divisor')
    for op in (7,8):
        for a in (-HI,HI):
            check(op,a,0,S,a)
            check(op,a,0,S-1,RANGE)
        check(op,1,0,0,'nonpositive divisor')
        check(op,0,-1,3,-1 if op==7 else 0)
        check(op,0,1,3,0 if op==7 else 1)
        check(op,0,-1,S,-1 if op==7 else 0)
    check(7,-HI,-1,S,RANGE)
    check(8,HI,1,S,RANGE)
    check(7,HI,1,S,HI)
    check(8,-HI,-1,S,-HI)
    for a,s in ((2**31-1,1),(-2**31,-1)):
        check(9,a,0,0,a)
        check(9,a,s,0,INDEX)
    for a,want in ((HI,RANGE),(LO,RANGE),(HI-1,HI),(-HI,1-HI)):
        check(10,a,0,0,want,[4]+[0,a,0,0]*5)
    check(10,0,0,0,'bad angular degree',[31])
    check(10,0,0,0,'angular loss',[4,S+1])
    check(11,-HI,-1,1,RANGE)
    check(11,1,HI,1,RANGE)
    check(11,1-HI,-1,1,HI)
    check(11,1,HI-1,1,HI)
    check(11,-3,4,2,11)
    # A negative fractional center product can require a second radius unit.
    for m,e,x in [(-1,2,1),(3,1,-1),(HI,HI,S//2),(-HI,23,-S//2),(1,0,0)]:
        err=(m*x%S+e*abs(x))//S+1
        assert all(abs((m+i)*x-S*(m*x//S))<=S*err for i in (e,-e))
        check(13,m,e,x,err)
    check(14,0,0,0,"angle mesh",[2,-1032,1032])
    check(14,0,0,0,"angle endpoints",[2,-1000,-999])
    grid=list(range(-1032,1033,16))
    check(14,0,0,0,"basis coefficient",[len(grid),*grid,2**58+1,*([0]*495)])

def corners(exe):
    # Compute all extrema independently with unbounded integers.
    nodes=(-HI,1-HI,-S-1,-S,1-S,-1,0,1,S-1,S,S+1,HI-1,HI)
    intervals=list(combinations_with_replacement(nodes,2))
    for op in (5,6):
        args=array('q',[12,len(intervals)**2,0,0])
        expected=[]
        for x,y in product(intervals,repeat=2):
            args.extend((op,*x,*y))
            if op==6 and y[0]<=0:
                expected.append('nonpositive interval divisor')
                continue
            terms=[(a*b,S) if op==5 else (a*S,b) for a,b in product(x,y)]
            l=min(a//b for a,b in terms)
            h=max(-((-a)//b) for a,b in terms)
            expected.append(f'{l} {h}' if -HI<=l<=h<=HI else RANGE)
        p=subprocess.run([exe],input=args.tobytes(),capture_output=True)
        if p.returncode or p.stderr or p.stdout.decode().splitlines()!=expected:
            raise RuntimeError(f'corner check failed for {NAMES[op]}')
        print('PASS interval',NAMES[op],'four-corner cases',len(expected),
              'range rejections',expected.count(RANGE))

def perturb(exe,d):
    # Synthetic scalar input on the selected mesh. All three multipliers
    # initially equal one. Each can pay for a zonal value of one quarter.
    unit,grid,N,D=10**8,12800,4000,32000
    mid,rad={50:702,51:713,52:725,53:736,54:747}[d]*128,35*128
    end=2*(mid+rad)+grid//10
    header=[unit,grid,mid,rad,end,N,D,mid-9*128,mid+17*128,10**12,unit]
    tab=array('q',header)
    tab.extend(array('q',[unit])*(2*end))
    tab.extend(max(0,rad**2-(i-mid)**2)**2*unit//rad**4 for i in range(end+1))
    tab.extend(80 if i<grid else 100 for i in range(end))
    tab.extend(array('q',[-10**10])*(144*N+1))
    tab.extend(array('q',[unit//4])*(2*D+1))
    for changed in (False,True):
        if changed:
            # Preserve continuity at every knot, including the two changed ones.
            for i in (mid,mid+1):
                tab[len(header)+i]=tab[len(header)+end+i-1]=0
        p=subprocess.run([exe],input=tab.tobytes(),capture_output=True)
        lines=p.stdout.decode('ascii').splitlines()
        label,n,total,count=lines[-1].split()
        if (p.stderr or p.returncode!=int(changed) or (label,total)!=('unresolved','total')
                or (int(n)>0)!=changed or int(count)<=0
                or lines[-2].split()[-1]!=n):
            raise RuntimeError((changed,p))
        print('PASS scalar table',d, 'perturbed' if changed else 'control',
              lines[-1], 'RC',p.returncode,'stderr_bytes',len(p.stderr))

def cli():
    good = None
    for args in ((), ("3",), ("4",), ("03",), ("3","3"), ("",)):
        p = subprocess.run([sys.executable, "-B", "dual3.py", *args],
                           cwd=HERE, capture_output=True)
        if args in ((), ("3",)):
            assert p.returncode == 0 and not p.stderr
            assert p.stdout.startswith(b"dual dimension 3\n") and p.stdout.endswith(b"PASSED = True\n")
            if good is not None:
                assert good == p.stdout
            good = p.stdout
        else:
            assert p.returncode == 1 and p.stderr == b"usage: dual3.py [3]\n" and not p.stdout
        print("PASS dual3",repr(args),"RC",p.returncode)

def guard_mutations(d):
    # Use the actual angular input, with the common normalization removed.
    from ast import literal_eval
    from fractions import Fraction as F
    from endpoints import checks
    spec,data=literal_eval((HERE/f"cert{d}.txt").read_text())
    p=[F(a) for a in data[spec[-2]+1:]]
    scaleZ=(sum(p)*10**8//p[0]+1)//(2*10**12)+1
    program=(HERE/"boxes_high.py").read_text()
    program=program[program.index("N=4000"):program.index("kernel_pad,aux,increment=constants")]
    def check(code):
        scope=dict(d=d,F=F,checks=checks)
        exec(compile(code,"boxes_high.py","exec"),scope)
        # The auxiliary polynomial value is unused in the guard equalities.
        pad,aux,inc=scope["constants"](d,p,[],scaleZ)
        assert (pad,inc)==(checks[d][2],checks[d][4])
    check(program)
    for old,new,reason in (
        ("F(1,D**3)", "F(1,D)", "abscissa"),
        ("displacement=x+1", "displacement=(x+1)/D", "displacement"),
        ("+divisor-1)//divisor", "-1)//divisor", "curvature"),
        ("sample=1","sample=0","kernel decomposition"),
        ("rounding=1","rounding=0","kernel decomposition"),
        ("sample=1\n rounding=1","sample=0\n rounding=2","kernel decomposition"),
        ("pad=curve+sample+rounding","pad=curve+sample","kernel decomposition"),
        ("/p[0]/scaleZ)+1","/p[0]/scaleZ)","P3"),
        ("*displacement/D**2","*displacement/D**3","auxiliary MVT"),
        ("P3*B1//D**3+2","P3*B1//D**3+1","MVT increment")):
        assert program.count(old)==1
        try:
            check(program.replace(old,new))
        except AssertionError as e:
            if str(e)!=reason:
                raise
            print("PASS guard",d,reason,repr(new))
        else:
            raise RuntimeError(f"undetected guard change in {d}: {new!r}")

if __name__=='__main__':
    if not __debug__: raise RuntimeError('enable Python checks')
    cli()
    for d in range(50,55):
        guard_mutations(d)
    with TemporaryDirectory() as tmp:
        src=Path(tmp)/'test.cpp'
        exe=Path(tmp)/'test'
        src.write_text(PROBE)
        subprocess.run(['g++','-O3','-DNDEBUG','-std=c++20','-I',str(HERE),
                        str(src),'-o',str(exe)],check=True)
        probes(exe)
        corners(exe)
        compile_cover(exe)
        for d in range(50,55):
            perturb(exe,d)
