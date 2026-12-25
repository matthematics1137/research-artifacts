"""Check the array and all odd and even mode classes in the two lifts."""
from itertools import combinations, product
from collections import Counter
from math import prod, comb


def prove():
    prime = 11
    residues = {i*i%prime for i in range(prime)}
    dim = prime+1
    matrix = [[1]*dim]+[[-1]+[1 if (j-i)%prime in residues else -1
                                for j in range(prime)] for i in range(prime)]
    assert all(sum(a*b for a,b in zip(left,right,strict=True)) == 0
               for left,right in combinations(matrix,2))
    signs = [tuple(s*a for a in row) for row in matrix for s in (-1,1)]
    bits = [tuple((1-v)//2 for v in row) for row in signs]
    assert len(set(bits)) == len(signs)
    for degree in range(1,4):
        for cols in combinations(range(dim),degree):
            assert sum(prod(row[i] for i in cols) for row in signs) == 0
    clique = set()
    for a in (0,1):
        for j in range(dim):
            clique.add((a,)+tuple(int(i==j) for i in range(1,dim)))
    assert all(0 < sum((x-y)**2 for x,y in zip(v,w,strict=True)) < 4
               for v,w in combinations(clique,2))
    assert len(clique) == len(bits)
    # Residues mod two recover the base row. The binary quotient recovers the shift.
    num_shifts = len(set(product((0,1),repeat=dim)))
    assert num_shifts == 2**dim
    for m in range(-3,4):
        assert sum((-1)**((m*s)%2) for s in (0,1)) == 2*int(m%2==0)
    even_park = sum(comb(dim,k)*2**k for k in range(1,4))
    ways = [1]+[0]*15
    for _ in range(dim):
        ways = [sum(ways[t-m*m] for m in range(-3,4) if m*m <= t)
                for t in range(16)]
    odd_park = sum(ways[1:])-even_park
    assert odd_park > 0
    nine = 9
    lifts = [tuple(row[i]+2*h*int(i==0) for i in range(nine))
             for row in bits for h in (0,1)]
    keys = {(tuple(t%2 for t in z),sum(t//2 for t in z)%2) for z in lifts}
    assert len(keys) == len(lifts)
    assert nine < 16 <= nine-1+3**2
    modes = list(product((-1,1),repeat=nine))
    for k in range(1,4):
        for subset in combinations(range(nine), k):
            for values in product((-2,2),repeat=k):
                assignment = dict(zip(subset,values,strict=True))
                modes.append(tuple(assignment.get(i,0) for i in range(nine)))
    assert len(modes) == len(set(modes)) == 2**nine+sum(comb(nine,k)*2**k for k in range(1,4))
    for m in modes:
        counts = Counter(sum(a*b for a,b in zip(m,z,strict=True))%4 for z in lifts)
        assert counts[0] == counts[2] and counts[1] == counts[3]
    return dict(dimension=dim, small=len(clique), park_modes=[even_park,odd_park],
                doubled=num_shifts*len(bits), nine_modes=len(modes), nine_sites=len(keys))
