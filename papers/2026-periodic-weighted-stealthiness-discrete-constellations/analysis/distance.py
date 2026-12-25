"""Separate close pairs by their relative lift signs, and far pairs by flip count."""
from fractions import Fraction as Q
from itertools import product
import sympy as sp
from cell import verify as joint


def verify(data,n):
    return joint(data,n,refine=True)


def finish(data,n,positive,t,D,W,ab,L,a,energy,cut,deg):
    half=Q(*data['split'])
    assert half==Q(1,2) and n==48
    dist,slope,bill,tax=data['close']
    gap,blend,cost,rate=data['far']
    assert (dist,gap)==(3,4)
    # Cos/sin basis for a rotated layer. In coordinates of the other
    # layer the two columns are (1,1) and (-1,1) up to normalization.
    rel=[]
    for d in range(1,dist+1):
        for signs in product((-1,1),repeat=d):
            left=right=1
            for s in signs:
                v=(1,1) if s==1 else (-1,1)
                left*=v[0]
                right*=v[1]
            expected=1
            for s in signs:expected*=s
            assert left*right==expected
            rel.append(left*right)
    # Mismatching signs. The telescoping bound is needed only below 1/2.
    h=Q(442,10000)
    assert 512*h*h>1
    assert Q(866,1000)**2<1-half**2
    assert Q(104,100)**2*(2+2*Q(866,1000))>4
    assert Q(181,100)**2>3*Q(104,100)**2 and 8*Q(354,1000)**2>1
    v=L/h
    assert v.subs(t,half)>2
    positive(sp.cancel((2*(v-1)-Q(181,100)*t*(1+Q(354,1000)*t)**4)/t),0,half)
    B,c,g=Q(slope,100),Q(bill,1000),Q(tax,10000)
    u=1-a
    assert 0<a<1 and B>Q(151,100) and min(c,g)>0
    positive(g+(B-Q(151,100))*W-u*h*t)
    positive(c+B*W-t/8-D/18-3*a*ab-u*(3*L-h+h*D))
    close=(1-cut)*(Q(1,8)-3*a/20-g)-B*energy-c*cut
    assert close>0
    # At larger mutual distances every other target inside the cell
    # needs at least four flips. Outside, isolate a required position.
    a=Q(blend,1000)
    u=1-a
    B,c=Q(cost,100),Q(rate,10000)
    assert 0<a<1 and min(B,c)>0
    cap=Q(*data["radius"])
    def err(z):
        return z*(1-z/9)
    assert Q(1,2)+2*u*2/64 < B*(1-Q(2,9))
    assert 1+2*u*(cap/8)**2 < B*min(err(Q(2)),err(cap))
    assert Q(1,2)+u*Q(1225,1000)<B*err(Q(2)) and Q(1225,1000)**2>Q(3,2)
    # D<2. At most one other part is within one flip on the eight slots.
    assert 3*u*Q(708,1000)/4<B*Q(2,3)
    assert Q(1,2)+u/4 < B*Q(8,9) and u/4+u*Q(708,1000)/2<B*Q(2,3)
    assert a/2+u*Q(708,1000)/2<B*Q(2,3)
    assert Q(1,2)<B*Q(8,9)
    d=4*t**2*(1-t**2)
    positive(B*err(d)-t**2-u*t+a*(8+7*t**2)/15,0,Q(708,1000))
    positive(c+B*W-t/8-D/18-3*a*ab-3*u*L)
    far=(1-cut)*(Q(1,8)-3*a/20)-B*energy-c*cut
    assert far>0
    return dict(near=str(close),distant=str(far),relative=rel,final_degrees=deg[-5:])
