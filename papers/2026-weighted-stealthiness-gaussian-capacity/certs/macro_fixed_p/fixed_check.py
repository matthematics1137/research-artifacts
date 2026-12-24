"""Rational margins for the narrow band and the local phase."""
from fractions import Fraction as Q

low,high=Q('1.899'),Q('2.101')
for power in (2,3):
    assert Q('.86')<(2/high)**power
    assert (2/low)**power<Q('1.17')
assert Q('3.96')/(2*high)>Q('.94')
assert 2/low<Q('1.06')
assert Q('1.17')*(high-2)**2/2<Q('.04')*Q('.94')
assert 4-Q('.01')/3>Q('3.96')
gain=1-Q(117,188)*Q(21,19)
assert gain>0 and Q('.43')>Q('1.06')/3

# Uniform large n inequalities for k, with n >= 1000.
for radius,margin,root in [('.4','.15','.35'),('.11','.04','.46')]:
    r,u,v=map(Q,(radius,margin,root))
    z=2-r
    err=r/(2*z)+1/(2000*z)+1/(4000000*z*z)
    assert Q(1,4)-err>v*v
    assert err<(Q(1,2)+v)*u
assert Q('.4')*Q('.35')>Q('.13')
assert Q('.11')*Q('.54')<Q('.08')
assert (high-2)**2+Q('.01')**2<Q('.11')**2
assert (Q('4.01')/low)**2<9 and 3/(2*low)<1
# Multiply by d^2, using 0 < d <= 1 and y <= 4.01.
assert 4 + max(0, (Q("4.01")/low)**2 - 4) < 9
assert Q('.4')-Q('.01')/2==Q('.395')>Q(1,6)
print("Fixed-power rational margins pass. Relative saving factor in the integral estimate",gain)

from mpmath import iv as m
m.dps=35
absolute=m.mpf(gain.numerator)/gain.denominator/300/4/10/m.pi*m.sqrt(m.mpf(19)/21)
assert absolute>m.mpf('0.000007875')
print("Lower coefficient of tanh L in the guaranteed rate gain",absolute)
for P in ('0.01','1','100','1000'):
    beta=m.mpf(P)/(1+m.mpf(P))
    improvement=absolute*m.sqrt(1-beta**2)
    print("P",P,"guaranteed additive rate gain at least",improvement.a)
