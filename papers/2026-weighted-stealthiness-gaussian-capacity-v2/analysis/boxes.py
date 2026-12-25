"""Build enclosures for the function tables and run the integer box cover."""
from radial import *
from endpoints import old,unit,lower
from native import certify
N=16000
D=40000
def angular_samples(poly_coeff,den,first,last):
 n=len(poly_coeff)-1
 factor=lcm(*(t.denominator for t in poly_coeff))
 a=[int(t*factor)*den**(n-i) for i,t in enumerate(poly_coeff)]
 def ev(j):
  z=0
  for x in reversed(a):z=z*j+x
  return z
 row=[ev(j) for j in range(first,first+n+1)]
 diff=[]
 while row:
  diff.append(row[0])
  row=[b-a for a,b in zip(row,row[1:])]
 scale=factor*den**n
 for j in range(first,last+1):
  yield diff[0]*S//scale
  for i in range(n):diff[i]+=diff[i+1]

def fourth_bound(col):
 # Normalized Gegenbauer derivatives in shifted dimension.
 t=F(21,20)
 z=[F(1),t]
 for j in range(1,m):
  z.append(((2*j+d+6)*t*z[j]-j*z[j-1])/(j+d+6))
 return sum(abs(v)/R0*z[j-4]*F(j*(j-1)*(j-2)*(j-3)*(j+d-2)*(j+d-1)*(j+d)*(j+d+1),(d-1)*(d+1)*(d+3)*(d+5)) for j,v in enumerate(col) if j>=4)


def knots():
 return sorted(set(range(-1024,1025,16))|set(range(-1032,-895,4))|set(range(896,1033,4))|set(range(-1032,-991))|set(range(992,1033)))
def expansion(put):
 # powers of 16(z-z0), z0=k/1024
 grid=knots()
 put([len(grid),*grid])
 def table(k):
  z=F(k,1024)
  v,w=[],[F(1)]
  pol=[]
  for l in range(31):
   pol.append(w)
   v,w=w,[((2*l+1)*(z*b+c/16)-l*e)/(l+1) for b,c,e in zip(w+[F(0)],[F(0)]+w,v+[0,0])]
  for i in range(31):
   for l in range(i,31):yield (pol[l][i]*2**46)//1
 for k in grid:put(table(k))

def tables(put):
 put([S,G,mid,rad,end,N,D,p])
 put(left);put(right)
 put([1000*a+b for a,b in map(rate,range(end))])
 j=samples(lambda i:K(i,N),32*N,N)
 put([x*x*S//Q**2 for x in j])
 if p>8:
  assert (d,p,m)==(3,12,30)
  put([m])
  for row in rows:
   put([0])
   put([floor(v/R0,S) for v in row])
  expansion(put)
  return
 # Arguments through 1.04 in absolute value. Include extra nodes for differences.
 r=104*D//100
 for c,col in zip(ZZ,zip(*rows)):
  v=list(angular_samples(c,D,-r-1,r+1))
  fourth=fourth_bound(col)
  loss=floor(fourth*S/D**4,1)+12
  dd=[abs(a-2*b+e)+loss for a,b,e in zip(v,v[1:],v[2:])]
  put(v[1:-1]);put([max(a,b) for a,b in zip(dd,dd[1:])])
  put([floor(fourth*S/(D//4)**4,1)+1])
upper=floor(bound,unit)+1
assert upper<=old[d] and upper<lower[d]
certify(tables,d,upper,lower[d])
