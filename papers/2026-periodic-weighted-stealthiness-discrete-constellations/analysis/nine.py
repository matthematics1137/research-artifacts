"""Exact polynomial, integer Bernstein certificates and reciprocal ceiling."""
from functools import cache
from fractions import Fraction as Q
from math import comb, lcm, ceil
from itertools import combinations_with_replacement
import numpy as np


def polynomial(data):
    identity = np.eye(31,dtype=object)
    elem, mixed, powers, absolute = identity[:10],identity[10:20],identity[20:30],identity[30]
    k,c,r = (Q(*data[key]) for key in ("k","c","r"))
    assert min(k,c,r) > 0
    j = 7*k/18
    weight = c*(1+1/r)
    s_part = elem[9]+Q(8,9)*elem[8]
    u_part = Q(1,9)*(elem[8]+2*elem[7])
    v = Q(*data.get("v",[1,1]))
    assert v > 0
    z = (4*v-1)*s_part+2*v*v*(u_part-elem[0])-(1+c*(1+r))*(elem[0]-elem[8]-elem[9])-56*k/81*elem[8]
    z -= (Q(1,9)+weight/9+2*weight**2/(7*k))*mixed[0]+Q(1,18)/j*mixed[1]+Q(1,18)/k*mixed[2]
    z += (Q(1,9)+c)*mixed[8]
    assert all(len(data[key]) == 10 for key in ("E","P","T"))
    raw = np.array(data["E"]+data["P"]+data["T"]+[data["absH"]],dtype=object)
    assert raw[0] > 0 and raw[30] < 0 and z[30] == 0 and data["Z"] >= 0
    assert all(x <= 0 for x in raw[4:30])
    assert all(raw[20+i] == 0 for i in range(10) if i != 7) and raw[19] == 0
    assert raw[27] < 0 and not z[20:30].any()
    f = raw+data["Z"]*z
    cap = Q(raw[0],-2*raw[30])
    assert 0 < cap <= Q(23221,1000000)
    return raw,z,f,cap


@cache
def group(size):
    if size > 0:
        one = np.array([1,4,6,4,1],dtype=object)
        cosine = np.array([-1,-4,-4,0,1],dtype=object)
        second = np.array([1,4,-2,-12,1],dtype=object)
        half = np.array([0,1,3,3,1],dtype=object)
        for t in range(5):
            def evaluate(coeff):
                return sum(v*t**j for j,v in enumerate(coeff))
            assert evaluate(one) == (1+t)**4
            assert evaluate(half) == t*(1+t)**3
            assert evaluate(cosine) == (2*t*t-(1+t)**2)*(1+t)**2
            assert evaluate(second) == 2*(2*t*t-(1+t)**2)**2-(1+t)**4
        count = size
    else:
        assert size in (-1,0)
        one = second = np.array([1],dtype=object)
        cosine = one*(size or 1)
        half = one*int(size == 0)
        count = 1
    def multiply(factors):
        result = np.array([1],dtype=object)
        for factor in factors:
            result = np.convolve(result,factor)
        return result
    def elementary(symbol):
        return np.stack([comb(count,i)*multiply([symbol]*i+[one]*(count-i))
                         for i in range(count+1)])
    elem = elementary(cosine)
    powers = elementary(second)
    mixed = np.zeros_like(elem)
    for i in range(count):
        mixed[i] = count*comb(count-1,i)*multiply([cosine]*i+[second]+[one]*(count-1-i))
    absolute = multiply([half]*count)
    binomials = [comb(len(absolute)-1,i) for i in range(len(absolute))]
    common = lcm(*binomials)
    factors = np.array([common//b for b in binomials],dtype=object)
    return elem*factors, mixed*factors, powers*factors, absolute*factors


def tensor(coeff, minus, parts):
    left, mid, right, term = coeff[:,:10],coeff[:,10:20],coeff[:,20:30],coeff[:,30]
    for code in [-1]*minus+[0]*(9-minus-sum(parts))+list(parts):
        elem,mixed,powers,absolute = group(code)
        width = len(elem)
        def contract(arr,mat):
            return np.stack([arr[...,i:i+width]@mat
                             for i in range(arr.shape[-1]-width+1)],axis=-1)
        left,mid,right = (contract(left,elem)+contract(mid,mixed),
                          contract(mid,elem),contract(right,powers))
        term = term[...,None]*absolute
    return (left[...,0]+right[...,0]+term).reshape(tuple(4*i+1 for i in parts))


def certify(arr, level=0):
    assert arr.dtype == object and type(arr.flat[0]) is int
    if arr.min() >= 0:
        return 1,level
    assert level < 64 and arr.ndim
    size = arr.shape[0]-1
    row = arr
    low,high = [],[]
    for j in range(size+1):
        low.append(row[0]*(1<<(size-j)))
        high.append(row[size-j]*(1<<(size-j)))
        row = row[:-1]+row[1:]
    n1,d1 = certify(np.stack(low,axis=-1,dtype=object),level+1)
    n2,d2 = certify(np.stack(high[::-1],axis=-1,dtype=object),level+1)
    return n1+n2,max(d1,d2)


def prove(f,cap):
    scale = lcm(*(v.denominator for v in f))
    coeff = np.array([[int(v*scale) for v in f]],dtype=object)
    assert all(v*scale == b for v,b in zip(f,coeff[0],strict=True))
    patterns = leaves = depth = 0
    for minus in range(10):
        for size in range(5-int(minus>0)):
            for parts in combinations_with_replacement(range(1,10-minus),size):
                if sum(parts) > 9-minus:
                    continue
                patterns += 1
                count,levels = certify(tensor(coeff,minus,parts[::-1]))
                depth = max(depth,levels)
                leaves += count
    lower = ceil(1/cap)
    assert lower-1 < 1/cap <= lower
    return dict(patterns=patterns, leaves=leaves, depth=depth,
                cap=str(cap), reciprocal=str(1/cap), lower=lower,
                coefficients=[str(v) for v in f])
