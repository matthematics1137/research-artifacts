"""A rank-twelve dual and the two surviving tenth-root marginals."""
from itertools import combinations_with_replacement, combinations, product
from math import comb, factorial, prod
from collections import Counter
import sympy as sp
import numpy as np


def compression(certificate,params,phases,phi,t,root):
    """Two limitations of the construction in lower dimension."""
    assert set(certificate)=={"form","projection","relation"}
    n,m=certificate["relation"]
    assert [m]+[1]*n==params["relation"] and m==2 and n==8
    assert comb(n,2)-2*(n-1)*m==0
    # The raw moment at exponent 3 is -2 sqrt(5).
    moment=sp.rem(sum((a+b*root)*t**((3*i)%10)
                      for i,a,b in params["raw"]),phi,t)
    assert sp.rem(moment+2*root,phi,t)==0 and moment!=0
    # An exponent 0 or 3 prevents cancellation on the weighted rule.
    pairs=list(combinations(phases,2))
    assert all(abs(i-j) in (0,3) and i+j+1 in (0,3) for i,j in pairs)
    Q=sp.Rational
    L=2-Q(9,10)
    a=Q(*certificate["projection"])
    assert a==Q(1,2)
    assert a*(2*L-1)**2<Q(9,10)
    cap=2*L-(2+L)/2
    assert cap==Q(13,20) and L-cap-a*cap**2>0
    # Residual two-by-two inequalities, normalized to off-diagonal
    # modulus less than 1/2 after projecting away the first block.
    x,y=sp.symbols("x y")
    s,p=x+y,x*y
    c=[Q(i,20) for i in certificate["form"]]
    A,B,C,D,E=c
    assert sp.expand((L-x-a*x*x)*(L-y-a*y*y)-(L-x-y+2*a*x*y)**2
                     -(A*s+B*s*s+C*s*p+D*p+E*p*p))==0
    assert B<0 and D<0 and E<0 and C+E*cap/4>0
    margin=A+(B+D/4)*cap
    assert margin>0
    return dict(pairs=comb(n,2),third=str(moment),limit=str(cap),
                spectral=str(margin),residual=len(phases))


def verify(data, earlier, params):
    assert data.keys()=={"den","block","cross","phases","padding","poles","survivors","sqrt","compression"}
    den=data["den"]
    assert den==60
    s=sp.Matrix([1]+[0]*8+[-1])
    P=sp.eye(10)-sp.ones(10)/10
    G=sp.Matrix(data["block"])/den
    u=sp.Matrix(data["cross"])/den
    assert G==G.T and G.shape==(3,3) and u.shape==(3,1)
    S=G-2*u*u.T
    assert all(S[:j,:j].det()>0 for j in range(1,4))
    # Completing the square in the first ten coordinates bounds each tail entry.
    inv=S.inv()
    assert max(inv.diagonal())<sp.Rational(9,2)
    # Completing in the three tail entries bounds the spread in the first ten.
    alpha=(u.T*G.inv()*u)[0]
    assert 0<alpha and 1-2*alpha>sp.Rational(2,3)
    Q=P.row_join(s*u.T).col_join((u*s.T).row_join(G))
    assert Q==Q.T and Q*sp.Matrix([1]*10+[0]*3)==sp.zeros(13,1)
    A=np.array((Q*den).tolist(),dtype=object)
    assert all(b==int(b) for b in A.flat)
    A=np.array([[int(b) for b in row] for row in A],dtype=object)
    phases=data["phases"]
    assert phases==[1,1,-2] and sum(phases[:3])==0
    # Compress by the permutations of the eight middle positions.
    middle=list(combinations_with_replacement(range(3),8))
    def mult(h):
        return factorial(8)//prod(factorial(t) for t in Counter(h).values())
    tails=np.array(list(product(range(-2,3),repeat=3)),dtype=object)
    qtail=((tails@A[10:,10:])*tails).sum(1)
    pad=sp.Rational(*data["padding"])
    assert 1<pad<2
    tests=Counter()
    representatives=0
    least=2*den
    for a,x,b in product(range(3),middle,range(3)):
        h=np.array([a,*x,b],dtype=object)
        if min(h):continue
        cost=qtail+2*(tails@(A[10:,:10]@h))+int(h@A[:10,:10]@h)
        assert min(cost)>=0 and np.count_nonzero(cost==0)==int(not any(h))
        for idx in np.flatnonzero((cost>0)&(cost<2*den)):
            tail=tails[idx]
            least=min(least,cost[idx])
            power=(sum(h)+sum(x*y for x,y in zip(tail,phases,strict=True)))%10
            parity=sum(tail)%2
            tests[power,parity]+=mult(x)
            representatives+=1
    assert least+den*pad>=2*den and sum(tests.values())==322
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
    first=list(np.eye(13,dtype=object)[:10])
    second=list(np.eye(13,dtype=object)[10:])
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
    edges=[]
    assert data["poles"]==[0,9]
    for i,e in zip(data["poles"],(1,-1),strict=True):
        for j in range(1,9):
            v=first[i]+first[j]+e*axis
            assert short(v)
            edges.append((i,j,e,int(v@A@v)))
    assert earlier["cases"]==[[n,j,1] for n in (8,9) for j in (0,1)]
    assert earlier["marginal"]==1142 and earlier["excluded_rows"]==7
    assert {j%6 for i in range(1,5) for j in (i,-i)}==set(range(1,6))
    assert 8%6 and 9%6 and all(n%5 for n in (6,7,8,9))
    # Conjugate pairs of Fourier modes on nine equally weighted rows.
    modes=sorted(set(range(9))-{0,1,8,3,6})
    pairs=list(product(modes,repeat=2))
    for k in (2,4):
        assert [(i,j) for i,j in pairs if (i-j-2*k)%9==0]==[(k,9-k)]
    assert all((2*i-2*j)%9 for i,j in pairs if i!=j)
    cases=[]
    for x,v,n in product((2,-2),(4,-4),range(11)):
        if ((10-n)*x+n*v)%9:continue
        assert n==8 and x*v>0
        count=0
        for ix in combinations(range(10),10-n):
            k=[x if i in ix else v for i in range(10)]
            assert any((k[i]+k[j]-3*e)%9==0 for i,j,e,_ in edges)
            count+=1
        cases.append([x,v,n,count])
    assert len(cases)==2
    # On seven sites with a two-dimensional axis span, the second block
    # has rank two. Thus the cap 1/6 used in seven.py applies.
    from seven import retained_tuples
    lists=data["survivors"]
    assert list(map(list,retained_tuples()))==lists
    first,last=lists
    assert len(set(first))<=5 and first.count(2)==1
    assert len(set(last))==7 and len(last)-5==2
    assert sorted((j-1)%10 for j in last)==[0,1,3,4,6,7,9]
    # Solve the mass, real first and real second moment equations after
    # reflection about index one. The variable c is the mass at distance 3.
    rt=sp.sqrt(5)
    cs=[1,(1+rt)/4,(rt-1)/4,(1-rt)/4,-(rt+1)/4]
    cs+= [-z for z in cs]
    assert all(sp.expand(cs[(i+2)%10]-2*cs[1]*cs[(i+1)%10]+cs[i])==0
               for i in range(10))
    mat=sp.Matrix([[2*cs[j%10],1,2*cs[3*j%10],2*cs[4*j%10]] for j in range(3)])
    c=sp.Symbol("c")
    ans=sp.Matrix([sp.Rational(1,2)-(1+rt/2)*c,(1+rt)*c-rt/5,c,rt/10-c/2])
    assert (mat*ans).applyfunc(sp.expand)==sp.Matrix([1,0,0])
    assert sp.simplify(mat[:,[0,1,3]].det())!=0
    F=sp.Rational
    u,v,d=data["sqrt"]
    assert 0<u<v and u*u<5*d*d<v*v and d>0
    low,high=F(u,d),F(v,d)
    assert F(1,2)-(1+high/2)/6>F(14,100)
    assert (1+high)/6-low/5<F(1,10)
    assert (1+low)/4>F(4,5)
    # The square of the derivative modulus at a root of the septimic.
    vals=[]
    for j in (0,1,2,5):
        a=sp.expand(prod(2-2*cs[(j-i)%10] for i in last if i!=j))
        ends=[a.subs(rt,x) for x in (low,high)]
        if j in (0,2):
            assert 27<min(ends) and max(ends)<28
        else:
            assert max(ends)<(14 if j==1 else 53)
        vals.append(str(a))
    gap=27*F(14,100)**2-14*F(1,10)**2-F(28+53,2*36*5)
    assert gap>0 and all(j in last for j in (0,1,2,5))
    return dict(first_dimension=Q.rank(),weighted=sizes[0],equal=sizes[1],
                compression=compression(data["compression"],params,phases,phi,t,root),
                gap=sizes[1]-sizes[0],schur=str(alpha),coordinate=str(max(inv.diagonal())),
                representatives=representatives,minimum=str(F(least,den)),
                modes=sum(tests.values()),tests=[[i,j,n] for (i,j),n in sorted(tests.items())],
                mixed=sorted(map(list,Counter(i[-1] for i in edges).items())),
                residues=modes,cases=cases,derivatives=vals,margin=str(gap))
