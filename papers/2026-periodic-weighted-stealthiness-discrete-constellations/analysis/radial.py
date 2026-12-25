"""A radial Gaussian bound for the doubled period in twelve dimensions."""
from fractions import Fraction as Q
from math import factorial, comb, gcd, ceil
from sympy.polys.matrices import DomainMatrix
from sympy import ZZ


def transform(p):
    # With the factor (2*pi)^6 removed, the Gaussian maps to itself.
    return [(-1)**j*sum(2**(k-j)*(factorial(k)//factorial(j))*comb(k+5,j+5)*p[k]
                         for k in range(j,len(p))) for j in range(len(p))]


def multiply(p,q):
    ans=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):
            ans[i+j]+=x*y
    return ans


def factors(roots,scale):
    p=[1]
    for v in roots:
        p=multiply(p,[v,-scale])
    return p


def divide(p,q):
    work=list(map(Q,p))
    out=[]
    for i in range(len(p)-len(q)+1):
        c=work[i]/q[0]
        out.append(c)
        for j,v in enumerate(q):
            work[i+j]-=c*v
    assert not any(work) and multiply(q,out)==p
    return out


def certify(a):
    # Bernstein form after x=100t/(1-t), multiplied by (1-t)^degree.
    z=[Q(x*100**i,comb(len(a)-1,i)) for i,x in enumerate(a)]
    def visit(z,j):
        if min(z)>0:
            return 1,j
        assert j<8 and min(z[0],z[-1])>0
        left=[z[0]]
        right=[z[-1]]
        while len(z)>1:
            z=[(u+v)/2 for u,v in zip(z,z[1:])]
            left.append(z[0])
            right.append(z[-1])
        a,d=visit(left,j+1)
        b,e=visit(right[::-1],j+1)
        return a+b,max(d,e)
    return list(visit(z,0))


def prove(data):
    assert set(data)=={"shells","centers"}
    xx,yy=data["shells"],data["centers"]
    assert len(xx)==27 and xx[0]==16 and xx==sorted(set(xx))
    assert all(a+1==b for a,b in zip(xx[1::2],xx[2::2],strict=True))
    assert len(yy)==14 and min(yy)>0 and yy==sorted(set(yy))
    v=factors(xx,1)
    m=2*len(yy)
    degree=m+len(v)-1
    polys=[transform([0]*i+v) for i in range(m+1)]
    matrix=[]
    for h in yy:
        for derivative in (0,1):
            # Clear the same denominator for Q and t Q' at h/100.
            row=[sum(c*i**derivative*h**i*100**(degree-i) for i,c in enumerate(z))
                 for z in polys]
            g=gcd(*row)
            assert g>0
            matrix.append([u//g for u in row])
    basis=DomainMatrix.from_list(matrix,ZZ).nullspace().primitive()[1].to_list()
    assert len(basis)==1
    r=list(map(int,basis[0]))
    if r[0]<0:
        r=[-x for x in r]
    assert len(r)==m+1 and r[0]>0 and r[-1]>0
    assert all(sum(x*y for x,y in zip(r,row,strict=True))==0 for row in matrix)
    p=multiply(v,r)
    w=transform(p)
    assert transform(w)==p
    s=divide(w,factors(yy+yy,100))
    tests=[certify(r),certify(s)]
    assert p[0]>0 and w[0]>0
    # pi = 16 atan(1/5) - 4 atan(1/239). Use alternating rational sums.
    def arctan(n,count):
        return sum(Q((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(count))
    lo=16*arctan(5,12)-4*arctan(239,5)
    hi=16*arctan(5,13)-4*arctan(239,6)
    a=Q(w[0],p[0])*(2*lo)**6
    b=Q(w[0],p[0])*(2*hi)**6
    lower=ceil(a)
    assert 0<a<b<lower
    unit=1000
    assert int(a*unit)==int(b*unit)
    return dict(degree=degree,shells=len(xx),double=len(yy),certificates=tests,
                floor_milli=int(a*unit),lower=lower)
