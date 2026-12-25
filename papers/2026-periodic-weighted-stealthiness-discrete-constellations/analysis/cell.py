"""A joint estimate for the masses in a deficient triple cell."""
from fractions import Fraction as Q

from itertools import product
import sympy as sp
from align import up


def branch(left=Q(1),split=Q(2),right=Q(465,100)):
    assert left==1 and split==2 and right in (Q(465,100),Q(467,100))
    weight=Q(91,10)
    def cost(v):
        return weight*v*(1-v/9)
    assert cost(left)+4/left>12
    assert weight*(1-2*split/9)-4/left**2>0
    assert min(cost(split),cost(right))>12
    assert 1-(left+split)/9==Q(2,3)


def verify(data,n,refine=False):
    more={"radius","close","far","split"} if refine else set()
    assert n==48 and set(data)=={"eta","loss","floor","energy","mean","cuts",
                                   "blend","bills","small","bins"}|more
    eta,b,w,E,R,a,r=[Q(*data[k]) for k in ("eta","loss","floor","energy","mean",
                                             "blend","small")]
    low,mid,cut=[Q(x,1000) for x in data["cuts"]]
    assert 0<low<mid<cut<Q(1,2)
    assert 0<b<eta<Q(1,2) and 2*b*(1-b)>eta
    assert 0<w<1 and 9-8/(1-b)>w*w
    cap=Q(*data["radius"]) if refine else Q(465,100)
    assert cap==(Q(467,100) if refine else Q(465,100))
    assert 9*b/4<w*E and 9/(2*w)<cap
    assert E<R*(1-cap/9)
    ranks=[low-R,mid-up(R/9)-26*R/9]
    assert min(ranks)>0
    t=sp.Symbol("t")
    top=Q(217 if refine else 216,100)
    assert top**2>cap
    D=t*t
    W=D*(1-D/9)
    deg=[]
    def positive(f,l=0,h=top):
        p=sp.Poly(f,t,domain=sp.QQ)
        assert l<h and p.eval(l)>0 and p.eval(h)>0 and p.count_roots(l,h)==0
        deg.append(p.degree())
    # Sign values on the target cell, as functions of the number of flips.
    for count in (2,5):
        for z in product([-1,1],repeat=count):
            h=z.count(-1)
            Z=sum(z)
            G=(Z*Z-count)//2
            F=-14+6*Z+2*G if count==2 else -20+2*G
            assert F==-16*h+4*h*(h-1)
    # For D>4.5 use the absolute maximum of 18u-4u^2.
    assert Q(81,4)<Q(91,10)*cap*(1-cap/9)
    assert Q(91,10)*Q(8,9)+4>12
    # On 1 <= D <= 2, the derivative of 9.1 W + 4/D is positive.
    # On 2 <= D <= 4.65, use the smaller endpoint of concave W.
    branch(right=cap)
    assert Q(91,10)+max(Q(12,7),Q(28,15))*Q(9,8)==Q(112,10)
    assert Q(91,10)+4*Q(9,8)<16
    # Opposite layer, degree >= 2. On D<=1/4 use
    # 2 A + sqrt(6AB) + B/2 and the cubic estimates in the paper.
    assert Q(245,100)**2>6 and Q(1733,1000)**2>3
    assert (Q(27,10)-2)*(Q(27,10)-Q(1,2))>Q(6,4)
    assert Q(39,100)**2>Q(4,27) and Q(95,100)**2>Q(8,9)
    assert Q(29,100)**2>Q(1,12)
    assert Q(27,10)+(Q(39,100)+Q(95,100))/2<Q(7,2)
    assert Q(3)+Q(1,2)==Q(7,2)
    assert Q(237,100)**2>=max(Q(39,7),Q(49,9))
    positive(Q(184,1000)+Q(112,10)*W-Q(237,100)*t-Q(7,2)*D,0,Q(1,2))
    positive(Q(184,1000)+Q(112,10)*W-Q(237,100)*t-5*D,Q(1,2),Q(9,5))
    positive(Q(184,1000)+Q(112,10)*W-23,Q(9,5))
    positive(Q(39,100)+16*W-Q(41,10)*t-5*D)
    balanced=cut-Q(184,1000)*(1-cut)-Q(112,10)*E
    plain=1-cut-Q(39,100)*cut-16*E
    assert min(balanced,plain)>0
    # One occupied lift outside two double strings. Use the one-lift
    # estimate up to D=1 from the preceding proof, then direct bounds.
    assert Q(708,1000)**2>Q(1,2)
    assert Q(86,100)*Q(708,1000)<Q(7,10)*Q(8,9)
    assert Q(3,10)<Q(7,10)*(1-cap/9)
    lbound=Q(442,10000)*(1+t/3)**4*(1+t/6)
    assert Q(442,10000)**2*512>1
    ab=Q(1,20)*t+Q(8,90)*D
    positive(Q(4,100)+Q(7,10)*W-Q(14,100)*ab-Q(86,100)*lbound)
    single=Q(14,100)/20+Q(4,100)*low+Q(7,10)*E
    extra=1-low-Q(39,100)*low-16*E-24*single
    assert extra>0
    # Aggregate bound on the chosen layer for D<=.3.
    assert 0<a<1 and 0<r<Q(1,2)
    assert 1/(2+2*Q(836,1000))<r and Q(836,1000)**2<Q(7,10)
    u=1-a
    near=u*u*r/(4*a*Q(8,15)*(1-r*Q(3,10)))
    for k,B in [(5,Q(24,10)),(2,Q(2)),(3,Q(151,100))]:
        for l in range(k+1):
            assert r+(near if l else 0)+(k-l)*u*r/2 < B*(1-Q(3,90))
    two=Q(165,100) if refine else Q(2)
    assert r+near+u*r/2 < two*(1-Q(3,90))
    # Larger D. The worst probability of at least one flip is bounded
    # by the monotone envelope below. Square roots rounded outwards.
    bins=data["bins"]
    assert 500<=bins<=5000 and bins%100==0
    def err(d):
        return d*(1-d/9)
    def envelope(d):
        if d<=1:
            return (1-(1-d)/up(1-d))/2 if d<1 else Q(1,2)
        return min(Q(1),d/2)
    gaps=[Q(9)]*3
    for i in range(3*bins//10,int(cap*bins)):
        x,y=Q(i,bins),Q(i+1,bins)
        z=envelope(y)
        assert 0<z<=1
        lo=min(err(x),err(y))
        for j,(k,B) in enumerate([(5,Q(24,10)),(2,two),(2,Q(151,100))]):
            pay=z+u*up(k*z)
            if j==2:
                s=up(1-z)
                pay=1-a*(1-z)-u*((1-z)/s if s else 0)+u*up(k*z)
            gaps[j]=min(gaps[j],B*lo-pay)
    assert min(gaps)>0
    # The outside case when there are three singles.
    B=Q(151,100)
    assert Q(1,2)+u*up(Q(3,2))<B*err(Q(2))
    assert Q(53,1000)>Q(1,10)/(1+Q(894,1000)) and Q(894,1000)**2<Q(4,5)
    assert Q(53,1000)+u*up(Q(53,1000))*(1+up(Q(3,10)))<B*err(Q(3,10))
    assert Q(53,1000)+u*up(Q(53,1000))*(1+up(Q(2)))<B*err(1*Q(1))
    v=4*t*t*(1-t*t)
    assert 4*Q(229,1000)**2*(1-Q(229,1000)**2)<Q(1,5)
    positive(B*v*(1-v/9)-(1+u*u/(4*B*Q(2,3)))*t*t-u*t,Q(229,1000),Q(708,1000))
    # Average over the triples, using the same bounds for each choice
    # of targets. The count of available lifts is an upper bound.
    rows=[]
    for m,num in [(low,0),(mid,9),(cut,16)]:
        cell=(n-1-num)//8
        for j in range(cell-2):
            if cell==5 and j==2:continue
            if refine and cell==3:continue
            k=cell-2*j
            B,c=data["bills"][len(rows)]
            B,c=Q(B,100),Q(c,1000)
            need=Q(151,100) if cell==3 else two if k==2 else Q(24,10)
            assert B>=need and c>0
            positive(c+B*W-t/8-D/18-(j+k*a)*ab-u*k*lbound)
            margin=(1-m)*(Q(1,8)-(j+k*a)/20)-B*E-c*m
            assert margin>0
            rows.append([str(m),num,cell,j,k,str(margin)])
    assert len(rows)==len(data["bills"])==(4 if refine else 5)
    extra_checks={}
    if refine:
        from distance import finish
        assert [(n-1-r)//8 for r in [0,9,16]]==[5,4,3]
        extra_checks=finish(data,n,positive,t,D,W,ab,lbound,a,E,cut,deg)
    return dict(**extra_checks,threshold=str(1-eta),minimum=n,energy=str(E),spectral_slack=str(2*b*(1-b)-eta),near_cost=str(near),ranks=list(map(str,ranks)),
                balanced=str(balanced),plain=str(plain),extra=str(extra),bins=int((cap-Q(3,10))*bins),
                envelope=list(map(str,gaps)),degrees=deg,rows=rows)
