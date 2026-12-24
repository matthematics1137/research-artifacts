"""Common exact LP endpoints for the lower and upper checkers."""
from fractions import Fraction
dims=(*range(3,8),*range(9,21))
unit=10**11
lower=dict(zip(dims[:5],(77974650000,64770000000,52497900000,41767300000,32745500000)))
old=dict(zip(dims[:5],(77929478800,64726018600,52429790900,41750651800,32737841800)))
cost=dict(zip(range(9,17),[Fraction(j,10000) for j in
    (51403,67593,89538,119373,160056,215700,292010,396940)]))
cost.update(zip(range(17,21),[Fraction(j,1000) for j in (54162,74158,101858,140315)]))
lower.update((d,unit//c) for d,c in cost.items())
