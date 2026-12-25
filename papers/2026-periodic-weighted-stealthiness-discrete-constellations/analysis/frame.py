"""Averaged squares on all vertices of a Vardy frequency set."""
from itertools import combinations
from fractions import Fraction
import numpy as np


def prove(data,base,old,roots,move,valid,distance,rows):
    assert set(data)=={"points","extra","words","maps","images","stabilizers",
                       "scale","rows","squares","tests"}
    X=np.array([*base,*old,*data["points"]],dtype=object)
    b,n=len(base),len(X)
    assert (b,len(old),X.shape)==(40,66,(152,20)) and all(map(valid,X))
    g=distance(X,X)
    assert np.count_nonzero(g)==n*(n-1) and g[:b,:b].max()<=28
    seeds=[*roots.values(),*np.array(data["extra"],dtype=object)]
    assert len(seeds)==12 and all(map(valid,seeds))
    assert [a@a for a in seeds]==[32,48,36,36,32,48,40,40,40,44,44,48]
    nbr=[[j for j in range(n) if g[i,j]>28] for i in range(n)]
    delta=sorted({tuple(X[i]-X[j]) for i in range(n) for j in nbr[i]})
    table={}
    for v,(k,*steps) in zip(delta,data["words"],strict=True):
        assert 0<=k<len(seeds) and tuple(move(seeds[k],steps))==v
        table[v]=k,steps
    edges={(i,j):table[tuple(X[i]-X[j])] for i in range(n) for j in nbr[i]}
    assert all(edges[j,i][0]==k for (i,j),(k,_) in edges.items())
    actions=data["stabilizers"]
    def act(v,word):
        s,t=word
        return move(move(v,s),t,True)
    for key,words in actions.items():
        k=int(key)
        assert key==str(k) and 0<=k<len(seeds)
        assert all(np.array_equal(act(seeds[k],w),seeds[k]) for w in words)
    images=data["images"]
    # Translate one vertex to zero, take a directed edge to its seed,
    # then match the third vertex in the stabilizer of this seed.
    tri=[(i,j,k) for i in range(n) for j,k in combinations(nbr[i],2)
         if i<j and (j,k) in edges]
    group={}
    for triple,(r,perm,path) in zip(tri,data["maps"],strict=True):
        assert 0<=r<len(images) and sorted(perm)==[0,1,2]
        a,u,v=[triple[p] for p in perm]
        k,steps=edges[u,v]
        j,x=images[r]
        assert k==j and str(k) in actions and len(x)==20
        x=np.array(x,dtype=object)
        for code in path:
            assert 0<=code<len(actions[str(k)])
            x=act(x,actions[str(k)][code])
        assert np.array_equal(move(X[a]-X[v],steps,True),x)
        group[triple]=r
    assert set(group.values())==set(range(len(images)))
    assert {str(k) for k,_ in images}==actions.keys()
    # Multiply each contribution by the square of the scale as in (V6).
    s=data["scale"]
    assert s==10**9 and len(rows)==5
    linear=[0]*len(seeds)
    cycles=[0]*len(images)
    mass=constant=0
    for weight,y in data["tests"]:
        assert weight>0 and len(y)==n-b
        mass+=weight
        f=[weight*u*(2*s-u) for u in y]
        constant+=sum(f)
        for (i,j),(k,_) in edges.items():
            if i>=b:
                linear[k]-=f[i-b] if j<b else weight*y[i-b]*y[j-b]
        for (i,j,k),r in group.items():
            if i<b:
                assert j>=b
                cycles[r]+=2*weight*y[j-b]*y[k-b]
    assert mass>0
    for i,weight,z in data["squares"]:
        assert 0<=i<n and weight>0 and len(z)==len(nbr[i])+1
        t=z[-1]
        constant-=weight*t*t
        d=dict(zip(nbr[i],z[:-1],strict=True))
        for j in nbr[i]:
            linear[edges[i,j][0]]-=weight*d[j]*(d[j]+2*t)
        for j,k in combinations(nbr[i],2):
            if (j,k) in edges:
                cycles[group[tuple(sorted((i,j,k)))]]-=2*weight*d[j]*d[k]
    for weight,row in zip(data["rows"],rows,strict=True):
        assert weight>=0 and len(row)==8
        constant-=weight*s*s
        for i,a in enumerate(row):
            linear[i]+=a*weight*s*s
    loss=sum(max(0,-q) for q in linear)+sum(map(abs,cycles))
    ratio=Fraction(constant-loss,mass*s*s)
    assert 23<ratio<=24
    return dict(vertices=n,edges=len(edges)//2,words=len(delta),groups=len(images),
                triangles=len(tri),cross_triangles=sum(i<b for i,_,_ in tri),
                tests=len(data["tests"]),squares=len(data["squares"]),
                anchors=len({i for i,_,_ in data["squares"]}),scale=s,mass=mass,
                constant=constant,linear=linear,cycle_error=sum(map(abs,cycles)),
                cost=loss,rank=str(ratio),lower=b+24)
