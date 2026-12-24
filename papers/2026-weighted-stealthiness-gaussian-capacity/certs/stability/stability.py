"""Five scalar comparisons for stability, followed by two curvature checks."""
from fractions import Fraction as F
from math import factorial
if not __debug__:raise RuntimeError('enable assertions')
for d in (2,8,24):
    v=F(22,7)**(d//2)/factorial(d//2)
    r=F(1,8)
    assert 2*F(22,7)**2*v*r*r/(d+2) < F(1,2)
    print(d,'close radius divided by sqrt(H(0))',r,'variance factor <= 2 for eps <= 1/2')
p=F(22,7)
assert 4*p**2/15 < 3
assert F(448,100000)/18 > F(1,5000)
assert F(4096,60)/p>1 and F(2**29,65520)/p>1
for d in range(3,8):
    assert p**4/2*(F(1,(d+2)**2)+F(1,(d+2)*(d+4)))<4
    assert 2*p**2/(d+2)<4
