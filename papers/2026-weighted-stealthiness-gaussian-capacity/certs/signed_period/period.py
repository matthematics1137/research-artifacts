"""Exact periodic exclusion. Reduced lattices and forced coefficients."""
from math import isqrt,gcd

def complete(m,a,b,c,d,H):
    # x in [a/H,b/H], z in [c/H,d/H]
    T=set()

    for j in range(isqrt(4*m*H//(3*c))+1):
        h=min(4*m*H*z-3*j*j*z*z for z in (c,d))
        if h>=0:
            w=isqrt(h)//2
            T.update((j,i) for i in
                     range(-((w+j*a)//H),1+(w-j*b)//H))

    A=sorted(p for p in T if p>(0,0))

    E=[sum(1<<r for r,(l,k) in enumerate(A[:q])
           if (j-l,i-k) in T)
       for q,(j,i) in enumerate(A)]

    D=T|{(-j,-i) for j,i in T}

    def sub(p,q):
        return (p[0]-q[0],p[1]-q[1])

    def single(B):
        singles=[]
        for p in D:
            if p in B:
                continue

            N=[q for q in B if sub(p,q) not in D]
            if not N:
                return True

            if len(N)<=6:
                delta={sub(u,v) for u in N for v in N}
                if any(sub(u,v) not in D for u in delta for v in delta):
                    continue

                if all(
                    max(4*(H*i+t*j)**2+3*z*z*j*j-12*m*H*z
                        for t in (a,b) for z in (c,d))<=0
                    for j,i in (sub(p,q) for q in N)
                ):
                    if any(set(r).isdisjoint(N)
                           and sub(p,x) in D
                           for x,r in singles):
                        return True
                    singles.append((p,N))

        return False

    def go(p,B,n):
        if n==0:
            return single(B)
        while p.bit_count()>=n:
            i=p.bit_length()-1
            p^=1<<i
            if go(p&E[i],B+[A[i]],n-1):
                return True
        return False

    if go((1<<len(A))-1,[(0,0)],m-2):
        return 1

    if m >= 32:
        from itertools import combinations
        def key(u,v):
            return max(sub(u,v),sub(v,u))
        def triple(B):
            rows = []
            for p in D.difference(B):
                N = [q for q in B if key(p,q) not in zeros]
                if not N:
                    return single0(B+[p])
                if len(N)>6:
                    continue
                delta={sub(u,v) for u in N for v in N}
                if any(sub(u,v) not in D for u in delta for v in delta):
                    continue
                if any(4*(H*i+t*j)**2 + 3*z*z*j*j > 12*m*H*z
                       for t in (a,b) for z in (c,d) for j,i in (sub(p,q) for q in N)):
                    continue
                rows.append((p,N))
            def perp(u,v):
                return key(u[0],v[0]) in zeros and set(u[1]).isdisjoint(v[1])
            null=set()
            for group in combinations(range(len(rows)),3):
                if all(perp(rows[i],rows[j]) for i,j in combinations(group,2)):
                    null.update(group)
                    break
            if not null:
                return False
            changed=True
            while changed:
                changed=False
                for i in range(len(rows)):
                    if i not in null and any(perp(rows[i],rows[j]) for j in null):
                        null.add(i)
                        changed=True
            singles=[]
            for i in null:
                p,N=rows[i]
                known=[q for q in N if key(p,q) in units]
                if len(known)>1:
                    return True
                if known or len(N)==1:
                    u=(known or N)[0]
                    units.add(key(p,u))
                    zeros.update(key(p,q) for q in N if q!=u)
                    singles.append((p,u))
            for (p,u),(x,v) in combinations(singles,2):
                i,j=sub(p,u)
                k,l=sub(x,v)
                t=(p[0]+u[0]-x[0]-v[0],p[1]+u[1]-x[1]-v[1])
                if t!=(0,0) and 0<abs(i*l-j*k)<sum(sub(b0,t) in B for b0 in B):
                    return True
                det=abs(i*l-j*k)
                if not det or gcd(*t)!=1:
                    continue
                f,g=t
                r=det//gcd(det,f*l-g*k,f*j-g*i)
                if r<2:
                    continue
                if not all(max((h*f,h*g),(-h*f,-h*g)) in zeros
                           for h in range(1,(r+1)//2+1)):
                    continue
                if all(sum(int(f*bb-g*aa in (h,-h)) for aa,bb in A)>=r+1
                       for h in range(1,m//r+1)):
                    return True
            return bool(zeros & units)
        single0=single
        single=triple
        units=set()
        zeros=set(A)
        while True:
            old=len(units)+len(zeros)
            if go((1<<len(A))-1,[(0,0)],m-3):
                return 1
            if old==len(units)+len(zeros):
                break
    assert H<4096,(m,a,b,c,d,H)
    return 1+sum(
        complete(m,x,x+b-a,y,y+d-c,2*H)
        for x in (2*a,a+b)
        for y in (2*c,c+d)
    )

if __name__=='__main__':
    counts=[]
    for m in range(3,41):
        counts.append(sum(complete(m,0,1,2*j,2*j+2,2) for j in range(1,m)))
    print("Periodic boxes visited for m=3 through 40",counts)
