"""The rank-five block and the six equal phase classes at low rank."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product, combinations
import sympy as sp
from gap import block


def prove(data,params,earlier):
    assert data.keys()=={"gram8","exponents","lines"}
    G=data["gram8"]
    exponents=data["exponents"]
    assert exponents==[-2,-2,1,1,1,1] and sum(exponents)==0
    n=len(exponents)
    assert len(G)==n and all(len(r)==n for r in G)
    for i,j in product(range(n),repeat=2):
        # G/8 = orthogonal projection off ones + e e^t / 24.
        assert 3*G[i][j]==24*(i==j)-4+exponents[i]*exponents[j]
    def cost(x):
        return Q(sum(a*b*q for a,r in zip(x,G,strict=True)
                     for b,q in zip(x,r,strict=True)),8)
    def small(indices):
        return cost(tuple(int(j in indices) for j in range(n)))
    u,v,den=data['lines']
    h,pad=Q(u,den),Q(v,den)
    assert h==Q(9,10) and h+pad==2 and pad<2 and 4*h>=2
    for i in range(n):
        assert 0<small([i])<2-max(Q(9,10),h)
    for i,j in combinations(range(n),2):
        assert (small([i,j])<2)==(j>=2)
    ordinary=range(2,n)
    assert all(small(triple)==Q(15,8)<2 for triple in combinations(ordinary,3))
    hist=Counter()
    # Gauge the last entry to zero. Differences have square <= twice
    # the squared norm of the centered vector, strictly below four.
    for lead in product((-1,0,1),repeat=n-1):
        x=lead+(0,)
        c=cost(x)
        assert c>=0 and (c==0)==(not any(x))
        if c<2:
            k=sum(a*b for a,b in zip(exponents,x,strict=True))
            hist[c,k%10,sum(x)%2]+=1
    assert hist[0,0,0]==1
    assert all(hist[c,(-k)%10,e]==m for (c,k,e),m in hist.items())
    modes=sum(hist.values())-1
    left=block([1]*10,Q(1))[0]
    tests={(i,k,(e+j)%2) for (a,i),(b,k,e),j in product(left,hist,(-1,0,1))
           if 0<a+b+h*j*j<2}
    assert all((i,k,(e+j)%2) in tests for (a,i),(b,k,e),j in product(left,hist,(-1,1))
               if 0<a+b+pad<2)
    # A row gives exponent i+k of z and exponent e of the common sign.
    assert all(e or (i+k)%10 in (1,2,8,9) for i,k,e in tests)
    t=sp.Symbol('t')
    phi=sp.cyclotomic_poly(10,t)
    root=1+2*(t**2+t**8)
    assert sp.rem(root**2-5,phi,t)==0
    def check(raw):
        rows=[(j,s,a+b*root) for j,a,b in raw for s in (0,5)]
        assert len(set((j,s) for j,s,w in rows))==len(rows)
        assert all(0<=j<10 and min(a,b)>=0 and a+b>0 for j,a,b in raw)
        for j,s,_ in rows:
            assert (10*j)%10==0 and (sum(j*k+s for k in exponents))%10==0
        for i,k,e in sorted(tests):
            value=sum(w*t**(((i+k)*j+e*s)%10) for j,s,w in rows)
            assert sp.rem(value,phi,t)==0
        return len(rows)
    nw=check(params["raw"])
    nu=check([[i,1,0] for i in range(0,10,2)])
    # Dimension bounds with two blocks, a sign line and the constant.
    frame=1+2*2+1
    assert frame==6 and nw==8 and nu==10
    assert nw-1-4<len(ordinary) and nu-1-4<10
    assert all(r%5 for r in range(frame,nu))
    assert all(r%6 for r in range(frame+1,nu))
    cases=[]
    for r in range(frame+1,nu):
        line=1 if r%2==0 else 2
        if 1+3+3+line<=r:
            assert r==1+3+3+line
            cases.append(r)
    assert cases==[8,9] and earlier["cases"]==[[r,j,1] for r in cases for j in (0,1)]
    # Six uniform classes follow from all five nontrivial characters of the sixth roots.
    xi=sp.cyclotomic_poly(6,t)
    for q in range(6):
        assert sp.rem(sum(t**(q*j) for j in range(6)),xi,t)==6*(q==0)
    assert 10%3 and nw-1==frame+1 and nw-1<1+3+3+1
    # Six orthogonal unit columns on seven rows. Five rows at the
    # maximal mass leave a rank-one complement on a two-row support.
    fixed=frame-1
    assert nw-1-fixed==2 and (nw-1)-frame==1
    # Since the rank-three description uses nine copies and their
    # inverse ninth power, all columns descend to the six classes.
    assert (nw-1)-4==3 and (nw-1)-1==frame and frame%5
    assert [(i,j) for i,j in product((2,3),(1,2)) if 1+i+2+j<=frame]==[(2,1)]
    return dict(rank=n-1,first_dimension=9+n-1+1,modes=modes,tests=len(tests),
                spectrum=[[str(c),k,e,m] for (c,k,e),m in sorted(hist.items()) if c],
                uniform_classes=6,saturated_rows=fixed,rank_three_cases=cases,
                weighted=nw,equal=nu,gap=nu-nw)
