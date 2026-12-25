"""Exact origin, tail signs, polynomial conversions and interpolation tools."""
from fractions import Fraction as F
from math import comb, factorial as fac, lcm
from ast import literal_eval
from pathlib import Path
import sys
if not __debug__:raise ValueError("assertions required")
d=int(sys.argv[1])
spec,data=literal_eval(Path(f'cert{d}.txt').read_text())
dim,ss,hh,cc,uu,qq,al,tt,n,m,p=spec
assert d==dim and 3<=d<=7 and 8<=n<=119 and 1<=m<=30 and 2<=p<=12
pairs=[(i,j) for i in range(p) for j in range(i,p)]
assert len(data)==n+1+3+2*p+len(pairs)*(m+1)
assert all(type(t) is int for t in spec+data)
s,h,C,q,alpha,tap=(F(x,100) for x in (ss,hh,cc,qq,al,tt))
u=F(uu,10**6)
assert 0<u<1 and C>0 and s>=1 and 0<q<h and 0<alpha<1 and tap>=0
top=h+q
def atan(k):
 return sum(F((-1)**i,k**(2*i+1)*(2*i+1)) for i in range(110))
pi=16*atan(5)-4*atan(239)
pad=F(1,10**145)
V=(pi/4)**(d//2)/fac(d//2) if d%2==0 else pi**(d//2)*fac(d//2)/fac(d)
def tail(c,r):
 n=len(c)-1
 a=[sum(v*comb(i,j)*r**(i-j) for i,v in enumerate(c) if i>=j)*32**j/comb(n,j) for j in range(n+1)]
 den=lcm(*(v.denominator for v in a))
 def prove(b,k):
  if min(b)>=0:return 1
  assert min(b[0],b[-1])>=0 and k<60, (k,b[0]<0)
  l,r=[],[]
  for i in range(n,-1,-1):
   l.append(b[0]<<i)
   r.append(b[-1]<<i)
   b=[x+y for x,y in zip(b,b[1:])]
  return prove(l,k+1)+prove(r[::-1],k+1)
 return prove([int(v*den) for v in a],0)
from functools import cache
@cache
def lag(i,k):
 t=F((-2)**k,fac(k))
 for j in range(k,i):t*=F(d+2*j,2*(1+j-k))
 return t
f=[F(t,10**32) for t in data[:n+1]]
begin=n+4+2*p
R0,D1,D2,*cross=[F(t,10**32) for t in data[n+1:begin]]
center0,center1=cross[:p],cross[p:]
det=center0[0]*center1[1]-center0[1]*center1[0]
assert det
print('center determinant sign',1 if det>0 else -1)
p0=R0/C**2
def psd(M):
 if not M:return
 a=M[0][0]
 assert a>0
 psd([[row[j]-row[0]*M[0][j]/a for j in range(1,len(M))] for row in M[1:]])
rows=[[F(v,10**32) for v in data[i:i+len(pairs)]] for i in range(begin,len(data),len(pairs))]
for degree,row in enumerate(rows):
 gram=[[0]*p for _ in range(p)]
 for (i,j),v in zip(pairs,row):gram[i][j]=gram[j][i]=v
 if degree==0:
  gram=[[R0,D1]+center0,[D1,D2]+center1]+[[a,b]+r for a,b,r in zip(center0,center1,gram)]
 psd(gram)

def conv(e):
 return [sum(e**i*f[i]*lag(i,j) for i in range(j,len(f))) for j in range(len(f))]
U=conv(1)
H=[v/s**d for v in conv(-1)]
def floor(t,D):return t.numerator*D//t.denominator
print('tails',tail([-v for v in U],F(floor((pi-pad)*s*s,10**16),10**16)),
      tail(H,F(floor((pi-pad)*top**2/s**2,10**16),10**16)))
assert min(U[0],H[0])>0
margin=u*(H[0]-R0)-(V+10*pad)*U[0]
D0=H[0]-2*D1
charge=D0-D2/u
assert 0<charge<2 and 0<D0 and charge<=D0 and u*D0+margin>0
bound=u**2*D0/(u*D0+margin)
assert H[0]<2 and u*H[0]+margin>0
print('endpoint',floor(bound,10**11)+1,'charge floor /10^6',floor(charge,10**6))
def angular(column):
 Z=[F(0)]*(m+1)
 v,w=Z[:],[F(1)]+Z[1:]
 for i,t in enumerate(column):
  Z=[z+t*y/R0 for z,y in zip(Z,w)]
  v,w=w,[((2*i+d-2)*y-i*z)/(i+d-2) for y,z in zip([F(0)]+w,v)]
 return Z
ZZ=[angular(column) for column in zip(*rows)]
pi=F(floor(pi,10**130),10**130)
Q=10**150
def poly(c):
 a=[floor(t,Q) for t in c[::-1]]
 def ev(j,k):
  assert k>0 and abs(j)<=k
  v=0
  for b in a:v=v*j//k+b
  return v
 return ev

B=[F(1)]
for i in range(1,81):B.append(-B[-1]*64*pi*pi/(2*i*(2*i+d)))
assert abs(B[-1])<F(1,10**52)
ball=poly(B[:-1])
def K(j,k):return ball(j,64*k)
A=pi/s**2
assert sum(abs(b)*68**i for i,b in enumerate(H))<10**83
R=poly([v*68**i for i,v in enumerate(H)])
E=poly([F((-1)**i,fac(i)) for i in range(103)])
def fourier(i,G):
 z=floor(A*i*i/(G*G),Q)
 b=E(z,128*Q)
 for _ in range(7):b=b*b//Q
 return b*R(z,68*Q)//Q
# L2 bound and coordinate moments.
assert sum(a*a*lag(i,0) for i,a in enumerate(f))**2 * (V*2**d+pad*2**d*10)**2 < 300**4*(2*s*s)**d
assert V*2**d < 6
for j in (3,8):
 t=abs(fac(2*j)*A**j*sum(H[i]*F((-1)**(j-i),fac(j-i)) for i in range(j+1)))
 assert t+1+600*7**(2*j)<(10**8 if j==3 else 10**19)
from functools import cache
@cache
def weights(step):
 rows=[]
 for i in range(15*step):
  row=[]
  for j in range(16):
   y=(-1)**(15-j)*comb(15,j)
   for k in range(16):
    if k!=j:y*=i-step*k
   row.append(y)
  rows.append(row)
 den=fac(15)*step**15
 assert max(sum(map(abs,row)) for row in rows)<10**6*den
 return rows,den
def samples(fun,end,G):
 assert G>=400
 # Return scale Q, error < 1e-22.
 step=G//400
 rows,den=weights(step)
 a=[]
 for i in range(0,end+1,15*step):
  v=[fun(i+k*step) for k in range(16)]
  a.extend(sum(x*y for x,y in zip(row,v))//den for row in rows)
 return a[:end+1]
