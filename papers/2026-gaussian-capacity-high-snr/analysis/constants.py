"""SYNTHETIC. Directed checks of scalar constants, using only exact rationals.
Symbols refer to Sections 3 through 5 of the paper. No mixture fit.
"""
from fractions import Fraction as F
from math import isqrt, factorial

def upperroot(x):
    x=F(x)
    den=10**18
    a=isqrt(x.numerator*den**2//x.denominator)
    assert F(a,den)**2<=x<F(a+1,den)**2
    return F(a+1,den)
def upperexp(x):
    x=F(x)
    assert 0<x<=1
    val=sum(x**i/factorial(i) for i in range(24))
    return val+x**24/factorial(24)/(1-x/25)
def check(name,x,bound):
    print(name,"strict upper endpoint",format(float(x),'.13g'),"below",float(bound))
    assert x<bound
if __name__=="__main__":
    # Uniform quadrature envelope. With pi>3, m>=8 and j²>=j the exponent exceeds 16 j.
    tailbase=1/sum(F(16)**i/factorial(i) for i in range(21))
    check("spacing row remainder",2*tailbase/(1-tailbase),F(".0001"))
    check("quadrature",F("10.001")*upperexp(F(1,2))*upperroot(F(17,16)),F("17.1"))
    check("overshoot",F("17.1")*upperexp(F(".1")),F(19))
    # M^(5/4) exp(-M) is decreasing above 8. r^m/beta <= exp(1-M)/2.
    k=upperroot(19)*upperroot(upperroot(8))
    minus8=1/sum(F(8)**j/factorial(j)for j in range(38))
    check("unnormalized error",k*minus8,F(".0025"))
    check("M times variance error",8*upperroot(2)*k*minus8*upperexp(1)/2/F(".9975"),F(".038"))
    check("normalized",F(19)/F(".9975")**2,F(20))
    # 1-e^-x >= x-x²/2, with x=1/(20M) at M>=8.
    assert F(1,20)-F(1,6400)>F(".038")
    assert F(1,2)-(upperroot(2)-1)/12>F(".46")
    # Rational r↔t parametrization. Compare eigensum trace and rotation kernel
    # amplitude squared and y², z² coefficients against the Mehler form.
    n=0
    for i in range(1,128):
        r=F(i,128)
        t=(1-r)/(1+r)
        beta=2*r/(1+r*r)
        P=beta/(1-beta)
        d=(1-r*r)/(1+r*r)
        assert d*d==1-beta**2 and t*t*(1+2*P)==1
        assert (1-r*r)/(1-r)**2==1/t
        assert (1+r*r-2*r)/(8*t*(1-r*r))==F(1,8)
        assert (1+r*r+2*r)/(8*t*(1-r*r))==1/(8*t*t)
        assert 2/(1+t*t)==1+beta
        assert (1+d)==beta/r
        # After normalization by sqrt(phi), component square-completion width.
        assert F(1,2)/(1-beta)-F(1,4)==1/(4*t*t)
        n+=1
    print("algebraic parameter choices",n)
