# Paper A v8 · Weighted stealthiness and the linear programming bound

**Theorem.** For each row of the tradeoff table in summary.md and each integer \(n=D\ge N\),
\[
 W_n\le e^{-\eta n}\Delta_{\mathrm{LP},n}.
\]
In particular one may take \(\eta=1.09024\cdot10^{-11}\) from \(116547866105175\)
or \(\eta=8.8560847\cdot10^{-12}\) from \(6116157312582\).
Use \(m=n/2,\ k=\pi/2,\ r_0=\sqrt n/\pi,\ c_n=r_0 v_n^{1/n}/2\),
where \(v_n\) is unit ball volume.

Here \(W_n\) is the supremum of \(v_n(R/2)^n/\rho\) over stationary locally finite positive atomic random measures with positive finite mass intensity and positive finite distinct-site intensity \(\rho\), with finite second mass moment on every bounded set. The radius \(R\) is the radius of the largest centered open spectral gap of the fluctuations after subtracting the mean. A zero gap contributes zero. An infinite gap would imply zero variance on every Schwartz test, hence by a countable dense family equality almost surely with the mean Lebesgue measure, impossible for such an atomic process.

Let \(I_n\) be the infimum of \(f(0)\) for real Schwartz tests with \(\widehat f(0)=1,\widehat f\ge0,f(x)\le0\) for \(|x|\ge1\), using character \(e^{-2\pi i x\cdot\xi}\). Then \(\Delta_{\mathrm{LP},n}=2^{-n}v_n I_n\). Rotation averaging suffices. Fourier inversion gives \(|f|\le f(0)\) so \(v_n I_n\ge1\), and autocorrelations of smooth probability densities approaching the uniform half-ball density in \(L^2\) give \(v_n I_n\le2^n\).

The proof uses two positivity properties. A spectral gap lets us test a positive measure \(T=\delta_0+\mu\) whose positive Fourier transform \(\Gamma\) has a large atom. Autocorrelation supplies a second estimate on Gaussian integrals, used on four sides of two cuts. The contour test has a positive initial Fourier interval. A dilation integral controls the rest of its Fourier transform. We use an independent lower bound for the LP infimum to pay for the physical atom on bounded dimension intervals.

This text incorporates the T172 tree, strip and saddle arguments. The price on the long cuts now includes a cubic term. A new rectangular Mellin estimate permits three translated Airy constraints, and we integrate the signed parts of a kernel before taking a supremum. These changes enter the same comparison. The final part gives a separate finite-alphabet result. All numerical claims refer to exact data in replay.py. Formula numbers are local to each part.

# I. A lower bound for the LP infimum

For \(n\ge4950000000000\), set \(L=m^{1/3}>13500\) and \(G=2.70\). We prove
\[
 I_n/r_0^n=\Delta_{\rm LP,n}/c_n^n\ge \exp(G L). \tag{1a}
\]
Write \(\epsilon=G/(2L^2),\ r=e^\epsilon r_0\) and use \(0<\delta<.015\).
Take a radial test and set \(h(x)=f(f(0)^{-1/n}x)\), normalize \(g=\widehat h-h\) to have integral of absolute value one. It is nonzero since otherwise h would be nonnegative, compactly supported and entire. It is radial with \(g(0)=0,\widehat g=-g\), so negative mass 1/2 lies inside radius \(f(0)^{1/n}\).
Here normalization of \(\widehat h-h\) means division by its \(L^1\) norm. In particular its integral is zero by \(\widehat h(0)=h(0)=f(0)\). For \(Z(w)=\int (|x|/r)^{nw}g(x)dx\) we have
\[
 Z(w)=-(\pi r^2)^{-m(2w+1)}
 \frac{\Gamma(m(1+w))}{\Gamma(-mw)}Z(-1-w).
\]
Indeed pair with \(G_t=e^{-\pi t|x|^2}\), use the Fourier identity and integrate against \(t^{-mw-1}dt\) in \(-1<\Re w<0\), where the gamma integrals converge absolutely. The Mellin transform is bounded and analytic across this closed strip by \(g=O(|x|^2)\) at zero. On the right its modulus is at most one. On the left \(w=-1+iy\), set \(m=l+\alpha_0\) with \(l=\lfloor m\rfloor,\ \alpha_0=0\) or \(1/2\). Write \(h_m(y)\) for the logarithm of the modulus of the prefactor in this identity. Since \(\pi r_0^2=2m/\pi\), the gamma recurrence gives
\[
 h_m(y)=m(\log(2/\pi)+2\epsilon)
 -\sum_{j=0}^{l-1}\log|(j+\alpha_0)/m+iy|
 -{\bf1}_{\alpha_0=1/2}\tfrac12\log(|y|\tanh(\pi m |y|)).
\]
The last term uses \(|\Gamma(it)/\Gamma(1/2+it)|^2=1/(|t|\tanh(\pi |t|))\) by Euler reflection. To recall the identity, multiply the two gamma integrals at \(z,1-z\) for \(0<\Re z<1\), substitute the ratio and integrate the common scale to obtain \(\int_0^\infty t^{z-1}/(1+t)dt\). A keyhole around the positive ray with argument in \((0,2\pi)\) gives \((1-e^{2\pi i z})\) times that integral equal to \(2\pi i e^{i\pi(z-1)}\) by the residue at \(-1\), as the small and large circular integrals vanish. This gives \(\pi/\sin(\pi z)\), continued by the gamma recurrence. This bound for \(\log|Z|\) may diverge at zero.

The left Poisson contribution at \(-\delta+is\) is convolution with \(\delta p_\delta\), where
\[
 p_\delta(y)=\sin(\pi\delta)/(2\delta(\cosh(\pi y)+\cos(\pi\delta))).
\]
This follows by mapping with \(e^{-i\pi w}\). Let \(H\ge0\) exceed the global log supremum and let \(L_c>0\) be a temporary cutoff. Compare \(\max(\log|Z|,-L_c)\) with the bounded harmonic extension of zero on the right and \(\max(-L_c,\min(H,h_m))\) on the left. This handles both the singularity at zero and negative divergence at infinity. On the two remote horizontal ends of an exhausting rectangle add \(\epsilon'\cos(\Re w+1/2)\cosh(\Im w)\) to the majorant throughout the rectangle. It is positive harmonic and exceeds \(H+L_c\) at both ends for large rectangles. Exhaust first, remove \(\epsilon'\), then let \(L_c\) tend to infinity by integrability against the exponentially decaying kernel and enlarge the capped function back to \(h_m\). Thus \(\log|Z|\le\delta(p_\delta*h_m)(s)\).

Write \(p_0=(\pi/4)\operatorname{sech}^2(\pi y/2)\). The ratio \(p_\delta/p_0\le1/(1-(\pi\delta)^2/4)\) gives density and first absolute moment below one, using \(p_0\le\pi e^{-\pi|y|}\). Set \(F(y)=\int_0^1 \log|x+iy|dx\), a local notation for this section. The error in replacing the sum including the extra half-log by \(m F(y)\), in the direction of an upper bound on \(h_m\), is at most
\[
 \tfrac12\log(1+y^{-2})+\tfrac12\log(1+1/|y|).
\]
Indeed the left Riemann sum from \(\alpha_0/m\) to 1 costs at most the endpoint difference. The omitted initial integral times m is bounded above by \(\alpha_0\log|\alpha_0/m+iy|\). Combine these and use \(\coth t\le1+1/t\). The expectation under any shift costs at most \(\log2+3<4\) by bounding the sum by \(\log2\) plus \(3/2\) times \((-\log|y|)_+\), of integral 2.

Here is the sharper convolution estimate. With angular frequency t the transform of \(p_\delta\) is \(\sinh(\delta t)/(\delta\sinh t)\). Integrate \(e^{ity}p_\delta(y)\) in a rectangle of height \(2i\). The two residues at \(i(1\pm\delta)\) give the numerator \(2e^{-t}\sinh(\delta t)/\delta\) before division by \(1-e^{-2t}\). Limits give normalization and the transform at \(\delta=0\).
For \(J(x)=\int p_0(y)\log|x+iy|dy\), the Laplace integral of cosine yields \(J'(x)=\int_0^\infty e^{-xt}t/\sinh t\,dt\) for positive x. Subtract at \(x+2\) and use \(J(x)=\log x+o(1)\) to get \(J(x+2)-J(x)=2/(x+1)\). Iteration and integration give
\[
 (p_0*F)(0)=\lim_{l\to\infty}\left(\log(2l)-2\log\frac{(2l)!!}{(2l-1)!!}\right)=\log(2/\pi)
\]
by Wallis' formula. For instance, consecutive integrals of powers of cosine on \([0,\pi/2]\) have ratio tending to one by monotonicity and the two-step recurrence. Their even and odd product expressions give \(((2l)!!/(2l-1)!!)^2/l\to\pi\). The same derivative calculation with shifts, integrated back from infinity, gives
\[
 (p_\delta*F)(s)-(p_0*F)(0)=
 \int_0^\infty\frac{2}{t(e^t+1)}
 \left(1-\frac{\sinh(\delta t)}{\delta t}\cos(st)\right)dt .
\]
The subtraction makes the integrals absolutely convergent, including at zero. At zero shift the debit is at most
\[
 \frac{\delta^2}3\left(\sum_{j=1}^{121}(-1)^{j-1}/j^2+\tfrac12((1-.015)^{-2}+(1+.015)^{-2})-1\right)<.2744\delta^2 .
\]
Indeed \(\sinh u/u-1\le u^2\cosh(u)/6\). Integrate the 121-term upper geometric sum for \(1/(e^t+1)\) against \(t\), and bound the increase from \(\cosh(\delta t)\) by \(e^{-t}(\cosh(.015t)-1)\) times t. The positive shift contribution uses \(\sinh(\delta t)/(\delta t)\ge1\). Since \(1-\cos u\ge u^2/2-u^4/24\), the lower bound on \(|s|\le.08\) is
\[
 s^2\left(\sum_{j=1}^{160}(-1)^{j-1}/j^2-s^2/2\right)>.819s^2
\]
for nonzero s, using \(\int t^3e^{-t}dt=6\) over the positive ray. The convolution increases with absolute shift because F increases in absolute argument and the density is symmetric decreasing (superpose intervals). Thus, with \(B_m=m\delta\),
\[
 \log|Z(-\delta+is)|\le B_m[2\epsilon+.2744\delta^2+4/m-.819\min(s^2,.0064)].
\]
Also \(\log|Z|\le B_m(6-\log(1+|s|))\). In fact \(\log(2/\pi)+2\epsilon<0\), and the left majorant is at most \(-m\log|y|+2\log(1+1/|y|)\). Indeed \(F(y)\ge\log|y|\) and the two errors together cost at most \(\tfrac32\log(1+1/|y|)\le2\log(1+1/|y|)\), using \(1+y^{-2}\le(1+1/|y|)^2\). Use \(1+|s|\le(1+|s-y|)(1+|y|)\). The first absolute moment contributes at most one and the expectation of \(\log(1+1/|y|)\) is at most \(2+\log2\), so even \(1+(1+2/m)(2+\log2)<3.694<6\) suffices.


## A rectangular contour and three shifted constraints

Suppose \(f(0)^{1/n}\le r\). In the coordinate \(v=n\log(|x|/r)\) let \(b(v)\,dv\)
be the signed radial measure of g. Its two parts each have mass 1/2, since radiality preserves variation and \(\int g=0\).
Write
\[
 B(u)=L b(-Lu),\qquad Z_L(w)=Z(-w/L)=\int_{\mathbb R}e^{w u}B(u)\,du .
\]
The two signs of B each carry mass \(1/2\), and \(B(u)\ge0\) for \(u\le0\). Set
\[
 C=G+.20=2.9,\quad b_3=.274155677808,\quad g_3=3b_3,
 \quad e_2=.0011,\quad \beta=e_2/g_3,
\]
\[
 P(w)=(C+e_2^2/g_3)w+b_3 w^3-e_2w^2,\qquad A(w)=e^{-P(w)}Z_L(w).
\]

Use \(R=68, Y=98\), and \(w=x+iy\) with \(0\le x\le R,\ |y|\le Y\).
For \(\delta=x/L\) and \(s=y/L\) retain the mixed fourth-order term in the convolution above. With
\(k_2=\pi^2/12,\ E_j=\sum_{i\ge1}(-1)^{i-1}/i^j\),
\[
 \log|Z_L(w)|\le x\bigg(G+4/L+k_2(x^2/3-y^2)+
 \frac{.11x^4+.48y^4-.92x^2y^2}{L^2}\bigg).
\]
Indeed \(E_2=k_2\) by evaluating the Fourier series of \(x^2\) on \([-\pi,\pi]\) at zero (two integrations by parts give the coefficients and absolute convergence). At zero shift the terms beyond the quadratic in \(\sinh t/t\) cost at most \(t^4 e^{|t|}/120\), giving the coefficient \(2\cdot6/(120(1-.006)^4)<.11\).
In the shift gain multiply \(1-\cos(st)\) by the lower bound \(1+\delta^2t^2/6\) for the hyperbolic factor, then use the quartic lower bound for the cosine difference. Integrating gives a lower bound
\[
 k_2s^2+E_4\delta^2s^2-\left(E_4/2+5E_6\delta^2/3\right)s^4 .
\]
Here \(E_4>.92\), the parenthesis is less than .48 by alternating sums and \(E_6<1\).
This proves the claim, including the imaginary axis by continuity.

Since \(|g_3-k_2|<10^{-11}\), we have
\[
 \log|A(w)|\le
 - .199 x+e_2(x^2-y^2)+\frac{x}{13500^2}(.11x^4+.48y^4-.92x^2y^2)_+=:B_*(x,y).
\]
On the entire axis \(|A(iy)|\le e^{-e_2 y^2}\).
Bound the sum of the three off-axis side integrals of the modulus and the two omitted axis tails, divided by \(2\pi\), by
\[
 S=\frac{2\int_0^R e^{B_*(x,Y)}dx+2\int_0^Y e^{B_*(R,y)}dy+e^{-e_2 Y^2}/(e_2Y)}{2\pi}<.005.
\]
Use 1024 equal intervals for each integral and the tangent bound on the Gaussian tails.
For every \(d\ge0\), the same estimate applies to \(e^{-dw}A(w)\) by absolute values, proving
\(\left|\int e^{-idt}A(it)dt/(2\pi)\right|\le S\).
In particular \(|\int A(iy)dy/(2\pi)|\le S\) by Cauchy's theorem. The same calculation with Cauchy's formula, taking the upward axis orientation, gives on \(w=1+iy,\ |y|\le10\)
\[
 \left|A(w)-\int_{\mathbb R}\frac{A(it)}{w-it}\frac{dt}{2\pi}\right|\le S/67.
\]
All distances in the error terms are at least 67.

**Inversion.** On that line \(|e^{P(1+iy)}|\le e^{3.2-.819y^2}\), with integral in \(dy/(2\pi)\) below 8. For \(Z_L\) the earlier bound with \(x=1\) gives the same majorant through \(.08L\), a constant \(e^{3.2-.819(.08)^2L^2}\) up to \(Le^{10}\), and \(e^{6L^2}(1+|y|/L)^{-L^2}\) thereafter. The last two integrals cost at most \((Le^{13.2-.819(.08)^2L^2}+Le^{10-4L^2})/\pi\), decreasing from \(L=13500\). The earlier proof of the power bound applies since \(\log(2/\pi)+G/L^2<0\). Inverse transformation on the line is therefore valid. We can replace A there by the displayed Cauchy integral over the full axis. Off the short segment that integral is bounded by \(\sqrt{\pi/e_2}/(2\pi)<9\), so both omitted tails after the substitution together cost less than \(10^{-27}e^{-u}\). The total error in B for \(u\ge0\) is less than \(.0006e^{-u}\).

Define the real entire function on the real line
\[
 a(v)=\int_{\Re w=h} e^{(C-v)w+b_3 w^3}\frac{dw}{2\pi i},\qquad h>0,
\]
with upward orientation. Gaussian decay makes this independent of h. Differentiation and integration by parts give \(g_3 a''(v)=(v-C)a(v)\). Use \(1/(w-it)=\int_0^\infty e^{-(w-it)s}ds\) in the substitution and insert the formula for \(Z_L(it)\). All interchanges follow from the two Gaussian weights, the factor \(e^{-s}\) and \(\int|B|=1\). The w integral is \(e^{\beta(C-u-s)+b_3\beta^3} a(u+s)\) by setting \(w=w'+\beta\). The t integral against the input at v gives \(e^{\beta(v+s-C)-b_3\beta^3}a(v+s)\) by the same shift after reversing the imaginary coordinate. Thus with
\[
 K(u,v)=\int_0^\infty a(u+s)a(v+s)ds
 =g_3\frac{a(u)a'(v)-a'(u)a(v)}{u-v},
\]
we have
\[
 \left|B(u)-\int e^{\beta(v-u)}K(u,v)B(v)dv\right|<.0006e^{-u},\qquad
 \left|\int e^{\beta v}a(v-d)B(v)dv\right|<.0051\quad(d=0,3/4,3/2).
\]
For the second bound use the integral of \(e^{-dw}A(w)\) and the t formula at \(s=-d\), since \(.005 e^{\beta(C+1.5)+b_3\beta^3}<.0051\). The quotient follows by the differential equation, with diagonal \(g_3a'(u)^2-(u-C)a(u)^2\). Exponential decay on the positive ray for a and its derivatives follows by taking \(h=1\).

## Negative mass

Use the quadruples \((\theta,\chi_0,\chi_1,\chi_2)\) in AIR_COEFF divided by a million at \(u=i/16,\ 0\le i\le144\), interpolated linearly. All \(\theta\ge0\). Define
\[
 H(u,v)=K(u,v)-\theta(u)K(0,v)+\sum_{l=0}^2\chi_l(u)a(v-3l/4),\qquad
 M_\pm(v)=\int_0^9 e^{\beta(v-u)} H(u,v)_\pm\,du .
\]
Use \(H_- = \max(-H,0)\). Since \(B(0)\ge0\), subtracting
\(e^{-\beta u}\theta(u) B(0)\) from B can only increase the negative part. Apply both estimates above and integrate in u before estimating the integral against each sign of B. The negative part of B is supported in \(v\ge0\). More explicitly the negative part of the integral with kernel \(e^{\beta(v-u)}H(u,v)\) is at most the integral with kernel \(e^{\beta(v-u)}\) against \(H_+(u,v)B_-(v)+H_-(u,v)B_+(v)\). Tonelli applies to each of these terms. Thus
\[
 \int_0^\infty B(u)_-du\le
 \tfrac12\left(\sup_{v\ge0}M_+(v)+\sup_{v\in\mathbb R}M_-(v)\right)
 +.0006(1+T)+.0051Q+.001 ,
\]
where \(T=\int_0^9\theta,\ Q\) integrates the linear interpolation of the sum of absolute coefficients \(\sum_l|\chi_l|\) on the refined mesh of width 1/32. The last term bounds the tail by direct inversion, since \(8e^{-9}<.001\).

* To initialize a at C, deform to the rays \(t(1\pm i\sqrt3)\) with \(t\ge0\), the lower ray incoming. For instance on horizontal joins at height y, \(h\le x\le |y|/\sqrt3\) implies \(x^3-3xy^2\le-2hy^2\). The initial value and derivative are \(\sqrt3/\pi\) and \(-2\sqrt3/\pi\) times the moments of orders zero and one of \(e^{-8b_3t^3}\) on this ray parameter. Integrate its degree-300 exponential expansion up to 3.1 exactly as rational terms. Taylor's remainder and the tails using tangent slope 60 together cost below \(10^{-29}\) for each moment. In powers of \(x=v-C\), use \(c_2=0,\ c_i=c_{i-3}/(g_3 i(i-1))\). Sum through degree 361 for both the value and the derivative. Beyond the last terms both ratios in steps of three are below \(1/2\) by \(|x^3/g_3|<2500\), so one additional \(10^{-34}\) covers each tail.

* Use the preceding series on nodes of spacing \(1/64\) from \(-8\) to 9. To extend to \(-23\), propagate point data left by one step using the differential equation. At coordinate \(v\), write \(x=v-C\), and use coefficients of \(a(v-t/64)\) at zero. The first two are the left endpoint of the interval for a and minus the left endpoint for \(a'\) divided by 64. For \(i\ge2\) take
\[
 c_i=\frac{x c_{i-2}-c_{i-3}/64}{g_3\,64^2 i(i-1)},\qquad c_{-1}=0 .
\]
The last three through 29 are below \(10^{-47}\) in modulus. Every subsequent block of three decreases in max norm by a factor at most .01, by the tested recursion bound. The tails at one for the value and the derivative in v are below \(10^{-46}\) and \(10^{-42}\). Restart each step at the lower endpoints. For the initial point the two errors are below \(10^{-14}\), and the new errors per restart are at most \(10^{-35}\). For a solution y of the homogeneous equation the quantity \(y^2+g_3(y')^2/(C-v)\) increases with v on the left, by differentiation. Apply the triangle inequality in this norm to the propagated error plus each restart, then use \(\sqrt{(C+23)/g_3}<6\) for the derivative. Thus padding both entries by \(10^{-12}\) suffices.
* On the full mesh \(|a|<.58, |a'|<1.8\). Taylor from the nearer endpoint using \(|a''|\le32\sup|a|\) gives \(|a|<.60, |a''|<20\) throughout. For \(v\ge4\) use also \(|a(v)|<.42e^{C-v}\) from the integral at one. These bounds give \(\int_0^\infty|a|<2.55,\ \int_0^\infty|a''|<9\) by splitting at 4. The increasing energy just used gives \(|a|<.27\) on \(v\le-21\). It follows from the integral formula that \(|K_{uu}|<6\) everywhere needed and \(|K_{vv}|<52\) on \(0\le u\le9,\ -21\le v\le9\).
* On this rectangle take \(u=i/32,v=j/64\). At fixed v sum the signed parts of H by trapezoids in u, and maximize these sums over the appropriate v nodes. The unweighted upper bounds are .00018 and .84587 respectively before interpolation errors. For linear interpolation the error is at most the second derivative bound times the squared step divided by eight. Interpolate first in u at fixed v, then in v for the two adjacent u nodes. The two signed parts are convex and 1-Lipschitz, so each integral requires at most the additional allowance
\[
 E=\frac{9\cdot6}{8\cdot32^2}+\frac{52(9+T)+20Q}{8\cdot64^2}<.02626 .
\]
* For \(v\le-21\) set \(D_j=|a^{(j)}(u)-\theta a^{(j)}(0)|+u|a^{(j)}(u)|/21\). In the quotient for K replace \(1/(u-v)\) by \(1/(-v)\) at cost at most \(u/v^2\). Apply Cauchy–Schwarz with the energy bound and use decrease of \((C-v)/v^2\) as \(-v\) increases. This bounds \(|H|\) at each u node by
\[
 .27\left(\sum |\chi_l|+\sqrt{(g_3 D_1/21)^2+g_3(21+C)D_0^2/21^2}\right).
\]
Its trapezoid sum is below .85472. For \(v\ge9\), use the line at one to bound \(e^{\beta v}|a(v+s)|\) by \(.001 e^{-s}\) for \(s\ge0\), and \(e^{\beta v}|a(v-3l/4)|\) by .0045. The resulting trapezoid sum for \(e^{\beta v}|H|\) is below .01890. For these exterior bounds only the u interpolation error is needed. On the right, the same second derivative bound 6 holds even with \(e^{\beta v}\) by the exponential estimate.
* Since \(e^{9\beta}<1.013\), we can use \(1.013(.01890+E)\) and \(1.013(.85472+E)\) in the two suprema. With \(T<2.357, Q<2.684\) the negative mass is below .486, a contradiction. Taking the infimum proves (1a).

# II. Gaussian trees and the packet bound

Throughout, \(n=D,\ m=n/2,\ G_t(x)=e^{-\pi t|x|^2}\) for \(\Re t>0\), and the Fourier character is \(e^{-2\pi i x\cdot\xi}\). Write \(E_t(\mu,\nu)=\iint G_t(x-y)d\mu(x)d\nu(y)\), suppressing the second argument when it is the first. The measures in this section are finite and positive unless stated otherwise. The argument includes the two-site recursion as a special case.

## An arbitrary number of sites

Let \(M=\sup_{\operatorname{supp}\sigma}G_1*\sigma,\ N=\|\sigma\|\). Fix a tree on \(b\ge2\) vertices and nonnegative weights \(w_i\) summing to one. Set
\[
 T(X)=\sum_{ij\ {\rm edge}} |X_i-X_j|^2,\quad
 Z(X)=\sum w_iX_i,\quad V(X)=\sum w_i|X_i-Z(X)|^2 .
\]
Put \(r_0=f\in(0,1],\ r_i=f/(2^i-(2^i-1)f)\) and
\[
 a_j(f)=\sum_{i=1}^j 2^{-i} r_i+2^{-j}r_j.
\]
Then, including the limit \(j=\infty\),
\[
 \int e^{-\pi(T(X)+a_j(f)V(X))}G_f(Y-Z(X))\,d\sigma^b(X)d\sigma(Y)
 \le f^{-m}M^b N. \tag{1}
\]
No bound on the potential off the support is needed. The cases \(b=3,4\) use two copies of a three- or four-vertex tree. The edge energies need not have equal vertex degrees. The same proof works with any common internal quadratic \(T\) for which pinning **each** possible root leaves a row integral at most \(M^{b-1}\). This includes averages of tree energies by convexity.

Push the internal weight times \(\sigma^b\) to \(Z\), obtaining \(\omega\). Let \(r=f/(2-f)\). Fourier Cauchy–Schwarz using \(2/f=1+1/r\) bounds the left side by
\[
 f^{-m}\sqrt{E_1(\sigma)\, r^m E_r(\omega)}.
\]
One needs \(E_r(\omega)\le r^{-m}M^{2b-1}N\). In its two copies \(X,X'\), for depth one select an independent root from each with law \(w\). The mean squared distance between roots is \(|Z-Z'|^2+V+V'\). By convexity of the exponential, bound the integral by the average with the root distances, dropping the variance payments they replace. Integrating leaves towards the two selected roots costs \(M^{2b-2}\). Finish with \(E_r(\sigma)\le r^{-m} E_1(\sigma)\le r^{-m}MN\) by comparing Fourier multipliers.

For the inductive step choose just one of the trees uniformly and select a root in it with law \(w\). Join that root to the other barycenter with precision \(r\). Keep \(a_j(r)V\) on the **unselected** tree and keep both internal tree energies. The mean new exponent has variance coefficient \((r+a_j(r))/2=a_{j+1}(f)\) on each tree. Convexity now costs \(M^{b-1}\) for the selected tree and \(r^{-m}M^b N\) for the remaining problem by induction. This proves (1). The original square including the free Fourier pair uses \(2b+2\) sites. The symbolic argument covers any tree and any weights.

In this step there is no saving from asymmetric root laws that are unbiased only in the mean. More precisely, use only comparisons selecting one tree and one of its vertices, charging the opposite tree its full coefficient, and require domination of the mean quadratic form. The leading coefficient on \(|Z-Z'|^2\) is already tight, so the cross terms with the independent translations must vanish. On any side chosen with positive probability the conditional root law must be \(w\), since equality of the two barycenter maps holds for every tuple. If the two selection probabilities are \(q,1-q\), the required coefficients are \(qr+(1-q)a_j(r)\) and \((1-q)r+qa_j(r)\). Their maximum is at least their average whenever \(V\) is nontrivial. In particular, replacing a pair by many coincident copies at its two ends with total weights \(1/2,1/2\) cannot reduce this variance coefficient using this rule.

For two sites with equal weights denote the integral with exponent \(c|X_1-X_2|^2+f|Y-Z|^2\) by \(\mathcal D(f,c)\). We have proved
\[
 \mathcal D(f,c)\le f^{-m}M^2N,\quad c\ge c_j(f)=1+a_j(f)/4,\qquad h_j(f)=c_j(f)-f/4.
\]
Monotone convergence or bounded convergence gives the infinite version. Each step improves the coefficient for \(f<1\), since \(r_{j+1}<r_j\). Below \(h=h_{24}\) unless explicitly changed.

## Displacement at the actual reciprocal radius

Put \(\ell=1/(\sqrt{1+d^2}+d),\ a_0=1/\sqrt{1+d^2},\ z_0=a_0(1+id),\ A_0=|z_0-i|^2=2a_0\ell\).
For the parameters used below we prove
\[
 (r A_0)^{m/2} e^{-mL}|E_{rz_0}(\nu)|\le E_1(\nu). \tag{2}
\]
Take \(d\ge2.4,\ .99779\le r\le1.00221,\ r\ell\le.2\). Define
\[
 f_0=r\ell,\quad F_0=\ell/r,\quad h_0=h(f_0),\quad T=1+1/(4h_0),\quad
 z=2h_0/r+rT/2-d.
\]
Here \(z\) denotes a real deficit only in the packet argument. At unit radius \(2h_0+T/2\) is increasing in d with derivative less than one since \(-1/4<h'<0\) by the series. At \(z\le0\) set \(x=p=\chi=0,\ R_p=j_p=r,\ w_p=D'=d/r,\ f=f_0,\ H=h_0,\ t=T,\ \alpha_p=0,\ \beta_p=D'-t,\ \Lambda=1\). We only use this with \(r\le1.00221\), so \(D'>t\). The cost is zero.

At positive deficit take \((a_p,b_p,c_p,t_0)=(.0037,.0442,.249,1.258)\) and set
\[
 x=a_pz,\ R_p=r-b_pz,\ \chi=c_p z,\ w_p=d/r-x,\ j_p=d/w_p,
\quad p=\frac{t_0w_p}{w_p-t_0}(R_p-j_p)^2,
\]
\[
 f=f_0-j_prx-p,\quad H=\frac{h(f)}{1+h(f)\chi^2},\quad
 t=1-\chi+1/(4H),\quad D'=2H/R_p^2+t/2,
\]
\[
 \alpha_p=D'-(dj_p+p)/R_p^2,\quad\beta_p=D'-t,\quad
 \Lambda=(1-(\alpha_p/\beta_p)^2)^{-1}.
\]
Use this branch when \(0<f,F_0+x<1,\ R_p>0,\ w_p>t_0\ge t>0,\ \beta_p>|\alpha_p|\). The cost on either branch is
\[
 L=\tfrac14\log\frac{\ell^2(1+h(f)\chi^2)\Lambda}{(F_0+x)f}.
\]
The cases needed for the lips are checked below and in the contour proof. To check the reciprocal-radius identity directly, use \(j_p-r=j_prx/d\). Then
\[
 (F_0+x)f=\ell^2-r(1+\ell/d)j_p x^2-(F_0+x)p.
\]
 The zero branch with \(.99779\le r\le1.00221\) uses only \(h_0>.94\) and \(d\ge2.4\) for the strict inequalities \(D^\prime>t,\ t>0\).

Partition \(\nu\) by \(2^i\le G_1*\nu<2^{i+1}\), getting restrictions \(\nu_i\) with masses \(N_i\) and row bounds \(M_i=2^{i+1}\) by continuity. The zero measure is immediate. For \(\sigma=\nu_i,\ u=y_1-y_2,\ r_y=(y_1+y_2)/2\) put
\[
 F_j(\xi)=G_{(F_0+x)/2}(\xi)\int e^{2\pi i v\cdot\xi}d\nu_j(v),\qquad
 H_i(\xi)=\int G_{(f+p)/2}(u)G_{w_p/2}(\xi-j_pu)e^{2\pi i r_y\cdot\xi}d\sigma^2 .
\]
The identities \(F_0+x+w_p=1/(ra_0),\ f+p+w_pj_p^2=r/a_0,\ w_pj_p=d\) give
\(\langle H_i,F_j\rangle=(2ra_0)^m\int |G_{rz_0}*\sigma|^2d\nu_j\).
Indeed the linear term in the completion is \(\pi(du+2i(r_y-v))\cdot\xi\), giving the two conjugate Gaussian factors up to interchange of the two sites. Also \(\|F_j\|^2\le(F_0+x)^{-m}M_jN_j\) by Fourier inversion.

At fixed frequency divide the real factors of \(H_i\) by \(G_{f/2}(u)G_{D'/2}(A)\), \(A=\xi-R_pu\).
The quotient is
\(\exp(\pi(\alpha_p|A|^2+2B_p A\cdot\xi+C_p|\xi|^2)/2)\)
with \(B_p=(p-d(R_p-j_p))/R_p^2\), \(C_p=-(p+w_p(R_p-j_p)^2)/R_p^2\). Its squared coefficient norm in the kernel \(e^{\pi\beta_p A\cdot A'}\) is
\(\Lambda^m\exp(\pi(C_p+B_p^2/(\beta_p-\alpha_p))|\xi|^2)\le\Lambda^m\).
For a multi-index \(a\) the orthonormal feature coordinates of this kernel are \((\pi\beta_p)^{|a|/2}A^a/\sqrt{a!}\). For the quotient, integrate the modulus squared at complex arguments scaled by \(1/\sqrt{\pi\beta_p}\) against the standard complex normal of density \(e^{-|z|^2}/\pi\) per coordinate. Angular orthogonality gives the coefficient norm and completing the square gives the formula. The sign follows from \((w_p-t)p\ge w_pt(R_p-j_p)^2\). Cauchy–Schwarz now gives the positive kernel majorant with coefficient \(\Lambda^m\). Restored absolute series are dominated using precision \(t/2\) on both A variables.

Integrate in frequency and discard the phase. In detail, for the second copy write \(u'\) and \(r_y'\), and set \(p_1=y_1-y'_1,q_1=y_2-y'_2\). The two kernel variables \(A=\xi-R_pu,\ A'=\xi-R_pu'\) give
\[
 -D'(|A|^2+|A'|^2)/2+\beta_p A\cdot A'
 =-t|\xi-R_p(u+u')/2|^2-(2D'-t)R_p^2|u-u'|^2/4.
\]
The Fourier phase uses \(r_y-r_y'=(p_1+q_1)/2\) and \(u-u'=p_1-q_1\). Thus the inner factor becomes bounded by
\[
 \Lambda^m t^{-m}G_{1/(4t)}(p_1+q_1)G_H(p_1-q_1)
\]
since \((2D'-t)R_p^2/4\ge H\). For the product of the two displayed Gaussians the inverse precision matrix equals the average inverse precision of \(G_1(p_1)G_{h(f)}(q_1-(1-\chi)p_1)\) and its swap, as seen from the sum and difference eigenvalues \(2t,1/(2H)\). Their determinants of precision are \(h(f)\) versus \(H/t\) on the left. Fourier convexity against the squared transform of the same weighted pair measure therefore permits the average of the two triangles at cost \((\Lambda h(f)/H)^m\).
For fixed \(y_1,y'_1\) Fourier Cauchy–Schwarz removes the translation in the second Gaussian at cost \(\sqrt{B(y_1)B(y'_1)}\), where
\[
 B(y)=\int G_{f/2}(y-x)G_{f/2}(y-z)G_{h(f)}(x-z)d\sigma(x)d\sigma(z).
\]
Use \(2\sqrt{B(y_1)B(y'_1)}\le B(y_1)+B(y'_1)\) and integrate the remaining \(G_1\) row. The result is \(M_i\int B\,d\sigma=M_i\mathcal D(f,c_{24}(f))\). Apply (1). Taking the squared modulus of the mixed energy, using Cauchy–Schwarz against \(\nu_j\) and then in frequency, gives (2) on the mixed pair at radius r, using \((2ra_0)^{-m/2}(\Lambda(1+h(f)\chi^2)/((F_0+x)f))^{m/4}=(rA_0)^{-m/2}e^{mL}\), with right side \(M_i^{3/4}N_i^{1/4}M_j^{1/4}N_j^{3/4}\). For \(i\le j\) this equals \(2^{-(j-i)/2}(M_iN_i)^{1/4}(M_jN_j)^{3/4}\). Sum by Hölder at fixed difference and use \(\sum M_iN_i\le2E_1\). Including the opposite order by symmetry costs at most \(4\sum_{j\ge0}2^{-j/2}\) times \(E_1\). The absolute constant disappears by applying this to \(\nu^{\otimes l}\) in dimension \(ln\), taking the l-th root and letting l tend to infinity, since the energies and all factors on the left of (2) multiply exactly.

### Dividing out the double zero

For the active branch let \(p_2=p/z^2=t_0w_p(b_p+ra_p/w_p)^2/(w_p-t_0),\ g_1=j_pr a_p+zp_2\) and
\[
 n_h=g_1\frac{h(f)-h_0}{f_0-f}-Hh(f)c_p^2z,\qquad
 A_p=r-g_1+(2-r^2/(8Hh_0))n_h-(r^2c_p+b_pt(R_p+r))/2 .
\]
The divided difference of each iterate uses a product of \(2/((2-r_i(f))(2-r_i(f_0)))\) starting at \(i=0\). Direct subtraction gives \(n_h=(H-h_0)/z,\ A_p=\alpha_p R_p^2/z\). Set
\[
 F=(A_p/(2H-tR_p^2/2))^2,\quad C=(r(1+\ell/d)j_p a_p^2+(F_0+x)p_2)/\ell^2.
\]
Then \((F_0+x)f/\ell^2=1-Cz^2\). For \(4L/z^2\) use the upper bound
\(h(f)c_p^2+F/(1-Fz^2)+C/(1-Cz^2)\) and lower bound
\(h(f)c_p^2/(1+h(f)\chi^2)+F+C\). These follow from the first-order bounds on \(\log(1+s)\) and \(-\log(1-s)\). All the inputs remain defined through zero. The replay checks the hypotheses and the divided upper bound on the radial cells specified in the contour proof. 

# III. Local mass and the transfer

From now on assume \(n\ge4.95\cdot10^{12}\). Let \(\sigma=\delta_0+\sigma_+\) be positive tempered with positive transform and \(\sigma_+\) supported outside the open unit ball. Take radial admissible f with \(f(0)\le2I_n\). The Newton kernel \(\mathcal N(x)=|x|^{2-n}/(n(n-2)v_n)\) is the integral over positive time of \((4\pi t)^{-m}e^{-|x|^2/(4t)}\), by substitution. Thus \(U=\mathcal N*f\) has integrable transform \(\widehat f/(4\pi^2|\xi|^2)\). By the harmonic mean value property the spherical average of \(\mathcal N(x-r\theta)\) is \(\mathcal N(\max(|x|,r))\), interchanging radii by symmetry. Continuity at equality follows by bounding the near cap integral by a constant times angular radius. Hence \(U\ge\mathcal N\) outside the unit ball by \(\int f=1\) and the sign of the outer part.

Write \(F_t=\int\widehat f(\xi)e^{-4\pi^2t|\xi|^2}d\xi\), \(a_t=F_t/\int_t^\infty F_s ds\).
The Schwartz function \(e^{-|x|^2/(4t)}(f-a_t U)\) has nonnegative transform. Indeed at zero it vanishes in frequency. At any other frequency, after removing a positive factor, the radial integral acquires the spherical mean of \(e^{8\pi^2t|\eta|r'\theta_1}\). This increases with radius by symmetry. Subtract its value at \(\sqrt{a_t}/(2\pi)\) to match the sign of \(1-a_t/(4\pi^2r'^2)\). Pairing with \(\sigma\) and using \(U(0)\ge0\) gives
\[
 \sigma_+(\overline B_r)\le f(0)e^{r^2/(4t)}/(a_t\mathcal N(r)),\qquad r\ge1 .
\]
Set \(a=r^2/(4t)\), \(H(a)=\int f(x)e^{-a|x|^2/r^2}dx\),
\(D_r(a)=(m-1)\int_0^1u^{m-2}H(au)du\).
For \(a>0\), the product \(f(x)e^{-a|x|^2/r^2}\) has strictly positive Fourier transform by Gaussian convolution. Its integral is H. Dividing by H gives an admissible LP test, so \(H\le f(0)/I_n\le2\). At zero \(H(0)=1\). Substituting into the heat integral gives \(\int_t^\infty F_s ds=(4\pi)^{-m}t^{1-m}D_r(a)/(m-1)\), so \(ta_t=m-1+aD_r'/D_r\).

For the preliminary interpolation bound we construct a compact frequency competitor. Set \(p_*=1024,\ R=1.001 n/(4\pi)\), \(u(\xi)=(1-|\xi|^2/R^2)_+^{p_*}\). In its open support, writing \(s=1-|\xi|^2/R^2\),
\[
 \frac{-R^2\Delta u}{u}=\frac{2p_*(n+2p_*-2)}s-\frac{4p_*(p_*-1)}{s^2}
 \le \frac{p_*(n+2p_*-2)^2}{4(p_*-1)}<.9999(2\pi R)^2 .
\]
The inequality \((1+\Delta/(4\pi^2))u\ge .0001u\) holds globally by continuity. Convolve with a smooth radial nonnegative probability bump supported on the ball of radius \(.001n/(4\pi)\), obtaining U here just for this paragraph. Then \((1-|x|^2)|\check U(x)|^2\) is an LP competitor after normalization, since its transform is \(((1+\Delta/(4\pi^2))U)*U\ge .0001 U*U\). At frequency zero this supplies \(.0001\|U\|_2^2\), and its physical value at zero is \((\int U)^2\). Cauchy–Schwarz on the support and the gamma lower bound proved below imply
\[
 v_n f(0)\le2v_n I_n\le20000 v_n^2(1.002 n/(4\pi))^n
 \le20000(1.002 e/2)^n<e^{.309n}.
\]

Interpolate \(e^{-as}\) in a at the \(j+1\) extrema of the degree-j Chebyshev polynomial mapped to \([1.24,1.60]\), \(j=\lceil.0132n\rceil\), evaluating at zero. The remainder is nonnegative for \(s\ge0\) by the derivative formula and at most \(1.42^{j+1}/(j+1)!\) for \(s\le1\). The product of the node distances from zero is at most \(1.42^{j+1}\) by the arithmetic mean bound and the symmetry of the nodes. With \(s=u|x|^2/r^2\) split at \(|x|=1\). The outer error integrated against f is nonpositive. Inside, \(r\ge1\) gives \(s\le1\). Only the upper bound \(<1/2\) for the total integrated remainder is needed and established, using the preceding bound and \(l!\ge(l/e)^l\) from integrating the logarithm. The log of the positive error majorant is bounded by \(.309n+.0132n\log(1.42e/(.0132n))\).

The Lagrange weights at zero alternate in sign by their product formula. Hence their absolute sum equals the modulus of the mapped Chebyshev polynomial there. The recurrence for \(\cos(j\theta)\) gives \((L^j+L^{-j})/2\) for this modulus with
\(L=(\sqrt{1.60}+\sqrt{1.24})/(\sqrt{1.60}-\sqrt{1.24})\).
Since \(D_r(0)=1\), some node has value at least \(1/(2L^j)\).

We claim that somewhere on \([.57,1.60]\),
\[
 ta_t\ \ge\ ne^a/(4a\cdot1.56).
\]
Otherwise the derivative of \(\log D_r\) with respect to \(\log a\) is less than
\(-n(.499999-e^a/(4a\cdot1.56))\).
On each interval \([x,y]=[i/1000,(i+1)/1000]\) from .57 to 1.60 the parentheses are positive by endpoint tests since \(e^a/a\) has only an interior minimum. Up to 1.24 the sum of their lower bounds times \(.001/y\) exceeds .0365, while \((\log4+j\log L)/n<.0364\). Integrating, using \(D_r(.57)\le2\), would make every node smaller than \(1/(2L^j)\). This proves the claim and gives
\(\sigma_+(\overline B_r)\le1.56 n v_n I_n r^n\)
by the infimum.


Scale a process of positive gap to gap \(2v_n^{-1/n}\) and mass intensity one. Its objective is \(1/\rho\) with \(\rho\) the rescaled site intensity. Translation invariance writes the expected product in coordinates \((x,y-x)\) as \(dx\,d\gamma_0(y-x)\). Cauchy–Schwarz on bounded cube translates gives a uniform bound on unit cubes by the second mass moment. Interchanging sites gives evenness. The mass at zero is the expected sum of squared site weights per volume, at least \(1/\rho\) by Cauchy–Schwarz. Pairing the product with a Schwartz function and its conjugate and subtracting the squared mean identifies the centered spectrum as \(\widehat\gamma_0-\delta_0\). This is positive by variance, testing smooth nonnegative functions via squares after adding a small constant under the square root and using a cutoff. Thus, with \(D_a x=ax\),
\[
 T=(D_{c_n})_*\widehat\gamma_0=\delta_0+\mu,\qquad
 \Gamma=\widehat T=c_n^{-n}(D_{1/c_n})_*\gamma_0,\qquad
 1/\rho\le c_n^n\Gamma(\{0\}).
\]
The support of \(\mu\) starts at \(r_0\). For the Gaussian bound use the Newton inequality directly, keeping the radial weight. In gap-one units put \(x=|\cdot|/r_0\ge1,\ B=\pi t r_0^2\) for the desired Gaussian with precision t, and \(r^2=\max(1,m/B)\). The heat time in the Newton proof is now denoted by \(t'\). Before restricting to a ball, the same pairing gives
\[
 \int (x/r)^{2-n}\exp(-a((x/r)^2-1))\,d\mu
 \le v_n f(0)r^n\,\frac{n(n-2)e^a}{4a\,t'a_{t'}}\le 1.56n v_n f(0)r^n .
\]
For \(B\le m\), put \(z=(x/r)^2\). The Gaussian divided by this weight is
\(z^{m-1}\exp(-mz+a(z-1))\le1.00001e^{-m}\).
Indeed the maximum occurs at \((m-1)/(m-a)\) and its log above \(-m\) is at most \((a-1)^2/(m-a)<.000001\) by \(\log z\le z-1\). For \(B>m\) take \(r=1\), apply the preceding result at \(B=m\), and note that the extra \(\exp(-(B-m)x^2)\) pays for \((B/m)^m\). These bounds are uniform in the interpolated a, so take the infimum in f. Also
\[
 \Gamma(m+1)\ge m^m e^{-m}\sqrt m\int_{-4}^4e^{-.5001u^2}du>2.506\sqrt m\,m^me^{-m}.
\]
Substitute \(m+u\sqrt m\) in the gamma integral and use \(\log(1+v)\ge v-v^2/(2(1-|v|))\). For the truncated Gaussian the replay uses \(\sqrt{\pi/.5001}-e^{-16(.5001)}/(4\cdot.5001)\), bounding both tails by the tangent to the quadratic. Since \(v_n=\pi^m/\Gamma(m+1)\) and \(I_n/r_0^n=\Delta_{\mathrm{LP},n}/c_n^n\), the resulting bound and the Gaussian transform identity are
\[
 t^m\Theta_\mu(t)\le M_n=.881\sqrt n\,\Delta_{\mathrm{LP},n}/c_n^n,\qquad
 \Theta_T(z)=z^{-m}\Theta_\Gamma(1/z),\quad \Theta_\nu(z)=\int G_z\,d\nu .
\]
In this application \(\sigma\) is the pushforward of T under scaling by \(1/r_0\). Apply (2) of Part II to dilated restrictions of the process to cubes. Take expectation and divide by volume. The overlap fractions are bounded by one and converge to one, with a Gaussian majorant against \(\gamma_0\) by translation boundedness. This gives the energy comparison on \(\Gamma\) at every real scale. With \(\rho_z=|z|,\ r=1/\rho_z,\ z=\rho_z\bar z_0\) or its conjugate, use scale \(1/\lambda'\), \(\lambda'\ge1\), and the packet cost at r to obtain
\[
 |\Theta_\mu(\lambda' z)|
 \le1+(\lambda'\rho_z)^{-m}(r A_0e^{-2L})^{-m/2}\Theta_\Gamma(1/\lambda')
 \le (2+M_n)(\rho_z A_0 e^{-2L})^{-m/2}.
\]
Indeed \(\Theta_\Gamma(1/\lambda')=(\lambda')^m\Theta_T(\lambda')\), and \(\rho_z A_0 e^{-2L}\le1\) on the lips. All limits here are at fixed n.



# IV. The deformed strip

Set \(\kappa=k/2\). We use the measures and Gaussian normalizations of Part III. In the following arguments local letters may have different meanings from Parts I and II. In particular \(H_0,z\) now denote strip functions.

## Base identities

In \(-2\le\Im w\le0\) put \(w^*=-w-2i\), with star on a function denoting composition. Define
\[
 z(w)=\tanh(\kappa w)(2/w-i),\quad
 H_0'=wz'/(2\tanh(\kappa w))=k(1-iw/2)/\sinh(kw)-1/w,\quad H_0(0)=\log k .
\]
Cancel removable singularities at 0 and \(-2i\). On top \(\Re z=2\tanh(\kappa s)/s\). Differentiation on this edge gives \(\Re H_0(s)=\log\Re z(s)\). The identity \(\tanh(\kappa w^*)=-\coth(\kappa w)\) gives \(z^*=1/z\). Thus \(\Re z>0\) by the minimum principle and \(\Re z\sim2/|\Re w|\) uniformly at the ends. Differentiating and evaluating at \(-i\) gives \(H_0^*=H_0-\log z\) with the principal logarithm. In particular \(\Re H_0(s-2i)=-\log(1+s^2/4)/2\). Both functions respect reflection \(f(-\bar w)=\overline{f(w)}\).

On the right at \(w=s-i\) put \(u_s=e^{-ks},\ x=x(s)=\operatorname{sech}(ks)\). There \(z=\overline{z_0(d(s))}\) with
\[
 \ell=(1-su_s)/(s+u_s),\quad d=(1/\ell-\ell)/2,\qquad
 d'=(1+d^2)(2/(1+s^2)-kx)>0 \quad(s\ge5.25).
\]
This follows by substitution, and \((1+s^2)x\) is decreasing there. The budget \(B=\log|z+i|-\Re H_0\) on this ray satisfies
\[
 B=k\int_s^\infty \frac{t e^{-kt}}{1+e^{-2kt}}dt+\log(1-su_s)-\tfrac12\log(1+u_s^2).
\]
Indeed \(\partial_s\Re H_0=ksu_s/(1+u_s^2)-s/(1+s^2)\) and \(\Re H_0+\log|s-i|\to\log2\) by the derivative formula. The logarithmic series and the bounds \(1-u_s^2\le(1+u_t^2)^{-1}\le1\) for \(t\ge s\) give
\[
 0\le1-kB/u_s\le (ks+1)u_s^2+(ku_s/2)(s^2/(1-su_s)+1).
\]
On the **left** use \(\log|z-i|\) throughout, by conjugation.

### The physical map and its charge

For \(t>0\) introduce
\[
 M_t(u)=\frac{it\sinh(ku)}{1+\sqrt{1+t^2\sinh^2(ku)}},\quad
 \Psi_t=2M_t/(kt),\qquad S_t=(2/\pi)\arcsin(it\sinh(ku)).
\]
For \(u=s-i(1+\delta)\), \(|\delta|<1\), the real part of \(ia\sinh(ku)\) is \(a\cosh(ks)\cos(k\delta)>0\), even in s on both cuts. Apply the principal root, with cuts at depth 1 where \(x\le t\), and continuation from zero. The square of \(M_t\) equals the ratio of one minus the root to one plus it, hence \(|M_t|\le1\). Its real part is nonnegative in the strip, by mapping the right half-plane cut from 1 to infinity into the right half-disk (the inverse map is \(2M/(1+M^2)\)). On the edges it is purely imaginary. On either lip \(\Re S_t=1\) for \(x\le t\), and it is zero on the edges. This follows also from \(S_t=(4/\pi)\arctan M_t\).

### Paying for height and horizontal movement

Write \(\mathcal C(S,y)=\Re H_0(S-iy)-\log|z(S-iy)+i|\). It is even about \(y=1\) by reflection and reciprocity. Its second y derivative has modulus below .0006 on the used segment. Here are details. For \(q_1=e^{-kw}\) use \(z+i=2(1-(1-iw)q_1)/(w(1+q_1))\). Expand both logarithms and integrate \(H_0'+1/w\) horizontally from infinity. The linear term is \(\Re(iq_1/k)\). On the .4 disks around the segment the remaining real part is bounded by \(.58 S^2 e^{-2kS}\), with S now the real coordinate on the disk. Indeed \(S\ge4.85,\ |1-iw|\le\sqrt{S^2+1}\le1.09 S,\ |1-iw/2|\le1+S/2\) there. The log tails from degree two and the integrated tail from degree three divided by \(S^2 e^{-2kS}\) are at most
\[
 \tfrac12\left(\frac{1+S^{-2}}{1-1.09S u_S}+\frac{1}{S^2(1-u_S)}\right)
 +\frac{u_S((S+2)/3+1/(9k))}{S^2(1-u_S^2)}<.58 .
\]
Bound the second derivative by four times the supremum of this remainder divided by \(.4^2\), using the second Fourier coefficient on the circle. Add \(k u_S\) at the center for the linear term.

Since \(|z+i|^2=(\rho-1)^2+\rho A_0\), the excess beyond \(\mathcal C\) from radial normalization is \(\frac12\log(1+2(\cosh(\log r)-1)/A_0)\).
For \(W=S-i(1+v),\ S\ge5.25,\ |v|\le.031\) put \(z(W)=\rho\bar z_0(d),\ r=1/\rho,\ \theta=\arg z(W)+\pi/2\). Factorization gives
\[
 \theta=\arctan((1+v)/S)+\arctan((1-v)/S)-\arctan(\cos(kv)/\sinh(kS)).
\]
At \(v=0\) the derivative of the angle vanishes and that of \(\log r\) is \(2/(1+S^2)-kx(S)\). The modulus of the second derivative of \(\log z\) is at most
\(2/S^2+k^2\cosh(kS)/\sinh^2(kS)<2.2/(1+S^2)\) by differentiation and monotonicity of both corresponding bounds.
Our aim is a holomorphic charge Z satisfying on the lips
\[
 0\le\Re Z\le-\Re H_0(W)+\tfrac12\log(\rho A_0)-L(d,r).\tag{3}
\]
Here L is the packet cost. We require additional room for a signed linear term.
## Opening the two lips independently

Use
\[
 s_1=5.26814,\quad A=x(s_1),\quad L_*=5.25,\quad s_0=5.32082269,\quad M=M_A(u).
\]
The cuts in the parameter strip have \(x\le A\) at depth one. With the following signed integers divided by a million as \(d_1,\ldots,d_{63}\), take
\[
 W=u-i\sum_{j\ {\rm odd}}d_j M^j+
        \coth(ku)\sum_{j\ {\rm even}}d_j M^j .
\]
~~~
2495 10940 2123 10682 1481 6517 796 3032 236 258 -100 -1046
-209 -1227 -159 -634 -48 50 42 480 70 472 45 198
-1 -126 -35 -282 -40 -229 -21 -44 4 130 19 183
16 115 4 -21 -10 -108 -13 -121 -10 -36 1 42
7 103 9 62 3 13 -1 -72 -6 -54 -2 -48
-1 70 7
~~~
The even powers move the two lips in opposite vertical directions. The odd powers shift their common depth. In particular we will need the packet at radii on **both** sides of one.

The sums of \(|d_j|,j|d_j|,j^2|d_j|\) are below \(.046,.315,5.5\), respectively. In addition to \(|M|\le1\), we have \(|M\coth(ku)|\le1\). Indeed for \(Q=\sqrt{1+A^2\sinh^2(ku)}\) the squared modulus of its numerator \(iA\cosh(ku)\) is \(|Q^2-(1-A^2)|\le |1+Q|^2\). Thus \(|W-u|\le.046\), including removability at both edge centers. The displacement is real on both edges. Reflect there and apply Cauchy on disks of radius .1 near either edge to bound its derivative by .46. This maps the interior into the strip and parametrizes each edge increasingly onto itself. Near \(|\Re w|\le5\) invert on \(|u-w|=.006\) by Rouché. Indeed both \(|M|\) and \(|M\coth(ku)|\) are bounded there by \(r=.67/(1+\sqrt{1-.67^2})\) since \(A\cosh(5.006k)<.67\) and the principal root has real part at least \(\sqrt{1-.67^2}\). The replay checks \(\sum|d_j|r^j<.006\). This argument works for all imaginary parts there, in particular on the central extension disks. The simple inverse varies analytically by uniqueness. We use only these local inverses and the two edge parametrizations.

On the two right lips write \(M=e^{i\varphi},\ c=\cos\varphi=x/A,\ l=\sin\varphi\), with \(-\pi/2<\varphi<\pi/2\). Define
\[
 h=\sum_{\rm odd} d_j\sin(j\varphi)+\sum_{\rm even}d_j\cos(j\varphi),
 \qquad
 v=\sum_{\rm odd}d_j\cos(j\varphi)-\sum_{\rm even}d_j\sin(j\varphi).
\]
In the exact expressions \(\tilde h,\tilde v\) the even sums acquire a factor \(\sqrt{1-A^2 c^2}\). Thus \(W=S-i(1+\tilde v),\ S=s+\tilde h\), with each tilde correction at most \(6\cdot10^{-9} c^2\). The bounds on the first and second derivatives of h and v are .315 and 5.5. Moreover \(|v|\le.315 c\) by \(|\sin(jx)|\le j|\sin x|\) applied at distance from the nearer endpoint. At every midpoint and for both signs, the replay checks \(h-.315\Delta/2-6\cdot10^{-9}>-.013\), \(|h|+.315\Delta/2<.030\) and \(|v|+.315\Delta/2+6\cdot10^{-9}<.031\), where \(\Delta=\pi/8192\) is the cell width. Thus even after the tilde corrections,
\[
 S\ge S_{\min}=s_1-.013=5.25514>5.255>L_*,\qquad |\tilde v|<.031 .
\]

### Prices including the change of radius

Use
\[
 P(c)=\sum_{i=0}^{80}\binom{.757}{i}(c-1)^i,\qquad
 z_b=\left[.50398\left(s_0-s_1-h-\sum_{i=1}^8\frac{l^{2i}}{2ik}\right)
 -.074v^2-.09275v+.0023\sqrt{v^2+.002^2}+.0000074\right]_+ .
\]
In powers of \(1-c\) all nonconstant terms are negative, including the omitted ones. Taking a limit at zero, we get \(c^{.757}\le P(c)\le1\). Define the variable coefficient
\[
 Q_v=.01743-.00495\left(h+.013+\frac{1-c}{k}\right)
\]
and use
\[
 F(\varphi)=c\left[.9999998-kh+.48(kh)^2-.00577P(c)(1.004-1.757kh)\right]
 -\frac{2k}{A}\left(Q_v v^2+(.11991-.04z_b)z_b^2\right). \tag{4}
\]
We verify that \(AF/(2k)\) is an admissible nonnegative left side of (3).

First, the estimate of \(1-kB/u_S\) holds with the same formula down to \(L_*\). Its upper bound divided by \(x(S)^{.757}\) decreases since \(2/L_*<.243k\). At \(L_*\) multiply the error by \((A/x(L_*))^{.757}\le e^{-.757(.99999)k(s_1-L_*)}\) to get less than .00577. For \(X=x(S)/x(s)\) the error in \(\log X+kh\) is below \(3\cdot10^{-7}k|h|+2k(6\cdot10^{-9})\), by the tanh bound. Taylor expansion gives
\[
 X\ge .9999999-kh+.48(kh)^2,\qquad
 X^{1.757}\le 1.004-1.757kh .
\]
For the former, writing \(\epsilon_X=3\cdot10^{-7}k(.030)+2k(6\cdot10^{-9})\), use \(\epsilon_X e^{k(.030)+\epsilon_X}<10^{-7}\) for the change from the logarithmic error and \(k(.030)e^{k(.030)}/6<.02\) in the cubic remainder. For the latter use a second-order remainder bounded by \((1.757k(.030))^2e^{1.757k(.030)}/2\) plus \(10^{-6}\). This pays for the first bracket in (4) out of \(2kB(S)\) with \(10^{-7}x(s)\) to spare.

At either sign of the displacement, the angle formula above gives \(d\ge d(S)\). In fact the sum of the first two arctangents has second derivative at most \(-4S(1-.031)/(S^2+(1+.031)^2)^2\) and the remaining term contributes at most \(k^2/\sinh(kS)\) by differentiation. The comparison at \(L_*\) persists by \(k>3/L_*\). The angle is even, and the second derivative bound \(2.2/(1+S^2)\) on \(\log z\) gives \(\sqrt{A_0}\ge 2(.998)/\sqrt{1+S^2}\) also here. For the radius use the exact identity
\[
 \log r=\operatorname{atanh}\frac{2\tilde v}{1+S^2+\tilde v^2}
 -\operatorname{atanh}(x(S)\sin(k\tilde v)).
\]
This follows from the two linear factors of z and the modulus of the hyperbolic tangent. It has sign \(\tilde v\) since \(k(1+S^2)x(S)<.03\). Both arguments have absolute value below .0022. The first term costs at most \(2.00002|\tilde v|/(1+S^2)\). Through \(S=5.4\) subtract at least \(x(5.4)k(1-(.031k)^2/6)|\tilde v|\), allowing 1.984 in place of 2.00002. In particular \(.99779<r<1.00221\).

For \(\mathcal C\) use the same .4 disks as above, now starting at real coordinate 4.85. The two remainder tests there give .58 and a second derivative bound .0005. Thus the total debit per \(\tilde v^2\) for the height and radial normalization is below
\[
 c_{\rm act}(S)=.0005/2+\frac{1.001 b^2}{8(.998)^2(1+S^2)}<.01757 ,
\]
using \(b=1.984\) up to 5.4 and \(2.001\) thereafter. We keep this two-branch comparison as a separate check. To use the smaller price in (4) we now refine the estimate at the actual location. Define
\[
 e=.031,\qquad C_2(S)=ke^{-kS}+\frac{4(.58)}{.4^2}(S-.4)^2e^{-2k(S-.4)},
\]
\[
 b_*(S)=2.00002-k(1+S^2)(1-(ke)^2/6)x(S),\quad
 c_*(S)=\tfrac12 C_2(S)+\frac{1.000001 b_*(S)^2}{8(.9985)^2(1+S^2)} .
\]
The same Cauchy calculation gives \(C_2\) without rounding to .0005. The bound \(\sqrt{A_0}\ge 2(.9985)/\sqrt{1+S^2}\) follows from
\(\sqrt{1+S^2}(1/\sinh(kS)+1.1e^2/(1+S^2))/2<.0015\)
at 5.25 and monotonicity. The atanh comparison gives \(b_*\) by subtracting the sine lower bound pointwise. Finally \(\cosh t-1\le1.000001t^2/2\) through \(|t|=.0022\) by the positive series. This proves the debit bound \(c_*(S)\tilde v^2\).

The exact rational guard fixes \(S_{\min}=262757/50000=5.26814-.013\) before using intervals. The logarithmic derivative of x gives \((1-c)/k\le-\log c/k\le s-s_1\), so
\[
 0<Q_v<.01757,\qquad
 Q_v\ge .01743-.00495\min\{6-S_{\min},S-S_{\min}+6\cdot10^{-9}\}.
\]
For the first entry in the minimum use \(.030+.013+1/k<6-S_{\min}\). On 1024 equal cells from \(S_{\min}\) to 6, the replay takes the upper S for the second entry and for \(b_*\), and the lower S for \(C_2\) and the denominator in \(c_*\). Indeed \((1+S^2)x(S)\) decreases. Beyond 6 use the first entry, the last cell's bound for \(C_2\), 2.001 for \(b_*\) and 37 below \(1+S^2\). The resulting margin \(\delta_c=Q_v-c_*(S)\) is greater than \(6.3\cdot10^{-5}\) throughout. We spend only \(3.89\cdot10^{-5}\) on the slit estimate.

The reserve \(.9999999-.9999998=10^{-7}\) separately covers the change of squares at the upper price .01757. Indeed \(|\tilde v-v|\le6\cdot10^{-9}c^2\), \(x(s)=Ac\), and
\[
 \frac{2k}{A}\,.01757\,(2\cdot.031+6\cdot10^{-9})\,6\cdot10^{-9}<10^{-7}.
\]
Since \(c^2\le c\), this gives \(2k(.01757)|\tilde v^2-v^2|\le10^{-7}x(s)\). The unused amount in the exponent per m is therefore at least \(\delta_c\tilde v^2\).

It remains to pay the packet at the actual angle. Its signed deficit decreases with d by the derivative formula for h in the packet proof. For clarity the derivative with respect to r of the signed deficit at fixed d is
\[
 -2h_0/r^2+T/2+\ell h'(r\ell)(2/r-r/(8h_0^2)).
\]
On 512 equal cells of \([L_*,5.34]\) the unit-radius deficit decreases at speed in \((.5036,.50398)\) and the negative r derivative lies in \((1.35,1.38)\) throughout the indicated radius interval. For \(S\ge5.25\) we have \(d\ge d(5.25)>2.53\) and \(r\ell<.2\). Beyond 5.34 the deficit stays negative by the endpoint test and monotonicity. The endpoint check allows the full change \(2.2(.00221)\) using the absolute r derivative bound from \(h\le1,\ |h^\prime|\le1/4\). Thus in the active case \(d=d(s')\) with \(S\le s'<5.34\). For each S cell split the radius interval into four equal cells. On these rectangles we get
\[
 .09045< -r'\partial_r z_p(d(S),r')\,\frac{\log r}{\tilde v}<.09505
\]
for intermediate \(r'\) and nonzero \(\tilde v\). Here the derivative is taken along the segment in log radius. For the quotient in this product use
\[
 \frac{2}{1+S^2+e^2}-1.001 k x(S)
 <\frac{\log r}{\tilde v}<
 \frac{2.00002}{1+S^2}-k(1-(ke)^2/6)x(S),
\]
by the two atanh terms above and \(1\le\operatorname{atanh}(t)/t<1.001\) for \(|t|\le.0022\), with the continuous value at zero. There is also a gain from the true angle. On \([L_*,5.34]\) the negative angular second derivative is at least
\[
 d_2=\frac{4(5.34)(1-e)}{((5.34)^2+(1+e)^2)^2}-\frac{k^2}{\sinh(kL_*)}.
\]
This follows from the earlier derivative inequality and the decrease of the first term with its real coordinate. Since \(d=\cot\theta\), we get \(d-d(S)\ge(1+2.53^2)d_2\tilde v^2/2>.078\tilde v^2\) for nonzero displacement. The negative d derivative of the signed packet deficit at fixed radius exceeds \(1-2(1.003)(.25)(.2)/\sqrt{1+2.53^2}>.96\). This supplies the debit reduction \(.074\tilde v^2\). In bounding the linear radial change one can first vary the radius at \(d(S)\) and then change d at fixed r. The interval on the linear coefficient explains the smoothed absolute value term, since \(.0023\sqrt{v^2+.002^2}\ge .0023|v|\). In the unit-radius estimate use \(s-s_1\ge-\log c/k\), expanding \(-\log c\) in \(l^2\). To cover \(S>s_0\) the extra allowance \(.00038(5.34-s_0)+10^{-8}<.0000074\) includes the tilde errors, using the conservative sum of .5041, .0961 and \(.074(2e+6\cdot10^{-9})\) times \(6\cdot10^{-9}\). The deficit is negative at \(s_0\) at unit radius. These facts give \(z_p(d,r)_+\le z_b\).

The bracket in \(z_b\) is negative for \(|l|\ge.5\) already from the first two terms of the log sum. On \(|l|\le.5\) its first and second derivatives in \(\varphi\) cost at most .39 and 4.1. Use the corresponding derivatives of the full log divided by k, bounded by \(1/(k\sqrt3)\) and \(4/(3k)\) by termwise differentiation on this interval, and bound the second derivative of the smoothed absolute value with respect to v by 500 before multiplying by .0023. The first two derivatives of the entire v-dependent term with respect to v have bounds .102 and 1.7, including the quadratic. Indeed each term of the log series has nonnegative second derivative there, since \((2i-1)\cos^2\varphi-\sin^2\varphi\ge0\). The replay proves \(z_b<.014\) with the first derivative bound. For each cell at \(s'\), intersect the signed deficit interval obtained by the r derivative with \([0,.014]\). The divided formulas with the lip coefficients of Part II then prove all feasibility tests. More precisely, on each active rectangle the script adds \(.04z\) to the divided upper bound, where z here denotes the actual nonnegative packet deficit. The maximum is below .11991. Therefore
\[
 L\le z^2(.11991-.04z)\le z_b^2(.11991-.04z_b).
\]
The polynomial is increasing on \([0,.014]\). Its first two derivatives there are nonnegative and bounded above by the derivatives of \(.11991z^2\). Thus the bounds below on angular derivatives can use the latter polynomial in the product rule, even in a cell containing a switch.

For \(c\ge.05\) the combined price subtracted after the bracket in (4) is at most \(.19c\), using midpoint bounds and the first derivative estimates on every cell meeting this range. For \(c<.05\) the packet is inactive and \(|v|\le.315c\) gives at most \(.55c\). The bracket itself lies between .946 and 1.022. Thus (4) strengthens (3) to
\[
 0\le\frac{AF}{2k}\le -\Re H_0(W)+\tfrac12\log(\rho A_0)-L(d,r)-\delta_c\tilde v^2 .
\]
Reflection gives the same result on the left with \(z-i\) and \(S=|\Re W|\).

### Realizing the two prices

Put \(E=(F(\varphi)+F(-\varphi))/2\), \(O=(F(\varphi)-F(-\varphi))/(2\sqrt{1-A^2 c^2})\). Take the odd cosine coefficients \(a_j\) of E and even sine coefficients \(b_j\) of \(-O\), in both cases on \([0,\pi/2]\) with factor \(4/\pi\). Set
\[
 Z(u)=\frac{A}{2k}\left(\sum_{j\ {\rm odd}} a_j M^j+
                  i\coth(ku)\sum_{j\ {\rm even}} b_j M^j\right). \tag{5}
\]

The products at the edge centers have removable singularities. Extend E evenly across zero and oddly across \(\pi/2\), and O oddly across both endpoints. Both vanish at \(\pi/2\) and O vanishes at zero. These periodic functions have continuous piecewise Lipschitz traces and piecewise bounded second derivatives with finitely many subdivisions, by (4) and the positive part squared. Two integrations by parts give absolute convergence (derivative jumps are allowed). For completeness the Fourier coefficients recover these continuous traces since the arithmetic means of the partial sums convolve with the nonnegative kernels \((\sin(Nx/2)/\sin(x/2))^2/N\) of mean one, whose mass outside any neighborhood of zero tends to zero. The specified parity gives exactly the indicated modes. Consequently Z is holomorphic off the cuts with bounded traces and has zero real part on both edges. On the right \(\coth(ku)=\sqrt{1-A^2c^2}\) at the lips, so \(\Re Z=AF/(2k)\). On the left use reflection.

The first coefficient gives
\[
 R=A^2a_1/4=\frac{A^2}{\pi}\int_0^{\pi/2} c E\,d\varphi .
\]
Use 4096 midpoint cells on this half interval, of width \(\Delta=\pi/8192\), evaluating both signs. The first half-step cosine follows by 13 halvings of \(\pi/2\), the positive sine by square root. Complex multiplication advances one step and evaluates the modes. All cells use closed intervals.

Here are the quadrature error details. The first and second derivative bounds for \(P(c)\) in the c variable are 4 and 60 from the absolute sums of the differentiated coefficients in powers of \(c-1\), using \(|c-1|\le1\). Thus as a function of the angle the bounds are 4 and 64. For the bracket in (4) these estimates give first and second derivative bounds .6 and 11, respectively, by the product rule with \(|kh|<.048,\ |kh'|<.50,\ |kh''|<8.65\). Multiplication by \(c^2\) leaves the second derivative below 30. For \(c\) times the subtracted price the replay tests a bound 500 for the terms with the coefficient held fixed, using
\(2d_1^2+2d_0d_2+4d_0d_1+d_0^2\) per square, with \(d=(.014,.39,4.1)\) or \((.031,.315,5.5)\) for the function and its first two derivatives. The first and second derivative bounds for \(Q_v\) are .005 and .031, so its additional product terms cost less than 2 using
\((2k/A)(.031 e^2+2(.005)(2e(.315)+e^2))\).
At switches the squared positive part is continuously differentiable with the same Lipschitz bound for the derivative. Thus the error in the integral for R is at most \(550\Delta^2\pi/48\) before multiplication by \(A^2/\pi\).

For \(c\ge.05\), \(|F-c|<.245c\), and for \(c<.05\) use \(.61c\). These imply \(|a_j|,|b_j|<.27\) apart from \(a_1\), by Cauchy–Schwarz between c and the trigonometric mode on the half interval (each squared norm is \(\pi/4\)), adding the small-interval excess by \(\arcsin(.05)<.051\). The divisor in O exceeds .99999. For \(b_2\) integrate \(-O\sin(2\varphi)\) directly on the same cells. A first derivative bound 16 suffices. Indeed the first derivative of F is at most
\[
 1.022+.6+\frac{4k}{A}(.01757(.031)(.315)+.11991(.014)(.39))+.05<13.
\]
The denominator of O after taking the half-difference costs a factor below 1.00001 and its reciprocal derivative is below .000001. Differentiating the sine adds at most \(2(1.022)/.99999\). The error after normalization is at most \(32\Delta/2\).
Define
\[
 \mu_c=Ak d_1/2,\quad \omega_c=A^2k d_2/4,\quad
 h_c=A^3 b_2/8,\quad \nu_c=(R-h_c)/(1+\mu_c-\omega_c).
\]
These identities use \(M=iAku/2+O(u^3)\), \(\coth(ku)=1/(ku)+O(u)\). Thus \(W'(0)=1+\mu_c-\omega_c,\ W'(-2i)=1-\mu_c-\omega_c\), and \(Z'(0)=i(R-h_c)\). In the reflected coordinate the Z derivative is \(i(R+h_c)\). The replay checks \(.9<a_1<1,\ |b_2|<.02\) and gives
\[
 \nu_c>6.03868341\cdot10^{-8}>\tau=6.03868\cdot10^{-8}.
\]
For the rest of this proof set \(b_c=A\) and use only (4)–(5) and the degree-63 displacement.


## Two edge derivatives and a short cut

For the j and pole parameter \(w_P\) in the chosen band in ROWS of replay.py (independent of the packet radius), let
\[
 \lambda=\sqrt{\tau},\quad b=\pi^2/48,\quad q^2=e^{j\tau},\quad
 \gamma=.50112+1.6(j-.99972),\qquad U(W(u))=Z(u)/\nu_c-\gamma S_{b_c}(u).
\]
Here \(w_P=P/\tau\) is independent of \(1-j\). In particular \(j>1\) is permitted on a finite band, as justified in the Fourier estimates below. At the two edge centers \(U(0)=U^*(0)=0\). Expansion of the formulas gives
\[
 U'(0)=i(1-\gamma A_+),\quad (U^*)'(0)=i(K_- -\gamma A_-),\quad
 A_\pm=b_c/(1\pm\mu_c-\omega_c),\quad K_-=(R+h_c)/((1-\mu_c-\omega_c)\nu_c)\in[.99984,1.00016].
\]
On the cuts \(\Re S_{b_c}=1\). Since \(\nu_c>\tau>0\) and \(\Re Z=AF/(2k)\ge0\), we have \((\tau/\nu_c)\Re Z\le\Re Z\), preserving the full quadratic margin in the strengthened (3). The real part of U vanishes on both edges.

On \(|\Re w|\le5,4\) and on \(|w|\le1\), respectively, \(|U|\) is below 1900, 760 and 3. For a unit disk about a point of the imaginary axis it is below 4. To check this use \(z_s=\cosh(k(d+.006))\) for half-width d, replaced by \(\sinh(1.006k)\) on the unit disk about zero. Put
\(r_M=A z_s/(1+\sqrt{1-(A z_s)^2})\)
and \(r_C\) given by changing only the numerator to \(A\cosh(k(d+.006))\).
These bound \(|M|,|\coth(ku)M|\). Since \(0<a_1<1\) use
\[
 \frac{A r_M}{2k\nu_c}\left(1+.27\frac{r_M^2+r_C}{1-r_M^2}\right)
 +\frac{.71 A z_s}{k\sqrt{1-(A z_s)^2}} .
\]
The second term follows from the absolute arcsine series. U is odd near zero and its cubic has modulus below .414. More explicitly, put \(u_0=Ak/2,\ r_3=k^2/6+u_0^2\). The cubic of M is bounded by \(u_0 r_3\), and that of W by \(.0025u_0 r_3+.046[u_0^2(2r_3+k^2/3+u_0^2)/k+u_0^3]<.000002\). In the cubic of Z before division by \(\nu_c\), only the first four powers of M contribute, giving the bound
\[
 \frac{A u_0}{2k}
 \left(a_1r_3+.27\left(u_0^2+\frac{u_0}k(2r_3+k^2/3+u_0^2)\right)\right).
\]
For \(S_A\) use \(Ak^2/6\). Composition with the inverse divides the cubic term by \((1+\mu_c-\omega_c)^3\) and the extra term from its linear part costs below \(2(.000002)\). The code uses \(\gamma<.71\). In the center formulas the argument A of the code function `central` denotes \(A_+\).


Set
\[
 P=\tau w_P,\quad p=\sqrt P/2,\quad a=2+4p,\quad C_r=4pP/\tau,
 \quad \alpha=.00000041,\quad v=.9996\sqrt{j/b},\quad V=v\lambda,
\]
\[
 Q_r=U-iB_0w-\alpha w^2+C_r((a-iw)^{-1}-a^{-1}).
\]
Here the subscript r denotes the regular part. The pole gives an exact horizontal drop \(P s^2/((4p)^2+s^2)\) on the lower edge in the scaled phase. This is used for the tail. The real parameter \(B_0\) will be chosen by a scalar matching equation.
Write \(\beta=1-B_0-\gamma A_+ +C_r/a^2,\ J_r=2B_0-4\alpha-2C_r/(a(a-2))\).
Define \({\cal A}=H_0-q^2z/k+\tau Q_r,\ \Phi(t)=({\cal A}(\lambda t)-{\cal A}(0))/\lambda^3\).
Under \(t=v(\xi+\xi^{-1})\) write the Laurent series as \(F_0+N(\xi)+N(1/\xi)\) with \(N(\xi)=\sum_{l\ge1}F_l\xi^{-l}\).
Use the exterior inverse on the complement of the segment (the root with \(|\xi|>1\)), taking lower boundary values, with \(\xi(0)=-i\), and put
\[
 D(\xi)=\frac{1-i\xi}{1+i\xi},\qquad C_*(z)=\sum_{j'=2}^{10}c_{j'}z^{j'},
\]
\[
 (c_2,\ldots,c_{10})=(.5204,-.1229,-.485,-.229,.0416,.0181,-.067,-.0426,-.0002),
\]
\[
 G(t)=N(-i)-N(\xi(t))+\lambda C_*(D(\xi(t))),\quad
 g(w)=\lambda G(w/\lambda),\qquad Q=Q_r+g.
\]
This redistributes the real error between the exterior and the replacement arc while keeping the value and first derivative unchanged at \(-i\). We also use an amplitude
\[
 A_F(w)=\frac{(1-D(\xi)^2)^2}{1+.999D(\xi)^2},\qquad w=V(\xi+1/\xi).
\]
It equals 1 at zero. The rational correction and amplitude are regular in the closed lower half of the lift, where \(|D|\le1,\ |C_*(D)|<1.6,\ |(C_*\circ D)'|<14,\ |A_F|\le4000\) by absolute coefficients and the formula for the modulus. The cancellation identity is
\[
 \Phi+G=F_0+N(-i)+N(1/\xi)+\lambda C_*(D(\xi)).
 \tag{6}
\]
It provides analytic continuation over the swept region, even where the original negative Laurent series is unusable. The positive part converges for \(|\xi|\le1\) by analyticity on an annulus about the unit circle.

For clarity the precise coefficient checks are as follows. Put \(b=\pi^2/48,\ U_0=(q^2-1)/\tau,\ \delta=\beta+U_0/2\).
Retain
\[
 i\delta t-ibt^3/6+\lambda[(bU_0-\alpha-C_r/a^3)t^2-b^2t^4/2].
\]
These Taylor coefficients follow from \(z/k=(1-iw/2)\tanh(\kappa w)/(\kappa w)\). The fifth and sixth coefficients of \(H_0-z/k\) are \(.32ib^2,13b^3/15\). On the unit disk the series majorants give \(|z|<4,\ |kw/(2\tanh(\kappa w))|<1.6,\ |Q_r|<5\). For these bounds use \(3\sinh(\kappa)/(2-\cosh\kappa)\) for z and \(k\cosh(\kappa)/(2(k-\sinh\kappa))\) for the second function, by majorizing the nonconstant terms of the denominators. For \(Q_r\) use the unit U bound and the pole distance. The Cauchy product for the derivative of \(H_0-z/k\) bounds degree \(l\ge7\) after integration by \(40(l-6)\). Indeed \(H_0'-z'/k=(kw/(2\tanh(\kappa w))-1)z'/k\). Cauchy bounds the coefficients of the first factor from degree two on by 1.6, with odd ones zero. A derivative coefficient of \(z'\) at degree j costs at most \(4(j+1)\). Division by l bounds each product by \(6.4/k\), and even \((6.4/k)l\le40(l-6)\) for \(l\ge7\). For \(Y=2V\) the absolute Laurent error is bounded by
\[
 E(Y)=\lambda^{-3}\left(.32b^2Y^5+.008Y^6+\frac{40Y^7}{(1-Y)^2}
 +\tau Y^3\left(.6+(5+4U_0/k)Y/(1-Y)\right)\right).
\]
Here .6 bounds the perturbation cubic and deleting the explicit cubic and fifth terms gives the even bound \(E_e\). Each substitution costs at most \((2V)^l\) in absolute sum. For positive modes alone at \(|\xi|\le R'\) with \(R'\ge1\) use \(E(R'Y)/2\) by symmetry. In particular the outer remainder must be enlarged.

The retained negative series is \(iM/\xi+F_2/\xi^2-iN_3/\xi^3+F_4/\xi^4\), where in the estimates only
\[
 N_3=bv^3/6,\quad M=\delta v-3N_3,\quad F_4=-\lambda b^2v^4/2,\quad
 F_2=4F_4+\lambda(bU_0-\alpha-C_r/a^3)v^2,\quad F_0^{(0)}=2F_2-2F_4.
\]
Write \(D_L=-M-N_3-F_2+F_4\).
The matching equation \(N'(-i)/(2vi)-\beta=0\) differs from
\((U_0/2-\beta)/2+(2F_2-4F_4)/(2v)\) by at most \(2E_e/v\). Indeed odd powers above degree one have cancelling derivative at this point in each half of the series, and \(Y\partial_Y\) costs less than eight on the majorant. Use the bracket below. Continuity gives \(Q(0)=Q'(0)=0\).
Explicitly the bracket for \(B_0\) is
\[
 1-\gamma A_+ +C_r/a^2-U_0/2-(2F_2-4F_4)/v\ \pm\ 5E_e/v .
\]
The retained equation has slope 1/2, giving strict signs. The replay encloses the entire bracket in \(0<B_0<.5\) for every band. The absolute negative coefficient sum plus \(1.6\lambda\) is below 1.76. The replay checks \(-F_2-F_4+E(Y)<.002,\ D_L+E(Y)<0,\ v>2,\ U_0<1.125,\ V<.00058,\ E(Y)<8\cdot10^{-6}\) and \(E_e<8\cdot10^{-8}\).

For the exterior with \(\Im\xi\le0\) we need **\(|G|<2.3\)** despite the increased range of j. Let \(\xi=r'e^{-i\theta}\), \(0\le\theta\le\pi\), \(t_1=\sin\theta/r'\), and write \(N_o=iM/\xi-iN_3/\xi^3\). Its real part satisfies
\[
 \Re N_o=(-M+3N_3/(r')^2)t_1-4N_3 t_1^3\le -4N_3 t_1^3,
\]
since \(M>3N_3\). Also
\[
 |N_o|^2=(M/r'-N_3/(r')^3)^2+4MN_3 t_1^2/(r')^2
 \le(M-N_3)^2+4MN_3t_1^2.
\]
Here the first difference is positive decreasing. Write \(D_o=M+N_3\), so \(N_o(-i)=-D_o\). In the squared modulus of the odd difference, the two variable terms are at most
\(4MN_3 t_1^2-8N_3D_o t_1^3\le4N_3 M^3/(27D_o^2)\), by maximizing at \(M/(3D_o)\). The replay checks \(D_o<1.76,\ M-N_3<.9,\ M<1.34,\ N_3<.45\). Both evaluations together of the other modes cost below .004. Consequently
\[
 |G|\le\sqrt{1.76^2+.9^2+4(.45)(1.34)/27}+.004+1.6\lambda<2.01<2.3.
\]
On the continued disk \(|t|\le3\) we have \(|G|<8\) by \(|1/\xi|<2\) and \(E(2Y)\).
The replay includes the correction when testing the strict margins in both norm bounds. On the continued disk the chosen inverse stays in the lower half-plane since \(|t|<2v\). The exterior bound is needed in the lower half-plane only. For derivative bounds on the full exterior circle, continue in \(1/\xi\) with care. The point \(\xi=i\), a pole of the rational correction, lies on \(|\xi|=1\) and maps to \(w=0\) on the slit \([-2V,2V]\). The circle \(|w|=Y=2V\) meets that slit only at the branch points \(\pm2V\). We take \(|w|=2Y=4V\) so the whole circle is in the analytic exterior and the rational term has a uniform bound. Indeed \(4V\le V(|\xi|+1/|\xi|)\) gives \(|1/\xi|\le 2-\sqrt3\) on the exterior branch. Then \(|D|\le(1+|1/\xi|)/(1-|1/\xi|)\le\sqrt3\). On this circle \(G(t)-N(-i)-\lambda C_*(-1)=-N(\xi)+\lambda(C_*(D(\xi))-C_*(-1))\) has modulus below 3, since the Laurent sum costs at most 1.76 and \(\lambda(1.6)(3^5+1)<.1\). Here \(C_*(-1)\) denotes the coefficient polynomial evaluated at the **coordinate** \(D=-1\), its value at infinity in the lift. The subtracted function continues analytically across infinity and vanishes there. Cauchy by exterior integration on that circle gives for \(|w|>2Y\)
\[
 |g^{(l)}(w)|\le 3l!\lambda(2Y)/(|w|-2Y)^{l+1},\qquad l=1,2.
\]
For the first derivative this is below .000002 at modulus at least two. The second derivative is bounded by .000013 at modulus at least one. For \(|w^*|\ge1.96\) we have
\[
 |g'(w^*)|\le\frac{3\lambda(2Y)}{(1.96-2Y)^2}
 <\frac{6\lambda(2Y)}{(1.96-2Y)^3}<.00000056 .
\]
The second fraction also bounds \(|g''(w^*)|\). The lift takes reflection \(w\mapsto-\bar w\) to \(\xi\mapsto-\bar\xi\). Hence \(g(-\bar w)=\overline{g(w)}\) by the reflected Laurent coefficients and the real coefficients of \(C_*\). The real part is even along each horizontal line, so \(\partial_s\Re g^*(s-i(2-y))|_{s=0}=0\), and likewise with \(y\) in place of \(2-y\). Integrating the second derivative from zero gives the extra factor \(|s|\) in the real first derivative estimate. This permits the stated \(\alpha\).

On the opposite edge \(w=-s-2i\) set \(r_*=Y/(4-Y)\). Then \(|1/\xi|\le V(1+|1/\xi|^2)/2\le r_*\), first using the coarser \(|1/\xi|\le V\). Thus
\[
 \Re G\le O=D_L+1.6\lambda+E(Y)(1+r_*)/2+MV(1+r_*^2)/2+
 (-F_2+N_3r_*-F_4r_*^2)r_*^2 .
\]
By evenness of the real part on this line and exact division of the pole,
\[
 Q^*(0)=-J,\quad J_r-\lambda O\le J<2,\qquad
 (Q^*)'(0)=-iK,\quad
 K\tau=p+\tau(4\alpha-1-B_0+\gamma A_+ +[-.000165,.000165])\in(.65p,p),
\]
\[
 \tau\Re Q^*(s)\le-J\tau-Ps^2/((4p)^2+s^2)-(\alpha-.00000028)\tau s^2 .
 \tag{7}
\]
The jet notation means inclusion in the stated interval. The error includes \(1-K_-+\gamma(A_--A_+)\) and the derivative of g. Indeed \(|1-K_-|<.00016,\ \gamma(A_--A_+)<.000001\) and \(|g'(-2i)|<.000002\). The sign of the pole derivative is evaluated at the **lower** edge. In particular \(0<J<2\) by \(0<J_r-4\lambda<J_r+4\lambda<2\).

## The new short contour

Replace the interval \([-2V,2V]\), the lower unit semicircle in the lift, by the two end arcs down to height \(-\epsilon=-.000324\) and the chord joining them. Throughout the swept region \(\xi=x-iy,\ \epsilon\le y\le\rho'=|\xi|\le1\), so \(|w|\le V(1+1/\epsilon)<1.81\), \(\Im w=Vy((\rho')^{-2}-1)\). For \(\rho'\le.15\) the check \(\epsilon(1-.15^2)>V(1+.15^2)^2/2\) gives \(\Im w\ge |w|^2/2\). There \(\Re(z/k)\ge1\). To see this use the expansion
\[
 z/k=(1-u/2)\sum_{l\ge0}\frac{8}{\pi^2(2l+1)^2}\frac{1}{1-u^2/(4(2l+1)^2)},\qquad u=iw.
\]
For a direct derivation integrate \(\tan(\pi z/4)/(z^2-u^2)\) around the squares with sides at real and imaginary parts \(\pm4N\). The tangent is bounded on these sides and the integral tends to zero. The residues at \(\pm u\) sum to \(\tan(\pi u/4)/u\), while the pair at \(\pm 2(2l+1)\) gives \(-8/(\pi(4(2l+1)^2-u^2))\). Divide by \(\pi/4\) and take removable limits. The coefficients sum to one at zero. With \(Y_0=-\Re u,\ d_0=|u|^2,\ a=4(2l+1)^2\), the numerator of the real part of the individual fraction including \(1-u/2\), minus one over the common squared modulus, is
\[
 Y_0/2+(2Y_0^2-d_0-Y_0d_0/2)/a-d_0^2/a^2 .
\]
This increases for \(Y_0\ge d_0/2\) and is nonnegative at \(d_0/2\) since \(a\ge4\).

For \(.15\le\rho'\le1\) we have \(|w|<r=.00396\). Positive series majorization of \(\tanh(\kappa w)/(\kappa w)-1\) gives
\[
 |z/k-(1-iw/2)|\le H |w|^2,\qquad H=.2061
 \ \ge\ \frac{(\cosh u_0-\sinh(u_0)/u_0)(1+r/2)}{r^2(2-\cosh u_0)},\qquad u_0=\kappa r .
\]
This proves \(\Re z>0\) on the rest of the swept region. The composition in (6), including the differential, is holomorphic on that region. For example for any further dilation \(e^h,\ h\ge0\), split the physical Gaussian into the frozen exponent at squared radius \(r_0^2\) and dilation q, and the Gaussian with exponent \(-\pi q^2 z(e^{2h}|x|^2-r_0^2)\). Compact positivity gives local domination.

Set \(Y_q=q^2\Re(z/k)\). For \(Y_q\ge1\) use the Gaussian bound at precision k and the gap \(\pi k r_0^2=m\). Otherwise use the actual real precision. After multiplying by \(q^n\), the exponent per m, besides \(M_n e^{-nh}|A_F|\), is at most
\[
 1+j\tau-q^2+\lambda^3\Re(\Phi+G)+{\bf1}_{Y_q<1}(Y_q-1-\log Y_q).
 \tag{8}
\]
For the frozen case \(e^{-mY_q(e^{2h}-1)}\le e^{-nh}\).

### Local rates in the lift

Use \(J_g=2000\) equal cells \([l,h']\) of \([0,1]\) with midpoint t, numbered from zero. Write \(C(\xi)=C_*(D(\xi))\) for the full rational correction, including the change by D. On the lower half-plane \(|C'|\le14,\ |C''|\le108\) by \(2\sum i|c_i|\) and \(4\sum i^2|c_i|\), since \(|D'|\le2,\ |D''|\le4\). On the real axis
\(C'(t)= -2i\sum j' c_{j'}D(t)^{j'}/(1+t^2)\).
For \(C^r(t)=\Re C(1/t)\), extended at zero, the real series uses the same real powers with factors \((-1)^{j'}\), by \(D(1/t)=-\overline{D(t)}\). Its second derivative has the same bound.

On the wings the cell contains \(1/|\xi|\). Put \(\delta_g=1/(2J_g)\) and
\[
 T_r=C^r(t)+|(C^r)'(t)|\delta_g+54\delta_g^2,\qquad
 L_e=-D_L-E(Y)-E_e+F_2(h')^2+F_4(h')^4-\lambda T_r .
\]
The odd modes are purely imaginary on the real axis, so \(\Re G\le-L_e\). The evaluation at \(-i\) and the exterior series together cost at most \(E(Y)\) by the half-sum bounds. The additional \(E_e\) is a harmless cushion. The wing estimate uses G alone after the Gaussian cancellation, whereas the chord uses the continued sum \(\Phi+G\), which retains the constant \(F_0^{(0)}\).

On the chord the cell contains \(\rho'=|\xi|\), writing \(\xi=x-iy\) on the right. Use \(y=\epsilon\), adjoining the circular ends to the last cell with \(0\le y\le\epsilon\). Take \(u_2=l^2-\epsilon^2\le x^2\). For \(i=0\), \(u_2<0\) and \(\rho'-x\le d_i=\epsilon\). For \(i\ge1\), \(u_2>0\) and \(\rho'-x\le d_i=\epsilon^2/(l+\sqrt{u_2})\). Complex Taylor expansion therefore gives
\[
 \Re C(\xi)\le T_c(y)=\Re C(t)+|\Re C'(t)|(\delta_g+d_i)+
 y\Im C'(t)+54((\delta_g+d_i)^2+\epsilon^2).
\]
The real odd part of the retained positive modes is \((M-3N_3x^2)y+N_3y^3\), and the even part is at most
\(F_2u_2+F_4u_2^2-(F_2+6F_4)\epsilon^2\), since the polynomial is decreasing down to \(-\epsilon^2\). For \(l\ge.15\) use
\[
 Y_b=q^2[1+Vy((h')^{-2}-1)/2-H V^2(2+(h')^2+(h')^{-2})]>.99999.
\]
Indeed the coefficient of the inverse square is positive on the chord since \(V\epsilon/2>HV^2\). On the circular ends substitute \(\rho'=1\) directly. This is a lower bound on \(Y_q\). Use the debit \(D_q=(1-Y_b)_+^2/(2\cdot.99999\lambda^3)\) from the logarithmic series, setting it to zero when \(l<.15\) by the inner region proof. The split uses integer comparison. Take
\[
 H_c=\max_y\{(M-3N_3u_2)y+F_2u_2+F_4u_2^2+\lambda T_c(y)+D_q\},
\quad
 L_c=-D_L-F_0^{(0)}-H_c-N_3\epsilon^3+(F_2+6F_4)\epsilon^2-E(Y)-E_e+j^2\lambda/2 .
\]
Only the last cell uses two values of y, namely zero and \(\epsilon\), by convexity there. This uses \(1+j\tau-e^{j\tau}\le-j^2\tau^2/2\). The rate per dimension on each cell is the lower interval endpoint of \(\lambda^3 L_e/2\) or \(\lambda^3 L_c/2\), denoted \(r_i\) with a combined index. Write \(R_u=\min_i r_i\).

### Weighted lengths

The amplitude in the D coordinate satisfies
\[
 |A_F\,dw|=4V\left|\frac{1+D^2}{1+.999D^2}\right|\,|dD|
 \le \frac{8V}{1.999}|dD|.
\]
This follows from \(w=4iVD/(1-D^2)\) and the maximum on the unit circle, or by squaring. For the two wings together, \(|dD|\) in one cell integrates to at most \(w_i=4/(J_g(1+l^2))\) by changing to inverse radius. For the two half chords together use
\[
 w_i=4\frac{\sqrt{(h')^2-\epsilon^2}-\sqrt{(l^2-\epsilon^2)_+}}{1+l^2}.
\]
Indeed \(|D'|=2/(1+(\rho')^2+2y)\). On the end arcs \(\rho'=1\), so \(|D'|\le1\) and their combined contribution is at most \(2\arcsin\epsilon\le\pi\epsilon\). Add \(2\pi\epsilon\) (covering the actual arc bound \(\pi\epsilon\)) to the last chord weight. In the equivalent original coordinate the exact modulus of the change from \(1-x^2\) to \(1-(x-i\epsilon)^2\) is \(\epsilon\sqrt{4x^2+\epsilon^2}<2\epsilon\) since \(x^2\le1-\epsilon^2\). The D coordinate avoids a separate absolute error for that numerator.

Let \(g_i\) be zero if \(r_i=R_u\), and otherwise the largest power of two at most \(r_i-R_u\). Both rates are on the same dyadic grid. The replay groups equal gains, retaining the bound
\[
 \mathcal L(n)=\frac{8}{1.999}\sum_i w_i e^{-ng_i}\le\mathcal L(0)<25.17 .
 \tag{9}
\]
In particular both the least rate and the improvement away from its cells enter the comparison.


## The physical estimate

Define the real radial Schwartz function
\[
 F(x)=\int_{\mathbb R-2i} A_F(w)e^{m(H_0(w)+\tau Q(w))}G_{z(w)}(x)\,dw.
\]
Reflection gives reality. On the lower edge the reciprocal of \(\Re z\) grows at most linearly, and (7) absorbs all polynomial seminorms. Use the rates
\[
 R_a=\tau(J_r-j-\lambda O)/2,\quad
 R_s=\tau(B_0+\gamma-j-3.1\lambda-2\alpha)/2.
\]
For the atom integrate on the lower edge. Since \(\Re H_0=-\log(1+s^2/4)/2\), the cost besides the amplitude is at most \(2\pi e^{-nR_a}\) for \(m\ge2\).

For \(\mu\) move to the upper edge and all lips in the parameter strip with differential \(W'(u)du\), then use the lifted replacement. In the open strip all compositions are holomorphic, and on compact sets Gaussian bounds justify the integrals. Finite tips have bounded traces with at most inverse square root singularities in the differential. At remote ends W differs from the identity by a bounded amount, the two series in (5) are bounded by absolute convergence, the arcsine grows at most linearly, and \(W'\) is bounded by the explicit formula. The term \(-\alpha\tau w^2\) makes remote joins vanish. Return to physical w on each edge.

For the packet transfer with \(q^2e^{2h}\ge1\), write \(W=\pm S-i(1+\tilde v)\), \(S=|\Re W|\). Keep the signed term
\(\Re(-iB_0W)=-B_0-B_0\tilde v\), since \(\tilde v\) can be negative. The strengthened (3) from (4) and \((\tau/\nu_c)\Re Z\le\Re Z\) give
\[
 \Re H_0(W)-\tfrac12\log(\rho A_0)+L(d,r)+(\tau/\nu_c)\Re Z
 \le -\delta_c\tilde v^2 .
\]
As a regression check on the original comparison, the derivative of \(.01757-c_{\rm act}(S)\) on each branch is \(1.001 b^2 S/(4(.998)^2(1+S^2)^2)>0\). At \(5.4\) the change from \(b=1.984\) to \(2.001\) lowers this margin. The replay checks
\[
 c_{\rm act}(S_{\min})<.017530245,\qquad
 c_{\rm act}(5.4)<c_{\rm act}(5.4^+)<.016928073 .
\]
The rounded coordinate \(5.255\) alone would give only \(3.886695\ldots\cdot10^{-5}\). For the variable coefficient actually used here, the independent 1024-cell check and the exterior ray above give \(\delta_c>6.3\cdot10^{-5}>3.89\cdot10^{-5}\) on all four lips. For every real \(\tilde v\), completing the square with \(0<B_0<.5\) gives
\[
 \frac{\delta_c}{\tau}\tilde v^2+B_0\tilde v
 \ge -\frac{B_0^2\tau}{4\delta_c}
 \ge -\frac{.25\tau}{4(3.89\cdot10^{-5})}
 >-.40\lambda>-.8\lambda .
\]
Also \(\Re g(W)\le\lambda |G|<2.3\lambda\) on this exterior branch. The pole term has nonpositive real part since \(\Re(1/(a-iW))\le1/(2S)<1/a\). Using \((1+\tilde v)^2<2\), \(\Re S_{b_c}=1\) and \(q^n=e^{mj\tau}\), the exponent per m besides the factor \(2+M_n\) is strictly below
\[
 \tau\big[j-\gamma-B_0+2\alpha+(2.3+.8)\lambda\big]-\alpha\tau S^2
 =-2R_s-\alpha\tau S^2 .
\]

Along each parameter ray M traces a quarter circle. The displacement has total variation at most \(.315\pi/2+.046A^2\) by the mode sums and the variation \(1-\sqrt{1-A^2}\) of the coth factor in modulus. For \(n\ge4.95\cdot10^{12}\) we have \(m\alpha\tau>.059\) and \(|S|\ge|s|-.046>0\). The weighted length of one ray before the amplitude is therefore at most \(\sqrt{\pi/.059}+.315\pi/2+.046A^2<8\). The conjugate packet uses \(z-i\) on both left lips.

On the upper real wings the Gaussian bound cancels \(\Re H_0\), retaining \(e^{-nh}\). On the central path use (8). The lower-edge amplitude is bounded by \(3(1.35\cdot10^{-6})\) by the modulus calculation in the Fourier estimates below. Combining four lips with amplitude at most 4000, the lower atom and (9), uniformly in \(h\ge0\) we obtain
\[
 |q^n\!\int F(qe^h x)\,dT(x)|
 \le .000026 e^{-nR_a}+128000(2+M_n)e^{-nR_s}
       +\mathcal L(n) V M_n e^{-nR_u-nh}. \tag{10}
\]


## A bound for the price in (4) at any degree

Here is a separate restriction on improving the infinite band by varying the two lips. Keep the price (4), with the displayed formulas for \(Q_v,z_b,P\), and take **any finite degree** in the displacement. Allow its starting parameter \(s_1=s\) anywhere in \([5.25,5.34]\), replacing A by \(A_s=x(s)\). Require
\[
 0<\tau\le\nu_c,\quad 0\le z_b\le.014,\quad \sum|d_j|\le.046,\quad |h|\le.030,\quad |v|\le.031,\quad |b_2|\le.02 .
\]
In (4), \(v\) is the signed lip displacement. For the rate bound, keep the short contour estimates, including the last wing cell, \(b=\pi^2/48,\ V/\lambda>2,\ 0<j\le U_0<1.125,\ \gamma\ge0,\ M+N_3<1.76,\ M>3N_3>0,\ F_2,F_4<0,\ -F_2-F_4<.002\), and the unbounded-band condition \(R_a\ge\eta>0\). In this class the rate is **less than \(1.09631\cdot10^{-11}\)**. If also \(\gamma\ge.5\), as in the actual data, it is **less than \(1.09594\cdot10^{-11}\)**. We bound the result obtainable by these tests whenever they apply. No assertion of sharpness or of a universal upper bound is made.

### Eliminating the coefficients of the displacement

Write \(\mathcal I f=(2/\pi)\int_{-\pi/2}^{\pi/2} f(\varphi)d\varphi\). Thus \(a_1=\mathcal I(cF)\). Let \(H_j,V_j\) be the functions multiplying \(d_j\) in h and v. Each family separately is orthonormal for this integral, and \(\mathcal I h=0\). Also
\[
 \mathcal I(c^2 h^2)-\mathcal I(c^2 v^2)=-d_1^2/2 .
\]
Indeed take the real part of \((h-iv)^2\). The odd modes in \(h-iv\) are \(-i d_j e^{ij\varphi}\), the even ones \(d_j e^{ij\varphi}\). Mixed products give odd functions in the real part. Of the remaining cosines only the mode of frequency two contributes against \(c^2\). This step handles arbitrarily high modes in the positive quadratic term in (4).

Use local notation
\[
 f_s=2k/A_s,\quad a=.50398,\quad b'=.09275,\quad p'=.11935,\quad g=.00577,\quad
 Z_s=a\left(s_0-s-\sum_{i=1}^8\frac{l^{2i}}{2ik}\right)+.0000074.
\]
The coefficient of the packet square is at least \(.11991-.04(.014)=.11935\) by hypothesis. We have \(P(c)\ge c+.243c(1-c)\), since the sum of the absolute coefficients of \((1-c)^j\) for \(j\ge2\) is at most .243 and \((1-c)^j\le(1-c)^2\). Also \(1.004-1.757kh\ge m_*:=1.004-1.757k(.030)>0\), and \(.48k^2<.0002 f_s\) even at 5.25. The preceding quadratic identity pays the positive quadratic in h by reducing the coefficient of \(v^2\). Specifically
\[
 Q_v-.0002 c\ \ge\ q(c)=.01721715-.00316(1-c)-.0002c>0 .
\]
Also \(z_b\ge Z_s-a h-b'v\), since \(.0023>.074(.031)\). Consequently
\[
 a_1\le 1-\frac{8g}{3\pi}-S_*+\mathcal I\left[
 Lh-f_s c(q(c)v^2+p'z_b^2)\right],\qquad
 L=-kc^2(1-1.757g c).
\]
The saving is
\[
 S_*=.0000002+g\left(.004\frac8{3\pi}+.243m_*\left(\frac8{3\pi}-\frac34\right)\right).
\]
This uses \(\mathcal I c^2=1,\ \mathcal I c^3=8/(3\pi),\ \mathcal I c^4=3/4\).

### A uniform upper bound by a trigonometric polynomial

Take \(s_*=5.26814,\ f_*=f_{s_*}\), \(r=A_s/A_{s_*}\). For a nonnegative choice t depending only on the angle use
\(z_b^2\ge 2rt(Z_s-a h-b'v)-r^2t^2\).
For the following 32 signed integers divided by a million, denote the entries by \(y_j\).
~~~
-4602 1994108 -11746 2203327 -13747 1440227 -10079 690955
-2906 124186 4182 -177667 8094 -233961 7739 -137314
4329 -2054 415 85738 -1691 94925 -1153 45698
1150 -16437 3403 -51826 4090 -46627 2885 -14002
~~~
Put \(P_h=.712508+\sum y_jH_j,\ P_v=\sum y_jV_j\). By orthogonality \(\mathcal I(P_h h)=\mathcal I(P_v v)\) for every displacement in the stated class. Define
\[
 L_h=|L-P_h+2f_*p'a c t|,\qquad L_v=|P_v+2f_*p'b' c t|.
\]
For a cell of angular half-step \(\epsilon_\varphi\) with midpoint \(\varphi_0\), let \(E_*=\epsilon_\varphi^2\sum j^2|y_j|/2\).
Define the following larger functions, using the actual value for each explicit c.
\[
 \begin{aligned}
 \overline L_h&=|L(\varphi_0)-P_h(\varphi_0)+2f_*p'a c t|+(4+|P_h'(\varphi_0)|)\epsilon_\varphi+E_*,\\
 \overline L_v&=|P_v(\varphi_0)+2f_*p'b' c t|+|P_v'(\varphi_0)|\epsilon_\varphi+E_* .
 \end{aligned}
\]
Here \(L(\varphi_0)\) uses the midpoint cosine. The derivative bounds below show that these dominate \(L_h,L_v\) everywhere on the cell. On each cell choose either \((C_0,C_1)=(.031\overline L_v,0)\) or, if c stays positive, \((0,\overline L_v^2/(4 f_*c q(c)))\). The first uses \(|v|\le.031\), the second completes the square. Both give
\[
 L_v|v|-f_s c q(c)v^2\le C_0+r C_1.
\]
This leaves no unknown shape in the bound
\[
 a_1\le B_*+(r-1)B_r+(s-s_*)B_s ,
\]
\[
 \begin{aligned}
 B_*&=1-\frac{8g}{3\pi}-S_*+\mathcal I[f_* p' c(t^2-2t Z_{s_*})+.030\overline L_h+C_0+C_1],\\
 B_r&=\mathcal I[f_*p' c t^2+C_1],\qquad
 B_s=\mathcal I[2f_*p'a c t].
 \end{aligned}
\]

For the numerical check reuse the 4,096 cells on each half. On a cell with midpoint \(|l|<.49\) take t equal to the upper endpoint of the midpoint interval for \(z_b\) of the **specific** degree-63 profile at \(s_*\). Take zero elsewhere. These numbers merely specify nonnegative constants in the square inequality. They need no approximation property for the unknown coefficients. Extend c by the angular half-step on each side. Bound the change in \(Z_{s_*}\) where t is positive by .19 times the half-step, since \(|l|<.5\) there and \(a/(k\sqrt3)<.19\). The derivative of L costs at most 4. For each trial polynomial evaluate the first derivative at the midpoint by the trigonometric recurrence and bound its change in the linear approximation by \(E_*\), using the second derivative bound \(\sum j^2|y_j|\). For the midpoint derivatives on the negative half take absolute values after differentiation in the unsigned angle. Use the smaller upper endpoint for \(C_0+C_1\) where both choices are available, retaining that same choice in \(B_r\). In particular \(B_r\) is defined using the inflated functions throughout, so its lower endpoint is valid when \(r-1<0\). Each cell contributes its interval times \(1/4096\). This gives
\[
 B_*<.93305,\quad .05802<B_r<.05806,\quad 2.976<B_s<2.979 .
\]
Use the unrounded enclosures on 9000 equal cells in s. The derivative formulas at the edge and the coefficient bounds give
\[
 \tau\le\nu_c\le
 \frac{A_s^2\big(B_*+(r-1)B_r+(s-s_*)B_s\big)/4+.02 A_s^3/8}
 {1-.046 k(A_s/2+A_s^2/4)}
 <6.057\cdot10^{-8}.
\]

### Passing the bound to the unbounded band

Return to the short-cut notation, with \(v=V/\lambda\) and \(b=\pi^2/48\). In the specified comparisons we have \(O\ge D_L>-1.762\) by \(M+N_3<1.76,\ F_2,F_4<0,\ -F_2-F_4<.002\) and the nonnegative terms added to \(D_L\) in O. The unbounded band must pass \(R_a\ge\eta>0\) (strictly verified for our data). Use \(g_0=0\) in general, or \(g_0=.5\) when \(\gamma\ge.5\). The coefficient bounds and \(A_s<.00054\) imply
\[
 A_+\ge A_{\min}=\frac{x(5.34)}{1+.046k(.00054/2+.00054^2/4)}.
\]
From \(R_a>0\) and \(0<j\le U_0<1.125\),
\[
 \delta=\beta+U_0/2 < 1+.881\lambda+10^{-7}-g_0 A_{\min}=d_{\max}.
\]
Indeed substitute \(j<J_r-\lambda O\) and use \(C_r/a^2\le C_r/(a(a-2))\) and \((U_0-j)/2\le(1.125)^2\tau e^{1.125\tau}/4<10^{-7}\).
There is an additional saving in the last wing cell, whose upper endpoint is 1. Specifically
\[
 F_2\le\lambda b v^2(U_0-2b v^2)<-.42\lambda
\]
by \(4b(8b-1.125)>.42\). Its cell test therefore gives
\[
 \frac{2R_u}{\lambda^3}\le -D_L+F_2+F_4+1.6\lambda
 =M+N_3+2F_2+1.6\lambda
 \le\delta v-bv^3/3+.76\lambda .
\]
Here the correction of modulus at most 1.6 is evaluated on the real lift and the use of an upper estimate on the cell can only reduce the certified rate. Maximizing the cubic on \(v\ge0\) yields
\[
 R_u\le\frac{\lambda^3}{2}\left(\frac{2d_{\max}^{3/2}}{3\sqrt b}
 +.76\lambda\right)
 <\begin{cases}
 1.09631\cdot10^{-11}&g_0=0,\\
 1.09594\cdot10^{-11}&g_0=.5 .
 \end{cases}
\]
These computations substitute the unrounded upper bound on \(\tau\) for \(0<\tau\le\nu_c\). The comparison on that band requires \(R_u\ge\eta\). They apply to all the stated degrees and do not use the finite-band Mellin gain.

# V. Uniform horizontal bounds

Use the same p, P, K and Q as in Part IV, in particular \(P=4p^2,\ 10^{-7}<p<.000012\). With \(X=|\xi|^2/r_0^2\), Gaussian transformation followed by \(w\mapsto-w-2i\) gives
\[
 \widehat F(\xi)=\int_{\mathbb R}A_F^*(s)e^{m\phi_X(s)}ds,\qquad
 \phi_X(w)=H_0(w)-Xz(w)/k+\tau Q^*(w),\qquad
 \psi_X(y)=\phi_X(-iy).
\]
Indeed \(H_0^*=H_0-\log z\) cancels the Fourier factor. No crossing of a cut is needed. Write \(X_0=1+2K\tau<1.000024\). In this section \(0\le X\le X_0,\ 0\le y\le2,\ w=s-iy\). Let \(D(s,y)=\psi_X(y)-\Re\phi_X(w)\) be the horizontal drop, \(c=\psi_X''(y)/2\), \(d=4p+y\), \(c_p=16p^3/d^3\). The pole contributes exactly \(c_p s^2/(1+(s/d)^2)\) to D.

### Elementary series checks

First take just \(H_0-Xz/k\), with drop \(D_b\), and write \(h=\partial_sD_b\). To specify the numerical estimates reproducibly, in variable \(u=iw\) put
\[
 I(u)=ku/\sin(ku),\qquad T(u)=\tan(ku/2)/(ku/2).
\]
On the top half use
\[
 H_0'\text{ (in u)}=((1-u/2)I(u)-1)/u,\quad z/k=(1-u/2)T(u).
\]
On the bottom half take \(u=2-iw\). Reflection gives instead
\[
 H_0'\text{ (in u)}=-I(u)/2+1/(2-u),\quad z/k=1/(k^2(1-u/2)T(u)).
\]
For both expansions form coefficients \(f_j\) of the base phase to degree 80 by ordinary series division and integration. The constant can be omitted. For \(j\ge1\), \(|f_j|\le100/(1.5)^j\). Indeed on radius 1.5 use \(|\sin(x+it)|^2=\sin^2 x+\sinh^2 t\ge\sin^2\sqrt{x^2+t^2}\) (differentiate in \(x^2\) at fixed radius), and the analogous cosine inequality. Thus the sine denominators at frequencies k and k/2 have modulus above .7 and .9, the cosine at k/2 above .38, numerators at k/2 below 6 and \(|1-u/2|\ge1/4\). For example \(|I|<5/.7\), \(|(1-u/2)T|<1.75\cdot6/(.38\cdot1.17)\), and the reciprocal expression is below \(4\cdot1.18\cdot6/(.9 k^2)\). Use Cauchy on the derivative of H and divide by j. Beyond degree 80 the absolute third Taylor coefficient sum at radius 1.01 is below \(10^{-6}\) by the geometric ratio \((1.01/1.5)82/79\), also sufficient for the second. At radius .11 even the fourth derivative tail is below \(10^{-60}\) by the same geometric comparison.

The replay tests 1 and both endpoints \(X=0,1.000024\) and interpolates by affinity. For \(.04\le y\le2\), on cells of width .01 in the corresponding real u coordinate the base half curvature \(\sum_{j\ge2}\binom j2 f_j u^{j-2}\) lies between .0038 and .202. The absolute cubic remainder coefficient through \(|s|=.001\) is below 1.001, by \(\sum_{j\ge3}\binom j3 |f_j|(u+.001)^{j-3}\) (the logged maximum is below .993 before the tail, so one suffices). For \(y\le.04\) the analogous third and fourth sums are below .081. In this region the base half curvature is below .3, also by the quadratic at zero and the third sum.

For \(0\le s\le.1,y\le.04\) the base derivative satisfies
\[
 h/s\ge .18y+.08s^2-.824p. \tag{2}
\]
For the coefficient test at the upper X endpoint, the terms through degree four are \(2f_2+6f_3 y+f_4(12y^2-4s^2)\). Odd degrees from five cost at most \(.0102y\), by taking two s derivatives and one y derivative on radius .11 and using vanishing at y zero. Even degrees from six cost at most \(.0029(y^2+s^2)\) by two s derivatives. The tested coefficients leave the claimed y and square terms. At X zero the result before the constant debit is bounded below by .1. Interpolate **only the higher coefficients** on \([1,1.000024]\) using the same bounds at 1. For the quadratic term restrict to \(1\le X\le X_0=1+2K\tau\). Only there do we need \(2f_2=2b(1-X)\ge-4bp\). Below 1 interpolate the full estimate from 1 and zero.

### The rest of the rectangle

The harmonic derivative h obeys
\[
 h\ge 1.6\Im(1/(w^2+16))-.00001s\qquad(s\ge0).
\]
On top, writing \(u_s=\tanh(\kappa s)/(\kappa s)\), we have \((1/u_s-X)(-u_s')\) with \(0\le-u_s'\le2bs\) by integrating \(\operatorname{sech}^2\). On the bottom \(A_b=\Re z=2s\coth(\kappa s)/(s^2+4)\le2/\pi\) by \(x\coth x\le1+x^2/3\), which follows by comparing hyperbolic series. Also \(A_b'\ge-2sA_b/(s^2+4)\) since \(s\coth(\kappa s)\) increases. Thus h is at least \((1-8X/\pi^2)s/(s^2+4)>.18s/(s^2+4)\) for positive s. This covers the comparison term there. Both sides vanish at zero and on a distant right side \(h=1/s+O(1/s^2)\) uniformly. Apply the minimum principle.

For \(s\ge.1\) one even has \(h\ge\Im(1/(w^2+16))\). The upper edge derivative is nonnegative there by \(X_0 u_{.1}<1\). On the new left boundary use (2) up to \(y=.04\), then the previous comparison, since
\[
 \Im(1/(w^2+16))=2sy/((s^2+(4+y)^2)(s^2+(4-y)^2)).
\]
The same minimum principle applies. Throughout \(s\le4\) the denominator product is at most 1664.

Restore \(\tau U^*\). Unit-radius Cauchy with the 1900 bound gives \(|U'''|\le11400\). Its real part vanishes on top, so the cost is at most \(5700\tau y s^2\), also incrementally by integrating the derivative estimate \(11400\tau y s\). For \(y\le.04\) the \(\tau g^*\) cost is at most \(.00000056\tau s^2/2\), absorbed by the quadratic term. For \(.04\le y\le1\) it is at most \(.000013\tau s^2/2<10^{-12}s^2\) for nonzero s. For \(y\ge1\) it is at most \(7\lambda^3\) since twice the exterior bound is \(2(2.3)\lambda^3<7\lambda^3\), and for \(|s|\le\lambda\) at most \(4\lambda s^2\). Indeed circles of radius two in the scaled variable about such points have any upper portion inside the continued radius-three disk, and lower portions on the exterior branch. Cauchy with bound 8 suffices. These estimates give
\[
 \begin{array}{ll}
 D\ge s^2(.088y-.412p+.019s^2+c_p/(1+(s/d)^2)),&y\le.04,\ |s|\le.1,\\
 D>10^{-6},&y\le.04,\ .1\le|s|\le4,\\
 D>1.5\cdot10^{-11},&y\ge.04,\ .001\le|s|\le4 .
 \end{array} \tag{3}
\]
The small-y constant uses \(2b+.00000028\tau/10^{-7}<.412\). The bound on the third line uses \(.04\le y\le2\) and the restricted X range above. For the second line, \(w=s-iy\) gives \(w^*=-s-i(2-y)\), so \(|w^*|\ge1.96\). With \(Y=2V\), the exterior circle estimate gives
\[
 |g'(w^*)|\le\frac{3\lambda(2Y)}{(1.96-2Y)^2}
 <\frac{6\lambda(2Y)}{(1.96-2Y)^3}<.00000056 ,
 \qquad |g''(w^*)|\le\frac{6\lambda(2Y)}{(1.96-2Y)^3}.
\]
By evenness \(\partial_s\Re g^*(s-i(2-y))|_{s=0}=0\) and \(\partial_s\Re g^*(s-iy)|_{s=0}=0\). On the latter line integrate the second derivative bound from zero to get \(|\partial_s\Re g^*(s-iy)|\le.00000056|s|\). Hence beyond .1 the derivative of the drop is bounded below by \((2/1664-11400\tau)ys-.00000056\tau s\), including the \(\tau g^*\) derivative debit. The first term is nonnegative. The last costs at most \(.00000028\tau\cdot16\), absorbed in the surplus at .1. For the third use \(((1.6/1664-5700\tau)y-.00000501)s^2\), subtracting \(7\lambda^3\) only for \(y\ge1\). Reflection supplies negative s.

## Quantified saddle and endpoint limits

The following estimates detail the small interval left by (3). All curvatures c are below one. In fact the base contributes at most .3, the pole at most .25, the g term at most \(4\lambda\) or the smaller exterior debit, and the regular perturbation besides the pole and g costs less than .001 by unit Cauchy.

For \(y\le.04\), let \(c_-=c_p+.087y-.412p\le c\). The replay covers \([0,p/10]\) and successive cells with right endpoint 1.02 times their left endpoint through .04. It verifies
\[
 c_->6\cdot10^{-6},\quad c_p\le1.02c_-,\quad
 m c_-\min(d,.001)^2>60,\quad
 m c_-^3>49(.09+c_p/d)^2. \tag{4}
\]
On \(|s|\le l=\min(d,.001)\), after the quadratic approximation the real error is at most
\((.09+c_p/(d^2+s^2))s^4\), and after the linear term the imaginary error is at most \((.09+c_p/d)|s|^3\). This follows from the base sums, real symmetry on the axis, exact division for the pole and Cauchy on radius .5 for the rest (even \(1900\tau\cdot16/(1-.002)<.002\), with g on the exterior). Thus \(D\ge.4cs^2\) there since \(.09\cdot10^{-6}/c<.015\) and the pole costs at most \(.51c\) per square.

Still assuming \(y\le.04\), for \(l\le |s|\le.1\) and \(y\ge6p\) the regular part of the first line of (3) supplies at least \(.019y s^2\). For \(|s|\ge d\) the pole pays at least \(c_pd^2/2\), and the regular part pays at least \((.087y-.412p)d^2\ge0\). Thus the full drop is at least \(.5c_-d^2\), giving exponent above \(\log(10^8\sqrt m)\) by the extra test on the minimum of \(mc_-d^2\) over the same cells. For \(.001\le|s|<d\), use \(y\ge.001-4p\) to get drop above \(1.5\cdot10^{-11}\). For \(y<6p\) and \(d\le |s|\le4d\), we have \(d\le10p\). The pole pays at least \(c_pd^2/2=8p^3/d\ge.8p^2\) versus a debit at most \(16(.412)p d^2\le1600(.412)p^3\), leaving more than \(.3p^2\) since \(p<.000012\). Beyond \(4d\), divide by \(p^2\), use \(y/p\in[L,H]\) for \([0,1],[1,3],[3,6]\), and complete the quadratic in \(s^2/p\). The result is at least
\[
 \frac{256}{17(4+H)}-\frac{(.412-.088L)^2}{4(.019)}>.3.
\]
For \(y\ge.04\) the axis half curvature is at least \(.0038-4\lambda>.00278\) (the base cell check has over .00005 additional margin at the minimum, the regular U cost on the axis is below \(4\tau\) by unit circles using the unit disk estimate for U centered on the imaginary axis). For \(|s|\le l=\lambda/2\) the complex remainder is below \(4|s|^3\). The base costs one, the g term at most \(8/(2^3(1-1/4))\) by radius \(2\lambda\), the pole at most \(16p^3/.04^4\) by exact division, and the regular perturbation at most \(1900\tau/(1-.001)\). Hence \(D\ge.4cs^2\), \(mc^3>256\cdot4^2\), and \(mc l^2>100\). Through .001 the drop is at least \(.001s^2\) by the base half curvature above .00385 after the regular perturbation (including the series tail), cubic cost at most .001 per square, the pole sign and the cost \(7\lambda s^2\) or less for g. This last bound uses \(7\lambda^3\) only when \(|s|\ge\lambda\).

Now \(\psi_X''>0\). The endpoint derivatives are \((X-X_0)/2\) and \(2X/\pi^2\), from the two jets and the strip identities. Thus the minimum \(y_X\in[0,2]\) is stationary and unique. Shift the section \([-4,4]\) down by \(iy_X\). At \(X=0\) take interior limits by bounded convergence, using the continued central branch and bounded traces at its tips. There are no long cuts in this rectangle. The joins have \(\Re H_0\le-\log2+2\sqrt5 k/\sinh(4k)<-.66\), by vertical integration of \(H_0'+1/w\). The perturbation has modulus below .001 by the 760 bound and \(C_r/(a-2)=P/\tau<1\). The omitted tails have \(\Re H_0\le\log(2/|s|)\) and nonpositive perturbation. Since \(\psi_X(y_X)\ge\psi_{X_0}(0)=\log k-J\tau-X_0>-.55\), these discarded pieces cost at most \(20e^{-.1m}\) relative to the stationary exponential before the amplitude bound, integrating the power tail.

### The effect of the amplitude

Write \(a_X=A_F(-i(2-y_X))\), \(a_b=A_F(-2i)\). For \(w=s-ih,\ 0\le h\le2\) on the exterior side write \(\xi=\rho'e^{-i\theta},\ t=\rho'-1/\rho'\ge0\). Then \(h/V=t\sin\theta\). Put \(A_1=(1-D^2)^2\), where \(D=(1-i\xi)/(1+i\xi)\) in this calculation. Directly
\[
 |A_1(w)|=\left(\frac4{\sqrt{4+t^2}+2\sin\theta}\right)^2,\quad
 A_1(-ih)=\left(\frac4{\sqrt{4+(h/V)^2}+2}\right)^2.
\]
Therefore \(|A_1(s-ih)|\le4A_1(-ih)\). At \(h=2\) even the factor one suffices, since \(\sqrt{4+t^2}+2h/(Vt)\) increases from \(t=h/V\) for \(h/V\ge3\). On the axis \(D\in[-1,0]\) with magnitude increasing in h. Thus \(a_X\ge a_b>5\cdot10^{-7}\) and \(a_b<1.35\cdot10^{-6}\), using \(.00054<V<.00058\). Division by \(1+.999D^2\) costs at most 2000 in relative bounds. The global bound is \(|A_F|\le4000\), the relative bound 8000. At \(h=2\) the denominator has modulus above .995 by the next calculation, so the lower-edge relative bound is 3.

The logarithmic derivative is
\[
 \frac{2D+.999D(1-D^2)/(1+.999D^2)}{V(\xi-\xi^{-1})}.
\]
For \(h\ge1.96\) or \(|s|\le .14V\), \(|\Im D|\le .07\). Indeed \(|\Im D|=2|\Re\xi|/|1+i\xi|^2\), so one uses \(2/\rho'\le2V/h\) in the first case and \(|\cos\theta|\le.07\) in the second. Thus the denominator of the rational term has modulus above .995. The other denominator has modulus \(|\sqrt{w^2-4V^2}|\), at least \(h\) or \(\sqrt{3.98}V\) respectively. The derivative is bounded by 2.1 or \(2.04/V\), including limits at the center.

Use \(u=\sqrt{mc}\,s\) at the saddle. The local interval contains \(|u|\le6\). There the log amplitude changes by at most \(.275|u|/6\), using \(c>6\cdot10^{-6}\) when \(y_X\le.04\) and \(c>.00278\) otherwise. In the latter case \(6/\sqrt{mc}<.14V\). In particular the amplitude ratio has modulus below 1.32. Write \(y=y_X\) and define
\[
 E=m(\phi_X(s-iy)-\psi_X(y))+u^2,\qquad
 \Delta\log A=\log\!\left(A_F^*(s-iy)/a_X\right)
\]
with the logarithm continued from zero at \(s=0\).

For \(y\le.04\), the pole has denominator \(d+is\). After subtracting its Taylor polynomial through degree two, its contribution to \(E\) is
\[
 \frac{m c_p s^4}{d^2+s^2}+i\frac{m c_p d s^3}{d^2+s^2}.
\]
Its real quartic term is nonnegative and helps the lower bound. Only the regular part can lower the real exponent. By (4), \(c\ge c_-\) and \(|s|\le.001\), so
\[
 \Re E\ge-.09m|s|^4\ge-.001\,|u|^3/7,\qquad
 |\Im E|\le m(.09+c_p/d)|s|^3\le |u|^3/7 .
\]
For \(y\ge.04\) the full complex error satisfies
\(|E|\le4|u|^3/\sqrt{mc^3}\le |u|^3/7\).

For this estimate let \(b=.275|u|/6+|u|^3/7\), and use \(a=.275|u|/6+.001|u|^3/7\) for \(y\le.04\) and \(a=b\) otherwise. Then \(\Re(\Delta\log A+E)\ge-a\) and \(|\Im(\Delta\log A+E)|\le b\). At \(|u|=1\) both \(a,b<.19\), and at \(|u|=1.8\) we have \(b<1<\pi/2\). These bounds increase with \(|u|\), so throughout \(|u|\le1.8\) the cosine estimate gives
\[
 \Re\!\left(e^{\Delta\log A+E}\right)\ge e^{-a}(1-b^2/2)>0 .
\]

Normalize the integral by \(a_X e^{m\psi_X(y_X)}/\sqrt{mc}\). Write \(L(t)=e^{-.4t^2}/(.4t)\) for the two-sided Gaussian tail bound. Keep positivity on \(|u|\le1.8\) and integrate \(1-u^2\) on \([-1,1]\). The remainder within the local interval costs at most \(1.32 L(1.8)+8000L(6)\). All more distant pieces together cost below .001 in these units. Indeed (3), the \(.3p^2\) bound (the replay checks \(mp^2>188\) and the logarithmic comparison directly) and the \(.5c_-d^2\) bound each give exponent exceeding \(\log(10^8\sqrt m)\), as does \(.001m(\lambda/2)^2\), which starts above 36. Use length at most \(8\sqrt m\) and amplitude ratio at most 8000. For joins and omitted tails use \(20e^{-.1m}\) before the amplitude and \(.1m>\log(10^{16}\sqrt m)\). Consequently
\[
 \begin{split}
 &(4/3)e^{-.19}(1-.19^2/2)-1.32L(1.8)-8000L(6)-.01>.1,\\
 &\widehat F(r_0\sqrt X)\ge .1\,a_b m^{-1/2} e^{m\psi_X(y_X)}
 \qquad(0\le X\le X_0).
 \end{split}\tag{5}
\]
Here \(c<1\) was used.

At zero \(a_X=1,\ \psi_0(2)=0\). The base c is \(1/8\) by the bottom formula. The full c lies in \((.12,.126)\) since the deviation is below \(4\lambda+.00001<.001\) by the axis estimates, including \(16p^3/(2+4p)^3\) for the pole. For \(|u|\le5\) the cubic cost is below .009 and for \(|u|\le3\) below .0017 by \(4|u|^3/\sqrt{mc^3}\). On the central branch \(|s|<.018V\), \(\rho'=1\) and \(|D|=|s|/(2V+\sqrt{4V^2-s^2})<.008\). Thus \(|\log A_F|<.0002\) by the logarithmic series. Retain positivity through five and the Gaussian integral through three, bounding the two tails there by \(e^{-9}/3\). This gives
\[
 \sqrt m\,\widehat F(0)\ge
 \frac{(\sqrt\pi-e^{-9}/3)e^{-.0019}(1-.0019^2/2)-1.32L(5)-8000L(6)-.001}{\sqrt{.126}}>4.97.
 \tag{6}
\]

## The window and absolute tail

Let \(g_0(x)=\log x-x+1\),
\(U_F(X)=(2eX/\pi)^m\widehat F(r_0\sqrt X)\) and \(L_0=g_0(X_0)-J\tau\).
For \(X=X_0-h,\ .32p\le h\le.4p\), we have \(X>1\). On \(0\le y\le2p\), (4) gives \(\psi_X''>.14\) since \(c_p\ge16/216\). The initial slope is \(-h/2\), so it becomes positive by \(2p\) and minimizing the tangent quadratic gives \(\psi_X(y_X)\ge\psi_X(0)-h^2/(8\cdot.14)\). Since \(K\tau>.65p\) implies \(1-1/X_0>1.29p\) and \(g_0^{\prime\prime}(X)=-1/X^2\ge-1\) on this interval,
\[
 \log(2eX/\pi)+\psi_X(y_X)
 \ge L_0+1.29ph-h^2/2-h^2/(8\cdot.14)>L_0+.18p^2.
\]
Take \(w_0=.18\) in general. On bands where the interval check gives \(K\tau>.95p\), take \(w_0=.36\). Indeed \(1-1/X_0=2K\tau/(1+2K\tau)>1.89p\) there since \(K\tau<p<.000012\), and
\[
 .32\cdot1.89-.4^2/2-.4^2/(8\cdot.14)>.36.
\]
In either case the window integral against \(dX/\sqrt X\) is at least \(.001a_b p e^{m(L_0+w_0p^2)}/\sqrt m\) by (5).

For \(X\ge X_0\) the real line estimate, with amplitude at most \(3a_b\), for \(U_F\) uses exponent per m bounded by
\[
 g_0(Xu_s)-J\tau- P s^2/((4p)^2+s^2).
\]
For \(|s|\le8p\), the tangent at \(X_0\) bounds the excess of the first term over \(g_0(X_0)\) by \((X_0-1)(1-u_s)\le2pb s^2\). The pole pays this with coefficient at least \(1/20\). Beyond \(8p\) its cost is at least \(.8P>2p^2\ge-g_0(X_0)\). Thus this expression is at most \(L_0\). For integrability use only \(m-1\) copies of this estimate and retain the leftover negative quadratic \(-m(\alpha-.00000028)\tau s^2\) from the lower edge. The last copy contributes at most \(\exp(g_0(Xu_s))\) after dropping its pole and J. The X integral of this factor over the whole positive axis against \(dX/\sqrt X\) equals \(e\Gamma(3/2)/\sqrt{u_s}\). We have \(1/u_s\le1+\kappa|s|\) by \(e^{2x}\ge1+2x\), and \(m(\alpha-.00000028)\tau>.015\). Integrate in s using \(1/\sqrt{u_s}\le1+\kappa|s|\). Since \(e^{-L_0}<2\) and \(2e\Gamma(3/2)(\sqrt{\pi/.015}+\kappa/.015)<400\), this gives absolute tail below \(1600a_b e^{mL_0}\). The replay checks
\[
 w_0 m p^2>\log(1600\sqrt m/(.001p)).
\]
It follows by \(t=r_0\sqrt X\) that \(\int_0^r t^n\widehat F(t)dt\ge0\) for every r. Below the end of the positive interval use (5) directly, and above it retain the full window.

## Final comparison

Average \(q^n\int F(qe^h x)dT(x)\) against \(e^{-h}dh\) on the positive half-line. Fourier scaling gives the multiplier
\(\int_0^1 u^n\widehat F(u\xi/q)du\) against \(\Gamma\). It is nonnegative by the preceding integral and has value \(\widehat F(0)/(n+1)\) at zero. With absolute values the multiplier is \(O_{n,F,q}((1+|\xi|)^{-n-1})\) by Schwartz decay, integrable by the unit cube bound and the \(O_n((1+l)^{n-1})\) cubes meeting a shell of radius l and width one. This justifies Fubini at each fixed n.

Use (1a), (6), \(1/\rho\le c_n^n\Gamma(\{0\})\), and (10) of Part IV. The upper term retains the integral of \(e^{-(n+1)h}\), cancelling the denominator at zero. Thus
\[
 \frac{W_n}{\Delta_{\rm LP,n}}\le
 \frac{.881\,V n}{4.97\sqrt2}\,\mathcal L(n)e^{-nR_u}
 +.000004 n^{3/2}e^{-nR_a-2.70m^{1/3}}
 +17000n^2 e^{-nR_s}. \tag{7}
\]
For the last two coefficients use \(.000026\) and \(128000(2+.881\sqrt n)<115000\sqrt n\), respectively, before multiplying by \((n+1)\sqrt m/4.97\). We have used \(I_n/r_0^n\ge1\) in the slit term.


### Closed bands of dimensions

For each parameter pair in the ordered list ROWS in replay.py the replay checks the supplied integer N by testing
\[
 (R_u-\eta)N>\log\frac{.881\, V N\mathcal L(N)}{.9999\cdot4.97\sqrt2},
 \qquad (R_s-\eta)N>\log(10^9 N^2).
\]
It also checks \((R_u-\eta)N>1,\ (R_s-\eta)N>2\). Therefore the inequalities persist for all larger n by the monotonicity of \(\mathcal L\) and the derivatives of the log terms. These tests certify sufficient cutoffs. We make no minimality claim.

All bands have \(n\ge4.95\cdot10^{12}\). Thus the atom term in (7) uses the coefficient \(G=2.70\) of (1a). The first band runs to infinity. Each subsequent band runs to the previous N, denoted H, inclusive. On the first band \(R_a\ge\eta\) suffices and the replay checks \(R_a>\eta\), and on every band it checks
\[
 \mathcal M(n)=G(n/2)^{1/3}-(\eta-R_a)n-\tfrac32\log n>0
\]
at N and at H when finite. It checks \(G^3 n/2>((\eta-R_a)n+\tfrac32\log n)^3\) by outward intervals, starting from the same exact rational `GAIN` used to form the Airy center \(G+.20=2.9\). Cubing preserves the inequality even for negative right sides. On the infinite band \(\mathcal M\) increases since \(G(n/2)^{1/3}>9\). On a finite band the minimum is at an endpoint since
\(n^2\mathcal M''(n)=3/2-(2/9)G(n/2)^{1/3}<0\).
Consequently even negative atom rates are permitted on suitable finite bands.

The three terms in (7) use at most \(.9999+.000004+.000017<1\) of the target. For fixed parameters the local saddle comparisons and the window test improve with m, using decrease of \(\log(Cm^b)/m\) once the logarithm exceeds b. The Newton error improves after division of its log by n.  The common lower restriction is \(n\ge4.95\cdot10^{12}\), so (1a) applies. Each row of ROWS contains the target, \(10^{11}j\), \(10^9w_P\) and N in that order. The verifier checks strict decrease of N, nonincrease of targets, the shared endpoints including the junction with the unbounded band, and the telescoping sum of endpoint differences. Thus each target holds from its last N through every larger integer.



# VI. Conditional transport

For the three sites X,Z,V alone use the energy \(Q_3=|X-Z|^2+|V-(X+Z)/2|^2\).
We first prove
\[
 \int e^{-\pi Q_3}d\sigma^3\le C^mM^2N,\qquad C<1.194876. \tag{3}
\]
Fix V as origin. Write \(q=.92551654,t=.07448346,b=.952465346476,s=1-q/4\) locally.
Remove weights \(G_{q/2}(X)G_{q/2}(Z)\) into the measure. The kernel left is
\(G_s(X-Z)G_t((X+Z)/2)\).
In Fourier coordinates with opposite signs on the two variables, divide by the geometric mean of the multipliers of \(G_b\) at \(\xi,\eta\). The result is
\[
 (b/(st))^m G_A(\xi-\eta)G_B(\xi+\eta),\qquad
 A=1/t-1/(4b),\quad B=(1/s-1/b)/4 .
\]
Both A and B are positive. Against the positive function \(G_{2\sqrt{AB}}\) the integral operator multiplies this function by
\((b/(st(\sqrt A+\sqrt B)^2))^m\), by completing the square. This is its exact norm by the weighted Schur test (apply twice-product AM–GM with ratios of this function, then use the eigenfunction for equality). This controls every mode, including signed inputs. Integrating against the weighted measure is valid since its bounded transform times the square root of the multiplier is in \(L^2\).
Restoring the weights and integrating in V now gives (1) at \(f=q\), by Part II, since \(b>h_{24}(q)\). Hence
\[
 C=\frac{b}{qst(\sqrt A+\sqrt B)^2}.
\]
The example with equal masses at two points with \(G_1(X-Z)=1/4\) still gives \((1+1/4+2(1/4)^{5/4})/(1+1/4)^2>1\) for the isolated factor. One cannot simply set C equal to one.

For clarity take a joint law on a finite alphabet of sites in Euclidean space, with marginals \(p_i\). Write \(\mathrm{TC}=\sum_i H(p_i)-H(\text{joint})\) using Shannon entropy in nats. Put \(C_{ij}=\min_\gamma\{D_{\rm KL}(\gamma\Vert p_i\otimes p_j)+\pi\mathbb E_\gamma|x-y|^2\}\) over couplings, \(h_i=\min_j C_{ji}\), including self couplings. Write \(C(p)\) for the self cost and \(I\) for mutual information. These local letters are unrelated to the precision function or the numerical constant of (3).
 On the triple alone define \(h'_i\) with the minimum over that triple. Then
\[
 \sum h'_i-\max h'_i-\mathrm{TC}_3-\pi\mathbb E Q_3\le m\log C.
\]
Indeed for rational laws take length k marginal type classes with mass \(e^{k h'_i}\) uniform on each. For any fixed word of type \(p_i\) and prescribed joint type \(\gamma\), the number of completions is the product of the multinomial coefficients for positions with each fixed letter. Dividing by the class size for \(p_j\) gives \(\exp(-kD_{\rm KL}(\gamma\Vert p_i\otimes p_j)+O(\log k))\) by factorial bounds. There are at most polynomially many types. This gives row exponent at most \(h'_j-C_{ij}\le0\), total mass exponent \(\max h'_i\), and keeping the given triple type on the left of (3) gives exponent \(\sum h'_i-\mathrm{TC}_3-\pi\mathbb E Q_3\). Polynomial factors vanish after logs divided by k along denominator multiples. Use continuity on finite alphabets. The objective of each coupling problem is continuous in entropy form. Subsequential limits are feasible, and any fixed coupling can be approximated by coupling each coordinate to its perturbed marginal with mismatch probability tending to zero. The sum minus maximum is coordinatewise nondecreasing, so restoring Y costs at most \(h_Y\) in addition. Total correlation increases by \(I(Y;X,Z,V)\).

Set \(S=(X,Z),\ M_0=(X+Z)/2\). Conditional self coupling gives
\(h_Y\le I(Y;S)+\mathbb E C(p_{Y|S})\), by adjoining S to one of the copies. At each conditioning value we use the following estimate
\[
 C(p)-\pi a\mathbb E|Y-M_0|^2\le\log R_a,
 \quad R_a=\sup_{z\ge0,z\ne0}(z^T G_{a/2}(\cdot-M_0))^2/E_1(z).
\]
Indeed the self optimum has entries \(u_iG_1(y_i-y_j)u_j\) by entropy minimization. On the positive marginal support, mixing with the independent coupling rules out zeros by the infinite negative derivative. Lagrange multipliers and symmetry give the factors. Hence \(E_1(u)=1\), \(C(p)=2\sum p_i\log(u_i/p_i)\), and Jensen against p proves the formula. The preceding conditional inequality uses two conditionally coupled copies, bounding their information by the information after adjoining the conditioning variable to the second copy. If the conditional support has size at most \(K^m\), Hölder with \(p_0=.21371696,\theta=a/(2p_0)\le1\) gives
\[
 R_a\le[K^{1-\theta}(p_0(2-p_0))^{-\theta}]^m.
\]
Indeed \((\sum z)^2\le K^m E_1(z)\) by the diagonal and \((\sum zG_{p_0})^2\le[p_0(2-p_0)]^{-m}E_1(z)\) by Fourier Cauchy–Schwarz. Interpolate the two sums. For \(K=6.31749292896\) the logarithm of \(a C K^{1-\theta}(p_0(2-p_0))^{-\theta}\) is increasing through \(0<a\le.2\) and negative at .2. The log slack exceeds \(3\cdot10^{-13}\) using the displayed exact formula for C in (3). Since \(c/4\ge1\), this proves the transport inequality below for **conditional Y support at most \(6.31749292896^{D/2}\)**, including 4003 in dimension nine, with V unrestricted. The support hypothesis means each law of Y given a positive-probability value of the pair \(X,Z\) satisfies the stated count. In full, the conclusion for \(a=\ell,\ b=1,\ c=1/a-1,\ 2.4\le d\le2.586\) is
\[
 \sum_i h_i-\max_i h_i-{\rm TC}
 -\pi\mathbb E\left(\tfrac c4|X-Z|^2+a|Y-M_0|^2+|V-M_0|^2\right)
 \le -m\log a .
\]
The support restriction enters only through the self cost of Y. This argument leaves the unrestricted case open.

### Finite conditional supports

For dimensions 2 through 10 respectively the sufficient counts are **9, 26, 76, 208, 570, 1531, 4086, 10820, 28439**. Take degree \(l=5\) in dimensions two and three, and \(l=7\) in dimensions four through ten. The coefficients used here are rational inputs. The argument needs only their verified properties. To detail the verification, rescale coordinates by \(\sqrt\pi\) and translate the conditional center to zero. For each row of PROFILES in the replay, skip the dimension and starting count, then take \(b,t,p_0,\ldots,p_l,h_0,\ldots,h_l,j\), adding \(-.000015\) to \(p_1\) only in dimensions 2 and 3, and adding \(+.000003\) to j in those two dimensions and \(+.0000002\) in the others. With factorial denominators form polynomials P and H from the p and h lists. For \(s=|x|^2\) the replay establishes
\[
 F=e^{-bs}P(bs)\le e^{-s},\qquad
 \Lambda=e^{-ts}H(ts)\ge(5a)^{m/2}e^{-as/2}-j .
\]
For the transform with character \(e^{2ix\cdot\xi}\), F transforms to \((\pi/b)^m e^{-y}T(y)\), \(y=|\xi|^2/b\), with \(T=\sum p_iL_i^{m-1}\) and \(L_i^{m-1}(y)=\sum_{j=0}^i\binom{m+i-1}{i-j}(-y)^j/j!\), by expanding the Gaussian of precision \(b(1-z)\) in z. Define U analogously. The test proves \(T>10^{-6}\). Thus on nonnegative vectors the original energy dominates the F energy plus \((1-p_0)\|z\|_2^2\). Fourier Cauchy–Schwarz, ordinary Cauchy–Schwarz for the j term and their two-dimensional combination yield for support size J
\[
 (5a)^mR_a\le
 \frac{2(b^2/(t^2A))^m}{\Gamma(m)}
 \int_0^\infty r^{D-1}e^{-r^2}\frac{U(br^2/(tA))^2}{T(r^2/A)}dr
 +\frac{Jj^2}{1-p_0}< (5/C)^m,\qquad A=2b/t-1.
\]
This is the required \(a^mR_a C^m<1\).


The tests of F, the envelope for \(\Lambda\), and T use recursive midpoint intervals and first derivative bounds through polynomial argument 45, squared radius 100 and transform argument 100 respectively. In the envelope the maximizing a is \(m/s\) clipped to \([.186,.2]\), with .2 at zero. Both switches have matching derivatives. The shifted coefficients for P beyond 45 are negative and those for T beyond 100 positive. For \(s\ge100\), the replay checks
\[
 e^{-.093\cdot100}+e^{-100t}\sum_{i=0}^l |h_i|(100t)^i/i!<j .
\]
Each term decreases since \(100t>l\). The interval covers the full range by \(\ell(2.586)>.186,\ell(2.4)=.2\).

For the norm integral use the midpoint times cell length, adding the interval second derivative times the cubed half-width divided by three. On \([12,\infty)\) multiply \(10^6\) times the squared sum of absolute coefficients of \(U(by/(tA))\) in y by \(r^{D-1+4l}e^{-r^2}\). Its logarithmic derivative is bounded above by \((D-1+4l)/12-24<0\), giving an elementary tail integral. Increase J by the floor of the lower endpoint of the remaining allowance divided by \(j^2/(1-p_0)\), and recheck the strict inequality at the enlarged J. All these counts are sufficient. None is asserted maximal.

# VII. Numerical verification

All parameters are rationals or explicitly enclosed constants. In replay.py the class I stores integer endpoints in units of \(2^{-192}\). All endpoint products, quotients and powers round outwards, with zero included when needed for even powers. Square roots use integer square root. Machin's identity for \(\pi\) follows by the tangent addition formulas with the angles in the first quadrant. The alternating arctangent sums through degree 89 have error at most one grid step at the two arguments. For exponentials, scale by powers of two to magnitude at most 1/8, sum through degree 32 with one grid step on each side, then square. The remainder bound is \(2/(8^{33}33!)\). For logs reduce by powers of two to \([1,2)\), then take twice the odd series of atanh through degree 127 at \((x-1)/(x+1)\). The series tail before doubling is at most \(2(.333334)^{129}/129\). The verifier reads its own Python syntax tree, disallows floating point and complex literals, and executes a version with checked divisions and powers. True division of two integers is rejected, as are negative integer powers. Rational decimal strings are parsed with Fraction. Code that uses a floating point quotient could thus fail even on an exploratory branch. The numerical tests require no external inputs, libraries or random choices. All displayed rate floors in the receipt are lower endpoint floors in units of \(10^{-20}\).

The script checks the exact starting coordinate, the enclosures used in the proof and all 38 junctions. It validates strict positive slack for the infinite atom term, and checks the two finite atom endpoints even when the atom rate is negative. The 41 adversarial checks include changed signs, rates, data and endpoints. Each altered input must trigger an assertion in the indicated test. Digit changes in two coefficient tables are checked against SHA-256 digests, and count changes are tested against the recomputed integer bounds. The verifier checks numerical inequalities in this argument. The analytic steps above supply the reduction from the theorem to those inequalities.
