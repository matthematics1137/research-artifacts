"""Orbit averages and a cubic trace estimate for a 48-column extension."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product, combinations
import numpy as np


def distance(left, right):
    return ((left[:,None,:]-right)**2).sum(2)


def norm(vector):
    return int(vector@vector)


def bits(word):
    return np.array([(word >> i) & 1 for i in range(24)], dtype=object)


def comparator(code, order, threshold, dim):
    def key(v):
        return (*map(int, v % 4), int(v.sum() % 8))
    reps = {}
    for parity in (0, 1):
        for coord in product(range(parity-4, 5, 2), repeat=4):
            vec = np.array(coord, dtype=object)
            residue = key(vec)
            if residue not in reps or norm(vec) < norm(reps[residue]):
                reps[residue] = vec
    histogram = Counter(map(norm, reps.values()))
    assert max(histogram) < 5**2 and len(reps) == order
    basis = np.array([[0,0,2,2],[0,0,2,0],[1,-1,1,1],[4,2,2,0]], dtype=object)
    motif = np.array([(a,i,j,h) for a in (0,1)
                      for i,j in product((0,1+2*a), repeat=2)
                      for h in range(2)], dtype=object)@basis
    keys = set(map(key, motif))
    assert len(keys) == len(motif) and keys <= reps.keys()
    def survives(v):
        counts = Counter((-motif@v) % 8)
        return any(counts[i] != counts[i+4] for i in range(4))
    residual = Counter(norm(v) for v in reps.values() if survives(v))
    cutoff = threshold-max(residual)
    edge = np.ones(24, dtype=object)
    edge[4] = -3
    assert sum(int(b) << i for i,b in enumerate(edge//2 % 2)) in code
    assert edge.sum() % 8 == 4 and norm(edge[4:]) == cutoff and survives(edge[:4])
    score = len(keys)*Q(threshold, cutoff)**(dim//2)
    return cutoff, {"classes": [list(row) for row in sorted(histogram.items())],
                    "survivors": [list(row) for row in sorted(residual.items())],
                    "boundary_sites": len(keys), "comparison": str(score),
                    "last_improving_count": (score.numerator-1)//score.denominator}


def prove(data,extra=None,quadratic=None,full=None):
    # Object arrays use unbounded Python integers, including for all input checks.
    base, first, second, seeds = (np.array(data[key], dtype=object) for key in
                                  ("base", "extra", "alternate", "roots"))
    third = np.array(data['third'],dtype=object)
    dim = base.shape[1]
    assert dim == 20 and all(m.ndim == 2 and m.shape[1] == dim for m in (first,second,third,seeds))
    codewords = [0]
    for shift in range(12):
        word = (1<<23)+sum(1 << (shift+i) for i in (0,1,5,6,7,9,11))
        codewords += [v ^ word for v in codewords]
    code = set(codewords)
    weights = Counter(v.bit_count() for v in code)
    assert weights == {0:1, 8:759, 12:2576, 16:759, 24:1}
    assert len(code) == len(codewords) == 2**12
    shortened = {v>>4 for v in code if v % 16 == 0}
    units = 8
    full_index = 2*4**24//(2*len(code))
    assert full_index == units**12
    volume = Q(2*4**dim, len(shortened)*units**(dim//2))
    order = int(volume**2)
    assert order == volume**2 and order == 2**2 * 2**4
    minimum = min(k for k in weights if k)
    threshold = min(4*minimum, 2*4**2, ((24+15)//16)*16)
    assert threshold == 4*minimum
    cutoff, counts = comparator(code, order, threshold, dim)
    assert cutoff == 28 and units == 8
    tails = {v>>4 for v in code}
    vector24 = np.array([1<<i for i in range(24)], dtype=object)
    def in_dual(row):
        return (row % 2 == row[0] % 2).all() and (row//2 % 2)@vector24[:dim] in tails
    assert all(map(in_dual, np.vstack((base, first, second, third, seeds))))
    identity = np.eye(24, dtype=object)
    generators = np.vstack([4*(identity[:23]-identity[23]), 8*identity[23],
                            [2*bits(codewords[1<<i]) for i in range(12)],
                            np.ones(24,dtype=object)-4*identity[23]])
    def action(matrix):
        assert np.array_equal(matrix@matrix.T,4*identity)
        assert not matrix[:4,4:].any() and not matrix[4:,:4].any()
        images = generators@matrix
        assert not (images % 2).any()
        images //= 2
        parity = images[:,0] % 2
        assert (images % 2 == parity[:,None]).all()
        assert (images.sum(1) % 8 == 4*parity).all()
        assert set((images//2 % 2)@vector24) <= code
        return matrix[4:,4:]
    block = 2*identity
    for word in codewords:
        if word.bit_count() == 8 and word % 16 == 15:
            idx = np.flatnonzero(bits(word-15))
            block[np.ix_(idx,idx)] -= 1
    block[:4,:4] -= 1
    block[:4] *= -1
    actions = {-1:action(block)}
    for pos,perm in enumerate(data["perms"]):
        assert sorted(perm) == list(range(24))
        actions[-2-pos] = action(2*identity[:,perm])
    tags = [3,6,0,2,7,8,9,10]
    roots = dict(zip(tags,seeds,strict=True))
    assert list(map(norm,seeds)) == [32,48,36,36,32,48,40,40]
    vectors, lookup = [], {}
    def move(vec,word,reverse=False):
        vec=vec.copy()
        for step in (reversed(word) if reverse else word):
            assert -1-len(data['perms']) <= step < len(codewords)
            if step >= 0 and step not in actions:
                actions[step] = action(2*np.diag(1-2*bits(codewords[step])))
            vec = vec@(actions[step].T if reverse else actions[step])
            assert not (vec % 2).any()
            vec //= 2
        return vec
    for tag,*word in data["words"]:
        vec=move(roots[tag],word)
        assert norm(vec) == norm(roots[tag]) and tuple(vec) not in lookup
        lookup[tuple(vec)] = tag
        vectors.append(vec)
    def histogram(batch):
        freqs = Counter(lookup[tuple(v)] for v in batch)
        return [freqs[tag] for tag in tags]
    def clique(batch):
        costs = distance(batch, batch)
        assert np.count_nonzero(costs) == len(batch)*(len(batch)-1)
        assert costs.max() <= cutoff
    clique(base)
    clique(second)
    rows = []
    for indices in data["cliques"]+data["oldcliques"]+data["liftcliques"]:
        assert all(0 <= j < len(vectors) for j in indices)
        aux = np.array([vectors[j] for j in indices], dtype=object)
        clique(aux)
        rows.append(histogram(aux))
    liftrows = rows[len(data["cliques"])+len(data["oldcliques"]):]
    old = rows[len(data["cliques"]):len(data["cliques"])+len(data["oldcliques"])]
    rows = rows[:len(data["cliques"])]
    def exceptional(left, right):
        return histogram((left[:,None,:]-right)[distance(left,right)>cutoff])
    size = len(first)
    assert size == len(second)
    for test in (first, second):
        assert (distance(test, base)>0).all()
    costs = distance(first, first)
    assert np.count_nonzero(costs) == size*(size-1)
    active = int((costs>cutoff).any(axis=1).sum())
    cross1 = exceptional(first, base)
    cross2 = exceptional(second, base)
    internal = exceptional(first, first)
    blend = Q(4,5)
    multipliers = [Q(2,5), Q(1,15), Q(2,15)]
    assert 0 <= blend <= 1 and min(multipliers) >= 0
    def dot(col):
        return sum(s*t for s,t in zip(multipliers,col,strict=True))
    intercept = size*(1-sum(multipliers))
    slopes = [size*dot(col)-blend*u-(1-blend)*v
              for col,u,v in zip(zip(*rows,strict=True),cross1,cross2,strict=True)]
    # Restricted projection minus half the identity has squared norm at most active/4.
    loss = [blend**2 * active*b/4 for b in internal]
    assert min(slopes) >= 0 and 0 < intercept <= size
    def excluded(rank):
        return rank < intercept and all(
            s == b == 0 or 4*(intercept-rank)*s > b
            for s,b in zip(slopes,loss,strict=True))
    rank = max(r for r in range(size) if excluded(r))
    assert all(excluded(r) for r in range(rank+1))
    previous = len(base)+rank+1
    # Independently replay the previous single-extension estimate for comparison.
    old_mult = [Q(1,8), Q(1,24), Q(1,2)]
    old_base = size*(1-sum(old_mult))
    assert min(old_mult) >= 0 and old_base.denominator == 1
    old_rank = int(old_base)-1
    for col, overlap, weight in zip(zip(*old,strict=True),cross1,internal,strict=True):
        gain = size*sum(a*b for a,b in zip(old_mult,col,strict=True))-overlap
        assert gain >= 0 and (not weight or
            4*(old_base-old_rank)*gain > old_rank*(1-Q(old_rank,size))*weight)
    historical = len(base)+old_rank+1
    # For the third set every ordered internal exception is assigned a word.
    n = len(third)
    assert n == 2*size and (distance(third,base)>0).all()
    inside = distance(third,third)
    assert np.count_nonzero(inside) == n*(n-1)
    cross3 = exceptional(third,base)
    square = exceptional(third,third)
    # Count all ordered length-three closed walks, by allocating a third
    # of each walk to each of its three squared edge moduli.
    cube = [0]*len(tags)
    triangles = 0
    for i,j,k in combinations(range(n),3):
        if min(inside[i,j],inside[j,k],inside[k,i]) <= cutoff:
            continue
        triangles += 1
        for x,y in ((i,j),(j,k),(k,i),(j,i),(k,j),(i,k)):
            cube[tags.index(lookup[tuple(third[x]-third[y])])] += 1
    assert sum(cube) == 6*triangles
    # p(t) >= 0 and p(t)+delta >= t on t >= -1. Verify as polynomials.
    delta = Q(13,36)
    def mul(p,q):
        ans = [0]*(len(p)+len(q)-1)
        for i,x in enumerate(p):
            for j,y in enumerate(q):
                ans[i+j] += x*y
        return ans
    poly = [Q(2,9)*x for x in mul([1,1],mul([Q(1,4),1],[Q(1,4),1]))]
    diff = [poly[0]+delta,poly[1]-1,*poly[2:]]
    assert diff == [Q(2,9)*x for x in mul([3,1],mul([-Q(3,4),1],[-Q(3,4),1]))]
    assert 0 < delta < 1 and min(poly)>0
    alpha = Q(17,20)
    lam = [Q(6,5),Q(21,2),Q(4,5),Q(8),Q(18,5)]
    assert 0 < alpha < 1 and min(lam)>0
    const = alpha*n+(1-alpha)*size-sum(lam)
    trace_slopes = [sum(q*b for q,b in zip(lam,col,strict=True))-alpha*y-(1-alpha)*x
                    for col,x,y in zip(zip(*liftrows,strict=True),cross2,cross3,strict=True)]
    error = [alpha*(poly[2]*x+poly[3]*y) for x,y in zip(square,cube,strict=True)]
    slack = [x-y for x,y in zip(trace_slopes,error,strict=True)]
    assert min(slack)>=0
    # The two bounds force const <= alpha*n*p(0) + (1+alpha*delta)*rank.
    needed = (const-alpha*n*poly[0])/(1+alpha*delta)
    excluded_rank = (needed.numerator-1)//needed.denominator
    margin = const-alpha*n*poly[0]-(1+alpha*delta)*excluded_rank
    assert 0 < margin <= 1+alpha*delta and excluded_rank < n
    lower = len(base)+excluded_rank+1
    lift = dict(size=n,rows=liftrows,cross=cross3,square=square,cube=cube,
                triangles=triangles,blend=str(alpha),weights=list(map(str,lam)),
                polynomial=list(map(str,poly)),delta=str(delta),constant=str(const),
                slopes=list(map(str,trace_slopes)),error=list(map(str,error)),
                slack=list(map(str,slack)),required_rank=str(needed),margin=str(margin))
    assert historical < previous < lower <= order
    if extra is not None:
        import extension
        result=extension.prove(extra,base,roots,move,in_dual,distance,liftrows+rows+old)
        assert lower < result["lower"] <= order
        counts["fourth"]=result
    if quadratic is not None:
        import fifth
        counts["fifth"]=fifth.prove(quadratic,base,roots,move,in_dual,distance,liftrows+rows+old)
    if full is not None:
        import frame
        counts["frame"]=frame.prove(full,base,quadratic["points"],roots,move,in_dual,distance,liftrows)
    return dict(counts, base=len(base), extras=size, words=len(vectors), rows=rows,
                cross=[cross1,cross2], internal=internal, active=active,
                intercept=str(intercept), slopes=list(map(str,slopes)),
                loss=list(map(str,loss)), previous_rank=rank, previous=previous,
                lift=lift, excluded_rank=excluded_rank,
                boundary=str(Q(cutoff, units)), top=str(Q(threshold, units)),
                lower=lower, upper=order, historical=historical, old_rows=old)
