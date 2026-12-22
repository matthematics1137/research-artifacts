"""SYNTHETIC. Check the rank and dual parts of the capacity converse.
Every kernel moment is an analytic Gaussian integral. Separately integrate
the forward divergence by midpoint sums at two mesh widths. No root finder,
optimizer, external data or third-party package. Not an interval proof.
"""
from decimal import Decimal as D, localcontext
from math import exp, log, sqrt, pi

def gram_solve(G):
    n=len(G)
    R=[row[:] + [D(int(i==j)) for j in range(n)] for i,row in enumerate(G)]
    for i in range(n):
        assert R[i][i]>0
        t=R[i][i]
        R[i]=[v/t for v in R[i]]
        for j in range(n):
            if i==j:
                continue
            f=R[j][i]
            R[j]=[x-f*y for x,y in zip(R[j],R[i])]
    return [row[n:] for row in R]

def inner(u,x,v,y):
    # Overlap of square roots of the N(x,u^2) and N(y,v^2) densities.
    return (2*u*v/(u*u+v*v)).sqrt()*(-((x-y)**2)/(4*(u*u+v*v))).exp()

def witness(sig,loc,prec):
    with localcontext() as ctx:
        ctx.prec=prec
        s=D(sig)
        o=D(1)
        rt2=D(2).sqrt()
        beta=s*s/(1+s*s)
        t=((1-beta)/(1+beta)).sqrt()
        q=(1-beta).sqrt()
        centers=[D(x)*beta.sqrt() for x in loc]
        a=[rt2*v/(1+beta) for v in centers]
        w=t*((3+t*t)/(1+3*t*t)).sqrt()
        b=[(1-t*t)*v/(1+3*t*t) for v in a]
        c=[2*(w/(3+t*t)).sqrt()*(-(x*x)/(2*(1+3*t*t))).exp() for x in a]
        G=[[y*inner(t,v,w,u) for y,u in zip(c,b)] for v in a]
        idx=range(len(a))
        assert all(abs(G[i][j]/G[j][i]-1)<D(10)**(9-prec) for i in idx for j in idx)
        inv=gram_solve(G)
        h=[(inv[i][j]*c[i]*c[j]*inner(t,0,w,(b[i]-b[j])/rt2),(b[i]+b[j])/rt2)
           for i in idx for j in idx]
        Z=sum(H*inner(o,0,w,x) for H,x in h)
        mu=o-Z
        err=max(abs(1-sum(H*inner(t,v*rt2,w,x) for H,x in h)/inner(o,0,t,v*rt2))
                for v in a)
        second=o-2*Z+sum(H*L*inner(w,x,w,y) for H,x in h for L,y in h)
        delta=((1-t)/(1+t))**(2*len(a))
        A=((1+beta).sqrt()-1)/2
        assert err<D('1e-35'),err
        assert 0<mu*mu<=second<=mu<1 and mu>=delta
        # Sample the pointwise bound with symmetry neither imposed nor assumed.
        def F(y):
            return 1-sum(H*((y*y-((y-x)/w)**2)/4).exp() for H,x in h)/w.sqrt()
        vals=[F(D(i)/20) for i in range(-120,121)]
        assert min(vals)>=-A and max(vals)<=1+A
        return mu,second,delta,min(vals),max(vals),err,A,q,centers

if not __debug__:
    raise SystemExit("Run without -O to keep assertions active.")


def lower(delta):
    return -(D(1)-D("0.46")*delta).ln()


def losses(n,q,cent):
    # Equally weighted atoms, integrate in y. Unit grid is scaled by q.
    left=min(-12,min(cent)-12*q)
    right=max(12,max(cent)+12*q)
    size=int((right-left)*n/q)+1
    step=(right-left)/size
    out=0.
    for j in range(size):
        y=left+(j+.5)*step
        l0=-(y*y)/2
        e=[-.5*((y-u)/q)**2 for u in cent]
        top=max(e)
        l1=top+log(sum(exp(v-top) for v in e)/(len(cent)*q))
        out+=exp(l1)*(l1-l0)
    return out*step/sqrt(2*pi)

samples=[('.125',['0']),('.5',['-1','1']),('2',['-2','0','2']),
         ('2',['0.3','0.300001','0.300002']),('8',['-1','0','.7','2']),
         ('8',['-5','-1.8','1.2','6']),('.5',['-13','-7','3','11'])]
if __name__=='__main__':
    with localcontext() as ctx:
        ctx.prec=78
        print('sigma m  delta  mean second  min_on_grid max_on_grid  zero_err  lower_KL numeric_KL')
        for sig,loc in samples:
            row=witness(sig,loc,100)
            check=witness(sig,loc,141)
            mu,second,delta,low,high,err,A,q,means=row
            for x,y in zip(row[:5],check[:5]):
                assert abs(x-y)<D('1e-38')
            fine,coarse=[losses(n,float(q),list(map(float,means))) for n in (96,48)]
            assert abs(fine-coarse)<1e-9*max(1,abs(fine))
            assert lower(delta)<=lower(mu) and float(lower(mu))<=fine+1e-12
            print('%5s %d %.6g %.6g %.6g %.6g %.6g %.3g %.6g %.6g'%(
                sig,len(loc),delta,mu,second,low,high,err,float(lower(delta)),fine))
        print('Verified',len(samples),'rank examples. No interval certification.')
