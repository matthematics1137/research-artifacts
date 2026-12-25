"""Two sparse-cell tests and the projection of an individual lift."""
import sympy as sp
from fractions import Fraction as Q
from itertools import product
from math import comb
from align import up


def verify(data,n):
    assert n==48 and set(data)=={"eta","loss","floor","budget","cuts","blend"}
    eta,b,w,E,a=[Q(*data[k]) for k in ("eta","loss","floor","budget","blend")]
    assert 0<b<eta<Q(1,2) and 2*b*(1-b)>eta
    assert 0<w<1 and 9-8/(1-b)>w*w
    assert 9*b/4<w*E and 9/(2*w)<Q(23,5)
    assert 1/(1-Q(23,45)) < Q(205,100)
    low,mid,cut=(Q(*x) for x in data["cuts"])
    assert 0<low<mid<cut<Q(1,2)
    # One-variable inequalities, certified by Sturm root counts.
    t=sp.Symbol('t')
    intervals=[]
    def pos(f,upper=Q(43,20)):
        p=sp.Poly(f,t,domain=sp.QQ)
        assert p.eval(0)>0 and p.eval(upper)>0 and p.count_roots(0,upper)==0
        intervals.append(p.degree())
    assert Q(43,20)**2>Q(23,5)
    D=t*t
    W=D*(1-D/9)
    # sqrt(W) >= t*(1-D/15). Compare squares before using it.
    assert 1-Q(43,20)**2/15>0 and Q(43,20)**2/225< Q(2,15)-Q(1,9)
    u=t*(1-D/15)
    assert Q(43,20)/15 < Q(3,10)*(1-Q(43,20)**2/9)
    # t <= sqrt(W) + .30 W.
    pos(Q(14,100)+16*W-Q(237,100)*t-5*D)
    assert Q(442,10000)**2*512>1
    # Check after cancelling the common zero at the origin.
    z=Q(442,10000)+Q(67,1000)*u+Q(19,100)*W-Q(442,10000)*(1+t/3)**4*(1+t/6)
    pos(sp.cancel(z/t))
    # The two polynomials. Group 1 has three oriented positions.
    lo=[]
    for count in (2,5):
        seen=[]
        for signs in product((-1,1),repeat=3+count):
            x=signs[:3]
            y=signs[3:]
            s=sum(x)
            r=sum(y)
            h=(s*s-3)//2
            g=(r*r-count)//2
            p=x[0]*x[1]*x[2]
            if count==2:
                val=-3-5*s-6*h-6*p+(3+3*s+2*h)*r+(3+s)*g
            else:
                val=-3-7*s-9*h-9*p+(3+s)*g
            if s!=3 or r==count or (count==5 and r==-count):assert val>=0
            seen.append(val)
        lo.append(min(seen)//3)
    assert lo==[-24,-24]
    assert all(j>=2 or 6-j>=5 for j in range(7))
    assert Q(8,3)+Q(5,6)*Q(245,100)<5 and Q(245,100)**2>=6
    assert Q(237,100)**2>=max(Q(39,7),Q(49,9))
    assert Q(41,10)**2>=max(Q(25,3)+2,Q(49,3))
    # Flip probability <= min(1,D/2) and 24 times this is at most 16 W.
    assert 12<=16*(1-Q(2,9)) and 24<=16*2*(1-Q(2,9))
    balanced=cut-Q(14,100)*(1-cut)-16*E
    assert balanced>0
    # Hamming-distance values of the normalized sign polynomial.
    co=[]
    for j in range(10):
        x=[-1]*j+[1]*(9-j)
        co.append(Q(sum((1+v)*((1+sum(x)-v)**2-1) for v in x),9*160))
    assert min(co)>=0 and co[0]==1 and co[1]==Q(8,15)
    assert max(abs(u-v) for u,v in zip(co,co[1:]))==Q(7,15)
    # Cost of the single-lift bound. The neighbor case uses t=sin(|angle|/2).
    assert 0<a<1 and Q(708,1000)**2>Q(1,2)
    assert (1-a)*Q(708,1000)<Q(7,10)*Q(8,9)
    d=4*t*t*(1-t*t)
    pos(a*co[1]*(1-d/2)+Q(7,10)*d*(1-d/9)-(1-a)*t,Q(708,1000))
    ratio=Q(205,100)
    assert ratio*(a*Q(7,30)+(1-a)*Q(3,10))<Q(7,10)
    assert ratio*(1-a)/4<Q(7,10)
    # Cross-layer expenses and marginal bounds for the chosen triple.
    assert ratio*Q(7,30)<Q(48,100)
    assert Q(1,20)*Q(3,10)+ratio*Q(8,90)<Q(21,100)
    assert a/20+(1-a)*Q(67,1000)<Q(68,1000)
    assert ratio/6<Q(35,100) and Q(3,80)+ratio/18<Q(16,100)
    # Rank 9 from the small layer, or 8 on each side of one coordinate.
    R=ratio*E
    rank9=low-R
    rank16=mid-up(R/9)-Q(26,9)*R
    assert rank9>0 and rank16>0
    regions=[]
    def J(m,s,x,y):
        return a*(1-m)/20+(1-a)*Q(442,10000)*m+Q(68,1000)*s+Q(21,100)*y+Q(7,10)*x
    # A cell supported on two strings plus one lone lift.
    lone=J(low,up(low*E),E,E)
    gross=Q(41,10)*up(low*R)+5*R+16*E
    extra=1-low-gross-24*lone
    assert extra>0
    # For any chosen triple in a layer of mass >=1-cut, two strings fail.
    plain=1-cut-Q(41,10)*up(cut*R)-5*R-16*E
    assert plain>0
    for m,sites in [(low,0),(mid,9),(cut,16)]:
        r=n-1-sites
        cell=r//8
        assert cell==5-len(regions)
        gaps=[]
        for j in range(min(2,cell-2)):
            k=cell-2*j
            # Worst m is the right endpoint since 1/8-j/20 is positive
            # and J increases with m. Bin only the energy split.
            assert Q(1,8)>Q(j,20) and (1-a)*Q(442,10000)>a/20
            margins=[]
            for i in range(100):
                x=E*(100-i)/100
                y=E*(i+1)/100
                s=up(m*y)
                U=(1-m)/8-Q(35,100)*x-Q(125,1000)*s-Q(16,100)*y
                P=(1-m)/20+Q(48,100)*x+s/20+Q(21,100)*y
                margins.append(U-j*P-k*J(m,s,x,y))
            gaps.append(str(min(margins)))
            assert min(margins)>0
        regions.append([str(m),sites,cell,gaps])
    return dict(threshold=str(1-eta),minimum=n,budget=str(E),polynomials=intervals,
                signs=lo,balanced=str(balanced),ranks=[str(rank9),str(rank16)],
                single=str(lone),extra=str(extra),plain=str(plain),regions=regions)
