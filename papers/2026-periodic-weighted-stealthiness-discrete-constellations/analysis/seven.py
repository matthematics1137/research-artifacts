"""Marginal and coupled exclusions on the tenth roots in Q(sqrt(5))."""
from itertools import combinations_with_replacement, permutations
from math import comb


def positive(a,b):
    if a >= 0 and b >= 0:
        return a+b > 0
    if a <= 0 and b <= 0:
        return False
    return (a*a-5*b*b)*a > 0


def retained_tuples():
    return [(0,0,2,4,4,7,7),(0,1,2,4,5,7,8)]


def exclude(data, frame):
    rows = iter(data)
    size = frame+1
    assert size == 7
    cos4 = [(4,0),(1,1),(-1,1),(1,-1),(-1,-1)]
    sin2 = [(0,0),(2,0),(1,1),(1,1),(2,0)]
    for table in (cos4,sin2):
        table.extend([(-a,-b) for a,b in table])
        # x(n+2) = 2 cos(pi/5) x(n+1) - x(n)
        for index, (a,b) in enumerate(table):
            c,d = table[(index+1)%10]
            u,v = table[(index+2)%10]
            assert (2*(u+a),2*(v+b)) == (c+5*d,c+d)
    single = [(cos4[i],cos4[2*i%10],sin2[i],sin2[2*i%10]) for i in range(10)]

    def reject(matrix):
        direction = next(rows)
        assert len(matrix) == size and len(direction) == len(matrix[0])
        assert all(type(x) is int for x in direction)
        scores = [(sum(x*u for x,(u,v) in zip(direction,row,strict=True)),
                   sum(x*v for x,(u,v) in zip(direction,row,strict=True))) for row in matrix]
        total1,total2 = map(sum,zip(*scores))
        assert all(positive(total1-u,total2-v) for u,v in scores)

    def joint(i,j):
        return single[i]+single[j]+(cos4[(i+j)%10],sin2[(i+j)%10],
                                    cos4[(i-j)%10],sin2[(i-j)%10])

    keep = retained_tuples()
    marginal = coupled = 0
    retained = []
    for indices in combinations_with_replacement(range(10),size):
        if indices[0] or any(tuple(sorted((j-origin)%10 for j in indices)) < indices
                             for origin in indices):
            continue
        if indices in keep:
            retained.append(indices)
        else:
            reject([single[i] for i in indices])
            marginal += 1
    assert retained == keep and (marginal+len(keep))*10 == comb(9+size,size)
    for pos,left in enumerate(keep):
        for other in keep[pos:]:
            for right in sorted(set(permutations(other))):
                if any(x == y and u > v for x,y,u,v in
                       zip(left,left[1:],right,right[1:])):
                    continue
                reject([joint(i,j) for i,j in zip(left,right,strict=True)])
                coupled += 1
    end = object()
    assert next(rows,end) is end and len(data) == marginal+coupled
    return size, marginal, coupled
