# Continuum separation in dimensions 39–44

## Scope and conventions

We use the analytic implications of T59 §§4, 6, 8, 9 and T64 §8 in the form recorded by T72 and audited by T75. In particular, we take the stationary attainment and equality rigidity theorem as input. The scripts certify the inequalities needed by those implications. Write $V=\pi^{d/2}/(2^d\Gamma(1+d/2))$ for the volume of the radius-half ball, with Fourier phase $2\pi$, and $f_d=1/\Delta_{\rm LP,d}$. The two constants $C_d,b$ are taken from the exact thousandths in params.py. The window divisor $C$ has a different role.

This extends T77. The new dual search solves a linear program on saved meshes after changing variables with fixed-point Gaussian elimination. Search constraints at local minima were added during mesh design. Only discovery uses numerical optimization. Each saved pair of coefficient lists, or integer numerator and list in the primal case, is read back as exact data. A binary floating point fit gives no sign information for the proof. Floating point diagnostics in the logs are for orientation. The assertions, integer floors and strict inequalities are decisive.

## Primal upper endpoint

Let $D_0=10^{11}$. The degree is 79. For $\alpha=d/2-1$ use the polynomials $2^j j! L_j^{\alpha}(y/2)$, beginning with 1 and $d-y$. The next term is $(4j+d-y)$ times the current one minus $2j(2j+d-2)$ times the previous one. Clearing all denominators with $2^{79}79!$, the script forms the negative spatial sum and the Fourier sum with signs $(-1)^j$. They are the Gaussian Laguerre Fourier pair with $y=4\pi r^2$ before dilation. The Gaussian is positive.

For a coefficient of index i insert the factor $D_0^{79-i}$ and translate by twice the stored integer R for the spatial test, by zero for the Fourier test. Compactify the remaining nonnegative variable by $128D_0 t/(1-t)$, clearing $(1-t)^{79}$. Dividing the transformed power factors by the binomial coefficients gives Bernstein ordinates, scaled by $79!$. Exact integer de Casteljau halving proves both signs on the entire half-lines. The polynomial constants satisfy $P(0)<0<Q(0)$.

The primal LP bound squared in units of $D_0^{-2}$ is bounded above by
$$
 (R/(8D_0))^d (D_0 P(0)/Q(0))^2 / \Gamma(1+d/2)^2 .
$$
For even d the gamma factor is an integer factorial. For odd d its square is $\pi[d!/(2^d\lfloor d/2\rfloor!)]^2$, using the lower bound on pi in this denominator. In Machin's identity $16\arctan(1/5)-4\arctan(1/239)$ the alternating truncation counts are $(20,7)$ below and $(21,8)$ above. Integer square root of the floored upper rational, plus one, gives the strict upper numerator. The same bracket verifies $518.249022660814911<12!/\pi^{12}<518.249022660814912$. Summary checks that its lower endpoint, rounded down from $1/C_d$ at scale $10^{11}$, is consistent with the strict upper.

## Dual measure and tails

Write $O_m(z)={}_0F_1(m/2,-z^2/4)$ in hypergeometric notation with no numerator parameters. This is the characteristic function of a coordinate of spherical probability. Use the dyadic cutoff R in the table below, with $U=(2R)^d$. The positive spatial shells $(x,a)$ lie in $[1,R]$. The other positive coefficients $(w,b_j)$ have $16\le w\le120$ in dimensions 39–42. In dimensions 43 and 44 they have $16\le w\le127$. All satisfy $Rw\ge32$. At the spatial origin use mass $C_d$, and outside radius R use density $G(r)/V$, where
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
|39|682|9100000000000000000000|
|40|2653/4|57100000000000000000000|
|41|644|361000000000000000000000|
|42|2497/4|2310000000000000000000000|
|43|604|14900000000000000000000000|
|44|2333/4|97700000000000000000000000|
|45|562|653000000000000000000000000|
|46|2161/4|4440000000000000000000000000|

At $m=46$ we have $p=45/2$, $p(p-1)=1935/4=483.75$ and the least margin is $2161/4$. Every smaller order used for the envelope has a larger margin. The derivative identity at 32 is evaluated with these separate function orders. The order 48 value enters only through differentiation at the starting point.

At 32 divide the energy by $32^{m-1}$, using $O_m'=-z O_{m+2}/m$. The computed value plus $10^{-30}$ must be below $c_m^2/32^{m-1}$. This padding exceeds the effect of the fixed-point errors below, even with both function values bounded in magnitude by 2. Thus $|O_m(z)|\le c_m/z^p$. The rational bound $B_m(z)$ used in the script replaces the denominator by $10^{-8}\lfloor\sqrt{\lfloor10^{16} z^{m-1}\rfloor}\rfloor$.

| d | R | E | T | largest allowed series argument from cutoffs |
|---:|---:|---:|---:|---:|
|39|5/2|103/32|7705/64|1545/4|
|40|11/4|111/32|7705/64|1665/4|
|41|11/4|111/32|7705/64|1665/4|
|42|11/4|111/32|8533/64|1665/4|
|43|3|119/32|9223/64|15113/32|
|44|3|119/32|9223/64|15113/32|

The exterior compact test runs from R to $E=R+23/32$. At E the test is $g_0=1-\sum b_jB_d(w_j E)>0$. The frequency tail starts at $T>\max_j w_j$. These endpoints give dyadic node spacings. From $C_d$ subtract the absolute shell and ball bounds at T, and subtract for each I term its absolute quotient bound using the separate envelopes in the numerator. The decreasing factors $t^2/(t^2-w^2), w^2/(t^2-w^2)$ and decreasing envelopes justify this single test $s_0>0$ throughout the tail.

## Fixed-point arithmetic and compact dual proof

At every dyadic argument $0\le z\le480$, use $Q=2^{384}$, $P=2^{408+\lfloor3z/2\rfloor}$, $n=160+\lfloor7z/5\rfloor$. The series denominator at index j dominates $(2j)!$. The alternating remainder is at most the first omitted term, bounded by $\exp(ez-2n-2)\le\exp(-320)$ by the factorial lower bound and $\log x\le x-1$. Accumulated Horner floors cost at most $\exp(z)/P$, and the final conversion costs at most $1/Q$. The GMP routine uses signed floors. Flooring a quotient by a positive power of two and then by a positive integer equals flooring by their product. Thus the error is below $\epsilon=3/Q$. For the C recurrence, $2n\le1664$, $m\le48$, $l\le1128$. The signed divisor product is at most $1664(48+1664-2)<2^{31}-1$. Nonnegative shifts and nonzero divisors are enforced. The GMP operations use arbitrary precision. The radial Horner inputs satisfy $|i|\le m<2^{62}$ with $m>0$, and the sum of absolute integer coefficients is below $10^{900}$. Array lengths are at most 200 and the buffers have 512 or 1024 bytes including sign and terminator, checked before each conversion. The verifier compares exact Python integers with the compiled routines on actual calls. For the dual this covers the first five calls, all seeds at 32 and every 499th cache miss. For each radial, exponential, polynomial and ball table this covers the first four calls, endpoint calls at absolute argument one and every 997th call. Logs give sample and total counts.

The verifier checks $(t^2+w^2)/|t^2-w^2|<10^9$ at every quotient evaluation, and $\sum a+U(1+\sum b_j)<10^{68}$ for the archived masses. Each rational-to-integer truncation costs at most one unit. The propagated loss is bounded by the exact comparison
$$
 10^{12}\left[10^{68}(10^9(2\epsilon+\epsilon^2)+1/Q)+1/Q\right]<10^{-9}.
$$
This covers the simpler G computation also.

On each compact interval use 24 equally spaced samples, spacing h, degree 23. The normalized 24th spherical moment is $\mu=\prod_{j=0}^{11}(2j+1)/(d+2j)$. Uniform derivative bounds are
$$
 M_G=\mu\sum b_j w_j^{24},\quad
 M_S=\mu\left[\sum a x^{24}+UR^{24}\left(1+\sum b_j[(32/(Rw_j))^{d+24}+2B_d(Rw_j)]\right)\right].
$$
For the integral split at $u=32/(Rw)$, applying the energy estimate above the split and $d/(d+24-p)\le2$. In grid units the interpolation product on cell k is at most $(k+1)!(23-k)!\le23!$. Consequently the loss is at most $M h^{24}/24$. For the Bernstein conversion, each Lagrange numerator is a product of linear Bernstein factors with endpoints $(-j,23-j)$, omitting the node's own index. The integer conversion matrix has scale $(23!)^2$ and every absolute row sum is tested below $10^{12}$ times that scale. All Bernstein coefficients must strictly exceed the interpolation loss plus $10^{-9}$. Otherwise bisect. Accepted leaves cover the closed compact domains with no omitted segments.

## Radial certificate

Use $W(r)=\max(0,1-((r-h)/0.35)^2)^2$, $w=W/C$. Use the degree n in the table for the Laguerre pair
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

| d | n | h | C | s | G | top | end | largest stencil radius | median argument upper |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|39|155|144/25|45900000|12/5|3200|19552|39616|19809/1600|1925773/20000|
|40|159|147/25|65600000|243/100|4800|29904|60320|30161/2400|17826701/180000|
|41|163|6|93600000|49/20|4800|30480|61472|30737/2400|18512933/180000|
|42|167|153/25|134000000|247/100|4800|31056|62624|31313/2400|153697/1440|
|43|175|156/25|191000000|5/2|6800|44812|90136|45069/3400|636172717/5780000|
|44|183|159/25|274000000|251/100|6800|45628|91768|9177/680|659391589/5780000|

In d=44 the discovery step subtracts exactly $1/50000$ from the degree-18 Gegenbauer coefficient to suppress a local maximum near $-0.961664$. The stored rational coefficient already includes that adjustment. The half-line, origin, angular, triangle and point checks all use the adjusted list.

The control uses d=24, h=4, C=196560, s=2, radial degree 87 and angular degree at most 16. It stops after the origin and half-line tests.

For Machin's formula take the floor at scale $10^{210}$ of the (170,52) truncation combination. Add two units for the upper endpoint. The code compares these rationals to the rigorous (170,53) and (171,52) bounds. After power conversion, half-line tests on $-F$ for $r\ge1$ and H for $r\ge h+0.35$ omit the positive Gaussian. Round the starting y and z down at scale $10^{14}$ using lower pi, substitute the start plus $32t/(1-t)$ and verify integer-scaled Bernstein signs. This enlarges the domains. For $H(0)-p_0-VbF(0)$, $F(0)>0$ permits the upper volume bound using upper pi. For odd d this is $\pi_{\rm hi}^{\lfloor d/2\rfloor}\lfloor d/2\rfloor!/d!$. In the control, lower pi instead gives an upper origin ceiling, strictly below 518.250.

### Evaluation and interpolation losses

Use $Q=10^{190}$, radial variable $r^2/196$, and degree at most 195. All stencil radii are below 14. The absolute sum of rescaled polynomial coefficients at upper pi is below $10^{130}$. Rounding coefficients and flooring products cost less than $393/Q$ for the radial polynomial. For the exponential, $196\pi_{\rm hi}/s^2<128$. Use degree 130 on the reduced interval of magnitude below one and seven squarings. Each squaring amplifies the preceding error by at most three and costs one floor. The checked bound is
$$
 [3^7(1/131!+300/Q)+3^7/Q]10^{130}<10^{-35}.
$$
The change from the pi bracket in the polynomial is at most 195 times its relative width times $10^{130}$. The change in the exponential costs at most 196 times its absolute width times that sum. With the product floor this gives absolute H error below $10^{-34}$.

Use $x/125$ for the ball series on $[0,125]$. Since $\mathrm{end}=2\,\mathrm{top}+512$, every outward-rounded query has a smaller adjacent upper index at most top plus 512 and the larger at most end. The verifier checks their squared sum is at most $250G^2$ and $\mathrm{end}^2\le400G^2$. This covers $(a^2+c^2)/2$ and $r^2/4$, including stencils used for the denominator. Negative median lower limits are clipped to zero. Degree 104 suffices, with the index-105 alternating term at 125 below $10^{-40}$ and subsequent ratios decreasing below one. The pi variation is at most 12 times bracket width for the ball function by its characteristic function representation. Including Horner loss below $211/Q$, J is accurate to $10^{-38}$. Angular Horner loss is below $43/Q$. The radial tables allow $10^{-24}$ for all these errors and intervening floors. In particular the window numerator operations have error below $10^5/Q$ apart from H, since $P(1)<9000$, $C\ge1$ and $0\le W\le1$. Additional cut checks use $10^{-25}$ for H and $10^{-35}$ for J, exact W and P, and upper D from lower J.

For the global fourth derivative use Plancherel and Laguerre orthogonality,
$$
 \|F\|_2^2=(2s^2)^{-d/2}\sum f_i^2 L_i^{d/2-1}(0).
$$
Two integer square roots plus two produce a candidate upper bound, confirmed by a strict fourth-power comparison. Outside the unit ball F is nonpositive. Thus the fourth absolute moment times $(2\pi)^4$ is at most $|H^{(4)}(0)|$ plus twice the corresponding absolute integral inside the ball. The former is below 4 by the exact first three coefficients. Cauchy–Schwarz bounds the latter doubled integral below 496 using the eighth coordinate moment $2^d V\,105/\prod_{j=1}^4(d+2j)$. Hence $|H^{(4)}|<500$. To sharpen the transport estimate use the sixth derivative. Exactly the same argument gives
$$
 |H^{(6)}|\le |H^{(6)}(0)|+2(2\pi)^6\|F\|_2
 \sqrt{2^dV\,10395/\prod_{j=1}^6(d+2j)} < 1000+99000.
$$
The first term is checked with $120(\pi_{\rm hi}/s^2)^3|-V_0+3V_1-6V_2+6V_3|$, where $V_i$ are coefficients before the Gaussian in z. The integral uses the twelfth coordinate moment.

At grid index i let $A_4(i)$ be the absolute centered fourth difference of stored H, multiplied by $G^4$ and divided by Q. Its exact analogue averages the fourth derivative against a sum of four uniform displacements on $[-1/(2G),1/(2G)]$. Their sum has variance $1/(3G^2)$. Taylor's estimate costs $100000/(6G^2)$ and interpolation to the cell interior costs another $100000/(8G^2)$. Since $7\cdot100000/24<30000$, and $16G^6\,10^{-34}<1$, a cell bound for the fourth derivative is the greater endpoint $A_4$ plus $30000/G^2$. Repeat with the second difference and the chord of the second derivative. Here $1/12+1/8=5/24<1/4$. The pad at i is
$$
 (A_4(i)+30000/G^2)/(4G^2)+10^{-23},
$$
with the two internal floors at scale Q. The final allowance exceeds $4G^2\,10^{-34}+2/Q$ in every dimension. The table adds the maximum of both pads to the maximum absolute scaled second difference. The cube estimates use both maxima over their entire range. This stencil uses two extra samples on either side. Rounding the window curvature down at scale Q costs less than $200/Q$ including coefficient rounding. The $10^{-24}$ function allowances absorb this after division by $8G^2$, endpoint evaluation errors and all remaining fixed-point floors.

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

At the left endpoint use the exact ceiling of $10^8P(-1)$. When $LP''(-1)>150000000$ the first cell is convex and the chord through upper values suffices. The arithmetic audit records the branch for each dimension. The test uses exact power coefficients. Otherwise, with $p_3^*$ the exact third derivative majorant, raise the second node if needed to the scaled ceiling of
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

The verifier uses eight nested cubes $[u,v]^3=[h-\delta,h+\delta]^3$ for $\delta=0.02,0.04,\ldots,0.16$, choosing the smallest enclosing one. Ordering of lower corners and equal cell widths suffice for containment. The outermost ratio is checked against $261/245$ in every dimension. All these cubes consist of nondegenerate triangles. The median slice is $[u^2-v^2/4,v^2-u^2/4]$. The cosine slice is exactly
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

Use 64-bit signed NumPy arrays for traversal and arbitrary precision for the preliminary estimates. The raw angular and kernel magnitudes are below $9001\cdot10^8$ and $2\cdot10^{14}$. Before traversal the corrected angular and kernel magnitudes are bounded respectively by $9001\cdot10^8$ and $10^9$, and both adjacent differences by $2\cdot10^9$. Coordinate products for range queries are bounded by $4\,\mathrm{end}^2\max(L,B)$. Only the secondary cube uses packed vertices. The upper coordinate called right in each secondary cube is checked below 65536, so the three packed coordinates fit in 48 bits. Direct boxes store three separate signed coordinates. The kernel interpolation product is bounded by $2\cdot10^9(4G^2)$, and the angular product by $2\,\mathrm{right}^2$ times the actual maximum absolute adjacent corrected angular difference. All bounds are tested against $2^{63}-1$ using Python integers. The product uses right because interpolation is only performed at secondary vertices.

With $Z=9001\cdot10^8$, the two signed products are bounded by $Z(10^7+2)$ and $(\lfloor Z(10^7+2)/10^7\rfloor+1)(10^7+2)$, respectively. The resulting signed contribution is below $9.1\cdot10^{15}$ in magnitude. For the direct midpoint let $0\le m\le10^{15}$ and limit the nonnegative kernel j to $\lfloor10^{18}/(1+\lfloor m/1000\rfloor)\rfloor$. Compute
$$
 m\lfloor j/1000\rfloor+\lfloor m/1000\rfloor(j\bmod1000)
 \le mj/1000\le10^{18}.
$$
The running sum is bounded in magnitude by $3(10^{18}+9.1\cdot10^{15})$. For the vertex multiplier the checked integer upper bound is $9\cdot10^9$, giving a product at most $9\cdot10^{18}$ before division by 1000. All these are below $2^{63}$. The curvature numerator is checked even at k=16.

For ranking the strict secondary excess, use the reduced denominator $a$ of $10^{12}/(8G^2)$. Before taking the scaled difference, the verifier bounds the sum of $a$ times the greatest absolute vertex minimum in the batch and the maximum scaled loss with $k=16$, strictly below $2^{63}-1$. The vertex running sum before ranking is bounded by $3(9\cdot10^{15}+9.1\cdot10^{15})$.

Three recorded boxes minimize the strict secondary excess, the accepted vertex minimum and the positive direct lower bound among fully triangular boxes, respectively. A fully triangular box with zero direct bound is recorded separately. The independent audit evaluates all eight corners and the center of each selected box, plus collapse and $(0,h,h)$. It uses outward rational arithmetic at $10^{210}$, $\pi=4(\arctan(1/2)+\arctan(1/3))$ with 380 and 381 terms, the Laguerre three-term recurrence, exact normalized Gegenbauer recurrence and direct series through indices 500 for the exponential and 160 for the ball, bounding the tail by the next term once the ratios are below one. Each result is enclosed between consecutive positive multiples of $10^{-24}$. These checks supplement the exhaustive proof.

[Additional arithmetic checks](receipts/bounds.stdout) use the recorded data and a separate rational implementation. They invert the degree-23 evaluation matrix by elimination, recompute the eight seed energies by forward power series, obtain endpoint angular derivatives from the Gegenbauer differential equation and report exact cosine slices and outward median domain bounds. The inverse matrix row norm equals
$$
 \frac{1467011728308926746171926055123}{1449333816539852368125} < 10^{12}.
$$

### Exact angular and interpolation checks

Each row uses L = 32000, B = 1000, angular search degree 20 and primal degree 79. The angular degree is the highest nonzero Gegenbauer index. For F9 #1 the exact third derivative majorant is below 150000000. The cost ceiling rounds up its product with 10⁸/(8L³) in angular ordinate units. The endpoint pad covers this cost. The left endpoint uses the indicated first-cell bound and an exact ceiling at −1. The final columns give the base correction budget before endpoint adjustments. The correction for a node with adjacent second difference maximum z is the displayed integer plus floor(z/8).

| d | radial degree | angular degree | exact third derivative majorant | fourth majorant ceiling | cost ceiling | endpoint pad | first cell | angular fix | kernel fix |
|---:|---:|---:|:---|---:|---:|---:|:---|---:|---:|
|39|155|17|14384254887437785560552063/1197957500880551936|164351071|5|600|Taylor|4|4|
|40|159|18|1043061285955942883379597909/51608999929852198912|317278446|8|600|convex|4|4|
|41|163|18|306276509334662035744409421/13871086852301127680|351835848|9|600|convex|4|4|
|42|167|18|82931902024515028296247043/3969923071527092224|330343756|8|600|convex|4|4|
|43|175|19|392340042807029275192244865/15951749880146296832|408752053|10|600|convex|4|4|
|44|183|19|1732900804100876302314837162823/56886092793223577600000|488405247|12|600|Taylor|4|4|

See [the coefficient SHA-256 table](results.md#sha-256-of-exact-coefficients) and [the exact endpoint and energy audit](receipts/bounds.stdout).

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

## Archived coefficient hashes

SHA-256 values common to discovery and replay follow.

~~~
29ec621ec8ab65d28f46d2197a8c53c60b77b79e5817cfbf5c1eb97867624ee6  certificates/bessel24.json
2e93400860ad6eafa41d8a95ca4c09e14521982872f7a118878251c64b96592e  certificates/bessel39.json
af13c7186d42b25d61c8f83d792a247844dc86f2c5b33c241599c7b3e4ff9dc3  certificates/bessel40.json
c980b408fea0d970a916897db1d8f462c679ed418c12b732dbfaf57f8fd616a8  certificates/bessel41.json
44e96d284891b8aa24c25db97da6cff330c20d3719cbb8dacfbf295b78709d6e  certificates/bessel42.json
b2ae87039584f02bee49a473c2d062152af7e33323bdd00bda2212a99ec1be5a  certificates/bessel43.json
4543f638b067019307313eaa5937a7409dc6f8037b28a0de2d3040e05e10e26b  certificates/bessel44.json
6cda36410f7d8fcf8e67572defed163132db429d2d51f5a36f96792f39a57fe1  certificates/dual39.json
24d12d2c4219a2954879b3782ef27aae43d8086e5019bc628076ace26e05fa5b  certificates/dual40.json
04c0f471d542e922520b84bbbc3caa4f624e55c887c6680aaed2fd226a8c9445  certificates/dual41.json
1489ca35dc6343347bd9566a5eebfd77421faac159f62c505ab0c292049663dd  certificates/dual42.json
06d6c10fa07876b2bf4367e4585e51511e221cced17069ff36b6295db8b79373  certificates/dual43.json
6e15b15f4e6d7f5822a60b655bd4abebeede9e9b261d420577d7e4a80cd9af0c  certificates/dual44.json
920ac77dce3691ec700a7a8521320d7dde39f0e22634853bb7d655f81b71b7f4  certificates/primal39.json
83998fd05cbd94830aa8958bae17288971f61d33408e05ba6cca7213a08271ce  certificates/primal40.json
47d9b9597efb9098a0f4f97e3a2cce05b3c7fa8cf7a144755fac27e99d5b3084  certificates/primal41.json
74a0d660f2395d5faac42b6d6532cb615c31b680078d65efc97f140309d8fae5  certificates/primal42.json
6495f8121d94ba101d2513e281037d53ad14bb7196e533f7095828afcc522c30  certificates/primal43.json
40a085f71beb341f696ed385ab35c534658fcf53b27c722726e4e25e9fb6eb9e  certificates/primal44.json
~~~
