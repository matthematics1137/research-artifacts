"""Run from this directory or its parent. Directed intervals, no fitting."""
import os
for key in ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[key] = "1"
import math
from mpmath import iv
iv.dps = 42
I, sqrt, log, pi = iv.mpf, iv.sqrt, iv.log, iv.pi
one = I(1)
def asinh(x):
    return log(x+sqrt(x*x+1))
def atanh(x):
    return log((1+x)/(1-x))/2
def asin(x):
    return iv.atan2(x,sqrt(1-x*x))
def hull(lo,hi):
    assert lo.a <= hi.b
    return I([lo.a,hi.b])
def minimum(x,y):
    return I([min(x.a,y.a),min(x.b,y.b)])
def fmt(x,digits=8):
    k=10**digits
    a=math.floor(float(x.a)*k)-1
    b=math.ceil(float(x.b)*k)+1
    assert I(a)/k < x and I(b)/k > x
    def show(t):
        return f'{t//k}.{t%k:0{digits}d}'
    return '['+show(a)+','+show(b)+']'

def cap(p,L,d,sh):
    if p==1:
        return I(4)
    m=one/p
    return 4*(L-m*atanh(m*d))/asinh(sqrt(1-m*m)*sh)

def checks():
    g=sqrt(3)/2
    assert atanh(one/2)/g < I('.64')
    assert 2*sqrt(3)*log(2*sqrt(3))-2*sqrt(3)+1>I('.64')
    assert (one*20/19)**3<I('1.17')
    assert 2*sqrt(I('1.9')*I('2.1'))>I('3.96')
    assert I('3.96')/I('4.2')>I('.94')
    assert g/(1+g)-I(117)/18800>I('.45')
    assert I('.45')*sqrt(I(19)/21)/(40*pi)>I('.0034')
    old=(1-I(117)*21/(188*19))*sqrt(I(19)/21)/(12000*pi)
    assert old>I('.000007875')
    assert sqrt(I(2)/3)*(pi/2-asin(one/3))>1
    assert 2*sqrt(1-g/2)*(1-g+pi/6)>one/2+g*pi/6
    assert I(11)/64>one/6
    assert I(1)/2+g*pi/6<1
    print("narrow band scaled benchmark",fmt(2*sqrt(pi)+sqrt(2)*I(".000007875"),10))
    assert (one*20/21)**3 > I('.86') and one*20/19 < I('1.06')
    # Spare margin in the estimate for the variation of the cap.
    assert g*(one/6+one/16)>one/6
    print("analytic margins pass, narrow band guaranteed coefficient",fmt(old,13))
    print("upper high power",fmt(sqrt(8*pi/sqrt(3)),10))
    limits=[]
    for p in range(1,11):
        m=one/p if p>1 else I(0)
        C=8/pi*(1-m+sqrt(1-m*m)*asin(m))
        limits.append((C,4*sqrt(2/C)))
        print('limit p',p,'C',fmt(C,10),'rate',fmt(4*sqrt(2/C),10))

    row=[sqrt(8*pi/sqrt(3)),limits[0][1],2*sqrt(pi)+sqrt(2)*I('.000007875'),
         limits[1][1],limits[2][1],limits[1][0]]+[r for _,r in limits[3:6]]
    labels='3.809251 3.544908 3.544919 3.630413 3.568054 2.427940 3.554417 3.549721 3.547677'
    for x,t in zip(row,labels.split()):
        assert abs(x-I(t)) < I('.0000008')

def grid(N):
    # theta=2 atan(z). First half clusters at zero, second at pi.
    def point(j):
        if j<=N:
            z=(I(j)/N)**4
            u,v=one,z
        else:
            u,v=I(2*N-j)/N,one
        c=(u*u-v*v)/(u*u+v*v)
        s=2*u*v/(u*u+v*v)
        t=2*iv.atan2(v,u)
        return 4*v*v/(u*u+v*v),(t+s)/pi,(t-s*c)/pi
    nodes=[point(i) for i in range(2*N+1)]
    cells=[]
    for (x,a,b),(y,c,d) in zip(nodes,nodes[1:]):
        mass=c-a
        assert mass>0
        m=(d-b)/mass
        assert x<m and m<y
        cells.append((y,m,(m-x)/(y-x),mass))
    return cells

def table(P,cells):
    ch=1+1/I(P)
    sh=sqrt(ch*ch-1)
    L=log(ch+sh)
    d=sh/ch
    a,b=ch/sh,1/sh
    af,bf,Lf=map(float,(a.a,b.a,L.a))
    def root(x):
        # binary proposals only. Both final signs are certified on x.
        xf=float(x.a)
        lo,hi=0.,4.
        for _ in range(48):
            t=(lo+hi)*.5
            if 2*af*xf-math.hypot(t,2*bf*xf)+t*math.asinh(t/(2*bf*xf))<4*Lf:
                lo=t
            else:
                hi=t
        v=2*b*x
        def val(t):
            return 2*a*x-sqrt(t*t+v*v)+t*asinh(t/v)-4*L
        e=I('1e-11')
        while True:
            l,h=I(lo)-e,I(hi)+e
            if l>0 and val(l)<0 and val(h)>0:
                return hull(l,h)
            e*=10
            assert e<I('0.01')
    caps=[cap(p,L,d,sh) for p in range(1,7)]
    costs=[I(0)]*6
    yl=I(0)
    for x,m,w,mass in cells:
        yr,ym=root(x),root(m)
        for j,cut in enumerate(caps):
            low=(1-w)*minimum(yl,cut)+w*minimum(yr,cut)
            high=minimum(ym,cut)
            costs[j]+=mass*hull(low,high)
        yl=yr
    rates=[4*L/sqrt(c) for c in costs]
    assert rates[1]>rates[0]+I('.0034')*d
    print('P',P,'planar converse',fmt(2*sqrt(pi/sqrt(3))*L),
          'narrow band guaranteed benchmark',fmt(rates[0]+I('.000007875')*d))
    for i,(cut,c,r) in enumerate(zip(caps,costs,rates),1):
        print(' p',i,'cut',fmt(cut),'C',fmt(c),'rate',fmt(r),flush=True)
    row=(2*sqrt(pi/sqrt(3))*L,rates[0],rates[0]+I('.000007875')*d,
         rates[1],rates[2],costs[1])
    for value,label in zip(row,reported[P].split()):
        assert abs(value-I(label))<I('0.0000008')
    return rates

reported={
    '.1':'8.320287 6.825137 6.825145 6.865967 6.836290 3.238500',
    '.5':'4.748043 4.036352 4.036359 4.081281 4.048302 2.984744',
    '1':'3.547288 3.072969 3.072976 3.117043 3.084625 2.856132',
    '10':'1.194772 1.088659 1.088663 1.112645 1.095102 2.542891',
    '100':'0.380608 0.352813 0.352814 0.361214 0.355085 2.448489',
    '1000':'0.120449 0.112025 0.112026 0.114723 0.112755 2.430958',
}

if __name__=="__main__":
    checks()
    mesh=grid(4096)
    for power in ('.1','.5','1','10','100','1000'):
        table(power,mesh)
    from finite import check
    check()
    print('All checks passed.')
