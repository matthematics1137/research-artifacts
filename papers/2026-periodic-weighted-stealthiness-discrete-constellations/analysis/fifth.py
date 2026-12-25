"""Quadratic projection inequality with a correction for each base vector."""
from fractions import Fraction as Q
from itertools import combinations
import numpy as np


def prove(data,base,roots,move,in_dual,distance,rows):
    assert set(data)=={"points","words","clique","aux","coeff","mult","maps","stabilizers"}
    S=np.array(data["points"],dtype=object)
    n,b=len(S),len(base)
    assert S.shape==(66,20) and b==40 and all(map(in_dual,S))
    tags=list(roots)
    table={}
    for tag,*steps in data["words"]:
        assert tag in roots
        v=tuple(move(roots[tag],steps))
        assert v not in table
        table[v]=tags.index(tag),steps
    used=set()
    def label(v):
        key=tuple(v)
        assert key in table
        used.add(key)
        return table[key][0]
    def clique(batch):
        pts=np.array(batch,dtype=object)
        assert pts.shape==(len(batch),20) and all(map(in_dual,pts))
        g=distance(pts,pts)
        assert np.count_nonzero(g)==len(pts)*(len(pts)-1) and g.max()<=28
        return pts
    row=[0]*8
    for v in clique(data["clique"]):
        row[label(v)]+=1
    rows=rows+[row]
    inside=distance(S,S)
    cross=distance(S,base)
    assert (cross>0).all() and np.count_nonzero(inside)==n*(n-1)
    H={(int(i),int(j)):label(S[i]-S[j]) for i,j in zip(*np.nonzero(inside>28))}
    M={(int(i),int(j)):label(S[i]-base[j]) for i,j in zip(*np.nonzero(cross>28))}
    assert all(H[j,i]==k for (i,j),k in H.items())
    tri=[(i,j,k) for k in range(b) for i,j in combinations(range(n),2)
         if (i,j) in H and (i,k) in M and (j,k) in M]
    U=sorted({(a,k) for i,j,k in tri for a in (i,j)})
    scale=10000
    coeff=data["coeff"]
    assert len(coeff)==n+b+len(U)
    y,t=coeff[:n],coeff[n:n+b]
    d=dict(zip(U,coeff[n+b:],strict=True))
    # All quantities through the final division are in units of scale^(-2).
    f=[(2*scale-a)*a for a in y]
    c=sum(f)-sum(a*a for a in t)
    loss=[0]*8
    for (i,j),k in H.items():
        loss[k]+=y[i]*y[j]
    for (i,j),k in M.items():
        loss[k]+=f[i]
    for (i,k),a in d.items():
        loss[M[i,k]]-=a*(2*t[k]-a)
    for k,batch in zip(range(b),data["aux"],strict=True):
        pts=clique(batch)
        indices=[i for i,j in U if k==j]
        g=distance(S[indices],pts)
        assert ((0<g)&(g<=28)).all()
        for v in pts:
            loss[label(v-base[k])]-=t[k]**2
    # Compare triangles after taking one directed edge to a fixed root.
    # The remaining edge must be an explicit stabilizer image.
    actions=data["stabilizers"]
    def act(x,steps):
        left,right=steps
        return move(move(x,left),right,True)
    for key,batch in actions.items():
        assert key in map(str,range(8))
        root=roots[tags[int(key)]]
        assert all(np.array_equal(act(root,w),root) for w in batch)
    reps={}
    sums={}
    for (i,j,k),(group,perm,path) in zip(tri,data["maps"],strict=True):
        assert sorted(perm)==[0,1,2] and group>=0
        pts=[base[k],S[i],S[j]]
        a,u,v=[pts[q] for q in perm]
        r=label(u-v)
        w=table[tuple(u-v)][1]
        z=move(a-v,w,True)
        if group not in reps:
            assert not path
            reps[group]=(r,z)
            sums[group]=0
        tag,x=reps[group]
        assert tag==r
        for step in path:
            opts=actions[str(r)]
            assert 0<=step<len(opts)
            x=act(x,opts[step])
        assert np.array_equal(z,x)
        sums[group]+=y[i]*y[j]-d[i,k]*d[j,k]
    assert set(reps)==set(range(len(reps))) and used==table.keys()
    assert actions.keys()=={str(a) for a,_ in reps.values()}
    error=2*sum(map(abs,sums.values()))
    lam=data["mult"]
    assert len(rows)==len(lam)==12 and min(lam)>=0
    slack=[scale*sum(a*b for a,b in zip(col,lam,strict=True))-u
           for col,u in zip(zip(*rows,strict=True),loss,strict=True)]
    assert min(slack)>=0
    bound=Q(c-error-scale*sum(lam),scale**2)
    assert 20<bound<=21
    return dict(size=n,words=len(table),row=row,edges=[len(H),len(M)],pairs=len(U),
                triangles=len(tri),groups=len(reps),auxiliary=sum(map(len,data["aux"])),
                scale=scale,constant=c,loss=loss,slack=slack,error=error,
                weights=list(map(lambda v:str(Q(v,scale)),lam)),rank=str(bound),
                lower=b+1+(bound.numerator-1)//bound.denominator)
