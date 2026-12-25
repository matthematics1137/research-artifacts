# Exact verification of the upper certificates

Use the notation of [marked_v7.md](marked_v7.md). The checker takes a finite Gram and Fourier certificate, constructs its own radial multipliers, and proves (4) and (5) on the entire continuous domains. All sign and rounding decisions use integer or rational operations. Timing is separate.

## Dimensions 3 through 7

### Input and origin tests

For dimension $d$, the two lists in `cert{d}.txt` are a header
$$
 (d,100\sigma,100h,100C,10^6u,100q,100\alpha,100\tau,n,m,p)
$$
and integer numerators with common denominator $10^{32}$. Read $n+1$ Laguerre coefficients $\lambda_i$, then $R_0,D_1,D_2$, the $p$ entries of $\eta$, the $p$ entries of $\zeta$, and finally $p(p+1)/2$ entries of each $A_\ell$ for $\ell=0,\ldots,m$. Within each upper triangle advance by row, then by column from the diagonal to column $p-1$, using zero-based indices. For example, [cert3.txt](cert3.txt) has two center rows, each of length equal to the profile count. [fixed.py](fixed.py) checks the dimension, lengths, integer types, parameter ranges, nonzero center minor and every rational pivot of the full degree-zero block and the remaining radial matrices. A positive pivot followed by a positive definite Schur complement proves positive definiteness by completing the square.

Put $\beta=d/2-1$ and define
$$
 U(X)=\sum_{i=0}^n\lambda_i L_i^\beta(2X),\qquad
 V_*(Y_F)=\sigma^{-d}\sum_{i=0}^n(-1)^i\lambda_i L_i^\beta(2Y_F).
$$
Here $\sigma$ is the parameter named `s` in the file. Take $F(t)=e^{-X}U(X)$ for $X=\pi\sigma^2t^2$, and $H(t)=e^{-Y_F}V_*(Y_F)$ for $Y_F=\pi t^2/\sigma^2$. The Fourier transform of the generating function $(1-z)^{-d/2}\exp[-X(1+z)/(1-z)]$ inverts $\sigma$, replaces $z$ by $-z$ and gives the factor $\sigma^{-d}$. The coefficient of $X^k$ in $L_i^\beta(2X)$ is $(-2)^k\binom{i+\beta}{i-k}/k!$. The code stores the coefficients of $V_*$ under `H`.

Approximate $\pi$ using 110 terms for each arctangent in $16\arctan(1/5)-4\arctan(1/239)$. The alternating remainders give error below $10^{-145}$. The half-ball volume is $(\pi/4)^{d/2}/(d/2)!$ for even $d$ and $\pi^{\lfloor d/2\rfloor}\lfloor d/2\rfloor!/d!$ for odd $d$. The derivative in $\pi$ has magnitude less than ten on $[3,22/7]$ in these dimensions. Use the upper enclosure for $V$ in $s_0$ since $U(0)>0$. In the origin checks $E$ denotes the minimum $M-D_2/u$ over the mark range. The checks include both positive origins, $M>0$, $0<E<2$, $E\le M$, $uM+s_0>0$ and the extra $uH(0)+s_0>0$, both with the lower margin. The rational upper estimate in (6) is rounded strictly up by floor plus one unit at scale $10^{11}$.

For the tails, round the starting arguments $\pi\sigma^2$ and $\pi(h+q)^2/\sigma^2$ down to denominator $10^{16}$ using the lower enclosure of $\pi$. For each start $X_0$ substitute $X=X_0+32z/(1-z)$ in $-U$ or $V_*$ and multiply by $(1-z)^n$. If the coefficients in powers of $X-X_0$ are $a_i$, the Bernstein ordinates are $a_i32^i/\binom ni$. Clear denominators and bisect by de Casteljau, scaling both children by $2^n$. Each leaf requires nonnegative ordinates. This proves $F\le0$ from one and $H\ge0$ from $h+q$ through infinity. The depth guard rejects unfinished cases.

The matrix polynomial $Z(z)$ of the marked proof uses the exact recurrence
$$
 P_{0,d}=1,\quad P_{1,d}=z,\quad
 (\ell+d-2)P_{\ell+1,d}=(2\ell+d-2)zP_{\ell,d}-\ell P_{\ell-1,d}.
$$
Each upper-triangular entry is formed separately. Off-diagonal entries are reflected before contraction.

## Sampling smooth functions

After origin and tail tests, truncate the approximation of $\pi$ to 130 decimal places. Use $Q=10^{150}$. Flooring coefficients and multiply-divides in Horner evaluation at arguments of magnitude at most one costs at most $2/Q$ per coefficient. For $K(\sqrt y)$ use powers of $y/64$, with successive coefficient ratios $-64\pi^2/[2i(2i+d)]$. At $y=64$ the term of index 80 has absolute value checked below $10^{-52}$, with later terms decreasing. Use terms through 79. Perturbing $\pi$ changes the exact characteristic function by less than $2\cdot10^{-129}$ on the table. Angular coefficients are exact rationals before flooring.

The argument $Y_F$ in the Gaussian evaluation lies in $[0,68]$ and has error below $10^{-127}$, including the effect of truncating $\pi$. Approximate $\exp(-Y_F/128)$ through degree 102 with initial series error at most $1/103!$, then square seven times. Each squaring amplifies the error by at most three plus $1/Q$ for flooring. The checked absolute monomial sum for $V_*$ weighted at 68 is less than $10^{83}$. Its derivative is bounded throughout by $119\cdot10^{83}/68$. In total the direct $H$ error is below $10^{-42}$.

For a table of mesh denominator $G'$ interpolate on blocks of 16 samples with stride $\lfloor G'/400\rfloor$. Integer Lagrange weights have common denominator $15!$ times the fifteenth power of the stride. The checked absolute row sums after division are below $10^6$. The product estimate in [lp.md](lp.md) bounds the interpolation error by $\sup |f^{(16)}|/(16\cdot400^{16})$. The characteristic function gives a bound $4^{16}$ for radial derivatives of $K$ through order 16. In squared radius each derivative shifts ball dimension by two and has factor $-\pi^2/[2(d+2)]$ with the current dimension. Thus all these derivatives have magnitude at most one in squared radius. In particular $|J''|\le4$ there.

For $H$, Laguerre orthogonality gives
$$
 \|F\|_2^2=(2\sigma^2)^{-d/2}\sum_i \lambda_i^2 L_i^\beta(0).
$$
The code checks $\sqrt{v_d}\|F\|_2<300$ by squaring twice with an upper volume enclosure. Since $|F|=2F_+-F$ and $F_+$ is supported inside the unit ball, absolute coordinate moments give for even $k$
$$
 \sup |H^{(k)}|\le |H^{(k)}(0)|+2(2\pi)^k\sqrt{v_d}\|F\|_2 .
$$
Take $k!$ times the origin power coefficient of degree $k$, using one spare unit for the $\pi$ error by the scaled coefficient sum. The code checks bounds $10^8$ and $10^{19}$ at orders 6 and 16. These estimates, the row bound, and the final flooring give absolute sample errors below $10^{-22}$.

## Radial coefficients and all marks

In [radial.py](radial.py) set $G=12800$, $\delta=1/G$, $T=10^{21}$ and $S=2^{34}$. Use half-open cells. Write $b_*=h+q$ and $t_{\min}=h-q$. The multiplier vanishes from $2b_*+0.1$ onward. In each cell the two nonnegative stored ordinates divided by $S$ define the linear interpolant for $\mu/p_0$. Use the following dimension-three menu.

| Distance | $\beta_\perp$ | $\beta_\parallel$ |
|---|---:|---:|
| $[0,.20)$ | .54 | .54 |
| $[.20,.90)$ | .63 | .63 |
| $[.90,.93)$ | .62 | .78 |
| $[.93,.98)$ | .63 | .86 |
| $[.98,1.00)$ | .63 | .87 |
| $[1.00,1.01)$ | .64 | .90 |
| $[1.01,1.52)$ | .62 | .94 |
| $[1.52,1.91)$ | .74 | .94 |
| $[1.91,2.08)$ | .81 | .81 |
| $[2.08,\infty)$ | .95 | .95 |

For dimension four use both scales $.80$ below $1.03$, $.90$ on $[1.03,1.04)$ and one thereafter. In dimensions five through seven both scales equal $.80$ below $1.03$ and one thereafter. All switches align with cells.

In (5) put $Y=w/u$. Omitting the midpoint multiplier, the left side is
$$
 \mathsf c_0(t)+\mathsf c_1(t)Y+E(w)J_u(t)\frac{(Y-1)^2}{Y(1-\kappa w)},\qquad J_u(t)=u\mathcal B(t).
$$
Explicitly, using $x=x_t$,
$$
 \mathsf c_0(t)=H(t)+2g(t)(\eta-\zeta)^\top\mathbf p(x)/C,\qquad
 \mathsf c_1(t)=2g(t)\zeta^\top\mathbf p(x)/C
 -g(t)^2\mathbf p(x)^\top\big(\sum_\ell A_\ell\big)\mathbf p(x)/C^2 .
$$
The diagonal polynomial collects equal powers $x^{i+j}$, doubling off-diagonal matrix entries. The script builds lower ordinates for these three scalar functions separately, so the unbounded $1/Y$ never multiplies an uncontrolled error.

### Chord losses

On a cell with second derivative bounded by $B_2$, the chord error is at most $B_2\delta^2/8$. This also holds piecewise with a continuous first derivative.

* For $H$ use centered differences. An order-$k$ difference divided by $\delta^k$ averages the $k$th derivative shifted by a sum of $k$ uniforms on $[-\delta/2,\delta/2]$, by repeated integration. The variance bounds the error at the center by $k\delta^2\sup|H^{(k+2)}|/24$. Thus absolute fourth differences with $10^8\delta^6$ added bound $\delta^4|H^{(4)}|$ using neighboring maxima, including the extra chord loss $10^8\delta^6/8$. The next step uses at most $1/12+1/8$ of the fourth derivative bound for second differences and their chord. For each cell take both endpoint second differences and fourth differences within one step of either endpoint. The nested maxima in `fourth`, `second` and `base` cover all shifts. The pads of 100 and 200 on scale $T$ exceed the sample and flooring errors with difference weights of absolute sums 16 and 4. Four steps of table overhang suffice on both sides.
* For each of the three window polynomials, multiply by $(1-x^2)^2$ or $(1-x^2)^4$ before taking two derivatives in $x$. On each of the 16 segments $x=(j+z)/8$ for $-8\le j<8$ and $0\le z\le1$, convert the differentiated polynomial $\sum_k d_k z^k$ of degree at most $n'$ to Bernstein ordinates $\sum_{k\le i} d_k\binom ik/\binom{n'}k$. Their largest absolute value bounds the derivative in $x$ on that segment. For the two terms contributing to $\mathsf c_1$, add their upward-rounded chord allowances on each segment before taking any maximum over segments. For dimensions 3, 4, 6 and 7 take the maximum over all segments touched by the two adjoining cells, clipping segment indices into $[0,15]$. For dimension 5 use the global maximum. Divide by $q^2$ for the radial derivative and round each chord allowance up. The first derivatives match zero at the cutoffs. Inside, $|x|\le1$, every floored scalar prefactor has magnitude at most $50000T$ and the degree before the window factor is at most 22. The normalized window has at most one unit of error, its square at most two, and each Horner step costs at most two including coefficient flooring. In dimension three, $2(23\cdot 50001+46)+10$ units per product suffice. Even their sum for the two products in the linear term fits the $10^7$-unit reserve, including final floors. In dimensions four through seven the script checks the sharper prefactor bound $10T$. The same estimate with $11$ in place of $50001$ fits the $10000$-unit reserve. Outside, the product is exactly zero.
* For $J_t=J(\beta_\parallel^2t^2/4)$ the second derivative is bounded by $2\pi^2/(4(d+2))<1$ from the second moment of the difference of two ball coordinates. At each knot use the minimum over immediate neighboring samples and the knot itself, within one scale interval, subtracting $\delta^2/8$ and ten fixed-point units and clipping at zero. This bounds $J_t$ below throughout either adjoining cell in the interval. It works for a varying nonnegative multiplier without charging a derivative of that multiplier. At scale switches construct both one-sided lists.
* The tapered transform divided by its origin is a convex combination of two characteristic functions with coordinate second moment in angular frequency units at most $\pi^2/(d+2)$. The loss parameter $A$ stored as `loss` divided by $T$ exceeds $10u\kappa/(d+2)$. Hence $|J_u''|\le2A$ by the second moment of the difference of independent samples, and $\sqrt{J_u}$ is Lipschitz with constant $\sqrt A$ by Cauchy–Schwarz. The stored charge uses the floor of $Tu/N_\alpha$ and an approximation to $T[\omega K(\alpha t)+\tau K(t)]$. The latter has error below four units and magnitude below $4T$. Since $N_\alpha>10^{-4}$ and $u<1$, the reserve $10^7$ covers all these floors and sample errors. Subtract also $A\delta^2/2$ with the division floored, then drop values at most $16A\delta^2$ to zero. If one end survives, the true square root there exceeds $4\sqrt A\delta$, so at the other end it exceeds $3\sqrt A\delta$. Zero at that other end is then a valid padded ordinate. When both ends are zero, positivity suffices.

### Quadratics

Use $E(w)=M-D_2Y$ and in dimension three split the mark axis in $Y$ at
$$
0, .35, .55, .70, .80, .86, .91, .95, 1, 1.05, 1.10, 1.15, 1.21, 1.27, 1/u .
$$
Subdivide each of these fourteen intervals into four equal pieces, giving 56 mark intervals. For dimensions four through seven the cuts are
$$
 0,\quad .70,\quad .90,\quad 1,\quad 1.11,\quad 1/u .
$$
For each closed interval, evaluate $(M-D_2Y)/(1-\kappa uY)$ at both ends. Its smaller value is a valid lower bound by monotonicity. Round down at scale $T$ and round down again after multiplication by the nonnegative lower ordinate of $J_u$. For each integer multiplier ordinate subtract its cost from the constant term with $Tp_0 A_t/(uS)$ rounded up, and credit its slope with $2Tp_0 J_t/S$ rounded down using the cell bound above.

Call the resulting integers $c_0,c_1$ and the cost ordinate including the relevant bonus $e$. Multiplying by $Y$ gives
$$
 (c_1+e)Y^2+(c_0-2e)Y+e\ge0 .
$$
Test endpoints and every strictly interior minimum by the discriminant for a convex quadratic. At zero the polynomial has value $e\ge0$. At $Y=1$ all the polynomials agree. The last endpoint is checked after clearing the numerator and denominator of $u$. The function `decrease` tests every quadratic. A negative endpoint or interior vertex gives a rational $x/y$ at which the cleared test has negative value $v$. Increasing the multiplier by one decreases that test by $x(Dy-E_{\rm cell}x)$, where $D,E_{\rm cell}$ are the rounded cost and credit. This slope is positive because the zero multiplier has passed. The integer update $m+\lfloor v/[x(Dy-E_{\rm cell}x)]\rfloor$ is therefore a necessary upper bound on every feasible multiplier. After twelve such updates the code switches to bisection with a tested lower end. It returns only a tested nonnegative ordinate. Its search cap uses the strictly positive difference of the rounded midpoint coefficients at $Y=1$. No general division by a mark-dependent cost or maximality argument is needed.

For each fixed mark all padded inequalities interpolate linearly in a cell, proving (5). If the padded test for zero fails, the knot must be strictly beyond $b_*$. The script then sets both ordinates of each affected cell to zero. On the entire cell $g=0$ and the proved $H$ tail applies. The same argument covers all larger radii beyond the table.

## Triangle domain and integer arithmetic

[cover.cpp](cover.cpp) sorts sides $x\le y\le z$. At least two windows must be active for (4) to require checking. Thus $x<b_*$, $t_{\min}<y<b_*$, $z<2b_*$, and either $x>t_{\min}$ or $z<b_*$. Start with equally sized sorted blocks of 512 grid steps and reject blocks only by these necessary conditions, sorting, or $z\le x+y$ using both upper endpoints on the right. Half-open ownership excludes unsorted lower indices even at ties. All eight equal children of an undecided block are considered. Equality in a triangle inequality is retained. Counts include internal nodes after geometric rejection. Every open width-one cell increments the actual failure count, including after the limit on diagnostic lines.

All real intervals use integer endpoints divided by $S$. Form product extrema over four corners in signed 128-bit arithmetic. For division by a positive interval pick the denominator end according to each numerator sign. Implement floor division by subtracting one for negative nonmultiples or using the arithmetic right shift for $2^{34}$ in C++20. For the ceiling with a positive divisor, add one to the truncating quotient only for a positive nonmultiple. On the power-of-two path add one to the arithmetic shift whenever any of the low 34 bits are set. Neither rule needs to negate a minimum-width integer. If the second interval in a product lies on one side of zero, multiplying by it preserves or reverses the order of the first interval. Use the corresponding extreme of the first interval and select the second endpoint according to its sign. Otherwise the four-corner test applies directly. Squaring also uses nonnegativity. The ellipsoid coefficients use rational division since the scale need not be divisible by 10,000.

Reads, EOF, dimensions, both nonnegative multiplier lists, scale components, positive divisors, query domains, interpolation weights, wide reductions and conversion to `int` are guarded even under `-DNDEBUG`. Errors report to standard error and return one. The build contract is `g++ -O3 -DNDEBUG -std=c++20 -fsanitize=signed-integer-overflow -fno-sanitize-recover=all cover.cpp -o cover`. Both paths use this build. The interval sums, differences, magnitudes, table padding and triangle-face shifts use checked `__int128` operations before narrowing. Values outside the symmetric range $[-(2^{63}-1),2^{63}-1]$ call `fail()` independently of sanitizer instrumentation. The default standalone check compiles its own executable. Only `--trust-local-build PATH` enables reuse, which replay restricts to its private fresh build. Each full-width corner product has magnitude at most $2^{126}$, reduced before addition. Grid lengths are below 600,001. The five smaller dimensions start at level nine, the other twelve at ten. Subcenter weights sum to at most 32. The weighted numerator uses 128 bits. Each multiplier is capped at $3\cdot10^{17}$. Slopes are formed wide and narrowed with a range check. The gradient loss is wide from its first addition and final wide comparisons use only small grid and index factors. Even $200^3$ roots times $1+8+\cdots+8^{10}$ nodes fits the counters. For the sampled functions the input range limit for a function value is $10^7 S$, with nonnegative curvature entries capped at $2048 S$. Scale and product conversions are checked in addition to these bounds. The native stream is written and read on the same 64-bit Linux host.

### Function tables

[boxes.py](boxes.py) samples $J$ on $[0,32]$ with denominator $N=16000$ in all five dimensions. In dimensions four through seven it also samples each upper entry of $Z$ on $[-1.04,1.04]$ with denominator $D=40000$. For a polynomial of degree $m$ with common coefficient denominator $A$ use integer samples on scale $AD^m$. Start with $m+1$ consecutive exact values and take forward differences through order $m$. The last difference is constant. Adding each higher difference to the preceding one in ascending order advances the entire column by one grid step. Thus after rescaling to $S$ and flooring, angular values have one-sided error below one unit. Ball square samples have absolute error below two units.

For mesh denominator $m'$ the integer $\mathrm{dd}$ bounds $S\sup|f''|/(m')^2$ in a cell. Use 4 as a global second derivative bound for $J$. For an angular entry take the maximum absolute second difference at its two endpoints plus $\lfloor S B_4/D^4\rfloor+12$. Include one exterior node at either end. For
$Z_{ij}=\sum_l a_lP_{l,d}$, use
$$
 B_4=\sum_{l\ge4}|a_l|P_{l-4,d+8}(c_*)
 \prod_{k=0}^3\frac{(l-k)(l+d-2+k)}{d-1+2k}.
$$
Here $c_*=1.05$. This covers the two extra knots as well as the nominal range. Indeed differentiating the normalized Gegenbauer polynomial gives $l(l+d-2)/(d-1)$ times $P_{l-1,d+2}$. Each normalized polynomial has modulus at most one on $[-1,1]$ by the addition formula. It has nonnegative Taylor coefficients at one by repeated differentiation, and parity gives the negative side. Thus the displayed expression bounds the fourth derivative on the enlarged interval. The second difference at a node costs at most $1/12$ of the scaled fourth derivative bound and the chord between nodes at most $1/8$. Twelve units cover floors and value errors.

Pad interpolated values by $\lfloor \mathrm{dd}/8\rfloor+4$ units. Derivative bounds are the stored secant plus or minus $(\mathrm{dd}+5)m'$ on scale $S$, by the mean value theorem. Include both partial edge cells of a crossing query using their interior knots and the larger pad, plus every full cell between them. For negative rectangular arguments extend $J$ by $J(\max(0,y))$ and include zero in the slope hull. On triangles this agrees with the required term.

### Joint polynomial enclosure

At fixed cosine the unwindowed polynomial is $\sum_{i,j} Z_{ij}(z)u^i v^j$ in the normalized radii. Symmetry permits ordering the origins by swapping both variables together with their gradients. Choose a nearest origin to the midpoint of each radial interval. To translate one coordinate to origin $o$, sweep down from the highest power to degree $k+1$, adding the current coefficient times $o$ to its predecessor, for $k=0,\ldots,p-2$. The first sweep gives the remainder and the coefficients of the quotient by $X-o$. Iteration gives all shifted coefficients. Each interval operation is outward. When the variable is $4(X-o)$, divide each quotient entry by four after its use in a sweep. This scales the final bivariate coefficients by $4^{-i-j}$.

#### Dimensions four through seven

Use origins $-3/4,-1/2,-1/4,0,1/4,1/2,11/16,7/8$ and unscaled differences. Translate every fourth cosine knot, starting from the integer floors plus one unit on the upper side. The new mesh is $4/D$. Translate also symmetric intervals bounding the fourth derivatives with allowances $\lfloor S B_4(4/D)^4\rfloor+1$ for each original component. This works because translation is linear and independent of the cosine. In each cell take the larger absolute endpoint second difference of the translated samples and add the translated fourth derivative bound. The same $1/12+1/8<1$ estimate gives a valid $\mathrm{dd}$. Widen the endpoint hull by $\lfloor\mathrm{dd}/8\rfloor+1$ for values and the endpoint difference by $\mathrm{dd}$ before multiplication by $D/4$ for derivatives. The two outermost cells supply extra samples and are excluded from queries.

Group 16 consecutive cells by hull and use a binary tree of hulls. Include the groups touched at either boundary, extracting odd left and even right boundaries before ascending. Scalar and multiplier ranges use the same tree rule. Odd last children may be retained or duplicated. Evaluate the shifted matrices by nested Horner. For $R\mapsto uR+c$ the partial updates as $R+uR'$ using the old $R$. Contract the derivative matrix for the cosine partial and apply the chain rule. Point tests use the original polynomial and fine cosine table. In one fine cell all components share the same interpolation weights. The sign of the knot difference orders the two results, so evaluate at both argument endpoints and add the common cell pad. A crossing uses the full query.

#### Dimension three

Here $p=12$ and the angular degree is 30. Use 33 origins $o_i=i/16$ for $-16\le i\le16$. For a cosine node $z_0=k/1024$ put
$$
 a=4(u-o_i),\qquad b=4(v-o_j),\qquad c=16(z-z_0).
$$
The integers $k$ are the union of the step-16 grid from $-1024$ to $1024$, step-4 grids on $896\le |k|\le1032$, and all integers with $992\le |k|\le1032$. The exact Legendre recurrence in [boxes.py](boxes.py) expands $P_{\ell,3}(z_0+c/16)$ in powers of $c$. Floor each coefficient on scale $U=2^{46}$. In [cover.cpp](cover.cpp), start each symmetric $A_\ell/R_0$ entry with its floor on scale $S$ and one unit above. Apply the scaled radial translations before forming each angular coefficient.

If the radial coefficient is in $[L,L+W]$ on scale $S$ and the angular factor is in $[B,B+1]$ on scale $U$, their product differs from $LB$ by at most $|B|W+|L|+W$ on scale $SU$. Sum products and errors over degrees, then divide outward by $U$. The input guards give $|L|\le2^{60}$, $W\le2^{61}$ and $|B|\le2^{58}$. Thus even the sum of product magnitudes and errors over 31 terms is below $2^{126}$. The resulting interval for $a^i b^j c^k$ is denoted by $w_{ijk}$ in units of $1/S$.

For a direct range test on triangles use the hull over all nearest angular nodes from the left endpoint to the right, including both. In every nearest-node cell $|c|\le1/8$. Enlarge $w_{ij0}$ on both sides by the sum over $k>0$ of $\lceil\operatorname{mag}(w_{ijk})/2^{3k}\rceil$. Here $\operatorname{mag}$ takes the largest absolute endpoint. The tree stores these hulls and the radial variables use interval Horner.

For an anchor or a gradient, use a node near the midpoint of the cosine interval. Require $X=2\max(|a|,|b|)\le1$ and $Y=2|c|\le1$ throughout. If either fails the test declines the box. Use total degree $r=5$ for widths at least four and $r=8$ for finer boxes. Nested Horner in $c,b,a$ evaluates the retained terms and, when needed, their three partials. Each retained coefficient has checked magnitude at most $2^{59}$. The tail is bounded separately for each of the two degrees. For a term with $n=i+j+k>r$, let
$$
 v=\left\lceil\operatorname{mag}(w_{ijk})/2^n\right\rceil,\qquad
 q_0=r+1,\qquad l=\min(k,q_0).
$$
Its contribution is at most $v X^{q_0-l}Y^l$ since $i+j\ge q_0-l$ and $k\ge l$. For either radial partial use $2nv$ and decrease the exponent of $X$ by one, bounded below by zero. For the angular partial do the same with $Y$. These bounds include zero derivatives. Accumulate by $l$, round powers and products upward, then restore factors $4,4,16$ in the chain rule.

For clarity, a stored center and radius $(m,e)$ cover $[m-e,m+e]$ on scale $S$. From $[l,h]$ take $m=\lfloor(l+h)/2\rfloor$, $e=h-m$. For $f x+g$ take center $m_g+\lfloor m_fm_x/S\rfloor$ and radius
$$
 e_g+1+\left\lfloor
 \frac{e_f\operatorname{mag}(x)+|m_f|e_x+(m_fm_x\bmod S)}{S}
 \right\rfloor .
$$
The nonnegative remainder pays for the discarded fractional center. The product error follows by writing $(f-m_f)x+m_f(x-m_x)$ in common units. The argument magnitude and radius are both at most $S/2$. Thus the shifted center product has magnitude below $2^{62}$, and the shifted radius numerator gives at most $2^{63}-1$ even with the extra remainder. Subsequent additions check overflow and exclude the signed minimum. The tail costs use at most ten terms, each at most $(2^{63}-1)S$ before rescaling.

For a gradient box the angle opposite $t$ with adjacent sides $r,s$ has partials
$$
 z_t'=-t/(rs),\qquad z_r'=(r^2+t^2-s^2)/(2r^2s),\qquad
 z_s'=(s^2+t^2-r^2)/(2rs^2).
$$
Bound these on the entire rectangle. Evaluate the cosine at the floors of the side interval midpoints and grow its enclosure by the sum of the three derivative magnitudes times $k/(2G)+1/S$, where $k$ is the box width in grid steps. The extra unit covers endpoint rounding and midpoint flooring. This is a mean value bound on the rectangular extension.

### Acceptance rules

The checker evaluates the cyclic sum (4) divided by $p_0$. A window term may be skipped only if one factor vanishes throughout. The midpoint term is included first. The axial correction is omitted for equal scales, in particular near zero. Required cosine denominators must have positive lower bounds. A run identifier `regime` verifies common scale codes within a side interval. A second identifier `group` additionally requires matching multiplier ordinates at every internal knot.

In dimension three a side interval crossing a multiplier jump with unchanged scale code can still use gradients. Replace that multiplier everywhere in the box by the smallest ordinate over the spanned cells. This decreases or preserves the cyclic sum because $J$ is nonnegative. Its derivative is zero. The very same replacement applies at every center, face and subcenter. If a scale code changes within one side interval, split the box.

* On a coarse block or across a multiplier jump with constant scales, use direct ranges for the multipliers of each side and clip cosines to $[-1,1]$ for the triangle subset. A nonnegative lower sum suffices.
* For continuous blocks of width $k\le128$ steps use interval values and gradients over the rectangular extension. Require unclipped cosines within $[-1.005,1.005]$ with twelve profiles and $[-1.03,1.03]$ otherwise. For continuous interpolants the multiplier slope range covers $G$ times every right-minus-left difference. Positive-part truncation includes zero among possible derivatives when crossing its cutoff. A nonnegative lower value already closes the block. Otherwise take the lower center value $b_l$ and side derivative intervals $I_i$ in real units. Along coordinate lines the expression is continuous and piecewise smooth. It suffices that
$$
 2G b_l\ge k\sum_i\sup_{v\in I_i}|v|.
$$
The center uses matching knots or the mean of the two ordinates in a unit cell.
* For $k\le32$, if a derivative interval is nonnegative, move that coordinate of the anchor to its left endpoint. For a nonpositive interval move to the right endpoint. Monotonicity makes this a lower face value with the other coordinates fixed. Use the one-sided multiplier at that face. Apply the center test there with only the remaining derivative losses. The rectangle, including any nontriangular part, has already passed the extension domain checks.
* A unit cell may use the same full-cell gradients at all $n^3$ subcenters for $n=2,4,8$. Positions use odd numerators over $2n$ within the cell and multipliers use those exact linear weights. Require the test with width $1/(nG)$ at all subcenters for one $n$. These evaluations do not add nodes to the count.
* Alternatively add $\rho(z-x-y)$ for $\rho\ge0$. This can only decrease the expression on true triangles. Adjust gradients by $(-\rho,-\rho,\rho)$ and the left side by $\rho[2(i_z-i_x-i_y)-k]$ for lower grid indices $i$. The choice of nonnegative $\rho$ near the negative midpoint of the third partial affects efficiency only. At width one we also apply this corrected test to each subcenter with $n=2,4,8,16$ using the same full-box gradients. For subcell indices $l,r,t$ from zero to $n-1$, set $a=n(i_z-i_x-i_y)+t-l-r$. When $a\ge2$ the half-open subcell has no triangle because both shorter sides are strictly below their upper endpoints. Otherwise the corrected comparison multiplies the lower value by $2Gn$ and adds $\rho(2a-1)$ before comparison with the adjusted gradient loss. All comparisons use cleared integer scales.


# Dimensions 43 through 54

## Data, transforms and tails

The next sections describe only the scalar specialization in dimensions 43 through 54. The notation $m_b$ below denotes the multiplier $\mu$ for spherical scale $b$. Each cert file contains two lists. The first, in order, is
$$
 (d,A_s s,100h,100C,10^{12}u,100q,100\alpha,100\tau,100\theta,0,0,n,m).
$$
Use $A_s=100$ and $A_f=10^{32}$ through dimension 49, then $A_s=10^6$ and $A_f=10^{80}$ from dimension 50. The second list contains $A_f f_j$ for $0\le j\le n$ and $A_f C^2p_j$ for $0\le j\le m$. Define
$$
 g(t)=(1-((t-h)/q)^2)_+^2,\quad l=h-q,\quad b_*=h+q .
$$
In [fixed_high.py](fixed_high.py) let $\beta=d/2-1$ and
$$
 U(x)=\sum_j f_jL_j^\beta(2x),\qquad
 V_*(z)=s^{-d}\sum_j(-1)^jf_jL_j^\beta(2z).
$$
Use $F(r)=e^{-x}U(x)$ at $x=\pi s^2 r^2$ and $H(r)=e^{-z}V_*(z)$ at $z=\pi r^2/s^2$. This Fourier identity follows by transforming the generating function
$(1-t)^{-d/2}\exp[-x(1+t)/(1-t)]$ of the Gaussian times the Laguerre polynomials. Transformation replaces $t$ by $-t$, inverts $s$, and introduces $s^{-d}$. The coefficient of degree $k$ in $L_j^\beta(2x)$ is $(-2)^k\binom{j+\beta}{j-k}/k!$. In the code H is the list for $V_*$.

Machin's identity $16\arctan(1/5)-4\arctan(1/239)$ with 165 terms each has error below $10^{-215}$ by alternating remainders. For the half-ball volume use $(\pi/4)^{d/2}/(d/2)!$ in even dimensions and $\pi^{\lfloor d/2\rfloor}\lfloor d/2\rfloor!/d!$ in odd dimensions. Its derivative in $\pi$ on $[3,22/7]$ is less than ten for these dimensions. With this upper volume enclosure, the code verifies positive origins, nonnegative $p_j$, positive charge and both denominator conditions. Its margin is a lower estimate for $s_0$. The reported $U_d$ strictly exceeds the resulting rational upper estimate by rounding the latter down in units of $10^{-15}$ and adding one unit.

To prove $-U\ge0$ and $V_*\ge0$ on the required tails, round the starting arguments $\pi s^2$ and $\pi b_*^2/s^2$ down to denominator $10^{16}$ using the lower pi enclosure. For each resulting start $x_0$ transform $x=x_0+32t/(1-t)$ and multiply by $(1-t)^n$. The Bernstein ordinates are the translated coefficients times $32^i/\binom ni$. For $x_0=a/b$ and coefficient denominator $D$ the initial powers are $D c_i b^{n-i}$. Repeated synthetic division translates by $a$. Multiply entry $i$ by $(32b)^i$ and by the common binomial denominator divided by $\binom ni$. This represents the listed Bernstein ordinates up to one positive common factor. Shift all integers right by a common amount to retain at most 1152 leading magnitude bits, rounding toward minus infinity. These are lower bounds at the reduced scale. De Casteljau bisection floors each midpoint average, preserving lower bounds because all weights are nonnegative. Acceptance requires every ordinate nonnegative. Thus the checks cover $F$ from one and $H$ from $b_*$ through both unbounded tails.


For triangles divide both $P$ and all $m_b$ by $p_0 A_Z$, where
$A_Z=1+\lfloor(1+\lfloor10^8 P(1)/p_0\rfloor)/(2\cdot10^{12})\rfloor$.
The angular polynomial conversion starts with $1,z$ and uses
$(j+d-2)P_{j+1,d}=(2j+d-2)zP_{j,d}-jP_{j-1,d}$.
The addition theorem gives $|Z|\le P(1)/(p_0 A_Z)$ for $Z=P/(p_0 A_Z)$. Differentiating the normalized Gegenbauer polynomials twice gives the corresponding normalized degree $j-2$ polynomial in dimension $d+4$, times $j(j-1)(j+d-2)(j+d-1)/(d^2-1)$. The weighted sum divided by $p_0 A_Z$ and rounded up gives P2, a global bound for $|Z''|$.


## Accurate samples with integer arithmetic

After the origin tests truncate the Machin approximation to 200 decimal places. Use $Q=2^{704}$. For arguments of magnitude at most one Horner evaluation with coefficient and product floors costs at most $2/Q$ per coefficient. For $K(\sqrt y)$ use powers of $y/160$, with successive coefficient ratios $-160\pi^2/[2i(2i+d)]$. At $y=160$ the term of index 120 is checked below $10^{-52}$ and subsequent terms decrease. The alternating remainder applies on the whole table, including interpolation overhang. The pi perturbation costs less than $10^{-197}$ by the characteristic function. Angular coefficients are rational before flooring.

For $H$, the absolute coefficient sum weighted at 112 is below $10^{145}$. Each row checks $A((\mathrm{end}+24\lfloor G/320\rfloor+8)/G)^2<112$ with $A=\pi_{\rm trunc}/s^2$. This covers the seven extra steps and interpolation overhang. Also $(22/7)((2h+.81+23/320)/s)^2<112$ for the listed rows. The true argument $z$ and the floored argument both lie in $[0,112]$. The two Horner inputs for the exponential and polynomial are further rounded downward on scale $Q$ after dividing by 128 and 112 respectively. Each effective unscaled argument differs from the true one by less than $10^{-197}$, allowing for the truncated value of $\pi$ and both floors. The polynomial derivative on this range is at most $(239/112)10^{145}$ and the exponential derivative at most one. Approximate $\exp(-z/128)$ through degree 134 and square seven times. The series remainder starts below $1/135!$ and each squaring amplifies the error by at most three and adds $1/Q$. Combining these estimates gives direct error below $10^{-48}$.

Interpolate degree 23 on blocks with stride $\lfloor G/320\rfloor$ for grid density $G$ (use $N$ in the squared variable). Lagrange weights have common denominator $23!$ times stride to power 23. Their absolute row sums after division are checked below $10^8$. Shift the sample integers right by 544 bits to retain 160 fractional bits. Evaluate the first 24 exact interpolation numerators. Since the numerator polynomial has degree at most 23, forward differences through order 23 reproduce every further numerator exactly. Divide by the common denominator with floor, then shift left by 544. Each of the two precision reductions costs less than $2^{-160}$ before any row amplification. The product of distances from a point in gap $i$ to nodes $0,\ldots,23$ is at most $(i+1)!(23-i)!\le23!$. Hence the interpolation remainder is at most $\sup|f^{(24)}|/(24\cdot320^{24})$. The radial characteristic function has 24th derivative bounded by $4^{24}$. Each differentiation in the squared variable instead shifts the ball dimension up by two and multiplies by $-\pi^2/[2(d+2)]$ with the current dimension. This gives $|J''|\le\pi^4/(d+2)^2$ and $|J^{(4)}|\le16$ there.

To control H use Laguerre orthogonality
$$
 \|F\|_2^2=(2s^2)^{-d/2}\sum f_j^2 L_j^\beta(0).
$$
The checked product $\sqrt{v_d}\|F\|_2$ is below 300. Since $|F|=2F_+-F$ and $F_+$ is supported inside the unit ball, for even $k$ the absolute coordinate moment gives
$$
 \sup |H^{(k)}|\le |H^{(k)}(0)|+2(2\pi)^k\sqrt{v_d}\|F\|_2 .
$$
Use the coefficient of $r^k$ times $k!$ at zero. One spare unit covers pi truncation by the scaled coefficient sum above. The script verifies bounds $10^8,10^{10},10^{19},10^{26}$ for orders $6,8,16,24$ respectively. In particular the additive unit suffices in the origin derivative comparison by the scaled coefficient bound, $s\ge1$, and $k\le24$. Combining the losses gives sample error below $10^{-31}$.

## All radii and marks

Use $G=12800$, $T=10^{30}$ and $S=10^8$. All rows have $q=.35$, $\alpha=.92$, $\tau=.70$. Here $B$ is the kernel $\mathcal B$ of the marked proof and $v=\alpha^d$. Write $m_b$ for its $\mu$ at the selected spherical scale. Use $b=.80$ for $t<1$ and one thereafter. In each half-open cell interpolate the two integers linearly, multiplying by $p_0 A_Z/S$ to recover $m_b$. Other multipliers are zero. Beyond $2b_*+.1$ all vanish. Scale and window boundaries align with the grid.

Write $Y=w/u$. The radial inequality without the multiplier has the form
$$
 a_t+\ell_tY+j_t\frac{(Y-1)^2}{Y(1-\kappa w)},\quad
 a_t=H(t)+2Cp_0(1-\theta)g(t),\quad
 \ell_t=2Cp_0\theta g(t)-P(1)g(t)^2,\quad j_t=uE B(t).
$$
**Scale convention.** In (5), $(w-u)^2/w=u(Y-1)^2/Y$. The code uses the charge in the normalized variable as explained below.

In particular au floors **$uE/[v(1+2\tau)+\tau^2]$** on scale $T$. The integer k in base approximates $T(vK(\alpha t)+\tau K(t))$. The mark-dependent center is paid from $E=H(0)-(2\theta+\theta^2/u)C^2p_0$ before this multiplication by $u$. This uses the same $E$ as (5).

### Chord allowances

For grid spacing $\delta=1/G$, the interpolation loss for a twice differentiable function with second derivative bounded by $A$ is $A\delta^2/8$. The same applies piecewise with continuous first derivative. We use this result for separate coefficients before multiplication by unbounded or variable mark factors.

For H use centered finite differences. The order-$j$ centered difference divided by $\delta^j$ is the average of the $j$-th derivative shifted by a sum of $j$ uniforms on $[-\delta/2,\delta/2]$, by repeated integration. Its error at the center is at most $j\delta^2\sup|H^{(j+2)}|/24$ by the variance of the shift. For orders 6, 4, 2 in succession add the bound on the next derivative of order two higher, all in scaled units $\delta^j H^{(j)}$. This pays both the difference loss $j/24$ and the chord loss $1/8$ for that derivative between adjacent nodes, since $j/24+1/8<1$. Start with $10^{10}\delta^8$. For order four use the largest sixth estimate within two nodes and for order two the largest fourth estimate within one. These ranges cover the respective shifts for a node. Taking both endpoints covers each intervening cell. Finally subtract one eighth of the maximum second estimate within one node at each endpoint for the chord of $H$. Seven extra samples on both ends suffice. Pads 200, 100, 200 on scale $T$ cover flooring and sample errors in the three differences, whose absolute coefficient sums are 64, 16 and 4.

The two window functions $g,g^2$ have $|g'|\le2/q$ and absolute second derivatives at most $8/q^2$. In the scaled coordinate $x=(t-h)/q$ the second derivatives inside are $12x^2-4$ and $8(1-x^2)^2(7x^2-1)$. The first derivatives are continuous at the cutoffs. The code subtracts separate constant and linear chord allowances near the support. Window and scalar flooring costs at most a few units per term since both linear prefactors and $P(1)$ are at most one. The pads of 10000 and 100 also cover the final division floors. Thus a and l in base are lower ordinates for the first two coefficients.

For the half-radius test $J(b^2 t^2/4)$ the second derivative is bounded by $2\pi^2/(4(d+2))<1$ using the second moment of the sum of two independent ball coordinates. At each endpoint take the least of the neighboring samples with $\delta^2/8$ and ten units removed. The result at either endpoint is a lower bound throughout the cell, since both samples enter the minimum. Clipping to zero uses positivity. This allows the multiplier to vary linearly without a derivative penalty from its slope.

For $j_t$, the tapered transform divided by its origin is a convex combination of two ball characteristic functions. Its underlying coordinate second moment in angular frequency units is at most $\pi^2/(d+2)$. Write $A$ for the integer loss in the code divided by $T$, strictly above $10uE\kappa/(d+2)$. Then $|j''|\le 2A$ by the second moment of the difference of two independent frequency samples, and $\sqrt j$ is Lipschitz with constant $\sqrt A$ by Cauchy–Schwarz. Subtract $A\delta^2/2$ and $10^7$ fixed-point units, with the division rounded down in the loss. The latter reserve covers all flooring and sampling errors since the denominator exceeds $10^{-4}$, the normalized k error is below $4/T$, its magnitude below four, and the prefactor below $2\cdot10^4$. Drop results at most $16A\delta^2$ to zero and omit the charge beyond the table at radius seven for dimensions 43 and 44 or eight for dimensions 45 through 54. If one end survives then its true square root exceeds $4\sqrt A\delta$, so the other end has true square root above $3\sqrt A\delta$, giving room for the reserve there too. Two zero ends are valid by positivity.

### Two quadratic tests

Replace $1/(1-\kappa w)$ by its lower bound one on $0<Y\le1$ and by $1/(1-\kappa u)$ rounded down for $1\le Y\le1/u$. For an integer multiplier ordinate $m$ the script rounds $p_0 A_Z b^{-d}/(uS)$ up and $2p_0 A_Z J(b^2t^2/4)/S$ down using the cell bound. After incorporating these into the first two coefficients, write the resulting integers as $c,r$ and the lower cost coefficient as $j$. Multiplication by $Y$ requires
$$
 (r+j)Y^2+(c-2j)Y+j\ge0 .
$$
Test both endpoints of each interval and the discriminant whenever the quadratic is convex with vertex strictly inside. Zero is included in the polynomial test and $w=1$ is included in the second interval. In particular the integer coefficients use
$$
 D=1+\lfloor T p_0 A_Z b^{-d}/(uS)\rfloor,\qquad
 E_{\rm cell}=\lfloor 2T p_0 A_Z J_{\rm low}/S\rfloor,
$$
where $J_{\rm low}$ is the minimum over the relevant neighboring entries after dividing by $T$. Then $c=a-Dm$ and $r=\ell+E_{\rm cell}m$. The tests at $Y=1$ do not depend on the charge coefficient. The rounded constant penalty $D$ exceeds the linear credit $E$ in node (local code names), so $Y=1$ gives the necessary bound $m\le(a+\ell)/(D-E)$. The search caps $m$ at $3\cdot10^{17}$. The same rational cutting rule as in the smaller dimensions reduces the upper limit using each failed endpoint or vertex. A bisection fallback also returns only a tested value. Chord interpolation of the padded ordinates proves the entire cell for each fixed mark, including both one-sided limiting tests at switches. If the padded zero test fails, the node must lie strictly past $b_*$. The code sets the multiplier identically zero on each affected cell, where $g=0$ and the H tail proves (5) directly. This also proves the unbounded radial remainder.

## All triangles

[boxes_high.py](boxes_high.py) feeds tables to the scalar path of [cover.cpp](cover.cpp), which sorts sides $x\le y\le z$. If at most one window is nonzero, (4) follows from nonnegative midpoint terms. Otherwise $l<y<b_*$, $x<b_*$, $z\le x+y<2b_*$, and either $x>l$ or $z<b_*$. Cover this region with half-open boxes on the radial grid, starting with widths $k=1024$ grid steps. Use ordered indices, retaining ties, and reject by inactivity or $z_{\min}>x_{\max}+y_{\max}$. Every undecided box yields all eight children before the same filtering. No test splits a grid cell. This covers both kinds of collinear boundary, positive sides tending to zero, exact support cutoffs and scale switches.

### Direct box test

Take the least normalized multiplier over all spanned cells, using both endpoint limits and a binary tree of interval hulls. There is just one switch, so the extreme scales occur in the first or last cell. Window minima are at endpoints and maxima are at the peak or an endpoint. Store floors at $L=10^8$ and add one for upper values, except on identically inactive boxes where zero is exact.

For each opposite side, interval-evaluate the median square from adjacent and opposite squares with the correct signs. Clip below at zero, round outward on mesh $1/N$, $N=4000$, scale by the extremes of $b^2$ and round outward again. The table covers $[0,144]$ and indices are checked. A final upper cap uses the triangle itself. Put $b_*=h+q$. If both adjacent sides are at most $b_*$, the squared median is at most $b_*^2$. Otherwise the opposite side $t$ and one adjacent side $r$ are at most $b_*$, and the other adjacent side is at most $r+t$. Hence
$$
 Y_t\le \frac{r^2+(r+t)^2}{2}-\frac{t^2}{4}
 =(r+t/2)^2\le 9b_*^2/4.
$$
All spherical scales are at most one. Thus it is valid to cap the upper index at $\lceil 9N b_*^2/4\rceil$, even when the rectangular extension crosses that index. This prevents an out-of-table query on the coarsest boxes even in dimension 54. The cosine uses sign-sensitive interval division and clipping to $[-1,1]$ on mesh $1/D$, $D=32000$. Intersect with bounds from
$$
 1+z_t=\frac{(r+s)^2-t^2}{2rs},\qquad
 1-z_t=\frac{t^2-(r-s)^2}{2rs}.
$$
Both numerators are nonnegative on real triangles, so a positive lower numerator may be divided by the largest denominator. When a side has lower endpoint zero its whole window is zero, so the denominator guard for terms involving that direction is immaterial.

For $-J$ the upper table is the negative of a lower table for $J$. At scale $B_0=10^{10}$ subtract
$$
 \left\lceil \frac{100 B_0}{8N^2(d+2)^2}\right\rceil +1+1
$$
from the floored square sample before negation. The ceiling pays the chord loss by the second-derivative bound above. The **$1+1=2$** additional units pay separately for the absolute square-sampling error and the integer floor in the conversion to $B_0$. The latter is conservative on the lower side. The code in [boxes_high.py](boxes_high.py) rounds the curvature allowance upward independently of these two units.

For $Z$ use $B_1=10^8$ through dimension 53 and $B_1=10^9$ in dimension 54. Let $P_j$ here denote the upward derivative bound of order $j$ for $Z$. In each normalized Gegenbauer differentiation the factor for degree $i$ is $i(i+d-2)/(d-1)$ before reducing degree by one and raising dimension by two. For each interior knot, add $\lfloor B_1 P_4/D^4\rfloor+10$ to the absolute centered second difference of the floored ordinates. This bounds $B_1|Z''|/D^2$ with room for the chord error of the second derivative since $1/12+1/8<1$. The ten units cover rounding of the derivative allowance and the four units of total absolute difference weights, including the negligible Horner error. Use the global $P_2$ bound at the right endpoint.

At the left endpoint the checker also evaluates the exact rational second derivative at $x_*=-1+D^{-3}$. For this auxiliary point the mean value theorem gives precisely the allowance
$$
 \frac{B_1}{D^2}|Z''(-1)-Z''(x_*)|\le \frac{B_1 P_3}{D^5}.
$$
The code takes the larger of the padded auxiliary estimate and the first interior estimate. It retains $\lfloorB_1 P_3/D^3\rfloor+2$ as the increment. Before integer rounding this is conservative by a factor $D^2$ for the auxiliary comparison. For the ordinary grid point $-1+1/D$ the direct MVT term really is $B_1 P_3/D^3$ because the displacement is $1/D$. The two extra units more than cover both floors. For each angular knot divide the maximum of the local bounds there and at its two neighbors by eight and floor the result. Adding two further units covers this last floor and the downward sampling error. In detail, the division floor loses at most $7/8$, the value floor less than one and the Horner error less than $1/8$.

The following values allow direct checks of both rounding rules. The kernel column is the entire subtracted pad, including the two units above. The final column gives the increment added to the larger left estimate.

| $d$ | Kernel pad at $10^{10}$ | $P_3$ | $\lfloor B_1 P_3/D^3\rfloor+2$ |
|---:|---:|---:|---:|
| 43 | 6 | 96408711 | 296 |
| 44 | 6 | 91491986 | 281 |
| 45 | 6 | 85178947 | 261 |
| 46 | 6 | 78653904 | 242 |
| 47 | 6 | 82947786 | 255 |
| 48 | 6 | 86510827 | 266 |
| 49 | 6 | 87100976 | 267 |
| 50 | 5 | 110267754 | 338 |
| 51 | 5 | 116906466 | 358 |
| 52 | 5 | 113808723 | 349 |
| 53 | 5 | 128835635 | 395 |
| 54 | 5 | 134717596 | 4113 |

Both [boxes_high.py](boxes_high.py) and [replay.py](replay.py) require the abscissa $-32767999999999/32768000000000$, displacement $1/32768000000000$, the separate curvature, sampling and rounding allowances, $P_3$, the exact scaled auxiliary bound $B_1P_3/D^5$ and the retained increment. The table construction checks the increment actually added. Convert every angular upper ordinate from scale $B_1$ to $10^8$ by a ceiling division, including for negative values.

Keep the signed padded ordinates through interpolation. For a whole range take the largest ordinate at any covered grid node including both rounded outer nodes, using a binary tree of hulls. This bounds the piecewise linear interpolant. Cap the upper bound by zero for $-J$ and by the rounded global bound for $Z$. An angular term with either window identically inactive can be omitted before cosine division. Use the upper window product for a positive angular upper bound and the lower one for a negative bound. The resulting lower sum at scale $10^8$ proves (4) when nonnegative.

### Second test in the central cube

For $k\le32$ the checker can also close boxes by a multilinear estimate. [cube.py](cube.py) uses $[\ell,r]=[h-.09,h+.17]$. Every triple there forms a triangle. Indeed $r^2<2\ell^2$ is checked, so every angle is acute and the cosine increases in either adjacent length. On this cube the scale is one, and the multiplier is continuous and linear in each cell by the matching endpoint assertion.

Here and below derivative bounds are in length units. For the normalized multiplier $m_1/(p_0 A_Z)$ let $M_0,M_1,M_2$ bound values, first differences times $G$, and second differences times $G^2$ in absolute value. For $J$ on $[\ell^2-r^2/4,r^2-\ell^2/4]$ the script computes bounds $J_0,J_1,J_2$ on values and the first two derivatives. Use the squared-variable mesh $1/N$ with five extra steps at either end. Second differences have the centered-difference loss $16/(12N^2)$ for estimating $J''$ at nodes and an additional $16/(8N^2)$ for chord interpolation of $J''$ between adjacent nodes. This uses $|J^{(4)}|\le16$ and the linear interpolation remainder. A one-sided estimate $|J'''|/N$ is unnecessary. The code allows $16/N^2$ after padding by eight units for differences of samples floored at $10^{15}$. A first difference gives a derivative at some intervening point, so add $J_2/N$ to the padded bound and then $J_1/N$ for values. The extra table steps allow the derivative estimates to be used on every cell meeting the target interval, with their neighboring samples.

For $Z,Z',Z''$ compute bounds $P_0,P_1,P_{22}$ by absolute Bernstein ordinates on eight equal pieces of
$$
 [1-r^2/(2\ell^2)-.01,\ 1-\ell^2/(2r^2)+.01].
$$
For a degree-$n$ polynomial translated and scaled to the unit interval, the coefficient of degree $j$ contributes with multiplier $\binom ij/\binom nj$ to ordinate $i\ge j$. The cosine lies in this interval by monotonicity. With $z_{\min}=1-r^2/(2\ell^2)$, the opposite-side first and second absolute derivative bounds are
$t_1=r/\ell^2,t_2=1/\ell^2$. For an adjacent variable $a$ and other adjacent side $c$, use
$z'=1/c-z/a$ and $z''=(1/c-2z')/a$.
Bounds are $a_1=1/\ell-z_{\min}/r$ and $a_2=\max(1/\ell,2a_1)/\ell$.

For one cyclic midpoint term the sum of three separate pure second derivative bounds within cells is at most
$$
 B_m=M_2J_0+M_1J_1r+M_0(9r^2J_2/4+5J_1/2).
$$
Indeed the absolute first derivatives of the median square are bounded by $r,r,r/2$ and the second by $1,1,1/2$. This bound works also for pure second differences across grid nodes, with division by the squared step. Expand the second difference of a product into one value times the second difference of the other factor in each direction plus the two products of first differences. For the multiplier variable the latter two give $2M_1J_1r/2$. This argument does not assume differentiability at a multiplier knot.

For the angular term the corresponding sum is at most
$$
 B_p=P_{22}(t_1^2+2a_1^2)+P_1(t_2+2a_2+8a_1/q)+16P_0/q^2
$$
by the window and cosine derivative bounds. Summing over the three rotations gives curv, an integer upper bound for $3(B_m+B_p)$.

To see why these bounds suffice even across knots, fix two coordinates. If the pure second derivative within cells and the scaled centered second differences at interior nodes are bounded above by $B$, subtract $Bx^2/2$. The resulting function is concave within each cell and its node values form a concave sequence. Hence it dominates the chord between the outer nodes. Restoring the quadratic costs at most $B(k/G)^2/8$. Iterate along the three axes using nonnegative interpolation weights. It therefore suffices for all eight vertex lower sums to exceed $\mathrm{curv}\,k^2/(8G^2)$. Vertex evaluation rounds up linear interpolation of the padded $-J,Z$ ordinates at the exact median square and cosine, with nonnegative clipping on $J$ afterwards. This test is independent of where the minimum lies inside the cube.

### Native checks and replay

The scalar path in [cover.cpp](cover.cpp) validates lengths, scale codes, matching interior multiplier knots, the stream end and table ranges. With $G=12800$, write $b=G(h+q)$. The last possible top-level box ends no later than $1024\lceil2b/1024\rceil$. Its indices and the maximum squared-median lookup are checked from the header before traversal.

| $d$ | $b$ | Last possible box end | `endgrid` | $\max Y_t$ bound | `max_y_tri` index at $N=4000$ |
|---:|---:|---:|---:|---:|---:|
| 43 | 84096 | 168960 | 169472 | 97.121025 | 388485 |
| 44 | 85504 | 171008 | 172288 | 100.400400 | 401602 |
| 45 | 87040 | 174080 | 175360 | 104.040000 | 416160 |
| 46 | 88448 | 177152 | 178176 | 107.433225 | 429733 |
| 47 | 89984 | 180224 | 181248 | 111.197025 | 444789 |
| 48 | 91392 | 183296 | 184064 | 114.704100 | 458817 |
| 49 | 92800 | 186368 | 186880 | 118.265625 | 473063 |
| 50 | 94336 | 189440 | 189952 | 122.213025 | 488853 |
| 51 | 95744 | 191488 | 192768 | 125.888400 | 503554 |
| 52 | 97280 | 194560 | 195840 | 129.960000 | 519840 |
| 53 | 98688 | 197632 | 198656 | 133.749225 | 534997 |
| 54 | 100096 | 200704 | 201472 | 137.592900 | 550372 |

The kernel table has indices through 576000. Every header satisfies the limit 204000. For $E=204000$, squares of sums are at most $4E^2$. Geometric numerators including mesh multiplication are bounded by $4E^2\cdot32000=5\,326\,848\,000\,000\,000<2^{63}-1$. All grid-index additions in ordinary `int` use at most a few multiples of $E$, and the cube vertices lie strictly inside the radial array. Rate products after outward rounding use 128-bit numerators. In the cube the exact median arguments are strictly below 144, and the acute cosines are strictly between zero and one. A linear interpolation numerator has magnitude at most $\max(4G^2,2E^2)10^{14}$ by the nonnegative weights. The absolute multiplier-times-kernel product is at most $3\cdot10^{27}$ before division, and the two-window product at most $(10^8+1)^2$. The angular product after reducing the window scale is below $10^{14}(10^8+3)$. Each of the three cyclic contributions after reduction is bounded by $3\cdot10^{17}+2\cdot10^{14}$ in magnitude. Their sum fits signed 64 bits. Even using the entire allowed signed 64-bit magnitude for the vertex sum and for the positive curvature, the two cleared products are bounded by $2^{63}\max(8G^2,32^2\cdot10^8)<10^{30}<2^{127}-1$. The code checks every narrowing of a wide quotient. In the NumPy tables $0\le W\le10^8$, window squares are formed from Python integers, and even second differences of the nonnegative capped multiplier array have magnitude at most $6\cdot10^{17}$. The kernel differences at scale $10^{15}$ have magnitude below $4\cdot10^{15}+8$. Multiplication of those bounds by the grid factors uses unbounded Python integers.

Both paths count each tested node after geometric rejection. Every unproved width-one box increments the native unresolved counter. The executable prints all levels and the counters and fails on a nonzero unresolved count. The driver in [native.py](native.py) reads both totals from that output. [replay.py](replay.py) compiles once with `-DNDEBUG` and fatal signed-overflow checks, then runs each row sequentially. It verifies level order, child count bounds, sums, final unresolved counts, strict endpoint arithmetic, [expected.txt](expected.txt) and all 182 lines in [levels.txt](levels.txt). See [summary.md](summary.md) for the precision of each row.
