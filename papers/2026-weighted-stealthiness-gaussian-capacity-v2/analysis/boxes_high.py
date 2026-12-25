"""Exhaustive triangle cover and strict endpoint comparisons."""
from fixed_high import *
from endpoints import checks, big_unit, lower
N=4000
D=32000
B0=10**10
B1=10**9 if d==54 else 10**8
def constants(d,p,Z,scaleZ):
 divisor=8*N*N*(d+2)**2
 curve=(100*B0+divisor-1)//divisor
 sample=1
 rounding=1
 pad=curve+sample+rounding
 P3=int(sum(F(j*(j-1)*(j-2)*(j+d-2)*(j+d-1)*(j+d),(d-1)*(d+1)*(d+3))*v for j,v in enumerate(p))/p[0]/scaleZ)+1
 x=F(-1)+F(1,D**3)
 displacement=x+1
 mvt=B1*P3*displacement/D**2
 increment=P3*B1//D**3+2
 endcheck,index,padcheck,p3check,inccheck=checks[d]
 assert D==32000 and N==4000 and B0==10**10 and B1==10**(9 if d==54 else 8)
 assert (curve-1)*8*4000**2*(d+2)**2 < 10**12 <= curve*8*4000**2*(d+2)**2, "curvature"
 assert sample==rounding==1 and pad==curve+2==padcheck, "kernel decomposition"
 assert P3==p3check, "P3"
 assert x==F(-32767999999999,32768000000000), "abscissa"
 assert displacement==F(1,32768000000000), "displacement"
 assert mvt==F(B1*p3check,32000**5), "auxiliary MVT"
 assert increment==inccheck==int(mvt*D**2)+2, "MVT increment"
 aux=abs(sum(i*(i-1)*v*x**(i-2) for i,v in enumerate(Z) if i>=2))
 print("guards",d,"angle",x,"pad",curve,sample,rounding,pad,"P3",P3,
       "displacement",displacement,"MVT",mvt,"increment",increment,flush=True)
 return pad,aux,increment

kernel_pad,aux,increment=constants(d,p,Z,scaleZ)
from radial_high import *
assert end==checks[d][0] and -(-9*(mid+rad)**2*N//(4*G**2))==checks[d][1]<=144*N
def tables2():
 y=np.array(square_table(lambda i:(i,N),144*N,N,B0,kernel_pad),dtype=np.int64)
 P4=int(sum(F(j*(j-1)*(j-2)*(j-3)*(j+d-2)*(j+d-1)*(j+d)*(j+d+1),(d-1)*(d+1)*(d+3)*(d+5))*v for j,v in enumerate(p))/p[0]/scaleZ)+1
 vv=[P(i,D)*B1//Q for i in range(-D,D+1)]
 # differences at nodes, then chord between nodes
 err=P4*B1//D**4+10
 dd=[abs(a-2*b+c)+err for a,b,c in zip(vv,vv[1:],vv[2:])]
 left=max(dd[0],floor(aux,B1)//D**2+err)+increment
 assert left-max(dd[0],floor(aux,B1)//D**2+err)==checks[d][-1]
 dd=[left]*2+dd+[P2*B1//D**2+1]*2
 z=np.array([v+2+max(dd[i:i+3])//8 for i,v in enumerate(vv)],dtype=np.int64)
 assert y.min()>=-1000 and y.max()<=B0 and max(abs(z))<10**14
 assert B1%S==0
 return -y,-((-z)//(B1//S))
Y0,Z0=tables2()
from cube import ini,fin,curv
from native import certify
def tables(put):
 put([S,G,mid,rad,end,N,D,ini,fin,curv,pcap])
 for a in (left,right,W,rates,Y0,Z0):put(a)
upper=floor(bound,big_unit)+1
assert upper<lower[d]
certify(tables,d,upper,lower[d])
