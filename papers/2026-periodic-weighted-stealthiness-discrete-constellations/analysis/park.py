"""Exact tensor contractions for the two domains of the doubled cell."""
from math import comb, lcm, ceil, prod
from itertools import combinations
from fractions import Fraction as Q


def hull(knots):
    assert knots[0] == -100 and knots[-1] == 100
    assert all(a < b for a, b in zip(knots, knots[1:]))
    def at(t, step):
        point = (t + step, 2*t*t - 1 + step*4*t,
                 4*t**3 - 3*t + step*(12*t*t - 3))
        den = lcm(*(u.denominator for u in point))
        return (den, *(int(u*den) for u in point))
    points = [at(Q(t), Q(0)) for t in (-1, 1)]
    for left, right in zip(knots, knots[1:]):
        a, b = Q(left, 100), Q(right, 100)
        h = (b-a)/3
        points += [at(a, h), at(b, -h)]
    return points


def quartic(knots):
    def control(a,b,j):
        args = [a]*(4-j)+[b]*j
        # Polarize t^m by averaging the products of m distinct slots.
        u,v,w,r = [sum(map(prod,combinations(args,i)))/comb(4,i)
                   for i in range(1,5)]
        point = u,2*v-1,4*w-3*u,8*r-8*v+1
        den = lcm(*(x.denominator for x in point))
        return (den,*(int(den*x) for x in point))
    k = [Q(x,100) for x in knots]
    return [control(t,t,0) for t in (Q(-1),Q(1))]+[
        control(a,b,i) for a,b in zip(k,k[1:]) for i in (1,2,3)]


def coverage(knots, points, degree):
    """Check the supplied controls independently of the hull builder."""
    assert degree in (2,3,4)
    assert all(type(t) is int for t in knots)
    k = [Q(t,100) for t in knots]
    assert k[0] == -1 and k[-1] == 1
    assert all(a < b for a,b in zip(k,k[1:]))
    assert len(points) == 2+(degree-1)*(len(k)-1)
    def decode(p):
        assert len(p) == max(4,degree+1) and all(type(u) is int for u in p) and p[0] > 0
        if degree == 2:
            assert p[-1] == 0
        return tuple(Q(u,p[0]) for u in p[1:degree+1])
    def curve(t):
        return (t, 2*t**2-1, t*(4*t**2-3),2*(2*t*t-1)**2-1)[:degree]
    def derivative(t):
        return (1,4*t,12*t*t-3,16*t*(2*t*t-1))[:degree]
    def mix(c,weights):
        assert len(c) == len(weights) and min(weights) >= 0 and sum(weights) == 1
        return tuple(sum(w*x for w,x in zip(weights,col)) for col in zip(*c))
    p = list(map(decode,points))
    assert p[:2] == [curve(k[0]),curve(k[-1])]
    ends = [p[0]]
    for i in range(1,len(k)-1):
        j = 2+(degree-1)*i
        w = (k[i]-k[i-1])/(k[i+1]-k[i-1])
        knot = mix(p[j-1:j+1],[1-w,w])
        assert knot == curve(k[i])
        ends.append(knot)
    ends.append(p[1])
    for i,(a,b) in enumerate(zip(k,k[1:])):
        j = 2+(degree-1)*i
        c = [ends[i]]+p[j:j+degree-1]+[ends[i+1]]
        for t,left,right in [(a,c[0],c[1]),(b,c[-2],c[-1])]:
            assert tuple(degree*(y-x)/(b-a) for x,y in zip(left,right)) == derivative(t)
        # Degree + 1 distinct interior values determine each polynomial.
        for m in range(1,degree+2):
            u = Q(m,degree+2)
            w = [comb(degree,h)*u**h*(1-u)**(degree-h) for h in range(degree+1)]
            assert mix(c,w) == curve(a+(b-a)*u)
    return len(k)-1


def indices(n, degree):
    kmax,lmax = degree
    return [(i,j,k,l) for l in range(min(lmax,n)+1)
            for k in range(min(kmax,n-l)+1)
            for j in range(n+1-k-l) for i in range(n+1-k-j-l)]


def evaluate(data, degree, dim):
    keys = indices(dim, degree)
    assert all(type(b) is int for b in data) and data[0] > 0
    assert all(b <= 0 for (i,j,k,l),b in zip(keys,data,strict=True)
               if i+4*j+9*k+16*l >= 16)
    diagonal = sum(b*comb(dim,l)*comb(dim-l,k)*comb(dim-l-k,j)*comb(dim-l-k-j,i)
                   for (i,j,k,l),b in zip(keys,data,strict=True))
    assert diagonal > data[0]
    ratio = Q(diagonal,data[0])
    bound = ceil(ratio)
    assert bound-1 < ratio <= bound
    return [diagonal,str(ratio),bound]


def verify(data, controls, degree, dim):
    maps = {}
    pts = [(*p,0) if len(p)==4 else p for p in controls]
    assert all(d>0 for d,x,y,z,w in pts)
    for n in range(dim,0,-1):
        loc = {key:pos for pos,key in enumerate(indices(n,degree))}
        maps[n] = [(loc[i,j,k,l],loc[i+1,j,k,l],loc[i,j+1,k,l],
                    loc.get((i,j,k+1,l),len(loc)),loc.get((i,j,k,l+1),len(loc)))
                   for i,j,k,l in indices(n-1,degree)]
    def visit(n,v,low):
        if n == 1:
            a,b,c,e,f = maps[1][0]
            base,t,q,r,s = v[a],v[b],v[c],v[e],v[f]
            for point in range(low,len(pts)):
                den,x,y,z,w = pts[point]
                assert den*base+x*t+y*q+z*r+w*s >= 0
            return len(pts)-low
        count = 0
        for point in range(low,len(pts)):
            den,x,y,z,w = pts[point]
            nxt = [den*v[a]+x*v[b]+y*v[c]+z*v[e]+w*v[f] for a,b,c,e,f in maps[n]]
            count += visit(n-1,nxt+[0],point)
        return count
    total = visit(dim,data+[0],0)
    assert total == comb(len(pts)+dim-1,dim)
    return total


def arrays(data,dim):
    points = hull(data["knots"])
    coverage(data["knots"],points,3)
    qpoints = quartic(data["qknots"])
    coverage(data["qknots"],qpoints,4)
    grid = [(1,x,2*x*x-1,0) for x in (-1,0,1)]
    knots = data["oldknots"]
    assert knots[0] == -100 and knots[-1] == 100
    assert all(a < b for a,b in zip(knots,knots[1:]))
    old = [(1,-1,1,0)]+[(10000,50*(a+b),2*a*b-10000,0)
                         for a,b in zip(knots,knots[1:])]+[(1,1,1,0)]
    coverage(knots,old[:1]+old[-1:]+old[1:-1],2)
    inputs = {"continuous": (data["quartic"],qpoints,(2,1),dim),
              "cubic": (data["cubic"],points,(1,0),dim),
              "grid": (data["grid"],grid,(0,0),dim),
              "historical": (data["old"],old,(0,0),dim)}
    stats = {key:evaluate(coef,degree,n)
             for key,(coef,_,degree,n) in inputs.items()}
    assert stats["historical"][2] < stats["cubic"][2] < stats["continuous"][2]
    return inputs, stats
