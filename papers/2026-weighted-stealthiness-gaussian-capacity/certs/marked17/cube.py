"""Discrete derivative bounds for the central triangle cube."""
from radial import *
def dp(a):return [i*v for i,v in enumerate(a) if i]
def norms(a,l,r):
 n=len(a)-1
 t=[sum(comb(i,j)*v*l**(i-j) for i,v in enumerate(a) if i>=j)*(r-l)**j for j in range(n+1)]
 return max(abs(sum(v*F(comb(i,j),comb(n,j)) for j,v in enumerate(t[:i+1]))) for i in range(n+1))
def bounds(a,l,r):
 out=[]
 for _ in range(3):
  out.append(max(norms(a,l+(r-l)*i/8,l+(r-l)*(i+1)/8) for i in range(8)))
  a=dp(a)
 return out
radius=G*(21 if d==5 else 17)//100
ini,fin=mid-radius,mid+radius
l0,r0=F(ini,G),F(fin,G)
zl,zr=1-r0**2/(2*l0**2),1-l0**2/(2*r0**2)
assert zl>0 and q>=F(3,10) and d>=5
# cosine increases with either adjacent side in this cube
P0,P1,P22=bounds(Z,zl-F(1,100),zr+F(1,100))
assert (rates[ini:fin]==100).all() and (right[ini:fin-1]==left[ini+1:fin]).all()
MM=np.r_[left[ini:fin],right[fin-1]]
M0=F(int(max(MM)),S)
M1=F(int(max(abs(np.diff(MM))))*G,S)
M2=F(int(max(abs(np.diff(MM,2))))*G**2,S)
# J and derivatives by differences on the squared radius table.
def kernel():
 N=4000
 j0=int((l0**2-r0**2/4)*N)-5
 j1=int((r0**2-l0**2/4)*N)+5
 v=samples(lambda i:K(i+j0,N),j1-j0,N)
 a=np.array([x*x*10**15//Q**2 for x in v],dtype=np.int64)
 v2=F((int(max(abs(np.diff(a,2))))+8)*N**2,10**15)+F(16,N*N)
 v1=F((int(max(abs(np.diff(a))))+4)*N,10**15)+v2/N
 v0=F(int(max(a))+2,10**15)+v1/N
 return v0,v1,v2
J0,J1,J2=kernel()
# For adjacent variable, z'=(a-cz)/(ac), z''=(1/c-2z')/a.
zt=r0/l0**2
za=(1-zl*l0/r0)/l0
zt2=1/l0**2
za2=max(1/l0,2*za)/l0
mp=M2*J0+M1*J1*r0+M0*(J2*r0**2*F(9,4)+J1*F(5,2))
pp=P22*(zt**2+2*za**2)+P1*(zt2+2*za2+4*za*2/q)+2*P0*8/q**2
curv=int(3*(mp+pp))+1
print('cube',curv,'P2',P2,int(P22),'M',int(M0),int(M1),int(M2),'parts',int(mp),int(pp))
