"""Weighted fourth Vardy set. Each triangle has four congruent copies."""
from fractions import Fraction as Q
from itertools import combinations
import numpy as np


def prove(data,base,roots,move,in_dual,costs,rows):
    assert data.keys()=={"fourth","actions","words","x","mult"}
    points=np.array(data["fourth"],dtype=object)
    n=len(points)
    assert points.shape==(54,20) and all(map(in_dual,points))
    tags=list(roots)
    assert tags==[3,6,0,2,7,8,9,10]
    table={}
    for tag,*steps in data["words"]:
        assert tag in roots
        v=move(roots[tag],steps,False)
        assert tuple(v) not in table
        table[tuple(v)]=tags.index(tag)
    used=set()
    def get(x):
        assert tuple(x) in table
        used.add(tuple(x))
        return table[tuple(x)]
    y=[Q(t,10) for t in data['x']]
    assert len(y)==n+1 and min(y)>0
    d=y.pop()
    assert d>1
    z=1/((d-1)*(3*d-1))
    a=d-z*d*(d-1)**2
    # a - t + z t(t-1)^2 = z (t-d)^2 (t+2d-2)
    assert [a,z-1,-2*z,z]==[z*d*d*(2*d-2),z*(d*d-2*d*(2*d-2)),z*(2*d-2-2*d),z]
    assert a>0
    const=sum(t-z*t*(t-1)**2 for t in y)
    cr=[Q(0)]*8
    pair=[Q(0)]*8
    cube=[Q(0)]*8
    cross=costs(points,base)
    inside=costs(points,points)
    assert (cross>0).all() and np.count_nonzero(inside)==n*(n-1)
    for i,j in zip(*np.nonzero(cross>28),strict=True):
        cr[get(points[i]-base[j])]+=y[i]
    for i,j in zip(*np.nonzero(inside>28),strict=True):
        t=get(points[i]-points[j])
        assert get(points[j]-points[i])==t
        pair[t]+=z*y[i]*y[j]*(3*y[i]-2)
    assert used==table.keys()
    triangles=[(i,j,k) for i,j,k in combinations(range(n),3)
               if min(inside[i,j],inside[i,k],inside[j,k])>28]
    for (i,j,k),copies in zip(triangles,data["actions"],strict=True):
        r=points[i]-points[j]
        v=points[k]-points[j]
        assert all(get(t)==2 for t in [r,v,v-r])
        assert len(copies)==4
        sites=[]
        for first,second in copies:
            def act(x):
                return move(move(x,first,False),second,True)
            assert np.array_equal(act(r),roots[0])
            sites.append(act(v))
        gram=costs(np.array(sites,dtype=object),np.array(sites,dtype=object))
        assert np.count_nonzero(gram)==12 and gram.max()<=28
        cube[2]+=3*z*y[i]*y[j]*y[k]
    lam=[Q(t,100) for t in data["mult"]]
    assert min(lam)>=0 and len(rows)==len(lam)==11
    slack=[sum(l*m for l,m in zip(lam,col,strict=True))-s-u-v
           for col,s,u,v in zip(zip(*rows,strict=True),cr,pair,cube,strict=True)]
    assert min(slack)>=0
    bound=(const-sum(lam))/a
    rank=(bound.numerator-1)//bound.denominator
    margin=const-sum(lam)-rank*a
    assert rank>=17 and 0<margin<=a
    return dict(size=n,words=len(table),triangles=len(triangles),copies=4*len(triangles),
                z=str(z),a=str(a),constant=str(const),cross=list(map(str,cr)),
                square=list(map(str,pair)),cube=list(map(str,cube)),slack=list(map(str,slack)),
                margin=str(margin),rank_bound=str(bound),excluded_rank=rank,lower=len(base)+rank+1)
