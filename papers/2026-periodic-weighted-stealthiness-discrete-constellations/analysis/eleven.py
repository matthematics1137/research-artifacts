"""Four versus five, rigidity of the projection, and an eight-row family."""
from itertools import product, combinations
from fractions import Fraction as Q
import sympy as sp
from gap import block


def verify(data,earlier,params):
    assert set(data)=={"lines","support","polynomial","range","cyclic","split","weighted","ranks"}
    k,num,den=data["lines"]
    cost=Q(num,den)
    assert k==2 and cost==Q(11,10)
    modes,count,hist=block([1]*10,Q(1))
    assert hist==[["9/10",1,20],["8/5",2,90]]
    assert 2*cost>=2 and cost+Q(9,10)>=2 and 0<cost<2
    x=sp.Symbol("X")
    phi=sp.cyclotomic_poly(10,x)
    rt=1+2*(x**2+x**8)
    raw=params["raw"]
    assert data["support"]==[i for i,p,q in raw]==[0,5,2,8]
    assert all(min(p,q)>=0 and p+q>0 for i,p,q in raw)
    def moment(rows,e):
        return sp.rem(sum((p+q*rt)*x**((i*e)%10) for i,p,q in rows),phi,x)
    for rows in [raw,[(i,1,0) for i in range(0,10,2)]]:
        for u,e in modes:
            if u:assert moment(rows,e)==0
        assert moment(rows,0)!=0 and moment(rows,1)==0
    # The quartic has constant -1. Its middle coefficient is zero by
    # orthogonality, and the linear coefficient is minus the third moment.
    a,b=sp.symbols("a b")
    m={-2:0,-1:0,0:1,1:0,2:0,3:a}
    for j in range(4,10):
        m[j]=sp.expand(-b*m[j-1]+a*m[j-3]+m[j-4])
    assert all(sp.expand(m[j]+b*m[j-1]-a*m[j-3]-m[j-4])==0 for j in range(2,10))
    r=a*b
    assert m[8].subs({a:0,b:0})==1
    assert sp.expand(m[9]+b*m[8]-a**3+b*(1-r)**2)==0
    assert sp.expand(a*(m[9]+b*m[8])-a**4+r*(1-r)**2)==0
    assert sp.factor(r**2-r*(1-r)**2)==-a*b*(a**2*b**2-3*a*b+1)
    assert {3*i%4 for i in range(4)}==set(range(4))
    c=(rt-1)/2
    assert sp.rem(c**2+c-1,phi,x)==0
    assert sp.rem(moment(raw,3)+c*moment(raw,0),phi,x)==0
    poly=data["polynomial"]
    v=sp.Symbol("v")
    p=sum(j*v**(4-i)*(c if i%2 else 1) for i,j in enumerate(poly))
    assert sp.expand(p-(v*v-1)*(v*v-c*v+1))==0
    roots=data["support"]
    assert len(set(roots))==len(poly)-1==4
    assert all(sp.rem(p.subs(v,x**j),phi,x)==0 for j in roots)
    assert sp.rem(sum(x**(2*j%10) for j in roots),phi,x)!=0
    assert 10%3 and 9%3==0 and len({i%10 for i in roots})==4
    # Every possible interior mode in the second two-parameter family.
    lo,hi,top=[Q(*v) for v in data["range"]]
    assert lo==Q(11,40) and hi==Q(2,5) and top==Q(11,10)
    assert min(9*lo,4*(top-hi),hi+Q(8,5))>=2
    assert 4*lo+Q(9,10)>=2 and top+Q(9,10)>=2
    assert 4*hi<2 and hi+top<2 and 2*hi<Q(11,10)
    u,w,s=data["weighted"]
    assert (u,w,s)==(1,1,0)
    f,g,h,j=data["cyclic"]
    assert (f,g,h,j)==(5,-2,1,4)
    assert sum(data["split"])==10
    labels=[f]*data["split"][0]+[g]*data["split"][1]
    assert len(labels)==10 and sum(labels)%8==0 and len({h*i%8 for i in range(8)})==8
    assert len({(i,(w*i+e)%10) for i,p,q in raw for e in (0,5)})==8
    # Enlarge the mode list at the variable boundary 4b+c=2.
    totals=[]
    for size in range(3):
        hits=0
        for ix in combinations(range(10),size):
            for sign in ((-1,1) if size else (1,)):
                for l,t in product(range(-2,3),range(-1,2)):
                    if not size and not (l or t):continue
                    if size==2 and (t or abs(l)>1):continue
                    if size==1 and (abs(l)>1 or (l and t)):continue
                    hits+=1
                    residue=sign*sum(labels[i] for i in ix)+l*h+t*j
                    assert residue%8!=0
                    if (l+t)%2==0:
                        assert moment(raw,sign*size*u+l*w+t*s)==0
        totals.append(hits)
    # One can take b=3/10 and c=4/5, or lower the latter pair's
    # combined cost by taking b=11/40 and c=33/40.
    assert 4*lo+top-lo<2 and 4*Q(3,10)+Q(4,5)==2
    assert earlier["first_dimension"]==12 and earlier["margin"]=="821/5000"
    assert earlier["weighted"]==8 and earlier["equal"]==10
    assert 1+2+2+1==6 and 6%5
    ranks=[[r,2,t] for r,t in product(range(2,8),(1,2)) if 1+r+2+t<=7]
    assert ranks==data["ranks"]
    assert 7//2==3 and Q(1,2)/3==Q(1,6) and 9%3==0
    return dict(dimension=9+k,first_dimension=9,weighted=len(raw),equal=5,
                modes=count+2*k,quartic=poly,phases=roots,
                recurrence=[str(sp.factor(m[j])) for j in (8,9)],uniform_sum=str(
                    sp.rem(sum(x**(2*j%10) for j in roots),phi,x)),
                chamber=[8,8],classes=totals,ranks=ranks)
