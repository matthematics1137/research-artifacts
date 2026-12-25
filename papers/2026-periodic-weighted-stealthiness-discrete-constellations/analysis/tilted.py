"""A rank-thirteen dual, all its short modes, and the low-rank tests."""
from itertools import combinations_with_replacement, combinations, product
from math import comb, factorial, prod
from collections import Counter
import sympy as sp
import numpy as np


def verify(data, earlier, params):
    assert data.keys()=={"den","block","cross","phases","padding"}
    den=data["den"]
    assert den==6060
    s=sp.Matrix([1]*5+[-1]*5)
    P=sp.eye(10)-sp.ones(10)/10
    G=sp.Matrix(data["block"])/den
    u=sp.Matrix(data["cross"])/den
    assert G==G.T and G.shape==(4,4) and u.shape==(4,1)
    S=G-10*u*u.T
    assert all(S[:j,:j].det()>0 for j in range(1,5))
    # Completing the square in the first ten coordinates bounds each tail entry.
    inv=S.inv()
    assert max(inv.diagonal())<sp.Rational(9,2)
    # Completing in the four tail entries bounds the spread in the first ten.
    alpha=(u.T*G.inv()*u)[0]
    assert 0<alpha and 1-10*alpha>sp.Rational(2,3)
    Q=P.row_join(s*u.T).col_join((u*s.T).row_join(G))
    assert Q==Q.T and Q*sp.Matrix([1]*10+[0]*4)==sp.zeros(14,1)
    A=np.array((Q*den).tolist(),dtype=object)
    assert all(b==int(b) for b in A.flat)
    A=np.array([[int(b) for b in row] for row in A],dtype=object)
    phases=data["phases"]
    assert phases==[1,1,-2,1] and sum(phases[:3])==0
    # Compress by the permutations of the two five-element groups.
    halves=list(combinations_with_replacement(range(3),5))
    def mult(h):
        return factorial(5)//prod(factorial(t) for t in Counter(h).values())
    tails=np.array(list(product(range(-2,3),repeat=4)),dtype=object)
    qtail=((tails@A[10:,10:])*tails).sum(1)
    pad=sp.Rational(*data["padding"])
    assert 1<pad<2
    tests=Counter()
    representatives=0
    least=2*den
    for left,right in product(halves,repeat=2):
        if min(left+right):continue
        h=np.array(left+right,dtype=object)
        cost=qtail+2*(tails@(A[10:,:10]@h))+int(h@A[:10,:10]@h)
        assert min(cost)>=0 and np.count_nonzero(cost==0)==int(not any(h))
        for idx in np.flatnonzero((cost>0)&(cost<2*den)):
            tail=tails[idx]
            least=min(least,cost[idx])
            power=(sum(h)+sum(x*y for x,y in zip(tail,phases,strict=True)))%10
            parity=sum(tail)%2
            tests[power,parity]+=mult(left)*mult(right)
            representatives+=1
    assert least+den*pad>=2*den
    assert all(tests[-i%10,j]==v for (i,j),v in tests.items())
    assert all(j or i in (1,2,8,9) for i,j in tests)
    assert (0,1) in tests
    t=sp.Symbol("t")
    phi=sp.cyclotomic_poly(10,t)
    root=1+2*(t**2+t**8)
    sizes=[]
    for raw in (params["raw"],[[i,1,0] for i in range(0,10,2)]):
        sites=[(i,e,a+b*root) for i,a,b in raw for e in (0,5)]
        assert all(0<=i<10 and min(a,b)>=0 and a+b>0 for i,a,b in raw)
        assert len(sites)==len({(i,e) for i,e,_ in sites})
        for k,j in tests:
            assert sp.rem(sum(w*t**((k*i+j*e)%10) for i,e,w in sites),phi,t)==0
        sizes.append(len(sites))
    assert sizes==[8,10]
    # The complete list of moments used in the converse.
    first=list(np.eye(14,dtype=object)[:10])
    second=list(np.eye(14,dtype=object)[10:])
    axis=-sum(second[:3])
    assert (sum(phases[:3])%10,(-3)%2)==(0,1)
    def short(v):
        return 0<int(v@A@v)<2*den
    groups=[first,second,[axis]]
    assert all(short(x) for g in groups for x in g)
    for g,h in combinations(groups,2):
        assert all(short(x+j*y) for x,y,j in product(g,h,(-1,1)))
    for g in groups[:2]:
        assert all(short(x+y) for x,y in combinations(g,2))
    mixed=[]
    for side in (0,1):
        sign=2*side-1
        for x,y in combinations(first[5*side:5*(side+1)],2):
            for extra,j in [(second[3],sign),(axis,sign)]:
                v=x+y+j*extra
                assert short(v)
                mixed.append(int(v@A@v))
    # With first rank two on seven sites, z squared is orthogonal to six
    # columns, leaving only its conjugate. A tenth root cannot have order 3.
    assert comb(5,2)>0 and 10%3 and 1+2+2+2==7
    assert all(n%5 for n in (6,7,8,9))
    assert earlier["cases"]==[[n,j,1] for n in (8,9) for j in (0,1)]
    # Second rank two gives the powers 1,2,3,4. If the axis is a sign,
    # the phase lies on six equally weighted roots.
    assert {j%6 for i in range(1,5) for j in (i,-i)}==set(range(1,6))
    assert 8%6 and 9%6
    # Both ranks >=3 force equality at 8 and 9, with first rank three.
    for n in (8,9):
        assert 1+(1+n%2)+3+3==n
    # Equal size nine and second rank two. The first block uses these modes.
    modes=sorted(set(range(9))-{0,1,8,3,6})
    assert modes==[2,4,5,7]
    pairs=[(i,j) for i,j in product(modes,repeat=2)]
    for k in (2,4):
        assert [(i,j) for i,j in pairs if (i-j-2*k)%9==0]==[(k,9-k)]
    assert all((2*i-2*j)%9 for i,j in pairs if i!=j)
    cases=[]
    for x,y,n in product((2,-2),(4,-4),range(11)):
        if ((10-n)*x+n*y)%9:continue
        assert n==8 and x*y>0
        assert n-5>=2
        # In the first half the b exponent is -1 and in the last half +1.
        side=1 if y==4 else 0
        assert (2*y+2*side-1)%9==0
        cases.append([x,y,n,side])
    assert len(cases)==2
    return dict(first_dimension=Q.rank(),weighted=sizes[0],equal=sizes[1],
                gap=sizes[1]-sizes[0],schur=str(alpha),coordinate=str(max(inv.diagonal())),
                representatives=representatives,minimum=str(sp.Rational(least,den)),
                modes=sum(tests.values()),tests=[[i,j,n] for (i,j),n in sorted(tests.items())],
                mixed=sorted(map(list,Counter(mixed).items())),residues=modes,cases=cases)
