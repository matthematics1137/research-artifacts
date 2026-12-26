from common import root
from params import config,settings
from fractions import Fraction as F
from decimal import Decimal
from pathlib import Path
import sys
folder=Path(sys.argv[1])
print("d | C | b | b-C | LP lower | LP upper | boxes | wall s | max KiB")
def dec(n):
    return f"{n//10**11}.{n%10**11:011d}"
def milli(n):
    return f"{n//1000}.{n%1000:03d}"
for d in settings:
    seconds=Decimal(0)
    rss=0
    for stage in ('primal','dual','bessel'):
        file=folder/(stage+str(d))
        log=file.with_suffix('.stdout').read_text().splitlines()
        parts=log[-1].split()
        assert parts[:3]==[stage.upper(),'PASS',str(d)]
        assert file.with_suffix('.stderr').stat().st_size==0
        sec,_,mem,_=file.with_suffix('.time').read_text().split()
        seconds+=Decimal(sec)
        rss=max(rss,int(mem))
        if stage=='primal': upper=int(parts[-1])
        if stage=='dual': C=F(parts[3])
        if stage=='bessel':
            b=F(parts[3])
            boxes=int(log[-2].split()[2])
            assert log[-2].endswith(', 0]')
    c,t=config[d][:2]
    assert 1000*C==c<t==1000*b
    lower=10**11//C
    assert F(lower,10**11)<=1/C<F(upper,10**11)
    print(d,milli(c),milli(t),milli(t-c),dec(lower),dec(upper),boxes,seconds,rss,sep=' | ')
assert (folder/'bessel24.stdout').read_text().endswith('CONTROL PASS, origin FAIL\n')
print("Control 24 confirmed")
