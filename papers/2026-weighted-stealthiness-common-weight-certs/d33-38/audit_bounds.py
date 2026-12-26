"""Auxiliary exact checks independent of NumPy, GMP and the search routines."""
from fractions import Fraction as F
from math import comb, factorial, prod, ceil, floor
from common import load
from params import config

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

for m,c in enumerate([206*10**15,118*10**16,685*10**16,404*10**17,
                      242*10**18,147*10**19,91*10**20,571*10**20],33):
    p=F(m-1,2)
    q=1024-p*(p-1)
    assert q>0
    a,b=seed(m),seed(m+2)
    e=(abs(a)+F(1,10**160))**2
    e+=(abs(p*a-F(1024,m)*b)+F(1,10**156))**2/q
    ratio=(e+F(1,10**30))*32**(m-1)/c**2
    assert ratio<1
    print('energy',m,q,'padded ratio upper x1e9',ceil(10**9*ratio))
for d in range(33,39):
    _,_,h,C,s,n=config[d]
    f,p=[[F(x) for x in v] for v in load('bessel',d)]
    A,B=[[(F(x),F(y)) for x,y in v] for v in load('dual',d)]
    R=F(39,16) if d==37 else F(5,2)
    coeff=sum(a for x,a in A)+(2*R)**d*(1+sum(b for w,b in B))
    assert coeff<10**54
    # Derivatives at one via the endpoint differential equation.
    lam=[i*(i+d-2) for i in range(len(p))]
    v=p[:]
    for j in range(4):
        v=[a*F(e-j*(j+d-2),2*j+d-1) for a,e in zip(v,lam)]
        if j==1:left=sum(v[::2])-sum(v[1::2])
        if j==2:p3=sum(v)
    p4=sum(v)
    assert p3<150000000 and p4<5*10**9
    assert (32000*left>150000000)==(d==33)
    G={33:3200,34:4800,35:3200,36:4800,37:5200,38:6800}[d]
    top=(h+35)*G//100
    end=2*top+512
    arg=F((top+512)**2+end**2,2*G*G)
    assert arg<=100 and F(end**2,4*G*G)<=100 and end+1<13*G
    u,v=F(h-16,100),F(h+16,100)
    assert v*v<2*u*u and v/u<=F(261,245)
    print('d',d,'dual sum below 10^',len(str(int(coeff))),
          'angular degree',max(i for i,x in enumerate(p) if x),
          'P3 P4 ceilings',ceil(p3),ceil(p4),'left floor',floor(left))
    print('range',d,'x ceiling x1e6',ceil(10**6*arg),
          'v/u',v/u,'cosine',1-v*v/(2*u*u),1-u*u/(2*v*v))
