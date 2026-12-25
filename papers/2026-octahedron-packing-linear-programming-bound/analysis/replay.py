#!/usr/bin/env python3
"""Exact single-threaded T193 checks. Run in the directory of this file."""
import os
for var in ("OMP_NUM_THREADS","OPENBLAS_NUM_THREADS","MKL_NUM_THREADS",
            "NUMEXPR_NUM_THREADS","BLIS_NUM_THREADS"):
    os.environ[var]="1"
if not __debug__:
    raise RuntimeError("enable assertions")
from collections import defaultdict
from itertools import combinations,combinations_with_replacement,permutations,product
from fractions import Fraction as Q
from functools import cache
from math import comb,factorial as fac,isqrt,lcm,prod
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
import json
os.chdir(Path(__file__).resolve().parent)
L=Q(18,19)

def lower_string(r,k=15):
    q=10**k
    i=r.numerator*q//r.denominator
    assert i>=0
    return str(i//q)+"."+str(i%q).zfill(k)

def ceil_string(r,k=15):
    q=10**k
    return lower_string(Q(r.numerator*q//r.denominator+1,q),k)

def atan_bounds(a):
    n=106
    partial=sum(Q((-1)**j,(2*j+1)*a**(2*j+1)) for j in range(n))
    return partial,partial+Q(1,(2*n+1)*a**(2*n+1))
al,au=atan_bounds(5)
bl,bu=atan_bounds(239)
pi0,pi1=16*al-4*bu,16*au-4*bl
assert 3<pi0<pi1<4 and pi1-pi0<Q(1,10**85)


@cache
def hermite(i):
    return tuple((-1)**(i-j)*4**j*fac(2*i)//(fac(i-j)*fac(2*j)) for j in range(i+1))

def expand(rows,ft):
    a=defaultdict(int)
    for p,v in rows:
        if ft:v*=(-1)**sum(p)
        for e in permutations(p):a[e]+=v
    # transform along one axis at a time
    for _ in range(3):
        b=defaultdict(int)
        for (i,j,k),v in a.items():
            for r,h in enumerate(hermite(i)):
                b[j,k,r]+=h*v
        a=b
    return a

def elementary(poly,n):
    # Return six times the input in elementary symmetric functions.
    # Power sums from the cubic satisfied by each variable.
    powers=[{(0,0,0):3},{(1,0,0):1},{(2,0,0):1,(0,1,0):-2}]
    for k in range(3,n+1):
        T=defaultdict(int)
        for u,z in enumerate((1,-1,1)):
            for e,v in powers[k-1-u].items():
                T[e[:u]+(e[u]+1,)+e[u+1:]]+=z*v
        powers.append(T)
    @cache
    def distinct(a,b):
        # s_a s_b - s_{a+b}, shared across all minimum exponents k.
        v=defaultdict(int)
        for (r,s,t),x in powers[a].items():
            for (u,w,z),y in powers[b].items():
                v[r+u,s+w,t+z]+=x*y
        for e,x in powers[a+b].items():v[e]-=x
        return tuple((r,s,t,x) for (r,s,t),x in v.items() if x)
    out=defaultdict(int)
    for (i,j,k),h in poly.items():
        if i<j or j<k:continue
        if i==k:
            out[0,0,i]+=6*h
            continue
        a,b=i-k,j-k
        d=2 if i==j or j==k else 1
        # The ordered distinct-variable sum has multiplicity d.
        v=h*(6//d)
        for r,s,t,x in distinct(a,b):
            out[r,s,k+t]+=v*x
    distinct.cache_clear()
    return out

@cache
def pw(a,b):
    # (12+6H)^a (12-3H)^b
    if not a and not b:return (1,)
    f,s=(pw(a-1,b),6) if a else (pw(a,b-1),-3)
    return tuple(12*u+s*v for u,v in zip(f+(0,),(0,)+f))
def QV(e,n,ft):
    rows=[defaultdict(int) for _ in range(n+1)]
    for (a,b,c),z in e.items():
        row=rows[a+2*b+3*c]
        if ft:
            for i,v in enumerate(pw(0,b)):row[i,c]+=v*z*6**a
        else:
            for k in range(b+1):
                m=comb(b,k)*(-12)**k*z
                for i,v in enumerate(pw(a,2*(b-k))):row[i,2*c+k]+=m*v
    return rows
def substitute(rows,n,side):
    # h=j+u, v=a+b*w. Evaluate h-powers by Taylor and Horner in v
    mults=([(0,0,8),(2,0,-6),(3,0,-2),(3,1,4)] if not side else [(0,1,4),(1,1,-6),(3,1,2)])
    powers=[[(0,1)]]+[[ (j,comb(2*i,j)) for j in range(2*i+1)] if side else [(2*i,1)] for i in range(1,n+1)]
    out=[]
    for row in rows:
        vcols=defaultdict(list)
        for (i,k),x in row.items():
            if x:vcols[k].append((i,x))
        f={}
        for k in range(max(vcols,default=0),-1,-1):
            p=defaultdict(int)
            for (i,j),x in f.items():
                if x:
                    for a,b,c in mults:p[i+a,j+b]+=c*x
            for i,x in vcols[k]:
                for j,t in powers[i]:p[j,0]+=x*t
            f=p
        out.append({k:v for k,v in f.items() if v})
    return out
zero=(0,0,0)

B=((-2,3,1),(1,-2,3),(3,1,-2))
C=((1,11,7),(7,1,11),(11,7,1))

def mult(x,B):
    return tuple(sum(a*b for a,b in zip(x,col)) for col in zip(*B))

def checks():
    adj=tuple(zip(*C))
    assert all(mult(B[i],adj)==tuple(38*(i==j) for j in range(3)) for i in range(3))
    a,b,c=B
    assert sum(a[i]*(b[i-2]*c[i-1]-b[i-1]*c[i-2]) for i in range(3))==38
    assert 6*11<38*2
    norms=[sum(map(abs,mult(x,B))) for x in product(range(-1,2),repeat=3) if any(x)]
    assert min(norms)==6 and norms.count(6)==14 and Q(36,38)==L
    print("lattice determinant 38, minimum 6, contacts 14, score",L)

def exp_lower(q):
    # exp(-q/512), odd Taylor and nine squarings, directed rounding
    assert 0<=q<=512
    base=10**148
    t=(q.numerator*base+512*q.denominator-1)//(512*q.denominator)
    v=base
    for j in range(99,0,-1):
        d=base*j
        v=base-(t*v+(d-1 if j%2 else 0))//d
    assert 0<v<=base
    for _ in range(9):v=v*v//base
    return Q(v,base)

def score(R,f,g):
    def sq(p):return (R**3*f/(6*g))**2/(2*p)**3
    scale=10**32
    lo=isqrt(int(sq(pi1)*scale**2))
    hi=isqrt(int(sq(pi0)*scale**2))+1
    assert hi==lo+1 and L<Q(lo,scale)
    print("Hermite score in",lower_string(Q(lo,scale),32),lower_string(Q(hi,scale),32))
    return Q(lo,scale),Q(hi,scale)

def prove(exe,p,n,ft,r,s,j,stretch):
    nu=(1 if ft else 2)*n
    assert len(p)==n+1 and all(0<=i<=nu and 0<=k<=nu//3 for row in p for i,k in row)
    count=sum(map(len,p))
    data=f'{n} {ft} {r} {s} 1\n{count}\n'
    data+=''.join(f'{a} {i} {k} {x}\n' for a,row in enumerate(p) for (i,k),x in row.items())
    data+=' '.join(map(str,stretch))+'\n'
    print("block",j,end=' ',flush=True)
    subprocess.run([exe],input=data,text=True,check=True)

def read_gauss(name,expected):
    return validate_gauss(json.loads(Path(name).read_text()),expected)

def validate_gauss(data,expected):
    n,r,s,rows=data
    assert (n,r,s)==expected and all(type(a)==int for a in (n,r,s))
    assert all(type(a)==int for p,v in rows for a in [*p,v])
    exps=[p for p in combinations_with_replacement(range(n+1),3) if sum(p)<=n]
    assert [tuple(p) for p,_ in rows]==exps
    assert any(v for p,v in rows if sum(p)==n)
    return n,r,s,rows

def compile_cpp(tmp,name):
    exe=str(Path(tmp).resolve()/name)
    subprocess.run(['g++','-O3','-DNDEBUG','-std=c++20','-fsanitize=signed-integer-overflow,undefined',
                    '-fno-sanitize-recover=all',name+'.cpp','-lgmpxx','-lgmp','-o',exe],check=True)
    return exe



def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def rot(x,i):
    return tuple(x[i:])+tuple(x[:i])

def cycle(x):
    return tuple(rot(x,i) for i in range(3))

def lattice_index(v):
    return tuple(dot(v,c) for c in C)

def geometry(n):
    # u=((x+y+z)/2,(x-y-z)/2, ...), x_i=u_0+u_i
    M=38*n
    def vec(p):
        return tuple(p[0]+v for v in p[1:])
    def key(t):
        return tuple(z%M for z in lattice_index(t))
    def at(p,j):
        return vec((p[0]+j,*p[1:]))
    reps={}
    for a,b in product(range(n),repeat=2):
        for c in range((a+b)%2,M,2):
            t=(a,b,c)
            reps[key(t)]=t
    assert len(reps)==19*n**3
    def gridcell(A,j):
        bad=set()
        for p in product(*(range(-3 if i in A else -2,3) for i in range(4))):
            if sum(p)==-j:
                bad.add(key(at(p,j)))
        assert bad<=reps.keys()
        shifts=[]
        for J in combinations(A,j):
            shifts.append(at([int(i in J) for i in range(4)],-j))
        for label,t in reps.items():
            if label not in bad:
                yield tuple(tuple(x+y for x,y in zip(t,u)) for u in shifts)
    # Key retains the exact unwrapped shape and a base point modulo nL.
    def tag(v):
        a=min(v)
        return (key(a),tuple(sorted(tuple(x-y for x,y in zip(b,a)) for b in v)))
    kept={}
    counts=[]
    for m in (4,3,2,0):
        count=0
        for A in combinations(range(4),m):
            for j in range(1,m) if m else [0]:
                for v in gridcell(A,j):
                    count+=1
                    if tag(v) not in kept:
                        kept[tag(v)]=v
                        for k in range(1,len(v)):
                            for face in combinations(v,k):
                                kept.setdefault(tag(face),None)
        counts.append(count)
    def representative(v):
        return min(tag([tuple(s*w for w in rot(x,i)) for x in v])
                   for s in (1,-1) for i in range(3))
    maximal=[v for v in kept.values() if v]
    pieces={representative(v):v for v in maximal}
    print("period",n,"cells by dimension 3,2,1,0",*counts,
          "maximal",len(maximal),"orbits",len(pieces))
    out=[]
    for v in pieces.values():
        if len(v)!=6:
            assert len(v) in (3,4)
            out.append(v)
        else:
            # Opposite pairs of a regular octahedron are complementary subsets.
            assert all(tuple(x+y for x,y in zip(v[i],v[5-i]))==
                       tuple(x+y for x,y in zip(v[0],v[5])) for i in range(3))
            # Choose a diagonal disjoint from lattice vertices.
            assert sum(map(onL,v))<=1
            pairs=[(i,5-i) for i in range(3)]
            axis=next(q for q in pairs if not any(onL(v[i]) for i in q))
            pairs.remove(axis)
            for a,b in product(*pairs):
                out.append((v[a],v[b],v[axis[0]],v[axis[1]]))
    return out

def onL(v):
    return all(i%38==0 for i in lattice_index(v))

def sine(n,j):
    # 2 sin(2 pi j/n) / sin(2 pi/n) in the specified power basis.
    j%=n
    if not j or 2*j==n:return (0,0,0)
    if j*2>n:return tuple(-v for v in sine(n,n-j))
    if n==5 and j==2:return (-1,1,0)
    if n in (7,8) and j==2:return (0,2,0)
    if n==7 and j==3:return (-2,0,2)
    assert j==1 or (n==6 and j==2) or (n==8 and j==3)
    return (2,0,0)

P10=10**100
def generator(n):
    if n!=7:return isqrt((2 if n==8 else 5)*P10**2)
    def f(x):return x**3+P10*x*x-2*x*P10**2-P10**3
    a,b=P10,2*P10
    while b-a>1:
        m=(a+b)//2
        if f(m)<0:a=m
        else:b=m
    assert f(a)<0<f(b)
    return a

def read_period(data,n):
    if n<=4:
        r,D,rows=data
        assert all(len(row)==4 for row in rows)
        rows=[row+[0,0] for row in rows]
    else:
        r,D,scales,rows=data
        assert len(scales)==3 and all(type(x)==int and x>0 for x in scales)
        if n<=6:
            assert all(len(row)==5 for row in rows)
            rows=[row+[0] for row in rows]
    assert type(r)==type(D)==int and r==n and D>0
    assert all(len(row)==6 and all(type(x)==int for x in row) for row in rows)
    counts=defaultdict(lambda:[0]*12)
    freqs=[]
    M=38*n
    sq=generator(n)
    S=10**80
    for a,b,c,w,h,q in rows:
        assert n in (5,7,8) or h==0
        assert n==7 or q==0
        lo=P10**2*w+P10*h*(sq+int(h<0))+q*(sq+int(q<0))**2
        low=lo*S//(3*D*P10**2)
        assert 0<low<2*S and max(abs(h),abs(q))<100*D
        for k in cycle((a,b,c)):
            t=mult(k,C)
            for s in (1,-1):
                z=counts[tuple((i*s)%n for i in k)]
                for i,x in enumerate((1,*(s*j for j in t))):
                    for j,y in enumerate((w,h,q)):z[3*i+j]+=x*y
            freqs.append((t,low))
    assert counts[zero]==[0]*12
    contacts=[]
    if n>=5:
        for i,x in enumerate(((1,0,0),(1,1,0),(1,1,1))):
            for z in sorted(set(cycle(x))):
                y=mult(z,B)
                assert all(y) and sum(map(abs,y))==6
                contacts.append((z,tuple(1 if j>0 else -1 for j in y),scales[i]))
    for k in product(range(n),repeat=3):
        if k==zero:continue
        assert counts[k][:3]==[6*D,0,0]
        if n>=5:
            want=[0]*9
            for z,normal,val in contacts:
                co=sine(n,dot(k,z))
                for i,x in enumerate(normal):
                    for j,b in enumerate(co):want[i*3+j]+=3*M*val*x*b
            assert counts[k][3:]==want
    @cache
    def flat(v,e):
        z=tuple(a//38 for a in lattice_index(v))
        assert onL(v) and mult(z,B)==v and any(a%n for a in z)
        if n>=5:
            return int(all(dot(e,normal)==0 or
                       all(any((x-s*y)%n for x,y in zip(z,u)) for s in (1,-1))
                       for u,normal,d in contacts))
        return int(not sum(sine(n,dot(k,z))[0]*dot(e,row[3::3]) for k,row in counts.items()))
    return freqs,flat

@cache
def trig(M):
    S=10**100
    p=int(pi0*S)
    assert pi1*S<p+2
    assert 76<=M<=304 and M%2==0
    assert Q(4**131,fac(131))<Q(1,S)
    out=[]
    for i in range(2*M):
        a=min(i,2*M-i)*p//M
        c=S
        for j in range(65,0,-1):
            c=S-(c*a*a//(S*S*(2*j-1)*2*j))
        out.append(c//10**20)
    return [[out[(2*j+k*(M//2))%(2*M)] for j in range(M)] for k in range(2)]

def groups(n,flat):
    G=defaultdict(list)
    for v in geometry(n):
        anchors=[x for x in v if onL(x)]
        assert len(anchors)<=1
        def choices():
            for x in anchors or v:
                e=[tuple(a-b for a,b in zip(w,x)) for w in v if w!=x]
                if max(dot(t,t) for t in e)>2:continue
                if len(e)==2:e.append(zero)
                for s in (1,-1):
                    for j in range(3):
                        def move(u):return tuple(s*a for a in rot(u,j))
                        yield tuple(sorted(map(move,e),key=lambda z:(z!=zero,z))),move(x)
        E,x=min(choices())
        assert len(E)==3
        flags=[flat(x,e) for e in E] if anchors else [0]*3
        G[E].append((*x,int(bool(anchors)),*flags))
    return G

def period_input(n,data,d):
    freq,flat=read_period(data,n)
    M=38*n
    G=groups(n,flat)
    rows=[(M,d,len(freq),len(G),int(2*pi0*10**80/M)),*trig(M)]
    rows.extend((*t,low) for t,low in freq)
    for e,v in G.items():
        rows.append((len(v),*e[0],*e[1],*e[2]))
        rows.extend(v)
    return ''.join(' '.join(map(str,row))+'\n' for row in rows)

def period(exe,n,d):
    data=json.loads(Path('period%d.json'%n).read_text())
    s=period_input(n,data,d)
    out=subprocess.run([exe],input=s,text=True,stdout=subprocess.PIPE,check=True)
    print(out.stdout.strip())
    print('continuous',str(n)+'L','period, unique L, optimum',L,flush=True)

def margins(exe):
    n,r,s,rows=read_gauss('coeff.json',(117,163,20))
    print('Hermite degree',2*n,'radius',Q(r,s),'rows',len(rows))
    f=6*sum(v*prod(hermite(t)[0] for t in p) for p,v in rows)
    D=E.denominator * 2**108 * fac(108)
    for ft in (1,0):
        P=expand(rows,ft)
        assert all(P[p]==P[tuple(sorted(p))] for p in list(P))
        if ft:g=P[zero]
        else:assert P[zero]==f
        assert f>0 and g>0
        e=elementary(P,n)
        assert e[zero]==6*P[zero]
        # Strict radial reserves in both domains
        for p in e:e[p]*=D
        for i in range(109):
            e[i,0,0]+=(1-2*ft)*6*f*E.numerator*(2**(108-i)*fac(108)//fac(i))
        v=QV(e,n,ft)
        for j in (0,1):
            stretch=(5,2,1,1,1,1) if ft else ((3,1,5,6,1,1) if not j else (2,1,3,4,1,1))
            prove(exe,substitute(v,n,j),n,ft,r,s,j,stretch)
    return f,g

E=Q(1,10**11)
WIDTH=Q(203,20)
BLUR=Q(1,10**24)
STRETCH=(Q(1001,1000),Q(201,200),Q(101,100),Q(203,200),Q(51,50))
ORBITS=((0,3,1),(0,3,1),(1,1,3),(2,1,6),(3,1,4))
CAP=Q(2,5)
AMP=Q(199,80)
def laguerre(m):
    # L_m^{3/2} in ascending powers
    row=[Q((-1)**m,fac(m))]
    for i in range(m,0,-1):
        row.append(-row[-1]*i*(2*i+3)/(2*(m-i+1)))
    return row[::-1]

def addpoly(a,b):
    c=[0]*max(len(a),len(b))
    for r in (a,b):
        for i,x in enumerate(r):c[i]+=x
    return c

def mulpoly(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):c[i+j]+=u*v
    return c

def pospoly(a,u,v=None):
    # For a bounded interval use (1+t)^m p((u+vt)/(1+t)).
    D=lcm(*(r.denominator for r in a))
    A=[int(r*D) for r in a]
    n=len(A)-1
    T=[sum(comb(i,j)*A[i]*u**(i-j) for i in range(j,n+1)) for j in range(n+1)]
    if v is None:
        assert all(x>0 for x in T)
        return 1
    B=[x*(v-u)**i for i,x in enumerate(T)]
    if all(sum(comb(n-j,i-j)*B[j] for j in range(i+1))>0 for i in range(n+1)):
        return 1
    assert v-u>1
    c=(u+v)//2
    return pospoly(a,u,c)+pospoly(a,c,v)

def Epoly(x,m=108):
    return sum(x**j/fac(j) for j in range(m+1))

def parameters(stretch,orbits,cap,amp,m):
    assert m==108 and m%2==0
    assert len(stretch)==len(orbits)==5
    assert 1<stretch[0] and all(a<b for a,b in zip(stretch,stretch[1:]))
    assert stretch[-1]<=Q(51,50)
    for (k,power,lines),want in zip(orbits,(0,0,1,2,3)):
        assert k==want and power==(1 if k else 3)
        assert lines==(comb(3,k)*2**(k-1) if k else 1)
    assert cap==Q(2,5) and amp>1 and amp*cap+Q(1,200)==1

def lag_check(stretch=STRETCH):
    parameters(stretch,ORBITS,CAP,AMP,108)
    p=laguerre(108)
    assert len(p)==109 and 858<p[0]<859
    k=stretch[-1]**2
    assert Q(163,20)**2/(6*k)>10 and (k-1)*450<64
    a=[k**j/fac(j) for j in range(109)]
    b=[comb(64,j)*((1-k)/64)**j for j in range(65)]
    low=pospoly(addpoly([200*t for t in p],mulpoly(a,b)),10,450)
    high=pospoly(p,450)
    print('Laguerre spatial comparison, finite pieces',low,'tail pieces',high)
    return p[0]*sum(r**(-pwr) for r,(_,pwr,_) in zip(stretch,ORBITS))/5

def kernel_check(b=WIDTH,blur=BLUR):
    # exp(-q) lower via exp_lower. Shells have width 1/2 in q.
    assert b>0
    h=Q(1,100)
    assert 0<blur<h
    R=Q(163,20)
    def Wlow(q):
        return exp_lower(q)*Epoly(q)
    assert (1-(R-3*h)/(3*b))**3<CAP*Wlow(Q(65))
    start=130
    end=2*int(3*(b+h)**2/2+1)
    assert Q(end,2)>3*(b+h)**2/2
    for j in range(start,end):
        top=max(Q(0),1+h/b-Q(j,3)/(b*(b+h)))**3
        assert top<CAP*Wlow(Q(j+1,2))
    print('smoothed cube width',b,'outer shells',end-start)

PTEST=(118111,852643,1322859)
def single_value(P,f):
    # y=PTEST/10^6. P is the ordinary power expansion.
    scale=10**12
    x=[k*k for k in PTEST]
    q=Q(sum(x),2*scale)
    assert q<Q(5,4)
    pw=[[k**i for i in range(76)] for k in x]
    dd=[scale**(75-i) for i in range(76)]
    val=sum(z*pw[0][i]*pw[1][j]*pw[2][k]*dd[i+j+k] for (i,j,k),z in P.items())
    raw=Q(val,dd[0]*f)
    assert raw>0
    # upper exp(-q) via even Taylor
    upper=raw*sum((-q)**j/fac(j) for j in range(31))
    print('Fourier sample',*PTEST,'millionths, G below',ceil_string(upper,20))
    return upper

def obstructions(f,g,upper):
    assert 0<upper<Q('0.00000000014733470961')
    V=Q(163,20)**3/6
    ratio=Q(g,f)
    z=10**90
    c=Q(isqrt(int((2*pi1)**3*z*z))+1,z)
    U0=V/(c*ratio)
    assert U0>Q('0.94792323855371467')
    # Uniform shape bound for all 0<=m<=72 and I<=B<=2I
    cap=OLD_B**3/15*prod(min(Q(1),Q(2*10**6,1)/(OLD_B*x))**2 for x in PTEST)
    assert cap<Q(1,10)
    t=Q(5,2)
    for m in range(73):
        assert laguerre(m)[0] < 472*exp_lower(t)*Epoly(t,m)
    b=U0*(1-472*(upper+OLD_E*cap))/(1+OLD_E*OLD_B**3/(15*ratio))
    print('fixed v8, all filtered subtractions plus cube, score above',lower_string(b,18))
    assert b>Q('0.947923165595313189')>Q('0.94792315')
    # Pure negative Gaussian corrections, arbitrary positive definite forms
    a,b,c0=(Q(x,10**6) for x in PTEST)
    assert 0<a<b<c0<=2*b and b-a>0
    assert max(a*a,(b-a)**2/2)<Q(27,100)
    assert (a*a+b*b+c0*c0)<Q(5,2)
    assert 1<ratio<Q(61,10)*(1-24*2100*upper)
    r=Q(61,10)
    # largest eigenvalue <= r: use direct bound. Else chord endpoints.
    assert max(Q(5,2)*r, Q(27,100)*r**2+Q(5,2)-Q(27,100))<=Q(61,4)
    assert exp_lower(Q(61,8))>Q(1,2100)
    b=U0*(1-24*2100*upper)
    assert b>Q('0.947916199589162866')>Q('0.947916')
    print('fixed v8, arbitrary centered plain Gaussian subtractions, score above',lower_string(b,18))

OLD_E=Q(14,10**11)
OLD_B=Q(43,5)
V=Q(163,20)**3/6
L9=Q('0.947923177489906474940448642643')
PREV=Q('0.947899682833233931495066096466989')
DOST=Q('0.972912750')
def enclosure(f,g,H,e,b,amp=Q(1)):
    z=10**95
    low,high=(Q(isqrt(int((2*x)**3*z*z))+i,z) for i,x in enumerate((pi0,pi1)))
    rho=Q(g,f)
    assert high-low==Q(1,z) and 15<low<high<16 and 6<rho<Q(61,10)
    assert 0<e<=OLD_E and 0<BLUR<b and 450<H<860 and 1<=amp<=Q(5,2)
    f1=1-e*H+amp*e*(1-BLUR/b)**3
    f2=1-e*H+amp*e
    g1=low*(rho-e)+amp*e*b**3
    g2=high*(rho-e)+amp*e*b**3
    assert b**3>600 and Q(99,100)<f1<f2<1 and 0<high*rho<g1<g2<100
    return V*f1/g2,V*f2/g1

def previous():
    n,r,s,rows=read_gauss('gauss150.json',(75,163,20))
    f=6*sum(v*prod(hermite(t)[0] for t in p) for p,v in rows)
    P=expand(rows,1)
    g=P[zero]
    assert f>0 and g>0 and n==75
    upper=single_value(P,f)
    a,b=score(Q(r,s),Q(f),g)
    assert a==Q('0.94792323855371467357836478752155')
    assert b==Q('0.94792323855371467357836478752156')
    h0=laguerre(72)[0]
    H=h0*(Q(20,21)+Q(40,41))/2
    assert 450<H<h0<472
    l,h=enclosure(f,g,H,OLD_E,OLD_B)
    assert L9<l<h<L9+Q(1,10**30)
    print('v9 interval',lower_string(l,30),ceil_string(h,30))
    obstructions(f,g,upper)

def heights(rows):
    a=[6*v*prod(hermite(t)[0] for t in p) for p,v in rows]
    return sum(a),sum(z*(-1)**sum(p) for z,(p,_) in zip(a,rows))

def v10_probe(f,g,rows):
    # Evaluate the old spectral polynomial by its Hermite formula.
    # Work at y=(461454,749278,1232448)/10^6 and clear 10^(12*87).
    nums=(461454,749278,1232448)
    a,b,c=(Q(i,10**6) for i in nums)
    den=10**12
    powers=[]
    for u in nums:
        powers.append([sum(t*u**(2*j)*den**(i-j) for j,t in enumerate(hermite(i)))
                       for i in range(88)])
    value=sum(v*(-1)**sum(p)*den**(87-sum(p))*
              sum(powers[0][i]*powers[1][j]*powers[2][k] for i,j,k in permutations(p))
              for p,v in rows)
    q=(a*a+b*b+c*c)/2
    assert q<Q(5,4)
    upper=Q(value,f*den**87)*sum((-q)**i/fac(i) for i in range(31))
    print('v10 Fourier sample',*nums,'millionths, G below',ceil_string(upper,20))
    assert 0<upper<Q('0.00000000022465630551')
    rho=Q(g,f)
    z=10**90
    U0=V/(rho*Q(isqrt(int((2*pi1)**3*z*z))+1,z))
    B=Q(46,5)
    eps=Q(3,10**11)
    cap=B**3/15*prod(min(1,Q(2,1)/(B*x))**2 for x in (a,b,c))
    assert cap<Q(1,10)
    t=Q(5,2)
    for m in range(109):
        assert laguerre(m)[0]<859*exp_lower(t)*Epoly(t,m)
    b1=U0*(1-859*(upper+eps*cap))/(1+eps*B**3/(15*rho))
    assert 0<a<b<c<=2*b and max(a*a,(b-a)**2/2)<Q(27,100)
    assert 1<rho<Q(61,10)*(1-24*2100*upper)
    b2=U0*(1-24*2100*upper)
    print('fixed v10, filtered through 108 with old cube, score above',lower_string(b1,18))
    print('fixed v10, arbitrary centered plain Gaussian subtractions, score above',lower_string(b2,18))
    assert b1>Q('0.947899516093176648')>Q('0.9478995')
    assert b2>Q('0.947888967237112531')>Q('0.9478889')

def v10():
    n,r,s,rows=read_gauss('gauss174.json',(87,163,20))
    f,g=heights(rows)
    lo,hi=score(Q(r,s),Q(f),g)
    assert lo==Q('0.94789969999999982094633318132306')
    assert hi==Q('0.94789969999999982094633318132307')
    H=laguerre(86)[0]*(Q(100,103)+Q(40,41))/2
    assert 596<H<597
    l,h=enclosure(f,g,H,Q(3,10**11),Q(46,5))
    assert PREV<l<h<PREV+Q(1,10**33)<Q('0.947899682833234')
    assert h<lo<hi<L9
    assert L9-h>Q('0.000023494656672543445382546176')
    assert (DOST-h)/(DOST-L)>Q('0.97920235909516491010981')
    print('v10 interval',lower_string(l,33),ceil_string(h,33))
    assert h-L<Q('0.000531261780602352547698')
    v10_probe(f,g,rows)
    return l

END=Q('0.947849951725291')
GAIN=Q('0.000049731107943869252501745555664')
FRAC=Q('0.9811492142286990621386811')
def claims(l,h,prev,endpoint,gain,frac):
    assert prev==PREV and endpoint==END and gain==GAIN and frac==FRAC
    assert L<Q('0.947849951725290062242564350911324')<l<h<Q('0.947849951725290062242564350911325')<endpoint < Q('0.94785')
    assert endpoint-Q(1,10**15)<l
    assert gain<prev-h<gain+Q(1,10**33)
    assert prev-endpoint==Q('0.000049731107942931495066096466989')
    assert Q('0.98')<frac<(DOST-h)/(DOST-L)<frac+Q(1,10**25)
    assert h-L<Q('0.0004815306726584832951960')
    assert (DOST-endpoint)/(DOST-L)>Q('0.98')

def new_scores(f,g):
    lo,hi=score(Q(163,20),Q(f),g)
    H=lag_check()
    assert 848<H<849
    print('filter scales',*(str(t) for t in STRETCH),'height above',lower_string(H,12))
    kernel_check()
    print('compact amplitude divided by epsilon',AMP)
    l,h=enclosure(f,g,H,E,WIDTH,AMP)
    prev=v10()
    print('v11 interval',lower_string(l,33),ceil_string(h,33))
    print('gain from v10 lower decimal above',lower_string(PREV-h,33))
    print('difference to displayed upper',lower_string(PREV-Q(ceil_string(h)),33))
    print('excess below',ceil_string(h-L,25))
    print('fraction closed above',lower_string((DOST-h)/(DOST-L),25))
    print('certified upper',ceil_string(h))
    assert h<lo<hi<PREV
    assert lo==Q('0.94784996000000902491149806416420') and hi==Q('0.94784996000000902491149806416421')
    assert lo-h>Q('0.0000000082747189626')
    assert PREV<prev and Q('0.0000497311079438692525017455556642549023')<prev-h<Q('0.0000497311079438692525017455556642549023')+Q(1,10**40)
    assert E==Q(1,10**11) and WIDTH==Q(203,20) and BLUR==Q(1,10**24)
    claims(l,h,PREV,END,GAIN,FRAC)
    print('gain from full v10 lower rational above',lower_string(prev-h,40))
    return l,h

DEGREES={2:14,3:16,4:18,5:20,6:20,7:22,8:24}

def read_heights():
    return heights(read_gauss('coeff.json',(117,163,20))[3])

def rounding_checks():
    err=0
    x=Q(33,5)
    for k in range(1,27):
        assert x**k/fac(k)<127 and Q(11,10)*x**(k-1)/(32*fac(k))<1
        err=x*err/k+2
        assert err<64
    assert Q(105,16)+Q(11,10*2**58)<x
    assert 512*(1<<56)*128*(1<<53)==1<<125
    assert Q(4**131,fac(131))<Q(1,10**100)
    b=1+Q(4,2**59)
    err=Q(64*512,2**53)+Q(2*128*17000,2**56)
    err+=b**4*Q(17000+2*(512+64+8+1),2**46)+65536*(b**4-1)
    assert err<Q(1,2**29)
    assert 65537*2**105 < 2**126
    assert 27*65538*2**69<2**90
    assert 2**90*2**26<2**127 and 4*(2**60)**2<2**123
    assert 4*2**90*26**2<2**102
    assert 2*2**63*2**60<2**127

def mutations(exe,torus,l,h):
    from copy import deepcopy
    total=0
    def rejects(fun,*args):
        nonlocal total
        try:fun(*args)
        except AssertionError:
            total+=1
            return
        raise RuntimeError('defective input accepted')
    raw=json.loads(Path('coeff.json').read_text())
    for i in range(7):
        u=deepcopy(raw)
        if i==0:u[0]=116
        if i==1:u[1]=162
        if i==2:u[2]=19
        if i==3:u[3].pop()
        if i==4:u[3][5]=u[3][6]
        if i==5:u[3][0][1]=True
        if i==6:
            for row in u[3]:
                if sum(row[0])==117:row[1]=0
        rejects(validate_gauss,u,(117,163,20))
    print('Hermite mutations rejected',total)
    before=total
    for n in DEGREES:
        raw=json.loads(Path(f'period{n}.json').read_text())
        for j in range(10 if n>=5 else 6):
            u=deepcopy(raw)
            rows=u[-1]
            if j==0:u[0]+=1
            if j==1:u[1]+=1
            if j==2:rows[0][3]=-abs(rows[0][3])
            if j==3:rows[-1][3]+=1
            if j==4:rows[0][:3]=[n,0,0]
            if j==5:rows.pop()
            if j==6:u[2][1]+=1
            if j==7:rows[0][4]+=1
            if j==8:rows[0][0]+=n
            if j==9:rows[-1][3]=False
            rejects(read_period,u,n)
    for n in (7,8):
        raw=json.loads(Path(f'period{n}.json').read_text())
        for j in range(4):
            u=deepcopy(raw)
            if j==0:u[-1][0][5]+=1
            if j==1:u[-1][-1].pop()
            if j==2:u[-1][1][4]=101*u[1]
            if j==3:u[2][2]=0
            rejects(read_period,u,n)
    print('torus data mutations rejected',total-before)
    before=total
    rejects(lag_check,(Q(11,10),Q(41,40)))
    rejects(lag_check,(Q(1),Q(1)))
    rejects(kernel_check,WIDTH,Q(1,50))
    rejects(kernel_check,Q(13),BLUR)
    rejects(pospoly,[1,-1],360)
    rejects(exp_lower,Q(513))
    for i in range(5):
        u=list(STRETCH)
        u[i]=u[i-1] if i else Q(1)
        rejects(parameters,u,ORBITS,CAP,AMP,108)
        u=list(ORBITS)
        k,p,w=u[i]
        u[i]=(k,p,w+1)
        rejects(parameters,STRETCH,u,CAP,AMP,108)
    rejects(parameters,STRETCH,ORBITS,CAP,AMP+Q(1,10**6),108)
    rejects(parameters,STRETCH,ORBITS,CAP+Q(1,10**6),AMP,108)
    rejects(parameters,STRETCH,ORBITS,CAP,AMP,107)
    rejects(kernel_check,Q(52,5),BLUR)
    rejects(pospoly,[-x for x in laguerre(108)],450)
    rejects(pospoly,[-200*x for x in laguerre(108)],10,450)
    for i in range(6):
        args=[l,h,PREV,END,GAIN,FRAC]
        args[i]+=[Q(-1,10**26),Q(1,10**26),Q(1,10**30),Q(1,10**15),Q(1,10**30),Q(1,10**23)][i]
        rejects(claims,*args)
    print('filter, kernel, tail and enclosure mutations rejected',total-before)
    def run_bad(binary,s,rc):
        nonlocal total
        p=subprocess.run([binary],input=s,text=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
        assert p.returncode==rc and not p.stderr
        total+=int(rc!=0)
    def cube(rows,rc):
        s='3 1 1 1 0\n'+str(len(rows))+'\n'
        s+=''.join(' '.join(map(str,row))+'\n' for row in rows)
        run_bad(exe,s+'1 1 1 1 1 1\n',rc)
    one=(0,0,0,1)
    top=(3,0,0,1)
    cube([one,top],0)
    for terms in [[one],[one,(3,0,0,-1)],[(0,0,0,-1),top],
                  [one,top,(1,0,0,-6)],[one,top,(0,1,0,-2)],
                  [one,top,(0,0,1,-2)],[one,top,(3,1,0,-1)],
                  [one,top,(3,0,1,-2)]]:
        cube(terms,1)
    print('cube mutations rejected 8 including infinity')
    # Isolate the trigonometric range and sign checks on tiny inputs.
    S=10**80
    before=total
    for M in (190,266,304):
        header=[(M,12,1,1,int(2*pi0*S/M)),*trig(M)]
        cases=[(S,1,0,0,1),(-1,1,0,0,2),(S,301,0,0,2),(S,1,2,0,2)]
        if M>190:
            cases.extend([(S,2,0,0,2),(S,1,0,1,2)])
        for weight,projection,flag,parity,rc in cases:
            rows=[*header,(projection,11,7,weight),(1,1,0,0,0,1,0,0,0,1),(parity,0,0,flag,0,0,0)]
            run_bad(torus,''.join(' '.join(map(str,row))+'\n' for row in rows),rc)
    assert total==125
    print('trigonometric input mutations rejected',total-before,'total rejected',total)

def main():
    checks()
    rounding_checks()
    previous()
    f,g=read_heights()
    l,h=new_scores(f,g)
    with TemporaryDirectory(dir='.') as tmp:
        exe=compile_cpp(tmp,'bernstein')
        torus=compile_cpp(tmp,'torus')
        mutations(exe,torus,l,h)
        assert margins(exe)==(f,g)
        for n,d in DEGREES.items():
            period(torus,n,d)
    print('T193_DONE')

if __name__=='__main__':
    main()
