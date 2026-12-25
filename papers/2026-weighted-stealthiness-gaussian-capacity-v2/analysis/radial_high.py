"""All-mark tests and construction of linear midpoint multipliers."""
from fixed_high import *
import numpy as np
G=12800
mid=hh*G//100
rad=qq*G//100
lo,stop=mid-rad,mid+rad
end=2*stop+G//10
assert end<=204000 and mid==G*h and rad==G*q
T=10**30
S=10**8
L=10**8
def fl(x):return floor(x,T)
def rate(i):
 return 80 if i<G else 100
# Integer tables for H, the cost kernel and half-radius endpoint contributions.
assert h-q>1 and h+q<=F(785,100)
assert A*F(end+24*(G//320)+8,G)**2<112
Y=samples(lambda i:fourier(i-7,G),end+14,G)
K1=samples(lambda i:K(i*i,G*G),min(end,(7 if d<=44 else 8)*G),G)
K2=samples(lambda i:K((al*i)**2,(100*G)**2),min(end,(7 if d<=44 else 8)*G),G)
v=alpha**d
den=v*(1+2*tap)+tap*tap
k0=(v+tap)**2/den
assert 0<k0<1 and den>F(1,10000) and 0<=tap<=2
au=fl(u*charge/den)
av=fl(v)
at=fl(tap)
bonus=fl(1/(1-u*k0))
pn=p[0].numerator*scaleZ
pd=p[0].denominator
aa=fl(2*C*p[0]*(1-theta))
bb=fl(2*C*p[0]*theta)
cc=fl(sum(p))+1
assert 0<=aa<=T and 0<=bb<=T and 0<cc<T
g2=8/q**2
assert G>=6400
aerr=fl(g2*2*C*p[0]*(1-theta)/(8*G**2))+1
berr=fl(g2*(2*C*p[0]*theta+sum(p))/(8*G**2))+1
from functools import lru_cache
@lru_cache(32)
def sixth(i):
 a,b,c,e,f,g,h=Y[i+4:i+11]
 return abs(a-6*b+15*c-20*e+15*f-6*g+h)*T//Q+T*10**10//G**8+200
@lru_cache(32)
def fourth(i):
 a,b,c,e,f=Y[i+5:i+10]
 return abs(a-4*b+6*c-4*e+f)*T//Q+max(sixth(j) for j in range(i-2,i+3))+100
@lru_cache(32)
def second(i):
 a,b,c=Y[i+6:i+9]
 return abs(a-2*b+c)*T//Q+max(fourth(i-1),fourth(i),fourth(i+1))+200
loss=fl(10*u*charge*k0/(d+2))+1
def base(i):
 w=max(0,rad**2-(i-mid)**2)**2*T//rad**4
 a=Y[i+7]*T//Q+aa*w//T-10000-max(second(i-1),second(i),second(i+1))//8
 l=bb*w//T-cc*w*w//T**2-100
 if lo-1<=i<=stop+1:a-=aerr;l-=berr
 k=(K1[i]*at+K2[i]*av)//Q if i<len(K1) else 0
 j=au*k*k//T**2-10**7-loss//(2*G**2)
 return a,l,j if j>loss*16//G**2 else 0
def node(i,b,e):
 a,l,j=base(i)
 j1=j*bonus//T
 # variable y=w/u.  Test [0,1] and [1,1/u].
 un,ud=u.numerator,u.denominator
 D=T*pn*ud*100**d//(pd*S*un*b**d)+1
 E=2*e*pn//(pd*S)
 assert D>E>=0
 def decrease(m):
  c=a-D*m
  r=l+E*m
  for x,y,z,v,h in ((0,1,1,1,j),(1,1,ud,un,j1)):
   a2=r+h
   a1=c-2*h
   if a2>0 and -2*a2*x>a1*y and a1*v> -2*a2*z:
    if a1*a1<=4*a2*h:continue
    x,y=-a1,2*a2
   elif (a2*x+a1*y)*x+h*y*y>=0:
    x,y=z,v
   val=(a2*x+a1*y)*x+h*y*y
   if val<0:
    if not m:return -1
    slope=x*(D*y-E*x)
    assert slope>0
    return m+val//slope
  return m
 if decrease(0)<0:
  assert i>stop,(i,G,a,l,j)
  return -1
 x,y=0,min(3*10**17,(a+l)//(D-E))
 for _ in range(12):
  b=decrease(y)
  assert 0<=b<=y
  if b==y:return y
  y=b
 while y>x:
  m=(x+y+1)//2
  b=decrease(m)
  if m==b:x=m
  else:y=b
 return x
def square_table(fun,n,scale,unit,pad):
 values=samples(lambda i:K(*fun(i)),n,scale)
 return [x*x*unit//Q**2-pad for x in values]
def tables():
 W=np.array([max(0,rad**2-(i-mid)**2)**2*L//rad**4 for i in range(end+1)],dtype=np.int64)
 e=np.array([rate(i) for i in range(end)])
 left=[];right=[]
 for b in sorted(set(e.tolist())):
  i,j=0,end
  # Compute only half-radius values near uses of this scale.
  idx=np.flatnonzero(e==b)
  i,j=int(idx[0]),int(idx[-1])+1
  J=[max(0,x) for x in square_table(lambda x:(((x+i)*b)**2,(200*G)**2),j-i,G,T,10+T//(8*G**2))]
  M=[node(i+r,b,min(J[max(r-1,0):r+2])) if rate(i+r)==b or rate(i+r-1)==b else 0 for r in range(j+1-i)]
  if not left:
   left=[0]*end;right=[0]*end
  for r in range(i,j):
   if rate(r)==b and min(M[r-i:r-i+2])>=0:
    left[r],right[r]=M[r-i:r-i+2]
 return W,e,np.array(left),np.array(right)
W,rates,left,right=tables()
print('radial',d,G,end,flush=True)
