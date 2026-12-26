"""Auxiliary exact checks independent of NumPy, GMP and the search routines."""
from fractions import Fraction as F
from math import comb, factorial, prod, ceil, floor
from common import load
from params import config,grids,settings,cs

# Solve the unscaled Bernstein evaluation system with rational elimination.
n=23
B=[[F(comb(n,j)*i**j*(n-i)**(n-j),n**n) for j in range(n+1)]
   +[F(i==j) for j in range(n+1)] for i in range(n+1)]
for i,row in enumerate(B):
    pivot=row[i]
    assert pivot
    row[:]=[v/pivot for v in row]
    for j,y in enumerate(B):
        if j!=i and y[i]:
            y[:]=[a-y[i]*b for a,b in zip(y,row)]
norm=max(sum(map(abs,row[n+1:])) for row in B)
assert norm<10**12
assert all((v*factorial(n)**2).denominator==1 for row in B for v in row)
print('Bernstein inverse maximum absolute row sum',norm)

# A forward rational hypergeometric sum and alternating remainder at 32.
def seed(m):
    term=v=F(1)
    for j in range(1,191):
        term*=-F(1024,2*j*(2*j+m-2))
        v+=term
    assert abs(term)<F(1,10**160)
    return v

for m,c in cs.items():
    p=F(m-1,2)
    q=1024-p*(p-1)
    assert q>0
    a,b=seed(m),seed(m+2)
    e=(abs(a)+F(1,10**160))**2
    e+=(abs(p*a-F(1024,m)*b)+F(1,10**156))**2/q
    ratio=(e+F(1,10**30))*32**(m-1)/c**2
    assert ratio<1
    print('energy',m,q,'padded ratio upper x1e9',ceil(10**9*ratio))
for d in settings:
    _,_,h,C,s,n=config[d]
    f,p=[[F(x) for x in v] for v in load('bessel',d)]
    A,B=[[(F(x),F(y)) for x,y in v] for v in load('dual',d)]
    R=F(settings[d][0],16)
    coeff=sum(a for x,a in A)+(2*R)**d*(1+sum(b for w,b in B))
    assert coeff<10**68
    # Derivatives at one via the endpoint differential equation.
    lam=[i*(i+d-2) for i in range(len(p))]
    v=p[:]
    for j in range(4):
        v=[a*F(e-j*(j+d-2),2*j+d-1) for a,e in zip(v,lam)]
        if j==1:left=sum(v[::2])-sum(v[1::2])
        if j==2:p3=sum(v)
    p4=sum(v)
    assert p3<150000000 and p4<5*10**9
    L,B=32000,1000
    assert 0<p3<150000000 and p3*10**8/(8*L**3)<600
    print("F9",d,"exact p3",p3,"pad cost",p3*10**8/(8*L**3),"convex shortcut",L*left>150000000)
    G=grids[d]
    top=(h+35)*G//100
    end=2*top+512
    arg=F((top+512)**2+end**2,2*G*G)
    assert arg<=125 and F(end**2,4*G*G)<=125 and end+2<14*G
    u,v=F(h-16,100),F(h+16,100)
    assert v*v<2*u*u and v/u<=F(261,245)
    print('d',d,'dual sum below 10^',len(str(int(coeff))),
          'angular degree',max(i for i,x in enumerate(p) if x),
          'P3 P4 ceilings',ceil(p3),ceil(p4),'left floor',floor(left))
    print('range',d,'x ceiling x1e6',ceil(10**6*arg),
          'v/u',v/u,'cosine',1-v*v/(2*u*u),1-u*u/(2*v*v))

    assert n==len(f)-1 and len(p)==21
    assert (h-35)*G%100==0 and (h+35)*G%100==0
    assert 196*F(22,7)*100**2<128*s*s
    term=F(1)
    for j in range(1,106):
        ratio=125*F(22,7)**2/(2*j*(d+2*j))
        term*=ratio
    assert term<F(1,10**40) and ratio<1
    print("stencil",d,end+2,G,"kernel x max",arg,"P(1) ceiling",ceil(sum(p)))
    # Independent arithmetic for two signed products and the correction budget.
    U=2**63-1
    Z=9001*10**8
    w=10**7+2
    right=(h+16)*G//100
    assert right<65536 and 4*end**2*max(L,B)<U
    assert max(2*10**9*4*G**2,Z*w,(Z*w//10**7+1)*w,9*10**18,3*(10**18+91*10**14))<U
    for N,D,M in [(L,10**8,5*10**9),(B,10**9,1)]:
        # The chord allowance, underlying error, ordinate floor and a
        # missing boundary stencil (kernel only, angular has +600).
        assert M*D//(4*N**4)==0
        assert F(5*M*D,192*N**4)+F(4,8)+F(1,10**9)+1+F(1,8)<3
    print('signed',d,'end',end,'right',right,'kernel product',2*10**9*4*G**2,
          'window products',Z*w,(Z*w//10**7+1)*w)
