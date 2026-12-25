# Lower bounds for the ordinary packing LP

Use the Fourier phase $-2\pi i x\cdot\xi$ and half-ball volume $V$ of [the marked proof](marked_v7.md). The ordinary Cohn–Elkies value $\Delta_{\rm LP,d}$ is the infimum of $VF(0)/\widehat F(0)$ over radial admissible tests with $F\le0$ at distances at least one, $\widehat F\ge0$ everywhere and both origins positive. These are independent tests from those for the marked upper bound.

If $\mu$ is positive with unit mass at zero, remaining support at radii at least one and $\widehat\mu\ge(D/V)\delta_0$, then
$$
 (D/V)\widehat F(0)\le\int\widehat F\,d\widehat\mu=\int F\,d\mu\le F(0).
$$
Thus $D\le\Delta_{\rm LP,d}$. For Schwartz functions the pairing follows immediately from evenness. For continuous admissible pairs with both decays $O((1+|x|)^{-d-\delta})$, $\delta>0$, convolve with a narrow Gaussian and multiply by a broad Gaussian. Fourier transformation interchanges the two operations. The convolution moment bound preserves an integrable polynomial majorant uniformly, so dominated convergence gives the pairing for the measures below. Their densities are bounded and the additional atoms and shells have finite total mass.

## Shell hypotheses and endpoints in dimensions 3 through 7

Write $\sigma_x$ for probability on the sphere of radius $x$, $t=2\pi|\xi|$, and $r$ for spatial radius. Put $O_m(z)={}_0F_1(m/2;-z^2/4)$, the characteristic function of one coordinate of a uniform unit-sphere point in dimension $m$. Then $\widehat\sigma_x(\xi)=O_d(xt)$.

In this section $w$ is an angular frequency. For **every** spatial shell $(x,a)$ and frequency shell $(w,b)$ require
$$
 a,b\ge0,\qquad x\ge1,\qquad x\le R,\qquad 0<w\le40.
$$
Both scripts check strictly positive masses. Dimension three requires $8<w\le40$, and dimensions 4 through 7 require $6\le w\le35$. The upper bound on spatial support and the frequency endpoints enter the error estimates as well as the sign proof.

| $d$ | $R$ | $D$ | Spatial shells | Frequency shells | Data |
|---:|---:|---:|---:|---:|---|
| 3 | 3.6 | 0.77974663800 | 21 | 37 | [dual3.txt](dual3.txt) |
| 4 | 3.1 | 0.64770484400 | 15 | 19 | [dual4.txt](dual4.txt) |
| 5 | 3.1 | 0.52497990000 | 14 | 14 | [dual5.txt](dual5.txt) |
| 6 | 3.1 | 0.41767333300 | 18 | 18 | [dual6.txt](dual6.txt) |
| 7 | 3.1 | 0.32745541500 | 20 | 14 | [dual7.txt](dual7.txt) |

The data in dimensions 3 through 7 use the T126 shell lists and masses unchanged. The endpoints are encoded in the verification scripts and matched to [endpoints.py](endpoints.py) by integer identities. The stored shell lists and compact sign checks suffice to evaluate the measures without any optimization software.

## Compact verification principle

With $n+1$ equally spaced values at spacing $h$ and a derivative bound $M$ of order $n+1$, the interpolation error is at most $Mh^{n+1}/(n+1)$. In gap $j$ on the unit-spaced grid, the absolute product of distances to the nodes is at most $(j+1)!(n-j)!\le n!$. In Bernstein coordinates on $[0,1]$ the Lagrange numerator for node $i$ is the product over $j\ne i$ of $(n-j)z-j(1-z)$. Divide by $(-1)^{n-i}i!(n-i)!$ and divide each product coefficient of index $k$ by $\binom nk$. These give the script matrices up to positive row scaling. Bound propagated sample error by absolute row sums. Require every ordinate greater than the sum of both errors. Otherwise bisect. Spacing guards fail closed.

## Dimension three

[dual3.py](dual3.py) accepts either no argument or the single literal `3`. It prints the dimension before the checks.

[dual3.py](dual3.py) reads four lists of $x,w,a,b$ with denominators $10^8,10^8,10^{12},10^{12}$. Its endpoint integer has denominator $10^{12}$ and must equal ten times the common-scale lower integer. Using $O_3(z)=\sin(z)/z$ with its continuous value at zero, take
$$
 G(r)=24D+\sum b O_3(wr),\qquad
 \mu=\delta_0+\sum a\sigma_x+1_{r\ge R}G(r)\,dx/(4\pi).
$$
Since $V=\pi/6$, the full density before truncation transforms to $(D/V)\delta_0+\sum b\sigma_{w/(2\pi)}/(4\pi)$. The remaining Fourier density is
$$
 S(t)=1+\sum a O_3(xt)-\int_0^R r^2G(r)O_3(rt)\,dr .
$$
By the product-of-sines formula the integral for $t>0$ is
$$
 24DR[O_3(Rt)-\cos(Rt)]/t^2+
 \tfrac R2\sum b[O_3(R(t-w))-O_3(R(t+w))]/(tw).
$$
At zero it is $8DR^3+R\sum b[O_3(Rw)-\cos(Rw)]/w^2$.

The code checks $s_a=\sum a/x<123$ and $s_b=\sum b/w<506$. Hence $G\ge24D-506/r>0$ from $r=28$ on. For $t\ge160$,
$$
 S(t)\ge1-123/t-24DR(1+1/(Rt))/t^2-506/[t(t-40)]>0.
$$
The last term uses $t-w\ge t-40$. On $[R,28]$ and $[0,160]$ use $n=8$. Since $O_3$ averages $\cos(zu)$ for $0\le u\le1$, its ninth derivative is bounded by $1/10$. With $|r^2G(r)|\le24Dr^2+s_b r$ the two derivative bounds for $G,S$ are respectively
$$
 \frac{\sum b w^9}{10},\qquad
 \frac{\sum a x^9+24DR^{12}/12+s_b R^{11}/11}{10}.
$$

At scale $P=2^{128}$ compute cosine and sinc by Taylor through degree 32 after dividing the argument by 2048. The reduced magnitude is checked at most one. Flooring the squared input, coefficients and products gives initial error below $68/P+1/34!<70/P$ since exact Horner tails have magnitude at most two. Each doubling costs at most $5e+1/P$ for incoming error $e\le1/2$. After eleven doublings the error is below $10^{-28}$. The spectral grid checks positive sampled $t\ge10^{-5}$. The spatial grid uses no $1/t$ factors. By the shell bounds $\sum a<443$ and $\sum b<20240$. For positive $t$, the term with $t^{-2}$ costs at most $48DR\,10^{-28}/t^2$, and the frequency sum costs at most $R s_b\,10^{-28}/t$. Including the spatial terms and up to $40/P$ of division error gives absolute sample error below $2\cdot10^{-16}$. The zero formula and spatial density obey that same allowance directly. The row norm below 560 makes $10^{-11}$ ample. Both the fixed reserve and derivative loss are rounded up separately.

## Dimensions four through seven

[dual.py](dual.py) reads two lists of pairs $(x,a)$ and $(w,b)$ in units $10^{-11}$. Its endpoint integers use that same denominator. Put $U=(2R)^d$. The measure **before multiplication by $D$** is
$$
 D^{-1}\delta_0+\sum a\sigma_x+1_{r\ge R}G(r)\,dx/V,\qquad G(r)=1+\sum b O_d(wr).
$$
Its transform contains $\delta_0/V+\sum b\sigma_{w/(2\pi)}/V$. The remaining density equals
$$
 S(t)=D^{-1}+\sum a O_d(xt)-U[O_{d+2}(Rt)+\sum b\,I(t,w)],
$$
$$
 I(t,w)=d\int_0^1 y^{d-1}O_d(Rty)O_d(Rwy)\,dy
 =\frac{t^2 O_{d+2}(Rt)O_d(Rw)-w^2 O_d(Rt)O_{d+2}(Rw)}{t^2-w^2}.
$$
Subtract the radial differential equations in divergence form and integrate, using $O_m'(z)=-zO_{m+2}(z)/m$. The integral proves smoothness at resonances, and the code checks nonzero denominators where it evaluates the quotient. Multiplication by $D$ restores unit origin mass and gives the required atom $D/V$.

For $\gamma=(m-1)/2$ and $Y=z^\gamma O_m(z)$, the equation is $Y''=-qY$ with $q=1-\gamma(\gamma-1)/z^2$. On $z\ge16$, $q>0$ and $(Y^2+Y'^2/q)'=-q'Y'^2/q^2\le0$. A check at 16 with $10^{-30}$ padding gives $|O_m(z)|\le c_m/z^\gamma$ for $m=d,d+2$, where $c_4,\ldots,c_9=2,4,7,16,40,110$. The scaled derivative there is $\gamma O_m(16)-256O_{m+2}(16)/m$ and the energy denominator is $256-\gamma(\gamma-1)$. The integer square root for $16^\gamma$ is exact at the chosen scale. For other arguments the denominator is rounded down. Apply these envelopes to $G$ from 12 in dimension four or 10 in the other dimensions and to $S$ from 90. All arguments exceed 16 and both factors $t^2/(t^2-w^2)$ and $w^2/(t^2-w^2)$ decrease. Thus the lower estimates checked at the cutoffs apply on both tails.

On the compact intervals use $n=15$. The sixteenth derivative of $O_d$ is bounded by the spherical moment $M_d=\prod_{i=0}^7(2i+1)/(d+2i)$. Differentiating under the integral for $I$, including the case $w=0$ for the constant term, gives derivative bounds $M_d\sum b w^{16}$ and $M_d[\sum a x^{16}+UR^{16}(1+\sum b)]$ respectively.

At scale $Q=2^{128}$ the series uses $N=55+\lfloor7z/5\rfloor$ and work scale $P=2^{156+\lfloor3z/2\rfloor}$. The product denominator through term $i$ dominates $(2i)!$. The alternating remainder is bounded by $(ez/(2N+2))^{2N+2}\le\exp(ez-2N-2)\le e^{-110}$, with $e$ here Euler's number. Flooring $z^2$ costs at most $1/(2mQ)$ by the dimension shift. The same factorial comparison bounds all internal truncations by $e^z/P$. Including the output floor gives error below $3/Q$. This also suffices for the padded energy calculation at 16.

Each quotient amplification $(t^2+w^2)/|t^2-w^2|$ is checked below $10^{10}$ and the sum of absolute coefficients excluding the origin below $10^{11}$. Even allowing seven units per product of approximate sphere values and an absolute unit per truncating division, the resulting error is below $3\cdot10^{-17}$. The Bernstein matrix divisions are exact since $\binom{15}k$ divides $15!$. The row norm below $10^6$ makes the fixed allowance $10^{-9}$ sufficient.

## Dimensions 43 through 54

Write $\sigma_x$ for probability on the sphere of radius $x$ and $O_m$ for the characteristic function of one uniform unit-sphere coordinate in dimension $m$, with phase $z$. Thus $\widehat\sigma_x(\xi)=O_d(xt)$ for $t=2\pi|\xi|$, and $O_m(z)={}_0F_1(m/2;-z^2/4)$.


### The two signs

Use the following parameters. $C$ here is the mass of the origin before division, independent of the profile normalization in the marked test. These constants are checked directly against the listed files.

| Dimension | File | $R$ | $C$ | Spatial shells | Frequencies |
|---:|---|---:|---:|---:|---:|
| 43 | [dual43.txt](dual43.txt) | $57/20$ | $368065.775$ | 93 | 118 |
| 44 | [dual44.txt](dual44.txt) | $57/20$ | $525825.947$ | 93 | 120 |
| 45 | [dual45.txt](dual45.txt) | $57/20$ | $751829.175$ | 121 | 139 |
| 46 | [dual46.txt](dual46.txt) | $3$ | $1075829.861$ | 136 | 164 |
| 47 | [dual47.txt](dual47.txt) | $3$ | $1540652.380$ | 137 | 162 |
| 48 | [dual48.txt](dual48.txt) | $3$ | $2207960.403$ | 140 | 155 |
| 49 | [dual49.txt](dual49.txt) | $13/4$ | $3166597.446$ | 146 | 186 |
| 50 | [dual50.txt](dual50.txt) | $13/4$ | $4544643.394$ | 146 | 181 |
| 51 | [dual51.txt](dual51.txt) | $13/4$ | $6526834.945$ | 154 | 193 |
| 52 | [dual52.txt](dual52.txt) | $13/4$ | $9379777.585$ | 157 | 196 |
| 53 | [dual53.txt](dual53.txt) | $13/4$ | $13488419.476$ | 159 | 200 |
| 54 | [dual54.txt](dual54.txt) | $13/4$ | $19408863.693$ | 161 | 203 |

Divide both entries in every pair in both arrays by $10^{70}$. They give $(x,a)$ and $(w,b)$ respectively. Put $U=(2R)^d$. Check $1\le x\le R$, $16\le w<T$ with $T=128$ in 43–44, $T=160$ in 45–48, $T=176$ in 49–50 and $T=190$ in 51–54, and all masses positive. Before division by $C$ the measure is
$$
 C\delta_0+\sum a\sigma_x+V^{-1}1_{|y|\ge R} G(|y|)\,dy,
 \quad G(r)=1+\sum b O_d(wr).
$$
The full density before removing the inner ball transforms to $\delta_0/V+\sum b\sigma_{w/(2\pi)}/V$. The remaining Fourier density is
$$
 S(t)=C+\sum a O_d(tx)-U\left[O_{d+2}(Rt)+\sum b I(t,w)\right],
$$
$$
 I=d\int_0^1 r^{d-1} O_d(Rtr)O_d(Rwr)\,dr
 =\frac{t^2 O_{d+2}(Rt)O_d(Rw)-w^2 O_d(Rt)O_{d+2}(Rw)}{t^2-w^2}.
$$
Subtract the radial differential equations in divergence form, integrate and use $O_m'(z)=-zO_{m+2}(z)/m$. The integral defines the continuation at resonance. Thus $G\ge0$ on $[R,\infty)$ and $S\ge0$ on $[0,\infty)$ give $D=1/C$. Here we report the inclusive lower endpoint $10^{-15}\lfloor 10^{15}/C\rfloor$. Only the exterior values of $G$ enter the spatial measure.

### Two unbounded intervals

For $m=d,d+2$ let $p=(m-1)/2$, $Y=z^p O_m(z)$ and $q=1-p(p-1)/z^2$. The radial equation gives $Y''=-qY$, hence $(Y^2+Y'^2/q)'=-q'Y'^2/q^2\le0$ for $z\ge32$, where $q>0$. [dual_high.py](dual_high.py) computes an upper integer $c_m$ for the square root of this energy at 32. The expression inside the factor $32^{m-1}$ is
$$
 O_m(32)^2+\frac{(pO_m(32)-1024O_{m+2}(32)/m)^2}{1024-p(p-1)}.
$$
The added $10^{-100}$ exceeds evaluation errors by the estimates below. Taking one plus the integer square root of the floored energy rounds upward. Thus $B_m(z)=c_m/z^p$ bounds $|O_m(z)|$. The code further rounds $z^p$ down in units $10^{-10}$ using an integer square root.

Put $L=25/8$ in dimensions 43 through 45, $L=33/10$ in 46 through 48, $L=73/20$ in 49 and 50 and $L=37/10$ in 51 through 54. Use $s=B_d(TR)$, $g=B_{d+2}(TR)$. Check
$$
 1-\sum bB_d(wL)>0,\qquad
 C-\sum aB_d(xT)-U\left[g+\sum b\frac{T^2g B_d(wR)+w^2s B_{d+2}(wR)}{T^2-w^2}\right]>0.
$$
This suffices for $r\ge L$ and $t\ge T$ because the envelopes and the factors $t^2/(t^2-w^2), w^2/(t^2-w^2)$ are decreasing there. The tail line prints the two margins in the order spectral, spatial, truncated to thousandths.

### Compact intervals and exact samples

Use $n=23$ and bisect $[R,L]$ and $[0,T]$ independently.

Use $n+1$ equally spaced values at spacing $h$ and a derivative bound $M$ of order $n+1$. The interpolation error is at most $Mh^{n+1}/(n+1)$ since the product of distances in gap $j$ of the normalized grid is bounded by $(j+1)!(n-j)!\le n!$. In Bernstein coordinates on $[0,1]$ the Lagrange numerator for node $i$ is the product over $j\ne i$ of $(n-j)x-j(1-x)$. Divide by $(-1)^{n-i}i!(n-i)!$ and divide each product coefficient of index $k$ by $\binom nk$. These are exactly the script matrices up to positive row scales. The absolute row norms control propagation of value errors. Accept only if every ordinate exceeds both losses combined. Otherwise bisect.


For order 24 the sphere moment $M=\prod_{j=0}^{11}(2j+1)/(d+2j)$ bounds the absolute derivative of $O_d$. For $G$ use $M\sum b w^{24}$. For $S$ use
$$
 M\left[\sum a x^{24}+UR^{24}\left(1+\sum b\left((32/(wR))^{d+24}+2B_d(wR)\right)\right)\right].
$$
Indeed, after differentiating the integral for $I$, split $d\int_0^1 r^{d+23}|O_d(wRr)|\,dr$ at $32/(wR)$. Use one for the first part and the envelope on the rest, with $d/(d+24-(d-1)/2)<2$.

The checker rounds each derivative bound up to the next integer before bisection. The table gives leaf counts for the resulting strict interpolation tests. Both tail expressions above are strictly positive before truncation. The last two columns give their floors after multiplication by 1000.

| $d$ | Spatial leaves | Fourier leaves | Spectral tail | Spatial tail |
|---:|---:|---:|---:|---:|
| 43 | 18 | 250 | 185087098 | 26 |
| 44 | 16 | 251 | 281063747 | 355 |
| 45 | 18 | 288 | 750987457 | 438 |
| 46 | 21 | 343 | 1067881991 | 185 |
| 47 | 18 | 365 | 1524384860 | 149 |
| 48 | 18 | 369 | 2185642449 | 520 |
| 49 | 34 | 597 | 3133523404 | 673 |
| 50 | 34 | 640 | 4477760491 | 689 |
| 51 | 67 | 747 | 6513435061 | 842 |
| 52 | 64 | 762 | 9354826712 | 864 |
| 53 | 67 | 790 | 13431039209 | 838 |
| 54 | 64 | 1027 | 19292385221 | 846 |

The sample algorithm works in the coefficient norm $\sum |a_i|$. In dimensions 43 and 44 at scale $P=2^{1792}>10^{530}$ form $O_m(z\sqrt X)$ through power 950 for $0\le z\le400$. Successive coefficients use the exact rational ratio $-z^2/[2i(m+2i-2)]$ and one floor. The absolute coefficient sum is at most $e^{400}<10^{174}$ by comparison with $(2i)!$. Each floor contributes at most $e^{400}/P$ to the norm, by the same bound on subsequent products. The omitted terms total at most $2\exp(400e-1902)$ by the factorial bound and ratio below $.05$. Thus total error is below $10^{-351}$. Even in the norm weighted by $i+1$ it is below $10^{-347}$, since the omitted terms decrease geometrically. These bounds also justify energy evaluation at $X=1$ since all sphere functions have modulus at most one there and $1024-p(p-1)>440$.

For 45 through 48 the script checks $TR,\max_w wL\le480$. All series arguments are bounded by these two products since $R\le L$. Use degree 1150 and $P=2^{2176}>10^{650}$. Now the coefficient sum is at most $e^{480}<10^{209}$ and the omitted sum is at most $2\exp(480e-2302)$. The first omitted term is bounded by $(480e/2302)^{2302}$ and each subsequent ratio is below $1/20$. Including floors, the error in the weighted norm is below $10^{-425}$. The same estimates at 32 justify the energy bounds.

In 49 and 50 the two checked products are at most 572, including $176(13/4)=572$. Use degree 1400 and scale $P=2^{2688}>10^{800}$. The absolute sum is below $e^{572}<10^{249}$. Floors contribute at most $1400\cdot1401e^{572}/10^{800}$ in the weighted norm. The term of index 1401 is at most $(572e/2802)^{2802}\le\exp(572e-2802)$ and subsequent ratios are below $1/20$. Thus the weighted tail is at most $2\cdot1402\exp(572e-2802)$, and the total weighted error is below $10^{-536}$. For the energy evaluation the denominator $1024-p(p-1)$ exceeds 399 even for $m=52$. All factors preceding the $10^{-100}$ pad in the energy formula have errors covered by that pad, using the same series bounds at 32 for $m$ and $m+2$.

For dimensions 51 through 54 use degree 1520 and $P=2^{2944}>10^{886}$. The argument bound is 620, covering both $190R=617.5$ and the checked maximum of $wL$. The absolute sum is below $e^{620}<10^{270}$. In the norm weighted by $i+1$, the floors cost at most $1520\cdot1521 e^{620}/P$ and the omitted terms at most $2\cdot1522\exp(620e-3042)$, by the same factorial estimate and ratio below $1/20$. Their sum is below $10^{-580}$. The smallest energy denominator $1024-p(p-1)$ occurs at $m=56$ and exceeds 295. With $|O_m(32)|\le1$ the errors in the energy expression before multiplying by $32^{m-1}$ are below the added $10^{-100}$.

For $X=t^2/T^2$, $e_0=w^2/T^2<1$ form
$$
 N(X)=X O_{d+2}(TR\sqrt X)O_d(wR)-e_0 O_d(TR\sqrt X)O_{d+2}(wR).
$$
Since $N(e_0)=0$, apply the linear operation $f\mapsto(f(X)-f(e_0))/(X-e_0)$ to this series. It sends $X^j$ to a polynomial of norm at most $j$ including when the evaluation point equals $e_0$. Hence the quotient is $I$ everywhere. The weighted product errors are below $10^{-170}$, using $|O_m(wR)|\le1$ and weighted series norm at most $(1+z_*)e^{z_*}$ with $z_*=400,480,572,620$ in the four groups. For the third group even $10^{-280}$ bounds the weighted product error since $573\cdot10^{249}\cdot10^{-536}<10^{-284}$. In the fourth group the corresponding factor $621\cdot10^{270}\cdot10^{-580}$ is below $10^{-306}$. Backward synthetic division implements this operation ignoring the constant term. In each step at most three more units of $1/P$ are lost and propagation multiplies by at most one, costing less than $10^7/P$ in norm.

For the spatial series take $X=r^2/L^2$ and $z=wL$. In either series the total absolute mass factor is checked below $10^{76}$ through dimension 48, $10^{80}$ in 49 and 50, and $10^{93}$ in 51 through 54. Fewer than 400 pairs are used. Accumulation floors cost less than $2\cdot10^6/P$ in norm. Finally reduce to scale $Q=2^{384}$ and apply Horner at exact $0\le X\le1$, with reduction and product floors costing at most $2(1520+1)/Q$. For the first two groups $10^{76}10^{-170}<10^{-93}$. For the larger mass factors use the sharper product estimates just proved. Thus sample errors are below $10^{-90}$. The checked absolute row norm below $10^{12}$ makes $10^{-15}$ more than sufficient for the additive loss alongside the derivative remainder. Every accepted leaf passes the strict Bernstein comparison.
