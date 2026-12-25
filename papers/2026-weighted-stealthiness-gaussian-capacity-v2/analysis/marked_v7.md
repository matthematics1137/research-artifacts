# Marked squares with polynomial radial profiles

For $d\in\{3,4,5,6,7,43,44,45,46,47,48,49,50,51,52,53,54\}$ the coefficients in this package prove $W_d<U_d<L_d\le\Delta_{\rm LP,d}$. [Summary](summary.md) gives the numbers. This section proves the first inequality. [Verification](verification.md) specifies how to check the hypotheses on continuous domains, and [the LP argument](lp.md) proves the last inequality independently.

## Normalization and ordered integrals

Use the Fourier phase $-2\pi i x\cdot\xi$. Write $v_d$ for unit ball volume and $V=v_d/2^d$. Consider a stationary positive marked point process on $\mathbb R^d$, aggregating coincident sites before counting. Assume locally finite support with intensity $0<\rho<\infty$, mass intensity $0<I<\infty$, and finite second moments of mass on compact sets. Assume zero centered diffraction throughout the open ball of radius $R_{\rm gap}>0$, including frequency zero. Thus the uncentered spectrum in that ball is $I^2\delta_0$. Spectral mass on the boundary is allowed.

Scale positions by $R_{\rm gap}$ and marks by $V R_{\rm gap}^d/I$. Denote the new marks by $w_x$. The new gap is one, site intensity is $\lambda=\rho/R_{\rm gap}^d$, and mass intensity is $V$. The score and the site and mass Palm expectations satisfy
$$
 W=V/\lambda=v_d(R_{\rm gap}/2)^d/\rho=\mathbb E^0 w_0,\qquad
 \mathbb E^*X=\mathbb E^0(w_0X)/W
$$
by Campbell's formula. Take $W_d$ to be the supremum of the scores. Infinite site intensity, if allowed with score zero, cannot raise the bound. The proof needs no isotropy, common mark, separation, ergodicity or attainment.

In coordinates based at the root set
$$
 \Gamma=\mathbb E^*\sum_x w_x\delta_x,\qquad a_*=\Gamma\{0\}=\mathbb E^*w_0 .
$$
Campbell's formula identifies the autocorrelation per volume as $V\Gamma$. Covariance positivity and the gap give $\widehat\Gamma=V\delta_0+\Sigma$ with $\Sigma\ge0$ supported on $|\xi|\ge1$.

Write $\mathcal D,\mathcal T$ for integration of translation-invariant tests on ordered pairs and triples of distinct sites. Weight by the product of the marks, per volume, divided by $V$. Equivalently, take the mass Palm expectation with one factor of the mark per other site. Permutations preserve each integral. For nonnegative tests restrict the original root to a half-open unit cube, partition the new root by integer translates of this cube, translate back by stationarity and sum. Extend by absolute integrability to signed tests.

For a real radial Schwartz function $F$ satisfying $F(\xi)\le0$ for $|\xi|\ge1$, set $H=\widehat F$. Evenness and the spectral identity give
$$
 a_* H(0)+\mathcal D[H]=VF(0)+\Sigma[F]\le VF(0). \tag{1}
$$

## Sampling at arbitrary centers

Let $\nu$ be uniform probability on the ball of radius $1/2$, let $K(t)=\widehat\nu(t)$ in radial notation, and put
$$
 J(y)=K(\sqrt y)^2={}_0F_1(1+d/2;-\pi^2y/4)^2 .
$$
The series follows by integrating the powers of one coordinate. Almost surely, for every $f\in L^2(\nu)$ and every center $z$ simultaneously,
$$
 \sum_x w_x|\widehat{f\nu}(x-z)|^2=\int |f|^2\,d\nu,\qquad
 \sum_x w_xJ(\beta^2|x-z|^2)=\beta^{-d}\quad(0<\beta\le1). \tag{2}
$$
For smooth data compactly supported in the interior, the Fourier support of the squared transform lies strictly inside the gap, so the corresponding mass statistic has zero variance. Its expectation is the right side by Plancherel and the intensity $V$. Take one full event on a countable dense rational complex linear family at $z=0$. The weighted evaluation map extends isometrically to the completed space. Each coordinate agrees with Fourier evaluation by Cauchy–Schwarz and positivity of its mark. Modulation now gives every center on this event. Smaller-ball indicators divided by their volume fraction give the second identity, including $\beta=1$. The simultaneous property is translation invariant and passes to both Palm laws by Campbell's formula.

Taking $z$ at a site and $\beta=1$ gives $0<w_x\le1$. Since $J\ge1/2$ near zero, the mass of all translates of a fixed small ball is bounded by two. Finite coverings imply polynomial growth. This controls compact products of local mass and Schwartz pair sums.

### Charging mark deviations

Use a nonnegative Borel radial kernel $\mathcal B$ with $\sum_x w_x\mathcal B(|x-z|)\le1$ and **separately require** $\kappa=\mathcal B(0)<1$. Convex sums of $\beta^d J(\beta^2 t^2)$ with total coefficient at most one give the sum bound, as do sums of squared transforms in (2) with total squared norm at most one, allowing rotational averaging by Tonelli. These examples still need the strict origin test. A constant unit function on the full ball gives $\kappa=1$ and fails it.

Here use the norm-one multiple of $1_{|\xi|\le\alpha/2}+\tau$ on the half ball. With $\omega=\alpha^d$, $0<\alpha<1$ and $\tau\ge0$,
$$
 \mathcal B(t)=\frac{[\omega K(\alpha t)+\tau K(t)]^2}{N_\alpha},
 \qquad N_\alpha=\omega(1+2\tau)+\tau^2 .
$$
Indeed $N_\alpha-(\omega+\tau)^2=\omega(1-\omega)>0$. With $w$ the second mark and $t$ the distance, reversal gives for nonnegative Borel $\phi$
$$
 \mathcal D\left[\mathcal B(t)\frac{\phi(w)}{1-\kappa w}\right]\le\mathbb E^*\phi(w_0).
$$
Removing the root from the sum leaves at most $1-\kappa w_0$, with equality for this taper. In particular, for $0<u\le1$,
$$
 Q_u=\mathbb E^*[(w_0-u)^2/w_0]=a_*-2u+u^2/W
$$
is finite since $\mathbb E^*(1/w_0)=1/W$.

## A test oriented by a pair

For a pair at distance $t>0$ choose transverse and axial frequency scales $\beta_\perp,\beta_\parallel\in(0,1]$ measurably from a finite menu depending on $t$. Let $A$ be the symmetric map with these eigenvalues perpendicular and parallel to the pair axis. Its image of the half ball is contained in the half ball. The normalized indicator of this image in (2) has squared transform $\det(A)J(|Ax|^2)$. Simultaneous sampling permits the pair-dependent orientation.

For a third site at distances $r,s$ from the endpoints define
$$
 z_t=\frac{r^2+s^2-t^2}{2rs},\qquad
 Y_t=\beta_\perp^2\left(\frac{r^2+s^2}{2}-\frac{t^2}{4}\right)
      +(\beta_\parallel^2-\beta_\perp^2)\frac{(r^2-s^2)^2}{4t^2}.
$$
Here $z_t$ is the cosine at the third vertex. The two squared distances in $Y_t$ are the squared distance to the midpoint and its squared axial projection. Consequently summing $w_xJ(Y_t)$ over all sites, including both endpoints, gives
$$
 A_t=(\beta_\perp^{d-1}\beta_\parallel)^{-1},\qquad
 J_t=J(\beta_\parallel^2 t^2/4)
$$
where $J_t$ is the value at either endpoint before weighting. Only $Y_t$ is used at the endpoints. These expressions include aligned triples.

## Sufficient inequalities

For each degree $0\le\ell\le m$ let $f_\ell$ be a bounded compactly supported Borel radial vector profile in a finite-dimensional real inner product space. Use the normalized zonal polynomials $P_{\ell,d}$ with $P_{\ell,d}(1)=1$. Define
$$
 \mathcal K_t=\sum_{\ell=0}^m\langle f_\ell(r),f_\ell(s)\rangle P_{\ell,d}(z_t),
 \qquad D_f(t)=\sum_{\ell=0}^m\|f_\ell(t)\|^2 .
$$
Let $L(w)$ be a bounded Borel center in the degree-zero space. Put
$$
 R_0=\|L(u)\|^2,\quad M=H(0)-2D_1,\quad
 s_0=u(H(0)-R_0)-VF(0).
$$
Require $M>0$ and $uM+s_0>0$. Choose $D_1$ and a bounded Borel $E(w)\ge0$ satisfying, for every $0<w\le1$,
$$
 u(\|L(w)\|^2-R_0)-2D_1(w-u)
 \le (M-E(w))(w-u)^2/w. \tag{3}
$$
This requirement applies to nonlinear choices as well. Let $\mu(t)$ be a bounded, compactly supported, nonnegative Borel multiplier. Require the cyclic inequality
$$
 \sum_{\rm cyc}\left[\mu(t)J(Y_t)-\mathcal K_t\right]\ge0 \tag{4}
$$
on every positive triple of lengths satisfying the weak triangle inequalities, with scales chosen anew for each opposite side. For all $t>0$ and $0<w\le1$ require
$$
 H(t)+2\langle L(w),f_0(t)\rangle-\frac{w}{u}D_f(t)
 -\mu(t)\left(\frac{A_t}{u}-2\frac wu J_t\right)
 + E(w)\mathcal B(t)\frac{(w-u)^2}{w(1-\kappa w)}\ge0. \tag{5}
$$

**Consequence.** Under these hypotheses,
$$
 W_d\le\frac{u^2M}{uM+s_0}. \tag{6}
$$

To prove this, sum the kernel over ordered neighbors at a root, initially allowing a repeated neighbor. By the spherical addition formula, $P_{\ell,d}$ is the inner product of the degree-$\ell$ harmonic evaluation vectors normalized to unit norm. Tensoring with the profiles expresses the double sum as a sum of squared norms. Degree zero contributes $\|\sum_y w_y f_0(|y|)\|^2$ over nonroot neighbors. Use the nonnegative square
$$
 \left\|\sum_y w_y f_0(|y|)-u L(w_0)\right\|^2\ge 0 .
$$
Expanding gives a lower bound for the degree-zero term with linear coefficient $+2u$ and constant $-u^2\|L(w_0)\|^2$. Discard the remaining nonnegative squares. A repeated neighbor has cosine one and contributes its mark twice. Removing it and reversing the linear pair term yields
$$
 \mathcal T[\mathcal K_t]\ge
 \mathcal D[2u\langle L(w),f_0(t)\rangle-wD_f(t)]-u^2\mathbb E^*\|L(w_0)\|^2 .
$$
By permutation symmetry all three cyclic integrals agree. Equation (4) and sampling at the midpoint therefore give
$$
 \mathcal T[\mathcal K_t]\le \mathcal D[\mu(t)(A_t-2wJ_t)] .
$$
The two endpoint contributions combine by reversal. Tonelli and the pair identity handle arbitrarily distant third sites in this nonnegative midpoint sum. Compact support and the mass bound control the other profile sums.

Integrating (5), using the two comparisons, charging mark deviations by reversal and applying (3) gives
$$
 \mathcal D[H]\ge -u\mathbb E^*\|L(w_0)\|^2-
 \mathbb E^*[E(w_0)(w_0-u)^2/w_0]
 \ge -uR_0-2D_1(a_*-u)-M Q_u .
$$
In (1) the coefficient of $a_*$ cancels. The remaining inequality is
$VF(0)\ge u(H(0)-R_0)+M(u-u^2/W)$, hence $uM+s_0\le u^2M/W$. The two guards justify division. The same constants apply to every law, proving (6) for the supremum. The two checkers [fixed.py](fixed.py) and [fixed_high.py](fixed_high.py) use a rational lower enclosure of $s_0$ for both the guard and the quotient. Each takes the floor of the resulting upper estimate times $10^{11}$ for the five smaller dimensions or $10^{15}$ in 43 through 54 and adds one, so the reported decimal is strict even for an integral product.

## Polynomial Gram matrices and affine center rows

Set $x_t=(t-h)/q$, $g(t)=(1-x_t^2)_+^2$ and $\mathbf p(x)=(1,x,\ldots,x^{p-1})^\top$. The five smaller dimensions use the profile counts in [summary.md](summary.md). For degree $\ell$ take vectors $u_{\ell,i}$ with Gram matrix $A_\ell$ and set
$$
 f_\ell(t)=\frac{g(t)}C\sum_{i=0}^{p-1} x_t^i u_{\ell,i}.
$$
The augmented degree-zero Gram matrix, in the order $e_0,e_1,u_{0,0},\ldots,u_{0,p-1}$, is
$$
 \begin{pmatrix}
 R_0&D_1&\eta^\top\\
 D_1&D_2&\zeta^\top\\
 \eta&\zeta&A_0
 \end{pmatrix}.
$$
In the five smaller dimensions all blocks pass exact positive Schur pivot tests, so they have real Gram realizations. With $Y=w/u$, take $L(w)=e_0+(Y-1)e_1$. The row $\eta$ is measured at $Y=1$, the intercept in the shifted coordinate $Y-1$. The intercept at $Y=0$ is $\eta-\zeta$. The slope in either coordinate is $\zeta$. All five determinants $\eta_0\zeta_1-\eta_1\zeta_0$ are nonzero. Thus the two projected rows are linearly independent. The full matrix charges any perpendicular components too. In (3) the left side equals $D_2(w-u)^2/u$. In dimensions 3 through 7 use the full mark-dependent allowance
$$
 E(w)=M-D_2Y,\qquad Y=w/u .
$$
Indeed $(M-E(w))(w-u)^2/w=D_2(w-u)^2/u$ exactly. This keeps (3) at equality even for marks far from $u$. The charge $E(w)$ is positive since $M>D_2/u$. The ratio $E(w)/(1-\kappa w)$ is a quotient of affine functions of $Y$ with strictly positive denominator. Indeed on $[0,1]$ the derivative in $w$ is
$$
 \frac{d}{dw}\frac{M-D_2w/u}{1-\kappa w}
 =\frac{\kappa u M-D_2}{u(1-\kappa w)^2}.
$$
The denominator is strictly positive and the numerator is constant, so the ratio is monotone on the entire closed mark range, including the constant case. On each of the intervals listed in the verification notes we can therefore take the smaller endpoint ratio, including the limiting value at zero. This is the only mark approximation in the choice of charge coefficient before numerical enclosures.

Divide (4) by $p_0=R_0/C^2>0$. With $Z(z)=\sum_\ell A_\ell P_{\ell,d}(z)/R_0$ the kernel becomes
$$
 \mathcal K_t/p_0=g(r)g(s)\,\mathbf p(x_r)^\top Z(z_t)\mathbf p(x_s).
$$
The full off-diagonal entries couple the two neighbor radii to the angle. For instance the $1,3$ entry when $p\ge4$ contributes both $x_rx_s^3$ and $x_r^3x_s$. The diagonal in (5) uses the same matrices evaluated at a common radius and cosine one.

## Scalar specialization in dimensions 43 through 54

For these twelve dimensions use nonnegative numbers $p_\ell$ with $p_0>0$. Set $P(z)=\sum_\ell p_\ell P_{\ell,d}(z)$ and $f_\ell(t)=\sqrt{p_\ell}g(t)$. With $\theta=.12$ take
$$
 L(w)=C\sqrt{p_0}(1+\theta(Y-1)),\qquad
 R_0=C^2p_0,\quad D_1=\theta R_0,\quad D_2=\theta^2 R_0 .
$$
This gives $\mathcal K_t=g(r)g(s)P(z_t)$ and $D_f(t)=P(1)g(t)^2$. Use the constant $E=M-D_2/u>0$. Since $Y\le1/u$, (3) follows from the same computation. The midpoint map is spherical at each distance. Equations (4) through (6) apply without any changes. In particular these twelve upper tests require no information from the separate lower tests. Only the final comparison uses both endpoints.

