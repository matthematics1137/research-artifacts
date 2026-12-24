"""Exhaustive triangle cover and strict endpoint comparisons."""
from radial import *
mn,mx=np.minimum,np.maximum
N=4000
D=32000
B0=10**10
B1=10**8
def peaks(z):
 a=np.flatnonzero(np.r_[True,z[1:]!=z[:-1]])
 h=np.zeros(len(z),bool)
 h[a[1:-1]]=(z[a[1:-1]]>z[a[:-2]])&(z[a[1:-1]]>z[a[2:]])
 return np.minimum.accumulate(np.where(h,np.arange(len(z)),len(z)-1)[::-1])[::-1]
def tables2():
 a=samples(lambda i:K(i,N),42*N,N)
 y=np.array([(t*t*B0//Q**2-2-B0//(2*N*N)) for t in a],dtype=np.int64)
 z=np.array([P(i,D)*B1//Q+2+P2*B1//(8*D*D) for i in range(-D,D+1)],dtype=np.int64)
 assert y.min()>=-1000 and y.max()<=B0 and max(abs(z))<10**13
 return -y,z
Y0,Z0=tables2()
if d>=5:
 from cube import ini,fin,curv
def interp(a,j,k):
 idx,r=np.divmod(j,k)
 assert idx.min()>=0 and idx.max()+1<len(a)
 diff=a[idx+1]-a[idx]
 assert max(abs(diff))<=10**9 and np.max(k)<=8*10**9
 return a[idx]-((-diff*r)//k)
def vertex(v):
 w=W[v]
 total=0
 for i in range(3):
  a,c,t=v[i-1],v[i-2],v[i]
  l=a*a+c*c
  y=mx(0,-interp(Y0,(2*l-t*t)*N,4*G**2))
  z=interp(Z0,((a+c)**2-t*t)*D,2*a*c)
  ww=np.where(z>0,((w[i-1]+1)*(w[i-2]+1)+L-1)//L,w[i-1]*w[i-2]//L)
  total=total+down(left[t],y,B0)+down(-z,ww,L)
 return total
def refine(a,k):
 if d<5 or k>32 or not a.size:return a
 mask=(a[0]>=ini)&(a[2]+k<fin)
 v=a[:,mask].astype(np.int64)
 if v.size:
  keep=np.zeros(v.shape[1],dtype=bool)
  for b in dx.transpose(1,0,2):
   keep|=vertex(v+k*b)<=curv*k*k*B1//(8*G*G)
  mask[mask]=~keep
 return a[:,~mask]
ny,nz=peaks(Y0),peaks(Z0)
ny2=ny[mn(len(ny)-1,ny+1)]
nz2=nz[mn(len(nz)-1,nz+1)]
def query(a,pk,pk2,i,j,cap):
 v=mx(a[i],a[j])
 v=np.where(pk[i]<=j,mx(v,a[pk[i]]),v)
 return np.where(pk2[i]<=j,cap,mn(v,cap))
def down(a,b,s):
 if s==B0:return (a//500000000)*b//20+(a%500000000)*b//s
 return (a//10**7)*b//(s//10**7)+(a%10**7)*b//s
def tri(v,k,tab):
 hi=v+k
 w=mn(W[v],W[hi])
 j=np.where((hi<=lo)|(v>=stop),0,W[np.clip(mid,v,hi)]+1)
 m=tab[v]
 r1=mn(rates[v],rates[hi-1])
 r2=mx(rates[v],rates[hi-1])
 assert k<=512 and (d!=3 or k*100<G*22)
 total=0
 for i in range(3):
  a,c,t=v[i-1],v[i-2],v[i]
  A,C,T=hi[i-1],hi[i-2],hi[i]
  l=a*a+c*c
  r=A*A+C*C
  e=mx(0,(2*l-T*T)*N//(4*G*G))
  f=-((t*t-2*r)*N//(4*G*G))
  e=e*r1[i]**2//10000
  f=(f*r2[i]**2+9999)//10000
  assert e.min()>=0 and (f>=e).all() and f.max()<=42*N
  y=-query(Y0,ny,ny2,e,f,0)
  l-=T*T
  r-=t*t
  ac=mx(1,2*a*c)
  AC=2*A*C
  e=np.clip(l*D//np.where(l<0,ac,AC),-D,D)
  f=np.clip(-((-r)*D//np.where(r<0,AC,ac)),-D,D)
  e=mx(e,-D+mx(0,(a+c)**2-T*T)*D//AC)
  f=mn(f,D-mx(0,t*t-mx((a-C)**2,(A-c)**2))*D//AC)
  assert (e<=f).all()
  z=query(Z0,nz,nz2,e+D,f+D,pcap)
  ww=np.where(z>0,(j[i-1]*j[i-2]+L-1)//L,w[i-1]*w[i-2]//L)
  total=total+down(m[i],y,B0)+down(-z,ww,L)
 return total
def sel(v,k):
 x,y,z=v
 return v[:,(x<=y)&(y<=z)&(y<stop)&(y+k>lo)&((x+k>lo)|(z<stop))&(z<=x+y+2*k)]
k=512
assert k <= G//12 + 1 and end<100000 and S==B1
dx=np.indices((2,2,2)).reshape(3,8,1).astype(np.int32)
v=sel(np.array([(x,y,z) for x in range(0,stop,k) for y in range(x,stop,k)
          for z in range(y,2*stop,k) if z<=x+y+2*k],dtype=np.int32).T,k)
count=0
while k:
 tab=mn(left,right)
 i=1
 while i<k:
  tab=mn(tab[:-i],tab[i:])
  i*=2
 parts=[]
 for a in np.array_split(v,1+v.shape[1]//12000,axis=1):
  z=tri(a.astype(np.int64),k,tab)
  parts.append(refine(a[:,z<0],k))
 w=np.hstack(parts)
 count+=v.shape[1]
 print(d,k,v.shape[1],w.shape[1],flush=True)
 if not w.size:break
 if k==1 or w.shape[1]>160000:
  raise ValueError("unresolved")
 k//=2
 v=sel((w[:,None,:]+k*dx).reshape(3,-1),k)
from endpoints import unit,lower,old
upper=floor(bound,unit)+1
gap=lower[d]-upper
assert gap>0 and (d not in old or upper<old[d])
print('RESULT d U L gap boxes unresolved (unit 1e-11)')
print('PASS',d,upper,lower[d],gap,count,w.shape[1])
