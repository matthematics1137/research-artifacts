"""All-mark tests and construction of linear midpoint multipliers."""
from fixed import *

G=12800
mid=hh*G//100
rad=qq*G//100
lo,stop=mid-rad,mid+rad
end=2*stop+G//10
assert end<=80000 and mid==G*h and rad==G*q
T=10**21
S=1<<34
def fl(x):return floor(x,T)
def rate(i):
 t=100*i
 if d==4 and 103*G<=t<104*G:return (90,90)
 if d>3:return (80,80) if t<103*G else (100,100)
 if t<20*G:return (54,54)
 if t<90*G:return (63,63)
 if t<93*G:return (62,78)
 if t<98*G:return (63,86)
 if t<100*G:return (63,87)
 if t<101*G:return (64,90)
 if t<152*G:return (62,94)
 if t<191*G:return (74,94)
 if t<208*G:return (81,81)
 return (95,95)
assert A*F(end+16*(G//400)+8,G)**2<68
# Integer tables for H, the cost kernel and half-radius endpoint contributions.
Y=samples(lambda i:fourier(i-4,G),end+8,G)
K1=samples(lambda i:K(i*i,G*G),min(end,7*G),G)
K2=samples(lambda i:K((al*i)**2,(100*G)**2),min(end,7*G),G)
v=alpha**d
den=v*(1+2*tap)+tap*tap
k0=(v+tap)**2/den
assert 0<k0<1 and den>F(1,10000) and 0<=tap<=2
au=fl(u/den)
av=fl(v)
at=fl(tap)
# E(w) = D0 - D2*y. Its ratio with 1-k0*u*y is monotone.
cuts=[F(i,100) for i in (0,35,55,70,80,86,91,95,100,105,110,115,121,127)]+[1/u] if d==3 else [F(0),F(7,10),F(9,10),F(1),F(111,100),1/u]
if d==3:cuts=[(x*(4-i)+y*i)/4 for x,y in zip(cuts,cuts[1:]) for i in range(4)]+[cuts[-1]]
assert cuts==sorted(cuts) and D0-D2/u>0
def factor(y):return (D0-D2*y)/(1-k0*u*y)
regions=[(l.numerator,l.denominator,r.numerator,r.denominator,
          fl(min(factor(l),factor(r)))) for l,r in zip(cuts,cuts[1:])]
assert all(b>0 for *_,b in regions)
pn,pd=p0.numerator,p0.denominator
aa=[2*(a-b)/C for a,b in zip(center0,center1)]
bb=[2*b/C for b in center1]
cc=[F(0)]*(2*p-1)
for (i,j),column in zip(pairs,zip(*rows)):
 cc[i+j]-=sum(column)*(1+(i!=j))/C**2

def times_g(a):
 return [x-2*y+z for x,y,z in zip(a+[0]*4,[0]*2+a+[0]*2,[0]*4+a)]
def err(coeff):
 # Bernstein bounds for the second derivative on each subinterval of length 1/8 in [-1,1].
 a=[i*(i-1)*v for i,v in enumerate(coeff) if i>=2]
 n=len(a)-1
 out=[]
 for j in range(-8,8):
  mx=F(0)
  power=[sum(a[i]*comb(i,k)*F(j,8)**(i-k) for i in range(k,n+1))/8**k for k in range(n+1)]
  for r in range(n+1):
   mx=max(mx,abs(sum(power[k]*comb(r,k)/comb(n,k) for k in range(r+1))))
  out.append(fl(mx/(8*q**2*G**2))+1)
 return out
aerr=err(times_g(aa))
berr=[y+z for y,z in zip(err(times_g(bb)),err(times_g(times_g(cc))))]
def local(a,i):
 l=max(0,min(15,(i-lo-1)*8//rad))
 r=max(0,min(15,(i-lo+1)*8//rad))
 return max(a[l:r+1])
aa,bb,cc=([fl(v) for v in c] for c in (aa,bb,cc))
assert max(map(abs,aa+bb+cc))<=(50000 if d==3 else 10)*T
reserve=10**7 if d==3 else 10000
def horner(a,x):
 y=0
 for v in a[::-1]:y=v+y*x//rad
 return y
def fourth(i):
 a,b,c,e,f=Y[i+2:i+7]
 return abs(a-4*b+6*c-4*e+f)*T//Q+T*10**8//G**6+100
def second(i):
 a,b,c=Y[i+3:i+6]
 return abs(a-2*b+c)*T//Q+max(fourth(i-1),fourth(i),fourth(i+1))+200
loss=fl(10*u*k0/(d+2))+1
def base(i):
 w=max(0,rad**2-(i-mid)**2)**2*T//rad**4
 a=Y[i+4]*T//Q+horner(aa,i-mid)*w//T-reserve-max(second(i-1),second(i),second(i+1))//8
 l=horner(bb,i-mid)*w//T+horner(cc,i-mid)*w*w//T**2-reserve
 if lo-1<=i<=stop+1:a-=local(aerr,i) if d in (3,4,6,7) else max(aerr);l-=local(berr,i) if d in (3,4,6,7) else max(berr)
 k=(K1[i]*at+K2[i]*av)//Q if i<len(K1) else 0
 j=au*k*k//T**2-10**7-loss//(2*G**2)
 return a,l,j if j>loss*16//G**2 else 0
def node(i,b,c0,e):
 a,l,j=base(i)
 bounds=[(x,y,z,r,j*f//T) for x,y,z,r,f in regions]
 un,ud=u.numerator,u.denominator
 D=T*pn*ud*100**d//(pd*S*un*b**(d-1)*c0)+1
 E=2*e*pn//(pd*S)
 assert D>E>=0
 def decrease(m):
  # Every failed quadratic supplies a rational mark and a linear upper bound on m.
  c=a-D*m
  r=l+E*m
  for x,y,z,v,h in bounds:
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
def build():
 left=[];right=[]
 i=0
 while i<end:
  b,c=rate(i)
  j=i+1
  while j<end and rate(j)==(b,c):j+=1
  K0=samples(lambda k:K(((k+i)*c)**2,(200*G)**2),j-i,G)
  J=[max(0,x*x*T//Q**2-10-T//(8*G**2)) for x in K0]
  M=[node(i+r,b,c,min(J[max(r-1,0):r+2])) for r in range(len(J))]
  for x,y in zip(M,M[1:]):
   if min(x,y)<0:x=y=0
   left.append(x);right.append(y)
  i=j
 print('radial',d,G,end,'max',max(left+right),flush=True)
 return left,right
left,right=build()
