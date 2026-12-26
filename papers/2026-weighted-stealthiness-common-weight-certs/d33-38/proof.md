# Continuum separation in dimensions 33–38

## Scope and conventions

We use the analytic implications of T59 §§4, 6, 8, 9 and T64 §8 in the form recorded by T72 and audited by T75. In particular, we take the stationary attainment and equality rigidity theorem as input. The scripts certify the inequalities needed by those implications. Write $V=\pi^{d/2}/(2^d\Gamma(1+d/2))$ for the volume of the radius-half ball, with Fourier phase $2\pi$, and $f_d=1/\Delta_{\rm LP,d}$. The two constants $C_d,b$ are taken from the exact thousandths in params.py. The window divisor $C$ has a different role.

Only discovery uses numerical optimization. Each saved pair of coefficient lists, or integer numerator and list in the primal case, is read back as exact data. A binary floating point fit gives no sign information for the proof. Floating point diagnostics in the logs are for orientation. The assertions, integer floors and strict inequalities are decisive.

## Primal upper endpoint

Let $D_0=10^{11}$. The degree is 79. For $\alpha=d/2-1$ use the polynomials $2^j j! L_j^{\alpha}(y/2)$, beginning with 1 and $d-y$. The next term is $(4j+d-y)$ times the current one minus $2j(2j+d-2)$ times the previous one. Clearing all denominators with $2^{79}79!$, the script forms the negative spatial sum and the Fourier sum with signs $(-1)^j$. They are the Gaussian Laguerre Fourier pair with $y=4\pi r^2$ before dilation. The Gaussian is positive.

For a coefficient of index i insert the factor $D_0^{79-i}$ and translate by twice the stored integer R for the spatial test, by zero for the Fourier test. Compactify the remaining nonnegative variable by $128D_0 t/(1-t)$, clearing $(1-t)^{79}$. Dividing the transformed power factors by the binomial coefficients gives Bernstein ordinates, scaled by $79!$. Exact integer de Casteljau halving proves both signs on the entire half-lines. The polynomial constants satisfy $P(0)<0<Q(0)$.

The primal LP bound squared in units of $D_0^{-2}$ is bounded above by
$$
 (R/(8D_0))^d (D_0 P(0)/Q(0))^2 / \Gamma(1+d/2)^2 .
$$
For even d the gamma factor is an integer factorial. For odd d its square is $\pi[d!/(2^d\lfloor d/2\rfloor!)]^2$, using the lower bound on pi in this denominator. In Machin's identity $16\arctan(1/5)-4\arctan(1/239)$ the alternating truncation counts are $(20,7)$ below and $(21,8)$ above. Integer square root of the floored upper rational, plus one, gives the strict upper numerator. The same bracket verifies $518.249022660814911<12!/\pi^{12}<518.249022660814912$. Summary checks that its lower endpoint, rounded down from $1/C_d$ at scale $10^{11}$, is consistent with the strict upper.

## Dual measure and tails

Write $O_m(z)={}_0F_1(m/2,-z^2/4)$ in hypergeometric notation with no numerator parameters. This is the characteristic function of a coordinate of spherical probability. Use $R=39/16$ in d=37 and $R=5/2$ elsewhere, with $U=(2R)^d$. The positive spatial shells $(x,a)$ lie in $[1,R]$. The other positive coefficients $(w,b_j)$ have $16\le w\le96$ and $Rw\ge32$. At the spatial origin use mass $C_d$, and outside radius R use density $G(r)/V$, where
$$
 G(r)=1+\sum_j b_j O_d(w_jr).
$$
With $t=2\pi|\xi|$ the ordinary Fourier density is
$$
 S(t)= C_d+\sum aO_d(xt)-U\left[O_{d+2}(Rt)+\sum b_j I(t,w_j)\right], \quad I(t,w)=d\int_0^1 u^{d-1}O_d(Rtu)O_d(Rwu)\,du .
$$
The remaining Fourier measure consists of the central mass $1/V$ and positive frequency shells from the untruncated density. Integrating the radial differential equation gives
$$
 I(t,w)=\frac{t^2O_{d+2}(Rt)O_d(Rw)-w^2O_d(Rt)O_{d+2}(Rw)}{t^2-w^2}.
$$
The integral defines the smooth continuation at every resonance. Interpolation uses this global smooth function, with the quotient used only at checked nonresonant nodes. Spatial positivity of G is needed only at and beyond R. Once both signs are proved, the LP pairing gives
$\widehat F(0)/V\le\int\widehat F\,d\widehat\mu=\int F\,d\mu\le C_d F(0)$, hence $f_d\le C_d$.

For $p=(m-1)/2$ set $Y=z^p O_m(z)$, $q=1-p(p-1)/z^2$. Then $Y''=-qY$ and $(Y^2+Y'^2/q)'=-q'Y'^2/q^2\le0$ on $z\ge32$. All eight starting energies are checked in each run.

| m | $1024-p(p-1)$ | envelope constant $c_m$ |
|---:|---:|---:|
|33|784|206 × 10¹⁵|
|34|768.25|118 × 10¹⁶|
|35|752|685 × 10¹⁶|
|36|735.25|404 × 10¹⁷|
|37|718|242 × 10¹⁸|
|38|700.25|147 × 10¹⁹|
|39|682|91 × 10²⁰|
|40|663.25|571 × 10²⁰|

At 32 divide the energy by $32^{m-1}$, using $O_m'=-z O_{m+2}/m$. The computed value plus $10^{-30}$ must be below $c_m^2/32^{m-1}$. This padding exceeds the effect of the fixed-point errors below, even with both function values bounded in magnitude by 2. Thus $|O_m(z)|\le c_m/z^p$. The rational bound $B_m(z)$ used in the script replaces the denominator by $10^{-8}\lfloor\sqrt{\lfloor10^{16} z^{m-1}\rfloor}\rfloor$.

For d=33,34,37,38 the exterior test starts its tail at $R+23/32$, which equals $101/32$ in d=37 and $103/32$ in the other three. Compact verification runs from R to that point. For d=35,36 the tail starts at R. At this tail start E the test is $g_0=1-\sum b_jB_d(w_j E)>0$. The S tail starts at $T=23\cdot300/64=107.8125$ for d=33 through 36 and $T=23\cdot301/64=108.171875$ for d=37 and 38. Both exceed 96. The second choice avoids a near or exact resonance on the interpolation mesh. All sample spacings remain dyadic. From $C_d$ subtract the absolute shell and ball bounds at T, and subtract for each I term its absolute quotient bound using the separate envelopes in the numerator. The decreasing factors $t^2/(t^2-w^2), w^2/(t^2-w^2)$ and decreasing envelopes justify this single test $s_0>0$ throughout the tail.

## Fixed-point arithmetic and compact dual proof

At every dyadic argument $0\le z\le340$, use $Q=2^{320}$, $P=2^{344+\lfloor3z/2\rfloor}$, $n=140+\lfloor7z/5\rfloor$. The series denominator at index j dominates $(2j)!$. The alternating remainder is at most the first omitted term, bounded by $\exp(ez-2n-2)\le\exp(-280)$ by the factorial lower bound and $\log x\le x-1$. Accumulated Horner floors cost at most $\exp(z)/P$, and the final conversion costs at most $1/Q$. The GMP routine uses signed floors. Flooring a quotient by a positive power of two and then by a positive integer equals flooring by their product. Thus the error is below $\epsilon=3/Q$. All degrees and shift counts are small ordinary integers. The decimal buffers exceed the result sizes since $|O_m|\le1$, and the radial Horner input sum in integer units is checked below $10^{900}$.

The verifier checks $(t^2+w^2)/|t^2-w^2|<10^9$ at every quotient evaluation, and $\sum a+U(1+\sum b_j)<10^{54}$ after repair. Each rational-to-integer truncation costs at most one unit. The propagated loss is bounded by the exact comparison
$$
 10^{12}\left[10^{54}(10^9(2\epsilon+\epsilon^2)+1/Q)+1/Q\right]<10^{-9}.
$$
This covers the simpler G computation also.

On each compact interval use 24 equally spaced samples, spacing h, degree 23. The normalized 24th spherical moment is $\mu=\prod_{j=0}^{11}(2j+1)/(d+2j)$. Uniform derivative bounds are
$$
 M_G=\mu\sum b_j w_j^{24},\quad
 M_S=\mu\left[\sum a x^{24}+UR^{24}\left(1+\sum b_j[(32/(Rw_j))^{d+24}+2B_d(Rw_j)]\right)\right].
$$
For the integral split at $u=32/(Rw)$, applying the energy estimate above the split and $d/(d+24-p)\le2$. In grid units the interpolation product on cell k is at most $(k+1)!(23-k)!\le23!$. Consequently the loss is at most $M h^{24}/24$. For the Bernstein conversion, each Lagrange numerator is a product of linear Bernstein factors with endpoints $(-j,23-j)$, omitting the node's own index. The integer conversion matrix has scale $(23!)^2$ and every absolute row sum is tested below $10^{12}$ times that scale. All Bernstein coefficients must strictly exceed the interpolation loss plus $10^{-9}$. Otherwise bisect. Accepted leaves cover the closed compact domains with no omitted segments.

## Radial certificate

Use $W(r)=\max(0,1-((r-h)/0.35)^2)^2$, $w=W/C$. Use degree 135 in d=33 through 37 and degree 147 in d=38 for the Laguerre pair
$$
 F(r)=e^{-y}\sum f_i L_i^{d/2-1}(2y),\quad y=\pi s^2r^2,\qquad
 H(r)=s^{-d}e^{-z}\sum(-1)^i f_i L_i^{d/2-1}(2z),\quad z=\pi r^2/s^2 .
$$
The angular polynomial $P$ has degree **at most 20**, with nonnegative coefficients $p_i$ in the normalized Gegenbauer basis for dimension d. Put
$$
 J(x)=O_{d+2}(\pi\sqrt{x})^2,\quad
 N=H+2p_0 w-P(1)w^2,\quad D=b-2J(r^2/4),\quad M_s=C^2N/D .
$$
Here $0\le J\le1$, so $D\ge b-2>0$. All decimals specifying parameters are exact.

| d | h | C | s | radial grid G | top | end | largest stencil radius |
|---:|---:|---:|---:|---:|---:|---:|---:|
|33|5.06|5420000|2.25|3200|17312|35136|35137/3200|
|34|5.17|7740000|2.27|4800|26496|53504|53505/4800|
|35|5.28|11000000|2.30|3200|18016|36544|36545/3200|
|36|5.39|15600000|2.32|4800|27552|55616|55617/4800|
|37|5.52|22530000|2.35|5200|30524|61560|61561/5200|
|38|5.64|32050000|2.38|6800|40732|81976|81977/6800|

The control uses d=24, h=4, C=196560, s=2, radial degree 87 and angular degree at most 16. It stops after the origin and half-line tests.

For Machin's formula take the floor at scale $10^{175}$ of the (140,42) truncation combination. Add two units for the upper endpoint. The code compares these rationals to the rigorous (140,43) and (141,42) bounds. After power conversion, half-line tests on $-F$ for $r\ge1$ and H for $r\ge h+0.35$ omit the positive Gaussian. Round the starting y and z down at scale $10^{14}$ using lower pi, substitute the start plus $32t/(1-t)$ and verify integer-scaled Bernstein signs. This enlarges the domains. For $H(0)-p_0-VbF(0)$, $F(0)>0$ permits the upper volume bound using upper pi. For odd d this is $\pi_{\rm hi}^{\lfloor d/2\rfloor}\lfloor d/2\rfloor!/d!$. In the control, lower pi instead gives an upper origin ceiling, strictly below 518.250.

### Evaluation and interpolation losses

Use $Q=10^{160}$, radial variable $r^2/169$, and degree at most 147. All stencil radii are below 13. The absolute sum of rescaled polynomial coefficients at upper pi is below $10^{105}$. Rounding coefficients and flooring products cost less than $297/Q$ for the radial polynomial. For the exponential, $169\pi_{\rm hi}/s^2<128$. Use degree 109 on the reduced interval of magnitude below one and seven squarings. Each squaring amplifies the preceding error by at most three and costs one floor. The checked bound is
$$
 [3^7(1/110!+200/Q)+3^7/Q]10^{105}<10^{-35}.
$$
The change from the pi bracket in the polynomial is at most 147 times its relative width times $10^{105}$. The change in the exponential costs at most 169 times its absolute width times that sum. With the product floor this gives absolute H error below $10^{-34}$.

Use $x/100$ for the ball series on $[0,100]$. Since $\mathrm{end}=2\,\mathrm{top}+512$, every outward-rounded query has a smaller adjacent upper index at most top plus 512 and the larger at most end. The verifier checks their squared sum is at most $200G^2$ and $\mathrm{end}^2\le400G^2$. This covers $(a^2+c^2)/2$ and $r^2/4$, including stencils used for the denominator. Negative median lower limits are clipped to zero. Degree 87 suffices, with the index-88 alternating term at 100 below $10^{-40}$ and subsequent ratios decreasing below one. The pi variation is at most 10 times bracket width for the ball function by its characteristic function representation. Including Horner loss below $177/Q$, J is accurate to $10^{-38}$. Angular Horner loss is below $43/Q$. The radial tables allow $10^{-20}$ for all these errors and intervening floors. In particular the window numerator operations have error below $10^5/Q$ apart from H, since $P(1)<9000$, $C\ge1$ and $0\le W\le1$. Additional cut checks use $10^{-25}$ for H and $10^{-35}$ for J, exact W and P, and upper D from lower J.

For the global fourth derivative use Plancherel and Laguerre orthogonality,
$$
 \|F\|_2^2=(2s^2)^{-d/2}\sum f_i^2 L_i^{d/2-1}(0).
$$
Two integer square roots plus two produce a candidate upper bound, confirmed by a strict fourth-power comparison. Outside the unit ball F is nonpositive. Thus the fourth absolute moment times $(2\pi)^4$ is at most $|H^{(4)}(0)|$ plus twice the corresponding absolute integral inside the ball. The former is below 4 by the exact first three coefficients. Cauchy–Schwarz bounds the latter doubled integral below 496 using the eighth coordinate moment $2^d V\,105/\prod_{j=1}^4(d+2j)$. Hence $|H^{(4)}|<500$. For $H''$ the centered second difference and chord losses sum to at most $500(1/12+1/8)/G^2<1/90000$, with room for $4G^2\,10^{-34}$. 

Writing $q=0.35$, the window satisfies $|W'|\le8/(3\sqrt3 q)<4.5$ and both $|W''|$ and $|(W^2)''|$ are at most $8/q^2<66$ on each smooth piece, by direct differentiation. The first derivatives match at support endpoints. Add $66(2p_0/C+P(1)/C^2)$ to the numerator curvature in the window. On each cell up to top, the minimum endpoint value minus curvature divided by $8G^2$ and the rounding allowance is positive, or all 257 endpoints of the 256-way subdivision pass with the same curvature divided by $8(256G)^2$. Beyond top the half-line proof applies. This proves global nonnegativity before clipping negative coarse lower bounds to zero. For D, the representation of $J(r^2/4)$ as a product of characteristic functions gives $|D''|\le\pi^2/(d+2)<2$, and $|D'|\le2$ by the same second moment. The denominator upper bound therefore adds $1/(4G^2)$ and the rounding allowance.

## Triangle verification

For a triangle with opposite side r and adjacent sides a,c define
$$
 x=(a^2+c^2)/2-r^2/4,\qquad z=(a^2+c^2-r^2)/(2ac).
$$
We verify nonnegativity of the cyclic sum
$$
 {\cal T}_s=\sum_{\rm cyc}[M_s(r)J(x)-W(a)W(c)P(z)] .
$$
A zero adjacent side makes the angular term zero. For sides $(0,r,r)$ the complete expression is
$$
 M_s(0)J(r^2)+2M_s(r)J(r^2/4)-W(r)^2P(1).
$$
On the closed window support the corrected kernel minimum proves the first term alone exceeds $P(1)$. Elsewhere use nonnegativity of the midpoint terms. At collapse the result is $3M_s(0)>0$.

### One-dimensional tables

Use angular spacing $1/L$, $L=32000$, scale $10^8$, and kernel spacing $1/B$, $B=1000$, initial scale $10^{14}$ reduced to $10^9$ for traversal. For angular derivative order j use the sum over i of
$$
 p_i\prod_{\ell=0}^{j-1}\frac{(i-\ell)(i+d-2+\ell)}{d-1+2\ell}.
$$
This follows by normalized Gegenbauer differentiation and the unit bound on each resulting spherical polynomial. The exact sums are strictly below $150000000$ and $5\cdot10^9$ for orders three and four. The kernel bounds at these orders are $(\pi_{\rm hi}^2/(d+2))^j$, by differentiation of the ball series and the product rule. In particular the fourth is below 1.

For grid density H, scale D and fourth derivative bound M, let z be the largest adjacent absolute second difference of stored integer ordinates covering a cell's endpoint stencils. A centered second difference averages the second derivative with triangular weights, costing $M/(12H^2)$, and chord interpolation costs another $M/(8H^2)$ for that derivative. Hence the chord loss in ordinate units is at most
$$
 (z+4+\epsilon)/8+5MD/(192H^4)
$$
in the interior, where $\epsilon<10^{-10}$ covers the underlying evaluation errors. The code adds to P or subtracts from J the correction
$\lfloor z/8\rfloor+4+\lfloor MD/(4H^4)\rfloor$ at nodes, using the maximum for either adjoining cell. Even allowing for both floors this covers the loss and the one-unit ordinate flooring with room to spare. At boundary cells transport the missing second derivative one step using the third derivative bound. The angular cost is at most $150000000\cdot10^8/(8L^3)<600$ units, covered at the first and last two nodes. The kernel cost is below $1/8$ unit, covered by the interior spare room.

At the left endpoint use the exact ceiling of $10^8P(-1)$. When $LP''(-1)>150000000$ the first cell is convex and the chord through upper values suffices. This occurs only in d=33. The test uses exact power coefficients. Otherwise, with $p_3^*$ the exact third derivative majorant, raise the second node if needed to the scaled ceiling of
$$
 P(-1)+P'(-1)/L+\max(0,P''(-1)+p_3^*/L)/(2L^2).
$$
Taylor's inequality and $t^2\le t/L$ on the first cell prove the resulting linear upper bound. Raising this node preserves the next cell's enclosure.

### Direct boxes and coverage

Order the three sides. Fewer than two active windows require no angular check. Otherwise the middle side lies strictly inside the support and the largest side is less than twice the upper support endpoint. Use grid indices in units of $1/G$, starting with side length k=512 and halving k. For ordered lower indices $X,Y,Z$, selection requires
$$
 Y<\mathrm{top},\quad Y+k>\mathrm{low},\quad
 (X+k>\mathrm{low}\ \text{or}\ Z<\mathrm{top}),\quad Z\le X+Y+2k .
$$
These necessary tests retain the canonical box obtained by rounding each side down, even for a degenerate triangle. Rounding preserves order and gives a child of the preceding canonical box. All eight children of every unresolved parent are considered.

The direct test uses the minimum of nonnegative lower radial multipliers over cells, in units $10^{-6}$ and capped at $10^{15}$ integer units. The window is monotone on each grid cell because center and endpoints are grid nodes. Lower window entries use the smaller endpoint minus one unit, clipped to zero. Upper entries use the larger plus two units, clipped at $10^7$, with zero retained if both endpoints vanish. The first nonzero node has at least one integer unit by exact check. Bound the median argument by interval squares with its negative lower bound clipped to zero. For z take bounds on numerator and denominator separately, using the smaller denominator for a negative lower or positive upper numerator and the larger denominator otherwise. Clip to $[-1,1]$. When a lower adjacent side is zero the corresponding window vanishes on the entire box. Outward rounding to grid nodes and overlapping power-of-two interval extrema cover the full ranges by the chord bounds. Kernel lower bounds can be clipped at zero. For a positive upper bound on P use upper windows in its subtracted contribution, otherwise lower windows. All signed divisions round downward.

### Secondary curvature

The verifier uses eight nested cubes $[u,v]^3=[h-\delta,h+\delta]^3$ for $\delta=0.02,0.04,\ldots,0.16$, choosing the smallest enclosing one. Ordering of lower corners and equal cell widths suffice for containment. The outermost ratio is at most $5.22/4.90=261/245$. All these cubes consist of nondegenerate triangles. The median slice is $[u^2-v^2/4,v^2-u^2/4]$. The cosine slice is exactly
$$
 [1-v^2/(2u^2),\,1-u^2/(2v^2)]\subset[0.38,0.60]
$$
since adjacent derivatives are positive and the opposite derivative negative. First and pure second cosine derivatives are bounded respectively by $t=v/u^2$ and $1/u^2$, using $v^2<2u^2$ in the explicit derivatives. On the outer cube $W\ge(1-(16/35)^2)^2=(969/1225)^2$. The minimum floored table entry is 6257132, and the downward-adjusted minimum is exactly 6257131 in units of $10^{-7}$.

Let $m_j,k_j,a_j$ bound the uniform norms of the order-j derivatives of $M_s,J,P$ on these slices. For $C^2N$ use second derivative bound $n_2$ as above. Set $g=b-2$. Bound $m_0$ by the maximum absolute scaled numerator ordinate plus $n_2/(8G^2)+1$, divided by g. Bound $m_1$ by the maximum absolute scaled grid slope plus $n_2/G+1+2m_0$, divided by g. The added ones cover all rounding. Then $m_2=(n_2+4m_1+2m_0)/g$ suffices by differentiating the quotient identity twice.

Use raw grid differences of orders j=0,1,2 for J and P with $2^j$ ordinate units for rounding. For J allow $1/10000$ extra curvature, since two cells of transport from a triangular average cost at most $2(\pi_{\rm hi}^2/(d+2))^3/B<1/10000$. Add $k_2/B$ and $k_1/B$ in turn for the first and zeroth orders, plus $10^{-12}$ each. For P include one extra grid node at both ends of the cosine slice. The centered and interpolation curvature allowances total $5\cdot5\cdot10^9/(24L^2)<2$, covered by adding 2. Add $a_2/L$ then $a_1/L$ for the lower orders.

A bound on the sum of the three separately taken pure second-derivative suprema for the whole triangle expression is
$$
 3\left[k_0m_2+vk_1m_1+
 m_0(9v^2 k_2/4+5k_1/2)+132a_0+18a_1t+
 3(a_2t^2+a_1/u^2)\right].
$$
The median first derivatives have squared sum bounded by $(1+1+1/4)v^2$, the absolute pure second derivatives sum to $1+1+1/2$, and the multiplier cross term uses the opposite derivative of magnitude at most $v/2$. The two windows contribute $2\cdot66$ and four cross factors contribute $4\cdot4.5$. The inner three counts cosine coordinates and the outer three counts cyclic terms. Round the expression up by taking its floor plus one. For $k\le16$ all eight vertex lower values at scale $10^{12}$ must exceed $\lfloor\mathrm{curv}\,k^2 10^{12}/(8G^2)\rfloor$. Strict comparison suffices for the unrounded loss by integrality. Successive linear interpolation then proves positivity on the whole box. The terminal unresolved count is zero in every run.

### Signed ranges and independent checks

Use 64-bit signed NumPy arrays for traversal and arbitrary precision for the preliminary estimates. The raw angular and kernel magnitudes are below $9001\cdot10^8$ and $2\cdot10^{14}$. Before traversal the corrected angular and kernel magnitudes are bounded respectively by $9001\cdot10^8$ and $10^9$, and both adjacent differences by $2\cdot10^9$. Coordinate products for range queries are bounded by $4\,\mathrm{end}^2\max(L,B)$. Only the secondary cube uses packed vertices. The largest possible packed coordinate is $(5.64+0.16)6800=39440<65536$, hence the three coordinates fit in 48 bits. Direct boxes can extend to index 81976 and keep three separate signed integers. The kernel interpolation numerator is bounded by $2\cdot10^9(4G^2)$, the angular one by $2\cdot10^9(2\,\mathrm{right}^2)$, with right the upper index in the secondary cube. The bounds use right because only secondary vertices undergo linear interpolation.

With $Z=9001\cdot10^8$, the two signed products are bounded by $Z(10^7+2)$ and $(\lfloor Z(10^7+2)/10^7\rfloor+1)(10^7+2)$, respectively. The resulting signed contribution is below $9.1\cdot10^{15}$ in magnitude. For the direct midpoint let $0\le m\le10^{15}$ and limit the nonnegative kernel j to $\lfloor10^{18}/(1+\lfloor m/1000\rfloor)\rfloor$. Compute
$$
 m\lfloor j/1000\rfloor+\lfloor m/1000\rfloor(j\bmod1000)
 \le mj/1000\le10^{18}.
$$
The running sum is bounded in magnitude by $3(10^{18}+9.1\cdot10^{15})$. For the vertex multiplier the checked integer upper bound is $9\cdot10^9$, giving a product at most $9\cdot10^{18}$ before division by 1000. All these are below $2^{63}$. The curvature numerator is checked even at k=16.

The largest conservative integer bounds used over these six dimensions are as follows.

| intermediate | upper bound on magnitude |
|:---|---:|
| packed index | 2⁴⁸ − 1 |
| coordinate times resolution bound | 860168265728000 |
| kernel interpolation numerator | 369920000000000000 |
| angular interpolation numerator | 6222054400000000000 |
| first signed window product | 9001001800200000000 |
| second signed window product | 9001003600410360042 |
| pre-division vertex midpoint | 9000000000000000000 |
| direct running sum | 3027300000000000000 |
| curvature numerator | 705280000000000000 |
| scaled vertex minimum for ranking | 2603080584620146688 |

The diagnostic ranking uses exact vertex excess multiplied by 128 at G=3200, 288 at G=4800, 169 at G=5200, or 289 at G=6800. These factors clear the loss denominator in table units. The verifier checks vertex minima have magnitude below $2^{53}$ before this extra multiplication. The hardest recorded boxes minimize that excess, the least accepted vertex value, and the positive direct lower bound among fully triangular boxes. A fully triangular box with zero direct bound is recorded separately. The independent audit evaluates all eight corners and the center of each selected box, plus collapse and $(0,h,h)$. It uses outward rational arithmetic at $10^{180}$, $\pi=4(\arctan(1/2)+\arctan(1/3))$ with 320 and 321 terms, the Laguerre three-term recurrence, exact normalized Gegenbauer recurrence and direct series through indices 420 for the exponential and 128 for the ball, bounding the tail by the next term once the ratios are below one. Each result is enclosed between consecutive positive multiples of $10^{-24}$. These checks supplement the exhaustive proof.

[Additional arithmetic checks](receipts/bounds.stdout) use the recorded data and a separate rational implementation. They invert the degree-23 evaluation matrix by elimination, recompute the eight seed energies by forward power series, obtain endpoint angular derivatives from the Gegenbauer differential equation and report exact cosine slices and outward median domain bounds. The inverse matrix row norm equals
$$
 \frac{1467011728308926746171926055123}{1449333816539852368125} < 10^{12}.
$$

The following outward integer bounds summarize the actual records. The angular search allowed degree at most 20. All six final polynomials have highest nonzero degree 17. The argument column bounds the outward median upper argument before rounding to kernel grid nodes. The coefficient column gives an exponent e such that the dual sum is below $10^e$.

| d | e | argument upper | ceiling of third derivative bound | ceiling of fourth derivative bound | floor of $P''(-1)$ |
|---:|---:|---:|---:|---:|---:|
|33|43|75.792650|7004796|101236852|162554|
|34|45|77.953778|9056636|118485564|−10523|
|35|45|81.970250|9905722|129193108|−33176|
|36|47|84.217178|11711265|148290809|−225911|
|37|48|87.885853|11628646|152010738|−254484|
|38|49|91.058955|11799338|158061641|−284357|

## From the inequalities to strict separation

In the common-mass argument of T59 §§8.1–8.3, normalized cost at most b bounds the sum of J about a midpoint by b. Removing both endpoints leaves at most $b-2J(r^2/4)$. Sum the triangle inequality over distinct ordered triples, using symmetry and $M_s/C^2=N/D$. The midpoint side is bounded by the ordered pair sum of N. At each center the angular sum over distinct neighbors is at least
$$
 p_0(\sum w)^2-P(1)\sum w^2
$$
by spherical positive definiteness with the diagonal subtracted. Cancelling the window-square terms leaves the off-diagonal sum of H bounded below by the sum over centers of $p_0[(\sum w)^2-2\sum w]\ge-p_0$ per center. With the autocorrelation diagonal retained, the finite counting and limit argument gives
$$
 \lambda(H(0)-p_0)\le\int H\,d\gamma\le\lambda^2 F(0).
$$
The strict origin inequality contradicts $\lambda\le V b$. Hence $r_{u,d}\ge b$. Under the T59/T64 convention of merged positive sites and centered diffraction including the origin, equality $r_{w,d}=f_d$ would force common mass by stationary attainment and zero variance, and thus $r_{w,d}=r_{u,d}$. Since $f_d\le C_d<b\le r_{u,d}$, this is impossible. With $f_d\le r_{w,d}$ we conclude
$$
 W_d<\Delta_{\rm LP,d}.
$$
The numerical gap bounds $r_{u,d}-f_d$ from below. The weighted strict inequality is qualitative.
