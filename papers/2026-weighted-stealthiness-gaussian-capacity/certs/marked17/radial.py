"""All-mark tests and construction of linear midpoint multipliers."""
from fixed import *
import numpy as np
G=12800 if d==3 else 6400
mid=hh*G//100
rad=qq*G//100
lo,stop=mid-rad,mid+rad
end=2*stop+G//10
assert end<=50000 and mid==G*h and rad==G*q
T=10**21
S=10**8
L=10**8
def fl(x):return floor(x,T)
def rate(i):
 if d==3:
  return 63 if 100*i<90*G else 80 if 100*i<116*G else 100 if 100*i<142*G else 66 if 100*i<190*G else 83
 return 80 if i<G else 100
# Integer tables for H, the cost kernel and half-radius endpoint contributions.
Y=samples(lambda i:fourier(i-4,G),end+8,G)
K1=samples(lambda i:K(i*i,G*G),end,G)
K2=samples(lambda i:K((al*i)**2,(100*G)**2),end,G)
v=alpha**d
den=v*(1+2*tap)+tap*tap
k0=(v+tap)**2/den
assert 0<k0<1 and den>F(1,10000) and 0<=tap<=2
assert 40 * u * charge * k0 <= 8 * (d + 2)
print("curvature check", d, "passed")
au=fl(u*charge/den)
av=fl(v)
at=fl(tap)
bonus=fl(1/(1-u*k0))
pn=p[0].numerator
pd=p[0].denominator
aa=fl(2*C*p[0]*(1-theta))
bb=fl(2*C*p[0]*theta)
cc=fl(sum(p))+1
assert 0<=aa<=T and 0<=bb<=T and 0<cc<T
g2=8/q**2
assert G>=6400
aerr=fl(g2*2*C*p[0]*(1-theta)/(8*G**2))+1
berr=fl(g2*(2*C*p[0]*theta+sum(p))/(8*G**2))+1
def fourth(i):
 a,b,c,e,f=Y[i+2:i+7]
 return abs(a-4*b+6*c-4*e+f)*T//Q+T*10**8//G**6+100
def second(i):
 a,b,c=Y[i+3:i+6]
 return abs(a-2*b+c)*T//Q+max(fourth(i-1),fourth(i),fourth(i+1))+200
def base(i):
 w=max(0,rad**2-(i-mid)**2)**2*T//rad**4
 a=Y[i+4]*T//Q+aa*w//T-10000-max(second(i-1),second(i),second(i+1))//8
 l=bb*w//T-cc*w*w//T**2-100
 if lo-1<=i<=stop+1:a-=aerr;l-=berr
 k=(K1[i]*at+K2[i]*av)//Q
 j=au*k*k//T**2-10**7-T*8//(8*G**2)
 return a,l,j if j>T*64//G**2 else 0
def node(i,b,e):
 a,l,j=base(i)
 j1=j*bonus//T
 # variable y=w/u.  Test [0,1] and [1,1/u].
 un,ud=u.numerator,u.denominator
 D=T*pn*ud*100**d//(pd*S*un*b**d)+1
 rebate=2*e*pn//(pd*S)
 assert D>rebate>=0
 def valid(m):
  c=a-D*m
  r=l+rebate*m
  if c+r<0:return False
  y=r+j
  t=c-2*j
  if y>0 and -2*y<t<0 and t*t>4*y*j:return False
  y=r+j1
  t=c-2*j1
  if y*ud**2+t*un*ud+j1*un**2<0:return False
  return y<=0 or t>=-2*y or -t*un>=2*y*ud or t*t<=4*y*j1
 if not valid(0):
  assert i>stop,(i,G,a,l,j)
  return -1
 x,y=0,min(3*10**17,(a+l)//(D-rebate))
 if valid(y):return y
 while y-x>1:
  m=(x+y)//2
  if valid(m):x=m
  else:y=m
 return x
def tables():
 W=np.array([max(0,rad**2-(i-mid)**2)**2*L//rad**4 for i in range(end+1)],dtype=np.int64)
 e=np.array([rate(i) for i in range(end)])
 left=[];right=[]
 for b in sorted(set(e.tolist())):
  i,j=0,end
  # Compute only half-radius values near uses of this scale.
  idx=np.flatnonzero(e==b)
  i,j=int(idx[0]),int(idx[-1])+1
  K3=samples(lambda x:K(((x+i)*b)**2,(200*G)**2),j-i,G)
  J=[max(0,t*t*T//Q**2-10-T//(8*G**2)) for t in K3]
  M=[node(i+r,b,min(J[max(r-1,0):r+2])) if rate(i+r)==b or rate(i+r-1)==b else 0 for r in range(j+1-i)]
  if not left:
   left=[0]*end;right=[0]*end
  for r in range(i,j):
   if rate(r)==b and min(M[r-i:r-i+2])>=0:
    left[r],right[r]=M[r-i:r-i+2]
 return W,e,np.array(left),np.array(right)
W,rates,left,right=tables()
print('radial',d,G,end,flush=True)
