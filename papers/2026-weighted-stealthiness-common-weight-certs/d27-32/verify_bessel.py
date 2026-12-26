from common import load,save,reuse
import sys, math, warnings
if not __debug__: raise RuntimeError("assertions required")
import numpy as np
import scipy.special as sp
import scipy.optimize as op
from fractions import Fraction as F
from math import comb, factorial as fac

warnings.filterwarnings("ignore",category=op.OptimizeWarning)

d=int(sys.argv[1])
from params import config
dual,target,h,C,s,n=config[d]
cuts={29:[(4594,4594,4594),(4593,4594,4595),(4591,4591,4591),(4596,4596,4596)],32:[(4880,5000,5000),(4885,5003,5003)],28:[(4539,4539,4410)],30:[(4655,4763,4763),(4713,4713,5619)]}

def solve(b,h,s):
 m,q,pi=16,.35,np.pi
 ep=.018 if d in (23,26) else .01 if d<27 else (.015 if d in (31,32) else .03)
 V=(pi/4)**(d/2)/sp.gamma(1+d/2)
 ix=np.arange(n+1)
 N=(n+1)//4
 t=np.arange(1,N+1)/N
 x=N*(4*pi*t+(3.4-7*N**(-2/3))*np.maximum(2*t-1,0)**4.2)+9.6
 for j in range(20,d+1) if d>=20 else [d]:
    if j<20:x+=.8*(j-20)
    if j>20:x+=.8
    for _ in range(9):
        y=np.r_[x,0][:,None]
        A=sp.eval_genlaguerre(ix,j/2-1,y)*np.exp(-y/2)
        B=-np.cumsum(A,1)+A/2
        mass,r=np.linalg.solve(np.r_[A[:-1],B[:-1]][:,1::2].T,-A[-1,1::2]).reshape(2,N)
        x+=r/mass

 M=None
 def L(r,sg=1):
    x=(pi*s**(2*sg))*np.asarray(r)**2
    A=np.zeros((n+1,)+x.shape)
    A[0]=np.exp(-x)*(s**-d if sg<0 else 1)
    for i in range(n):
        A[i+1]=((2*i+d/2-2*x)*A[i]-(i+d/2-1)*A[i-1])/(i+1)
    T=A.T*sg**ix
    return T if M is None else T@M
 v=np.sqrt(x/(2*pi))
 G=L(v/s)/s**d
 D=-np.cumsum(G,1)+G/2
 G*=mass[:,None]
 D*=mass[:,None]
 Y=np.vstack((L(0,-1),-G,G*(-1)**ix,-D[1:],D*(-1)**ix))
 B=np.sqrt(sp.binom(ix+d/2-1,ix))
 M=np.linalg.inv(Y/B)/B[:,None]

 def J(x):
    return sp.hyp0f1(1+d/2,-pi*pi/4*x)**2

 def w(r):
    return np.maximum(0,1-((r-h)/q)**2)**2

 def P(z):
    i=np.arange(m+1)
    return (sp.eval_gegenbauer(i,d/2-1,z[...,None])
            /sp.eval_gegenbauer(i,d/2-1,1))

 u0=np.eye(m+1)[0]

 def numer(r):
    a=w(r)[...,None]/C
    return np.concatenate((L(r,-1),a*(2*u0-a)),axis=-1)

 def T(X):
    U=np.zeros((len(X),m+n+2))
    for j in range(3):
       r,a,c=np.roll(X,j,axis=1).T
       e=a*a+c*c
       U+=numer(r)*(J(e/2-r*r/4)/(b-2*J(r*r/4)))[:,None]
       U[:,n+1:]-=(w(a)*w(c)/C**2)[:,None]*P(
           (e-r*r)/(2*np.maximum(1e-12,a*c))
       )
    U[:,n+1]-=ep/C**2*(
        w(X)*w(np.roll(X,1,axis=1))
    ).sum(1)
    return U

 def rad(X):
    x,r=X
    Z=np.vstack((np.pad(-L(x),((0,0),(0,m+1))),numer(r)))
    return Z

 scale=np.r_[1,np.full(n,.001),np.minimum(.05*(1.+d/2)**np.arange(m+1)/sp.factorial(np.arange(m+1)),C*.01)]
 rx=[np.union1d(np.linspace(1,np.sqrt(4*n/pi)/s,8*n),np.maximum(1,v/s)),
     np.union1d(np.linspace(0,np.sqrt(4*n/pi)*s,8*n),v*s)]
 R=rad(rx)
 f0=np.r_[L(0),0*u0]
 obj=f0*V*b+np.r_[np.zeros(n+1),u0]
 H0=np.r_[L(0,-1),u0*0]

 v=h+np.arange(-3,4)*.04
 core=np.array([sorted((a,a,t)) for a in v for t in np.r_[
         h*np.sqrt(1+np.arange(7)/2),np.arange(.2,2*a,.08),2*a] if t<=2*a])
 base=core[np.min(abs(core-h),axis=1)<1e-8]
 from itertools import combinations_with_replacement
 core=np.vstack((core,list(combinations_with_replacement(h+.04*np.arange(-4,5),3))))
 if d in cuts:
    seed=np.array(cuts[d])/1000
    base=np.vstack([base,seed])
    core=np.vstack([core,np.sort(seed,axis=1)])
    print("permanent cuts",cuts[d])
 X=core
 A=T(X)

 def norm(A):
    return A/np.max(abs(A*scale),axis=1)[:,None]

 old=T(base)
 for k in range(14):
    rr=norm(R)
    rr[:,0]-=1e-7
    ar=norm(A)
    if k: ar=ar[np.argsort(ar@z)[:200]]
    Z=np.vstack((rr,ar,norm(old)))
    sol=op.linprog(
        obj*scale,-100*Z*scale,np.zeros(len(Z)),
        H0[None,:]*scale,[1],
        bounds=[(None,None)]*(n+1)+[(0,None)]*(m+1),
        method='highs',
        options=dict(threads=1,
                     dual_feasibility_tolerance=1e-10,
                     primal_feasibility_tolerance=1e-10)
    )
    assert sol.success,sol.message
    old=np.vstack((old,ar[sol.ineqlin.marginals[len(Z)-len(old)-len(ar):len(Z)-len(old)]!=0]))
    z=sol.x*scale
    if k==13:
       if d==24 or d>=27:
          print('trial',d,b,(1-z[n+1])/(V*(f0@z)),z[n+1])
          a=h+np.linspace(-.32,.32,17)
          def score(X):
             return (T(X)@z/(w(X)*np.roll(w(X),1,1)).sum(1)).min()*C**2
          print('slack',min(score(np.c_[0*t+u,0*t+v,t]) for u in a for v in a if v>=u
                            for t in [np.linspace(v-u,u+v,501)])+ep*z[n+1])
       return np.r_[M@z[:n+1],z[n+1:]]
    for j in (0,1):
       xx=rx[j]
       yy=(norm(R)@z)[
           slice(None,len(rx[0])) if j==0
           else slice(len(rx[0]),None)
       ]
       v=np.flatnonzero(
           (yy<=np.r_[np.inf,yy[:-1]])
           &(yy<=np.r_[yy[1:],np.inf])
       )
       rx[j]=np.unique(np.r_[
           xx,
           (xx[v]+xx[np.maximum(0,v-1)])/2,
           (xx[v]+xx[np.minimum(len(xx)-1,v+1)])/2
       ])
       R=rad(rx)

    err=A@z/np.maximum(1e-10,(w(X)*np.roll(w(X),1,1)).sum(1))
    ind=np.argsort(err)
    _,idx=np.unique(np.round(X[ind]/(.08*.78**k)),axis=0,return_index=True)
    near=X[ind[np.sort(idx)[:35]]]
    Y=near[:,None,:]+.035*2**(-max(0,k-2))*(np.indices((3,3,3)).reshape(1,3,-1).transpose(0,2,1)-1)
    Y=Y.reshape(-1,3)
    x,y,t=Y.T
    Y=Y[(x>=0)&(y>=x)&(y>=h-q)&(y<h+q)&(t>=y)&(t<=x+y)]
    X=np.unique(np.vstack((core,X[ind[:300]],Y)).round(12),axis=0)
    A=T(X)

b=F(target,1000)
s=F(s,100)
if reuse:
    f,p=[[F(v) for v in group] for group in load("bessel",d)]
else:
    z=solve(target/1000,h/100,float(s))
    f,p=[F(float(a)) for a in z[:n+1]],[F(float(a)) for a in z[n+1:]]
    save("bessel",d,[f,p])
assert len(f)==n+1 and len(p)==17

def atan(q,n):
    return sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(n))

D=10**125
pi=F(int(D*(16*atan(5,100)-4*atan(239,32))),D)
pi_hi=pi+F(2,D)
assert pi<16*atan(5,100)-4*atan(239,33)
assert pi_hi>16*atan(5,101)-4*atan(239,32)
A,Ah=pi/s**2,pi_hi/s**2
a=F(d,2)

def L(i,k):
    v=F((-2)**k,fac(k))
    for j in range(k,i):
        v*=(a+j)/(j+1-k)
    return v

def lag(sign):
    return [sum(f[i]*sign**i*L(i,k)
                for i in range(k,n+1))
            for k in range(n+1)]

U=lag(1)
V=[x/s**d for x in lag(-1)]

def prove(y,j=0):
    if min(y)>=0:return 1
    assert j<50 and min(y[0],y[-1])>=0
    u,v=[],[]
    for k in range(len(y)-1,-1,-1):
        u.append(y[0]<<k)
        v.append(y[-1]<<k)
        y=[a+b for a,b in zip(y,y[1:])]
    return prove(u,j+1)+prove(v[::-1],j+1)

def half(c,z):
    t=F(int(z*10**14),10**14)
    y=[sum(comb(i,k)*c[i]*t**(i-k)
           for i in range(k,n+1))*32**k/comb(n,k)
       for k in range(n+1)]
    D=math.lcm(*(w.denominator for w in y))
    return prove([int(w*D) for w in y])

vol=((pi_hi/4)**(d//2)/fac(d//2) if d%2==0
     else pi_hi**(d//2)*fac(d//2)/fac(d))

gap=V[0]-p[0]-vol*b*U[0]
assert min(p)>=0 and U[0]>0
if d==24:
    a24=fac(12)*(V[0]-p[0])*(4/pi)**12/U[0]
    assert 0<a24<F(518248,1000)
    print('control upper',math.ceil(10**9*a24))
else:assert gap>0

print('origin',d,math.floor(10**9*gap),'leaves',
      half([-x for x in U],pi*s*s),
      half(V,A*F(h+35,100)**2))

if d==24:
    assert gap<0 and a24<b
    print("CONTROL PASS, origin FAIL")
    sys.exit()
assert dual<target and n<=111 and 27<=d<=32
norm=sum(f[i]**2*L(i,0) for i in range(n+1))
r=math.isqrt(math.isqrt(norm**2//(2*s*s)**d))+2
assert norm**2<r**4*(2*s*s)**d
assert (2*(2*pi_hi)**4*r)**2*vol*2**d*105<496**2*math.prod(d+i for i in (2,4,6,8))
assert abs(12*Ah**2*(2*V[2]-2*V[1]+V[0]))<4
assert sum(abs(v)*(121*Ah)**i for i,v in enumerate(V))<10**68

assert sum(p)<5000 and b>2 and 121*Ah<128

G,L,B=3200,16000,1000
mid=h*G//100
q=35*G//100
top,low=mid+q,mid-q
Q=10**112

def hor(c):
   z=[round(Q*x) for x in c[::-1]]
   def ev(i,m):
       t=0
       for x in z:
           t=t*i//m+x
       return t
   return ev

R=hor([v*(121*A)**i for i,v in enumerate(V)])
E=hor([(-121*A/128)**i/fac(i) for i in range(78)])

c=[F(1)]
for j in range(1,73):
    c.append(-c[-1]*81*pi*pi/4/(j*(a+j)))
assert abs(c[-1])<F(1,10**40)
assert (3**7*(F(1,fac(78))+F(200,Q))+F(3**7,Q))*10**68 < F(1,10**35)
ball=hor(c[:-1])

def H(i,G=G):
   e=E(i*i,121*G*G)
   for j in range(7):
       e=e*e//Q
   return e*R(i*i,121*G*G)//Q

end=2*top+512
assert end+1<11*G and min(1,10**7*(2*q-1)**2//q**4)==1

Y=[H(i) for i in range(-1,end+2)]
pw,ps=round(2*Q*p[0]),round(Q*sum(p))
W,N,D,A2=[],[],[],[]

for i in range(end+1):
   w=Q*max(0,q*q-(i-mid)**2)**2//q**4
   W.append(w)
   N.append(Y[i+1]+w*(pw-w*ps//(C*Q))//(C*Q))
   D.append(round(b*Q)-2*ball(i*i,324*G*G)**2//Q)
   A2.append(abs(Y[i]+Y[i+2]-2*Y[i+1])*G*G)

M=[]
refined=0
for i in range(end):
   z=max(A2[i:i+2])+Q//90000
   if low<=i<top:
       z+=66*(pw*C+ps)//C**2
   v=min(N[i:i+2])-z//(8*G**2)-Q//10**20
   if i<top and v<=0:
           refined+=1
           def sample(j):
               w=Q*max(0,(64*q)**2-(j-64*mid)**2)**2//(64*q)**4
               return H(j,64*G)+w*(pw-w*ps//(C*Q))//(C*Q)
           assert min(sample(64*i+l) for l in range(65))>z//(8*(64*G)**2)+Q//10**20
   y=max(D[i:i+2])+Q//(4*G**2)+Q//10**20
   M.append(min(10**15,max(0,10**6*C*C*v//y)))

print("radial pass",top,"cells,",refined,"refined x64")
M=np.array(M)
W=np.array([10**7*w//Q for w in W])

Z=[F(0)]*len(p)
v,u=[F(0)]*len(p),[F(1)]+[F(0)]*(len(p)-1)

for i,t in enumerate(p):
   Z=[x+t*y for x,y in zip(Z,u)]
   v,u=u,[((2*i+d-2)*x-i*y)/(i+d-2)
          for x,y in zip([F(0)]+u,v)]

# Same radial fixed-point evaluations at exact thousandths, with directed bounds.
def cut_bound(sides):
    def J(x):
        assert 0<=x<=81
        return max(0,F(ball(x.numerator,81*x.denominator)**2,Q**2)-F(1,10**35))
    def window(r):
        return max(0,1-((100*r-h)/35)**2)**2
    total=F(0)
    for j,t in enumerate(sides):
        a,c,t=map(lambda x:F(x,1000),(sides[j-1],sides[j-2],t))
        assert 0<a and 0<c and abs(a-c)<=t<=a+c and t<11
        w=window(t)
        num=C**2*(F(H(int(1000*t),1000),Q)-F(1,10**25))+2*C*p[0]*w-sum(p)*w*w
        den=b-2*J(t*t/4)
        assert den>0
        u=(a*a+c*c)/2-t*t/4
        z=(a*a+c*c-t*t)/(2*a*c)
        total+=max(0,num)*J(u)/den-window(a)*window(c)*sum(v*z**i for i,v in enumerate(Z))
    return math.floor(total*10**12)

for point in cuts.get(d,[]):
    lower=cut_bound(point)
    print("cut lower x1e12",point,lower)
    assert lower>0

pol=hor(Z)
P=np.array([pol(i,L)*10**8//Q
            for i in range(-L,L+1)])
K=np.array([ball(i,81*B)**2*10**14//Q**2
            for i in range(81*B+1)])

p4=sum(x*math.prod(F((i-j)*(i+d-2+j),d-1+2*j) for j in range(4))
       for i,x in enumerate(p))

assert p4<10**9
assert max(map(abs,P))<5001*10**8 and max(map(abs,K))<2*10**14

def fix(y,H,D,M):
    z=np.abs(np.diff(y,n=2))
    v=np.maximum(np.r_[z[0],z],np.r_[z,z[-1]])
    return np.maximum(np.r_[v[0],v],np.r_[v,v[-1]])//8+4+M*D//(4*H**4)

left,right=mid-G*16//100,mid+G*16//100

# Uniform bounds on the small cube
i,j=left,right
y=N[i:j+1]
g=b-2

n2=((F(max(A2[i:j+1]),Q)+F(1,90000))*C*C
    +66*(2*p[0]*C+sum(p)))
m0=(F(max(map(abs,y))*C*C,Q)+n2/(8*G**2)+1)/g
m1=(F(max(abs(v-w) for v,w in zip(y,y[1:]))
      *G*C*C,Q)+n2/G+1+2*m0)/g
m2=(n2+4*m1+2*m0)/g

def norms(y,h,D):
   a,b,c=[int(max(abs(np.diff(y,n=k))))
          for k in range(3)]
   return [F((v+2**k)*h**k,D)
           for k,v in enumerate([a,b,c])]

x,y=F(i,G),F(j,G)
t=y/x**2
assert 1-y*y/(2*x*x)>=F(38,100) and 1-x*x/(2*y*y)<=F(60,100)

k0,k1,k2=norms(
    K[int((x*x-y*y/4)*B):int((y*y-x*x/4)*B)+2],
    B,10**14
)
k2+=F(1,10000)
k1+=k2/B+F(1,10**12)
k0+=k1/B+F(1,10**12)
K=K//10**5

a0,a1,a2=norms(
    P[int((2-y*y/(2*x*x))*L)-1:int((2-x*x/(2*y*y))*L)+3],L,10**8
)
a2+=2
a1+=a2/L
a0+=a1/L

val=3*(
    k0*m2+y*k1*m1
    +m0*(F(9,4)*y*y*k2+F(5,2)*k1)
    +132*a0+18*a1*t+3*(a2*t*t+a1/x**2)
)
curv=int(val)+1
P=P+fix(P,L,10**8,10**9)
P[[0,1,-2,-1]]+=600
# Convexity on the first angular cell makes the chord an upper bound.
if sum(i*(i-1)*(-1)**i*v for i,v in enumerate(Z))*L>150000000:
    P[0]=math.ceil((sum(p[::2])-sum(p[1::2]))*10**8)
K=K-fix(K,B,10**9,1)

assert max(abs(np.diff(P)))<10**9
assert max(abs(P))<5001*10**8
assert max(abs(K))<=10**9

def query(y,f):
   a=[y]
   k=1
   while k*2<=len(y):
       a.append(f(a[-1][:-k],a[-1][k:]))
       k*=2
   A=np.zeros((len(a),len(y)),np.int64)
   for j,v in enumerate(a):
       A[j,:len(v)]=v
   I=np.array([i.bit_length()-1 for i in range(len(y)+1)])
   def get(l,r):
       assert np.all((0<=l)&(l<=r)&(r<len(y)))
       j=I[r-l+1]
       return f(A[j,l],A[j,r+1-(1<<j)])
   return get


kernel=query(np.maximum(0,K),np.minimum)
angular=query(P,np.maximum)

def tri(u,k):
   assert u.dtype==np.int64 and u.min()>=0 and u.max()+k<=end
   hi=u+k
   m,w,v=mi[u],wl[u],wh[u]
   bound=0

   for i in (0,1,2):
       j,l=i-1,i-2
       a,c,t=u[j],u[l],u[i]
       A,B1,T=hi[j],hi[l],hi[i]
       y=a*a+c*c
       Y=A*A+B1*B1

       e=np.maximum(0,(2*y-T*T)*B//(4*G*G))
       f=-((t*t-2*Y)*B//(4*G*G))
       jl=np.minimum(kernel(e,f),10**18//(1+m[i]//1000))

       y=y-T*T
       Y=Y-t*t
       ac,ab=np.maximum(1,2*a*c),2*A*B1

       e=np.clip(y*L//np.where(y<0,ac,ab),-L,L)+L
       f=np.clip(-((-Y)*L//np.where(Y<0,ab,ac)),-L,L)+L
       z=angular(e,f)

       b1=np.where(z>0,v[j],w[j])
       b2=np.where(z>0,v[l],w[l])

       bound=(bound+m[i]*(jl//1000)+(m[i]//1000)*(jl%1000)
              +(-z*b1//10**7)*b2//10**3)
   return bound

VM=np.array([
    min(10**15,
        max(0,10**6*C*C*(v-Q//10**20)//(y+Q//10**20)))
    for v,y in zip(N,D)
])
assert max(VM[left:right+1])<5*10**9

# Ordinary Python integers bound each int64 operation before triangle traversal.
limit=2**63
assert end<65536 and 4*end**2*max(L,B)<limit and 65536**3<limit
assert max(abs(np.diff(K)))<=2*10**9
assert 2*10**9*4*G*G<limit and 10**9*2*end**2<limit
assert 5001*10**8*(10**7+2)<limit
assert (5001*10**8*(10**7+2)//10**7+1)*(10**7+2)<limit
assert 3*(10**18+51*10**14)<limit and 5*10**9*10**9<limit
assert 0<=min(M)<=max(M)<=10**15 and 0<=min(W)<=max(W)<=10**7
assert min(VM)>=0 and max(VM)<=10**15
assert all(x.dtype==np.int64 for x in (M,W,VM,P,K))
assert right-left==32*G//100 and (right+left)==2*mid
assert (1-F(16,35)**2)**2==F(969,1225)**2
assert min(W[left:right+1])>=6257132
assert curv*16**2*10**12<limit
print("int64 checked, shifted window minimum",int(min(W[left:right+1]))-1)
# On [low/G,top/G] even the first midpoint term alone dominates W(r)^2 P(1).
jlo=int(min(K[low**2*B//G**2: -(-top**2*B//G**2)+1]))
zero=F(int(VM[0])*max(0,jlo),10**15)-sum(p)
assert zero>0 and V[0]>0
print("zero side lower on support",math.floor(zero),"collapsed positive")

def vertex(u):
   m,w=VM[u],W[u]
   total=0
   for i in range(3):
       a,c,t=u[i-1],u[i-2],u[i]
       y=a*a+c*c

       e,r=np.divmod((2*y-t*t)*B,4*G*G)
       assert np.all((e>=0)&(e+1<len(K)))
       jl=np.maximum(0,K[e]+(K[e+1]-K[e])*r//(4*G*G))

       ac=2*a*c
       e,r=np.divmod((y-t*t)*L,ac)
       e+=L
       assert np.all((e>=0)&(e+1<len(P)))
       z=P[e]-((P[e]-P[e+1])*r//ac)

       b1=w[i-1]+np.where(z>0,2,-1)
       b2=w[i-2]+np.where(z>0,2,-1)
       total=total+m[i]*jl//1000+(-z*b1//10**7)*b2//10**3
   return total

def batch(t,k):
   global secondary
   z=t[:,tri(t,k)<0]
   use=(z[0]>=left)&(z[2]+k<=right)
   if use.any() and k<=16:
       a=z[:,use]
       b,ind=np.unique(((a[:,None,:]+k*dx)*np.array([1,65536,65536**2])[:,None,None]).sum(0),return_inverse=True)
       p=np.array([b%65536,(b>>16)%65536,b>>32])
       ok=vertex(p)>curv*k*k*10**12//(8*G*G)
       use[use]=ok[ind].reshape(8,-1).all(0)
       secondary+=int(use.sum())
       z=z[:,~use]
   return z

dx=np.indices((2,2,2)).reshape(3,8,1)

def sel(u,k):
   x,y,z=u
   return u[:,(x<=y)&(y<=z)&(y<top)&(y+k>low)
             &((x+k>low)|(z<top))&(z<=x+y+2*k)]

k=512
u=sel(np.array([
    (x,y,z) for x in range(0,top,k)
    for y in range(x,top,k)
    for z in range(y,2*top,k)
]).T,k)

def tab(v,f,k):
   j=1
   while j<k:
       v=f(v[:-j],v[j:])
       j*=2
   return v

trace=[]
tested=0
secondary=0
while k:
   mi=tab(M,np.minimum,k)
   wl=tab(np.maximum(0,np.minimum(W[:-1],W[1:])-1),
          np.minimum,k)
   wh=tab(np.where(
       np.maximum(W[:-1],W[1:])>0,
       np.minimum(10**7,np.maximum(W[:-1],W[1:])+2),0
   ),np.maximum,k)

   q=np.hstack([
       batch(t,k)
       for t in np.array_split(u,u.shape[1]//18000+1,axis=1)
   ])
   tested+=u.shape[1]
   if k==1 and q.size: print("unresolved",q[:,:3])
   trace.append(q.shape[1])
   if q.shape[1]==0:break
   assert k>1 and q.shape[1]<65000
   k//=2
   u=sel((q[:,None,:]+k*dx).reshape(3,-1),k)

assert trace[-1]==0
print("triangle boxes",tested,"secondary",secondary,"curvature",curv,"trace",trace)
print("BESSEL PASS",d,b)
