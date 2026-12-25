"""Exact origin, tail signs, polynomial conversions and interpolation tools."""
from fractions import Fraction as F
from math import comb, factorial as fac, lcm
from ast import literal_eval
from pathlib import Path
import sys
if not __debug__:raise ValueError("assertions required")
d=int(sys.argv[1])
spec,data=literal_eval(Path(f'cert{d}.txt').read_text())
assert len(spec)==13
dim,ss,hh,cc,uu,qq,al,tt,mix,edge,profile,n,m=spec[:13]
assert dim==d and n<=239 and m<=24 and len(data)==n+m+2
assert all(type(x) is int for x in spec+data) and 43<=d<=54 and n>=8 and 0<=m<=24 and mix==12
assert edge==profile==0
s,h,C,q,alpha,tap=(F(x,100) for x in (ss,hh,cc,qq,al,tt))
if d>=50:s=F(ss,10**6)
u=F(uu,10**12)
assert 0<u<F(1,1000) and C>0 and s>=1 and 0<q<h and 0<alpha<1 and tap>=0
top=h+q
def atan(k):
 return sum(F((-1)**i,k**(2*i+1)*(2*i+1)) for i in range(165))
pi=16*atan(5)-4*atan(239)
pad=F(1,10**215)
V=(pi/4)**(d//2)/fac(d//2) if d%2==0 else pi**(d//2)*fac(d//2)/fac(d)
def tail(c,r):
 n=len(c)-1
 # Common denominator D*b^n. Translate in the variable bX.
 D=lcm(*(t.denominator for t in c))
 a,b=r.numerator,r.denominator
 z=[int(v*D)*b**(n-i) for i,v in enumerate(c)]
 for k in range(n):
  for i in range(n,k,-1):z[i-1]+=a*z[i]
 div=lcm(*(comb(n,i) for i in range(n+1)))
 v=[t*(32*b)**i*(div//comb(n,i)) for i,t in enumerate(z)]
 # Keep only lower ordinates with a common positive scaling.
 shift=max(0,max(map(abs,v)).bit_length()-1152)
 def prove(b,k):
  if min(b)>=0:return 1
  assert min(b[0],b[-1])>=0 and k<60, (k,b[0]<0)
  l,r=[],[]
  while b:
   l.append(b[0])
   r.append(b[-1])
   b=[(x+y)>>1 for x,y in zip(b,b[1:])]
  return prove(l,k+1)+prove(r[::-1],k+1)
 return prove([t>>shift for t in v],0)
from functools import cache
@cache
def lag(i,k):
 if i==k:return F((-2)**k,fac(k))
 return lag(i-1,k)*(d+2*i-2)/(2*(i-k))
f=[F(t,(10**32 if d<50 else 10**80)) for t in data[:n+1]]
p=[F(t,(10**32 if d<50 else 10**80))/C**2 for t in data[n+1:]]
def conv(e):
 return [sum(e**i*f[i]*lag(i,j) for i in range(j,len(f))) for j in range(len(f))]
U=conv(1)
H=[v/s**d for v in conv(-1)]
def floor(t,D):return t.numerator*D//t.denominator
print('tails',tail([-v for v in U],F(floor((pi-pad)*s*s,10**16),10**16)),
      tail(H,F(floor((pi-pad)*top**2/s**2,10**16),10**16)))
assert min(p)>=0 and min(U[0],H[0])>0
margin=u*(H[0]-p[0]*C*C)-(V+10*pad)*U[0]
theta=F(mix,100)
D0=H[0]-2*theta*C**2*p[0]
charge=D0-theta**2*C**2*p[0]/u
assert 0<charge<=D0 and u*D0+margin>0
bound=u**2*D0/(u*D0+margin)
assert H[0]<2 and u*H[0]+margin>0
Z=[F(0)]*(m+1)
v,w=Z[:],[F(1)]+Z[1:]
for i,t in enumerate(p):
 Z=[z+t*y for z,y in zip(Z,w)]
 v,w=w,[((2*i+d-2)*y-i*z)/(i+d-2) for y,z in zip([F(0)]+w,v)]
assert p[0]>0
Z=[z/p[0] for z in Z]
pcap=floor(sum(p)/p[0],10**8)+1
assert pcap<10**18
scaleZ=pcap//(2*10**12)+1
pcap=pcap//scaleZ+1
Z=[z/scaleZ for z in Z]
P2=int(sum(i*(i-1)*(i+d-2)*(i+d-1)*t/(d*d-1) for i,t in enumerate(p))/p[0]/scaleZ)+1
pi=F(floor(pi,10**200),10**200)
Q=1<<704
def poly(c,dyadic=False):
 a=[floor(t,Q) for t in c[::-1]]
 def ev(j,k):
  assert abs(j)<=k
  v=0
  if dyadic:
   arg=j*Q//k
   for b in a:v=((v*arg)>>704)+b
  else:
   for b in a:v=v*j//k+b
  return v
 return ev
P=poly(Z)
B=[F(1)]
for i in range(1,121):B.append(-B[-1]*160*pi*pi/(2*i*(2*i+d)))
assert abs(B[-1])<F(1,10**52)
ball=poly(B[:-1])
def K(j,k):return ball(j,160*k)
A=pi/s**2
assert sum(abs(b)*112**i for i,b in enumerate(H))<10**145
R=poly([v*112**i for i,v in enumerate(H)],True)
E=poly([F((-1)**i,fac(i)) for i in range(135)],True)
def fourier(i,G):
 z=floor(A*i*i/(G*G),Q)
 b=E(z,128*Q)
 for _ in range(7):b=b*b//Q
 return b*R(z,112*Q)//Q
# L2 bound and coordinate moments.
assert sum(a*a*lag(i,0) for i,a in enumerate(f))**2 * (V*2**d+pad*2**d*10)**2 < 300**4*(2*s*s)**d
assert V*2**d < 6
for j in (3,4,8,12):
 t=abs(fac(2*j)*A**j*sum(H[i]*F((-1)**(j-i),fac(j-i)) for i in range(j+1)))
 assert t+1+600*7**(2*j)<(10**8 if j==3 else 10**10 if j==4 else 10**19 if j==8 else 10**26)
@cache
def weights(step):
 rows=[]
 for i in range(23*step):
  row=[]
  for j in range(24):
   y=(-1)**(23-j)*comb(23,j)
   for k in range(24):
    if k!=j:y*=i-step*k
   row.append(y)
  rows.append(row)
 den=fac(23)*step**23
 assert max(sum(map(abs,row)) for row in rows)<10**8*den
 return rows,den
def samples(fun,end,G):
 assert G>=400
 step=G//320
 rows,den=weights(step)
 a=[]
 for i in range(0,end+1,23*step):
  v=[fun(i+k*step)>>544 for k in range(24)]
  # Exact forward differences of the unrounded interpolation numerators.
  from operator import mul
  first=[sum(map(mul,row,v)) for row in rows[:24]]
  diff=[]
  while first:
   diff.append(first[0])
   first=[y-x for x,y in zip(first,first[1:])]
  for _ in rows:
   a.append((diff[0]//den)<<544)
   for k in range(23):diff[k]+=diff[k+1]
 return a[:end+1]
