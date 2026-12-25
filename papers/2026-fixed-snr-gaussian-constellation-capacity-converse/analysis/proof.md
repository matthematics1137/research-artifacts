# Paper D v7.1 · Gaussian constellations at fixed power

The proof has two parts. Part I gives the planar contour constructions and the unconditional converse. Part II gives the direct lattice constructions, their large-power analysis and the spherical quadrature. The two constructions in a given dimension are independent. Section numbers are local to each part. Detailed numerical inputs are [integer coefficients](laguerre.txt) and [decimal parameters](params.py). The [replay](replay.py) and [receipt](receipt.txt) specify all finite comparisons. This revision incorporates the Gaussian reduction, contour and localization arguments of the supplied T171 text, with their hypotheses given here.

## Part I · Planar rules and the converse

## 1. Result and conventions

In dimension $D$ the channel is $X\mapsto X+Z$ with independent standard normal $Z$. Compare its density to $g=N(0,(1+P)I_D)$ by forward relative entropy or by $\int(f-g)^2/g$, with or without $\mathbb E|X|^2\le DP$. Write $H_m$ for any of the four infima on at most $m$ points or for the capacity loss under this power constraint. Use
$$
 R_D(P)=\liminf_{m\to\infty}\frac{-\log H_m}{m^{1/D}},\qquad
 R_D^+(P)=\limsup_{m\to\infty}\frac{-\log H_m}{m^{1/D}}.
$$
All constructions take the size limit at **fixed** $P$ first. Denote
$$
 L=\operatorname{arcosh}(1+1/P),\quad a=\coth L,\quad b=\operatorname{csch} L,\quad d=1/a,\quad
 g_0=\sqrt3/2,\quad A=4g_0,\quad c_*=2\sqrt{\pi/g_0}.
$$

**Theorem 1.** For all five criteria, at every $P>0$,
$$
 \sqrt P R_2^+(P)\le C_{599}\frac{\sqrt P L}{\sqrt2},\qquad
 8.504447214128\cdot10^{-41}< C_{599}-c_* <8.504447214129\cdot10^{-41}.
$$
The coefficient is strictly less than $3.809251227455829383335241705026227603292289264520$. Sections 6 and 7 give the test and its application. This upper bound requires no assumption on sharp Fourier bounds in the plane.

**Theorem 2.** In order of increasing $P$ in the list
$1/10,1/2,1,10,100,1000,10^6$, the seven planar entries in [the tables](summary.md) are strict lower bounds on $\sqrt P R_2(P)$. At $10^6$ the lower bound is $3.802626$. There is an absolute $C_{\rm rem}$ such that for all sufficiently large $P$
$$
 \sqrt P R_2(P)\ge c_*-\frac{c_*}{2\sqrt2\,\pi}\frac{\log P}{\sqrt P}
 -\frac{C_{\rm rem}}{\sqrt P}.
$$
The seven finite bounds use §§1–4, and §5 proves the last assertion. No finite-power construction bound here is asserted to be optimal.

The logarithms are natural. Capacity loss is $\tfrac D2\log(1+P)-I(X;X+Z)$. By direct integration of $\log g$, this is forward divergence plus $(DP-\mathbb E|X|^2)/(2(1+P))$. We write $K=\sqrt{1+2P}$, $T=1+P$. In §§1–5, $n$ is the radial degree, $i$ a ring index and $\mathrm i$ the imaginary unit. We reuse $u$ for a radial variable and then an angle. The Laguerre argument in §6 and the Hermite cutoff in §7 have their own scales.

### Hilbert space and the radial rule

For unnormalized input mass $p$ at $X=\sqrt{2Pd u}\,e$ with $|e|=1$, include in a sum the vector
$$
 p\,d^{-D/2}e^{du}\,\mathcal V(u,e),\qquad
 \mathcal V_\alpha=e^{-au}\frac{(\sqrt{2bu}\,e)^\alpha}{\sqrt{\alpha!}}.
$$
The squared Hilbert distance to the vector of the exact Gaussian input equals the raw Pearson error. Indeed completing the output square for two sites gives the kernel
$$
 (T/K)^D \exp\{(|X|^2+|X'|^2-T|X-X'|^2)/(2K^2)\},\quad
 T=1+P,\quad K=\sqrt{1+2P},
$$
which is the displayed vector inner product per unit mass ($d=K/T$). The tilted radial integral is $\int e^u\mathcal V\,d\mu(u)$ with uniform directions and $d\mu=u^{D/2-1}e^{-u}du/\Gamma(D/2)$. Use Gaussian quadrature $(u_i,\varpi_i)$ of size $n$ for $\mu$, so physical ring masses are $d^{D/2}\varpi_i e^{(1-d)u_i}$.

Here are details of the radial estimates, also used in higher dimensions. For $\alpha=D/2-1$, the Rodrigues polynomials $L_j^\alpha=u^{-\alpha}e^u(d/du)^j(e^{-u}u^{j+\alpha})/j!$ have leading coefficient $(-1)^j/j!$, are orthogonal by integration by parts and have squared norm $(D/2)_j/j!$. Comparing the top two coefficients and norms gives Jacobi diagonal $2j+D/2$ and links $\sqrt{(j+1)(j+D/2)}$ in the positive-leading orthonormal basis. The leading $n$ by $n$ matrix has simple positive eigenvalues $u_i$ by its recurrence, irreducibility and positive quadratic form. Division by the degree $n$ polynomial and integration of squared cardinal polynomials give exactness below degree $2n$ and positivity. Row sums give $x_i=u_i/n\le4+O_D(1/n)$ (strictly below 4 in the plane). In normalized traces of each fixed power $k$, closed walks from row $j$ off the $k$ boundary rows see diagonal $2j/n+O_k(1/n)$ and links $j/n+O_k(1/n)$ after scaling. Thus the moments tend to $\int_0^1 t^k\binom{2k}{k}dt$, the moments of
$$
 d\nu(x)=\frac1{2\pi}\sqrt{\frac{4-x}{x}}\,dx,\quad 0<x<4.
$$
Polynomial approximation gives weak convergence. The quadrature underestimates $e^{tu}$ for $0<t<1$ by the Hermite interpolation remainder with double nodes. At $t=1-1/n$ this gives $\varpi_i e^{u_i}=O_D(n^{D/2})$.

With exact directions the inner product has factor $\sum_{j\ge0}(b^2uu')^j/(j!(D/2)_j)$ after the two $e^{-au}$ factors. This follows by the beta moments of the first coordinate of a unit vector, or by averaging a Gaussian in polar coordinates. For $D\ge2$ these coefficients are bounded by the planar ones. The planar sum of squared coefficient errors equals the mean square quadrature error for $e^{\eta u}$ on $\eta=1-a+b e^{\mathrm{i} t}$ by Parseval. Direct substitution gives $|Z|=e^{-L}$ for $Z=-\eta/(2-\eta)$ and the generating function gives
$$
 e^{\eta u}=(1-Z)\sum_{j\ge0}Z^j L_j^0(2u).
$$
On a Cauchy circle of radius $\rho=1-1/n$ the polynomial bound is $\rho^{-j}(1-\rho)^{-1}e^{2\rho u/(1+\rho)}$. The integral and quadrature of this exponential are polynomial in $n$. Exactness removes $j<2n$, giving norm error $\le e^{-2Ln+o(n)}$. For $D=1$ the extra coefficient factor $4^j(j!)^2/(2j)!\le2j+1$ is harmless. Up to $K_{\rm tail}n$ use Parseval, and beyond it bound the absolute Taylor coefficients in $e^{\mathrm{i} t}$ by the moment of $e^{(1-a+br)u}$ times $r^{-j}$ for fixed $1<r<a/b$, then choose $K_{\rm tail}$ large. Both signs at every node give the scalar comparator $2L$ and tensorization gives it in every dimension.

If the raw norm error is $\epsilon_{\rm raw}$, mass differs from one by at most $\epsilon_{\rm raw}$ and normalization costs at most $2\epsilon_{\rm raw}/(1-\epsilon_{\rm raw})$ in norm. We now give an exact power correction. For normalized error $\mathcal E_{\rm norm}$ in squared norm set $U_X=|X|^2/P$, $\tau=P/4$, $J_X=e^{-\tau U_X/2}$. Testing the output against $|Y_{\rm out}|^2/T-D$ gives $|\mathbb E U_X-D|=O_{D,P}(\sqrt{\mathcal E_{\rm norm}})$. For $j=1,2$ the conditional expectation of
$(P/(P-j\tau))^{D/2}\exp(-j\tau |Y_{\rm out}|^2/(2(P-j\tau)))$ is $J_X^j$. Thus $\operatorname{Var}J_X$ tends to its strictly positive Gaussian value. Comparing independent copies and using the Lipschitz constant $\tau/2$ gives $-\operatorname{Cov}(U_X,J_X)\ge 2\operatorname{Var}J_X/\tau$. Multiply masses by $1+(D-\mathbb E U_X)(J_X-\mathbb E J_X)/\operatorname{Cov}(U_X,J_X)$. Here $Y_{\rm out}=X+Z$. The multipliers are $1+O_{D,P}(\sqrt{\mathcal E_{\rm norm}})$, preserve total mass and give exact power. The output norm change is $O_{D,P}(\sqrt{\mathcal E_{\rm norm}})$ by pointwise domination by the normalized density times that order. KL is at most Pearson and equals the capacity loss at exact power by the entropy formula. Hence a count $\le C n^D+o(n^D)$ at raw norm error $\le e^{-2Ln+o(n)}$ gives $R_D\ge4L/C^{1/D}$ by using $\lfloor(m/(C+\epsilon))^{1/D}\rfloor$ and decreasing $\epsilon$ to zero.

## 2. Exact alternating contour in the plane

Splitting the real plane into opposite circular components by a unitary change of basis in each symmetric power, a positive integer frequency $k$ has vector
$$
 V_k(u)_j=e^{-au}(bu)^{j+k/2}/\sqrt{j!(j+k)!},\quad j\ge0,
$$
multiplied by the angular moment $m_k=\int e^{\mathrm{i} k\theta}d\mu_{\rm ang}$ and $\varpi_i e^{u_i}$. Negative frequencies are conjugates. Put
$$
 G(r,z)=\sqrt{z^2+4b^2r^2}-z\operatorname{asinh}(z/(2br)),\qquad H(r,z)=2ar-G(r,z).
$$
For complex $s$, $r=|s|$, the squared norm of $V_k(ns)$ is $e^{-2an\Re s}I_k(2bnr)$. The Laurent series of $\exp(bnr(t+1/t))$ has coefficients $I_k(2bnr)$, all nonnegative. Take $\log t=\operatorname{asinh}(z/(2br))$ to bound the entire tail $k\ge nz$ by $e^{nG(r,z)}$ before the exponential prefactor. For a real ring this gives the squared exponent $H$. We have $H_z=\operatorname{asinh}(z/(2br))$, $H_r=2a-\sqrt{4b^2+(z/r)^2}$, so $H(r,z)\ge zL$ by minimizing at $r=z/2$. Write $y(x)$ for the root $H(x,y)=4L$ on $0<x\le4$, and put $y(0)=0$. It exists since $H(x,0)=2(a-b)x<4L$ and is unique. The perspective in $H$ is convex, so the sublevel set has concave upper edge $y$. Its maximum is 4 at 2. Ordinary polygons of order $\lceil n y(x_i)\rceil$ suffice without cancellation.

Use $s=2-2\cos w$, $w=\xi+\mathrm{i} v$, $0<\xi<\pi$, so $r=2(\cosh v-\cos\xi)$. The following residue argument specifies why replacing a discrete sum by a contour is exponentially accurate. Work on a compact portion of $0<\xi<\pi,\ \Re s<4$ containing the paths and their vertical projections. One may enlarge it to a patch bounded away from the two angular endpoints with $|v|<V'$ and $\Re s<4-\epsilon$. Its vertical fibers meet the axis. The map to $s$ is one-to-one, with no critical points. In the planar case $\mathcal L_n(s)=\sqrt s e^{-ns/2}L_n^0(ns)$ satisfies
$$
 \mathcal L_n''+n^2 k_n^2 \mathcal L_n=0,\quad
 k_n^2=k_0^2+1/(2ns)+1/(4n^2s^2),\qquad k_0=\tfrac12\cot(w/2).
$$
This follows by differentiating the Rodrigues expansion. Use the branch near $k_0$ and a primitive $\Xi_n'=k_n$ equal to $\Xi_0=w+\sin w$ at a real base point. The functions and fixed derivatives differ from their limits by $O(1/n)$ on smaller patches. In the coordinate $\Xi_n$, $\mathcal U_n=\sqrt{k_n}\mathcal L_n$ satisfies $\mathcal U_n''+n^2\mathcal U_n=(k_n''/(2k_n^3)-3(k_n')^2/(4k_n^4))\mathcal U_n$, with derivatives on the right in $s$.

For clarity, a plus solution is $e^{\mathrm{i} n\Xi_n}A_+$ with $A_+=1+O(1/n)$. Start with free data at an angle smaller and a height larger than all needed, taking the starting angle below $\pi/2$. To reach an upper point descend to its imaginary phase level then go right along that level. The derivative in $v$ of $\Im\Xi_0=v+\cos\xi\sinh v$ is positive on the patch. The angular derivative is nonpositive above the axis, as remains true for $\Xi_n$ by the negative mixed derivative and reflection. Tracing a level to the left thus decreases height while the available height increases weakly. Reach lower points via the real line. Path lengths are bounded and the imaginary phase never increases. Variation of constants after division by the free solution has kernel $(1-e^{-2\mathrm{i} n(\Xi_n-z)})/(2\mathrm{i} n)$ times the bounded potential at phase $z$. Its ordered iterates are bounded by the exponential series with argument $O(1/n)$. This proves the estimate, including derivatives on smaller patches by Cauchy. Reflection gives $A_-$. The Wronskian on the axis gives independence. By reality
$$
 \mathcal L_n=\mathcal M_n\cos\Phi,\quad
 \mathcal M_n=2|c_n|k_n^{-1/2}\sqrt{A_+A_-},\qquad
 \Phi=n\Xi_n+\arg c_n+(\log A_+-\log A_-)/(2\mathrm{i})
$$
for a nonzero coefficient $c_n$, with near-one logarithms. Thus $\Phi-n\Xi_0=O(1)$ with fixed derivatives and $\Phi'/n>0$ on real compact subintervals.

By the Wronskian $K_n=n/(\mathcal M_n^2\Phi')$ is constant. At the roots $\varpi_i^{-1}=u_i(L_n^0)'(u_i)^2$ by telescoping the three-term recurrence in the reproducing kernel and using $u(L_n^0)'=n(L_n^0-L_{n-1}^0)$. Hence $\varpi_i e^{u_i}=n/\mathcal L_n'(x_i)^2=K_n/\Phi'(x_i)$, and $K_n$ is polynomially bounded by any interior node. The residues of $K_n/\cos\Phi$ are exactly $(-1)^i \varpi_i e^{u_i}$ up to a common sign. Take cuts at $\Phi\in\pi\mathbb Z$ within $O(1/n)$ of the target. On arcs and sides the kernel costs at most a polynomial times $\exp(-n|\Im\Xi_0|)$. Indeed $|\Im\Phi|\gtrsim n|v|$ and the hyperbolic sine bound works for $n|v|$ above any positive constant. Below a sufficiently small constant the real phase changes from its gap value by less than $\pi/4$ on departures with angular displacement $O(|v|)$. These estimates cover all paths used here.

Combining with the vector estimate, an alternating multiplier of log modulus $\le nLh+o(n)$ at $k/n\to z$ suffices whenever
$$
 S(r,v,z)=\frac{\mathcal D(r,|v|,z)-4L}{2L}\ge h,\qquad
 \mathcal D(r,v,z)=(2a\cosh v-\sinh v)r-G(r,z)+2v-4a\sinh^2v+2\cosh v\sinh v
$$
where $\mathcal D$ uses nonnegative height. Its contribution beyond $2a\Re s-G(r,z)$ is $2|\Im\Xi_0|$. In particular $\partial_q S(r,v,q)=\operatorname{asinh}(q/(2br))/(2L)$ is increasing in $q$. Integrate the product by residues, testing against unit vectors. Adjacent sides use the **difference** of multipliers because their orientations reverse. Use the same phase on the full patch. The square roots and half-integral powers are continued from the positive real axis in the slit plane. The contour and the enclosed real intervals stay off the cut, and the poles in this patch are just the simple real Laguerre nodes by the real Jacobi matrix argument. All counts of transitions are fixed as $n\to\infty$ and all contours have bounded length. For each isolated curved switch transport its domain and primitive by the increasing real affine map matching the two gap cuts. The scaled bounds change by $o(1)$. For simultaneous switches keep the original height and use the perturbation arguments of §§3–4, so all top arcs coincide.

Set
$$
 V=\operatorname{atanh}((\tanh L)/2),\qquad T_0=\operatorname{asinh}(g_0/b),\qquad Y=(4L-2V)/T_0.
$$
At fixed radius $\mathcal D_v=(\cosh v-2a\sinh v)(4\cosh v-r)\ge0$ up to $V$ for $r<4$. On the top the function is convex in $r$, minimized at $r=z/(2g_0)$ with value $zT_0+2V$. Thus the cap $Y$ works on the full top. The coordinate towards the equator is $u=w$ or $\pi-w$ according as $\sigma=+1,-1$. On the real line $x(u)=2-2\sigma\cos u$, and at height $v$ the radius is $x(\Re u)+2(\cosh v-1)$. Use
$$
 F_\sigma(u)=(u+\sigma\sin u)/\pi,\qquad J(u)=(u-\sin u\cos u)/\pi
$$
as primitives of $d\nu$ and $x\,d\nu$ towards the equator. For orders near the cap the ordinary cut is the root $y(x(u))=q$ on that half. Our finite checks bracket these roots directly.

## 3. Simultaneous transitions

### The circle measure

Here $N$ counts the jumps on one half, $z$ is the disk variable and $\ell_c$ a Fourier index. The symbols $i_-,i_+$ are the first and last active transition indices, distinct from the radial index $i$.

Take strictly increasing nominal orders $q_1,\ldots,q_{N+1}=Y$, integer orders $Q_j=\lceil n q_j\rceil$, gaps $k_j=Q_{j+1}-Q_j$, and $p_j\in[0,1]$. Read the recursion from the last step backwards.
$$
 B_{N+1}=1,\quad
 B_j=\frac{p_j+z^{k_j}B_{j+1}}{1+p_j z^{k_j}B_{j+1}},\quad
 \mathcal B(z)=(-1)^i z^{Q_1}B_1,\qquad
 \sum_{\ell_c\ge0}m_{\ell_c} z^{\ell_c}=\frac{1}{1-\mathcal B(z)}.
$$
Use $B_j=1$ when $p_j=1$. These are finite Blaschke products up to unimodular constants. For $p_j<1$ the circle automorphism has positive angular derivative $(1-p_j^2)/|1+p_j z|^2$, of mean one. It follows by induction that $\mathcal B$ maps the circle onto itself with positive derivative of argument, with degree $Q_{i_{+}+1}$ if the first parameter equal to one occurs at index $i_{+}+1$ (count the terminal one). The solutions $\mathcal B(\zeta)=1$ are distinct, and weights $1/(\zeta \mathcal B'(\zeta))$ at $1/\zeta$ are positive. Partial fractions prove the formula for the moments and their total mass, since $\mathcal B(0)=0$ and $\mathcal B$ has a pole at infinity. Parameter zero just passes the tail through with an order shift.

On a side let transition $j$ occupy $[R_j,U_j]$ with both sequences strictly increasing. Set $p_j=1$ before it and zero after it. Before the real-axis adjustment of §4, the charged height jumps from $q_j$ to $q_{j+1}$ at **$R_j$**, regardless of overlap. On a real row with active set $i_-,\ldots,i_+$, $\mathcal B=(-1)^i z^{Q_{i_-}}B_{i_-}$, truncated after $i_+$ with terminal value 1. The pure cases are regular polygons. Use just the coefficients of $\mathcal B$ in the alternating contour, up to $\ell_c<4n$. For a real row the coefficients of $\mathcal B$ have modulus at most one by boundedness in the disk. All differences from the moments vanish below $2Q_{i_-}$ and have modulus at most two. Hence the other terms are harmless **on the real axis** if $H(x,2q_{i_-})\ge4L$ (use the current pure order on pure pieces). This also treats rounding at moving cuts by continuity. All $\ell_c\ge4n$ are safe. At fixed $P$ even the full list $\ell_c<4n$ has polynomial length.

### Producing a switch

On a symmetric Jordan domain meeting the axis in $(R,U)$ let $h$ be bounded reflected piecewise continuous boundary data, nondecreasing then nonincreasing on the rectifiable upper path from $R$ to $U$. The domains used below are piecewise smooth with finitely many corners. If the harmonic average at some real $t$ is positive, there is a holomorphic $A_{\rm sw}$, continuous on the closure and real on the real axis, with $\Re A_{\rm sw}\le h$ on the boundary and $A_{\rm sw}(t)>0$. Map to the disk taking $t$ to zero with positive derivative. Reflection is preserved, the map extends homeomorphically by the Jordan boundary theorem and harmonic measure becomes uniform. Smooth jumps from below, approximate the continuous even data by a cosine polynomial, subtract a small constant and use the resulting real coefficients for an analytic polynomial. Isolated endpoint values can always be taken at the lower adjacent limit. The strict average permits these changes.

Put
$$
 p(u)=\frac{\int_u^U e^{nL A_{\rm sw}(z)}dz}{\int_R^U e^{nL A_{\rm sw}(z)}dz}.
$$
This decreases from 1 to 0 on the axis. The denominator is at least $e^{nL\gamma}$ eventually for some fixed $\gamma>0$ by a small real interval. Measure log costs in units $nL$, allowing $o(1)$. The upper path up to a maximum of $h$ gives cost at most $h$ for $1-p$, and the remaining path gives cost at most $h$ for $p$. This follows by integrating from the respective endpoint, using monotonicity. Integrals can be taken as limits from the interior. For isolated switches an analytic primitive continuous on the closure suffices by inner contour approximation (on each open smooth edge use uniform continuity, then shrink the corner neighborhoods). For straight rectangles one can perturb the sides to the actual gaps, keeping height fixed. To justify uniformity, first choose the polynomial on the disk for the unperturbed rectangle with strict uniform boundary slack and positive central margin. Equivalently one can uniformly approximate $A_{\rm sw}$ there by a holomorphic function on a neighborhood, by precomposing with a small dilation **toward** a real interior point. The strict margins persist on slightly shifted rectangles with the original boundary data carried by the horizontal affine identification. Thus $\gamma$ can be kept positive. A boundary estimate involving a continuous majorant of $h$ is unchanged up to $o(1)$. For any $o(1)$ loss in a cap or gap inequality, the same $o(1)$ convention applies to each of the boundedly many factors below.

### A sufficient test for overlapping switches

Use common height $V$. At each height the wall through a cut $a_0$ has horizontal coordinate $a_0+V X(|v|/V)$ for the **same** piecewise smooth $X$ with $X(0)=0$. We use either $X=0$ or the graph in §4. The whole ordering of cuts persists, so the domains and active lists between successive walls agree at all heights.

Write $r(u,v)=x(\Re u)+2(\cosh v-1)$ and abbreviate $S(r(u,v),v,q)$ by $\mathcal S(q)$ at a specified boundary point. Put $\delta q_j=q_{j+1}-q_j$. Choose caps $\kappa_j>0$ with terminal $\kappa_{N+1}=0$. On top use $h_j=\min(\kappa_j,\mathcal S(q_j))$, weakly decreasing and initially positive. On each wall use a weakly increasing function of $|v|$, at most zero and no greater at the upper corner than the adjoining top datum. Require the positive-average test. The cost of $p_j$ on top is bounded by $h_j$, and throughout its closed domain by $\kappa_j$ by the maximum principle. On its left wall $p_j-1$ costs at most the wall datum and on its right wall $p_j$ does.

Require at every top point or wall and for each active $j$, including the transition being added or removed,
$$
 \kappa_j+\kappa_{j+1}\le\lambda_j\delta q_j,\qquad
 \lambda_j=\frac{\operatorname{asinh}(q_j/(2br))}{2L}. \tag{3.1}
$$
Here $\delta q_j$ is a single order increment. This uses the derivative at the particular order $q_j$. It permits larger caps than taking the smallest derivative in an entire active list. On the wall of $j_0$ require its datum to be at most $\mathcal S(q_{i_-})-\kappa_{i_-}$ for the union list. Touching separated switches can also use pure subtractions as below.

Here is the coefficient estimate. The formal expansion
$$
 B_j=p_j+(1-p_j^2)\sum_{\ell\ge1}(-p_j)^{\ell-1}z^{\ell k_j}B_{j+1}^{\,\ell}
$$
uses only polynomials at every index. Up to $4n$, expansion depth, numbers of factors and numbers of monomials are bounded independently of $n$ since $\min\delta q_j>0$ at fixed power. Order errors $O(1/n)$ thus contribute $o(1)$ in the normalized costs.

Put $G_j(t)=\mathcal S(q_j+t)-\mathcal S(q_j)$ for $t\ge0$. For a term with $\ell$ copies of $B_{j+1}$ and respective further orders $t_a=e_a/n$, convexity gives
$$
 G_j\left(\ell\delta q_j+\sum_{a=1}^\ell t_a\right)
 \ge \ell\lambda_j\delta q_j+\sum_{a=1}^\ell G_{j+1}(t_a).
$$
Indeed lay out the order jumps first, then each remaining increment starting at least at $q_{j+1}$. By induction every monomial of $[z^e]B_j$ costs at most $\kappa_j+G_j(e/n)$, since the cap charges are at most $(\ell+1)\kappa_j+\ell\kappa_{j+1}$ and (3.1) covers all but $\kappa_j$. On a wall every surviving monomial in the difference has one factor $p_{j_0}-1$ or $p_{j_0}$, by telescoping one factor at a time with all others bounded by their caps. This adds at most the nonpositive wall datum to the bound. Starting from $q_{i_-}$ gives the required slack estimate.

On top the stronger allowance $\mathcal S(q_j+e/n)$ holds. The truncated terminal value 1 satisfies it because the next transition has yet to start and its order has nonnegative top slack, or is $Y$. This pure-order condition is checked below. For the constant term use $h_j$. For other terms, if $h_j\ge0$, use $(\ell+1)h_j+\ell\kappa_{j+1}$ together with the further increments. The same argument leaves $h_j\le\mathcal S(q_j)$. If $h_j<0$, charge zero for the $p_j$ factors and apply the strong bound to one copy of $B_{j+1}$. Start the order accounting at $q_{j+1}$ with allowance $\mathcal S(q_{j+1})$. The $\ell-1$ additional jumps pay the remaining $\ell-1$ caps, and all further increments are covered by convexity. Terms from a completed prefix just shift the order. For the wall estimate at a start, expand also the pure termination as the substitution $p_{j_0}=1$ in the union series. At an end, the substitution $p_{j_0}=0$ gives exactly the order shift to the shorter list. Thus the same order accounting applies to the two series in each difference. This proves the contour estimate on every subinterval. Wall integrals cancel except for the differences just bounded. Only the polynomial coefficients are continued in $u$.

### Separated switches on curved contours

For a single jump $q\to q'$ the two-order rule has coefficients at $Q+jk$ equal, after removing $(-1)^i$, to $p$ for $j=0$ and $(1-p^2)(-p)^{j-1}$ for $j\ge1$. Use a unimodal minorant of
$$
 \min(\mathcal S(q),\mathcal S(q')-\mathcal S(q))
$$
with positive harmonic average at a real interior point. At its peak $E$ require $\mathcal S(q)>0$. On the boundary from the start to $E$ subtract the pure moment of order $Q$, and on the rest subtract that of order $Q+k$. For $j=0$ the remainders are $p-1$ and $p$. For $j=1$ they are $1-p^2$ and $-p^2$. All higher coefficients are unchanged. When $h<0$ every remainder costs at most $h$ by the primitive estimate, and otherwise at most $(j+1)h$. The inequality $\mathcal S(q+j(q'-q))\ge \mathcal S(q)+j(\mathcal S(q')-\mathcal S(q))$ suffices in both cases.

**A larger envelope for short lists of frequencies.** For the first four powers use instead a unimodal minorant of
$$
 \min_{j\ge0,\ q+j(q'-q)\le 4}
       \frac{\mathcal S(q+j(q'-q))}{j+1}.
$$
The index set is fixed as $n\to\infty$. Frequencies strictly above the cutoff remain above it after rounding. A nonnegative datum now pays the actual finite list of powers, and a negative one works by the $j=0$ bound and increasing slack. The peak and pure connections are checked just as before. This improves the permitted growth when only a few powers require contour control.

Add back the subtracted pure paths. At a fixed order they concatenate across gaps with any intervening pure piece and can be deformed by Cauchy's theorem in the open half-plane to a path joining successive peaks, or an exterior cut and a peak. Push contacts at pole-free gaps slightly into that half-plane first. The conjugate argument applies below. Raise the endpoints at fixed $r$ to height $V$ and connect along the top. At that height $\mathcal D$ is convex, decreasing then increasing in radius. The two endpoints for each order below $Y$ must lie on the same branch and have sufficient slack there. For $Y$ the full connecting arc is available. These conditions suffice even for adjacent switches with one common real gap. All paths are in the phase patch since $2(\cosh V-1)<r<4$ and $\Re s\le r$ along the fixed-radius raises.

## 4. Finite tests and counts

All parameter strings in [params.py](params.py) and [replay.py](replay.py) denote exact decimals. The first pure piece begins at the ordinary cut $u_0$ for $q_1$. If a side has no jump begin the cap at the ordinary cut $u_Y$ for $Y$. Ordinary orders fill the two exterior intervals. In the first three rows the left transition extends **past the equator**, ending before the opposite cap cut. Its larger order is $Y$ throughout and $2q_1>4$. Thus it changes no count on the right half. At 10, 100 and 1000 the lists end on their own halves. Each lower order was selected again at the new integration resolution. The final integer in each row is the integration parameter $N_c$. Use strip coordinates $s=2j/(N_c-|j|)$ for $|j|<N_c$, $|s|\le9$, and two end cells extending to infinity. At each of these powers the real tail test follows from the last endpoint using the lower order, by monotonicity of $y$, or from twice that order exceeding 4.

For a row $(q,R,U,t,k_c,\beta,N_c)$ of `plans` put $\alpha_c=k_c\pi/2$, $H_c=\beta V$, $B_c=e^{-\alpha_c(U-R)/H_c}$. The map of $|\Im z|<1$ is
$$
 u=R+\frac{H_c}{\alpha_c}\log\frac{1+e^{\alpha_c z}}{1+B_c e^{\alpha_c z}}.
$$
It is one-to-one because $\pi/2<\alpha_c<\pi$ and the fractional linear map preserves the upper and lower half-planes, with positive values on the positive axis. Use the principal log. The ends are $R,U$ with nontangential departures. The evaluation point is the image of real $t$. Under the exponential map from the strip to the right half-plane, the reflected harmonic mass up to $t+s+\mathrm{i}$ is $2\arctan(e^{\pi s/2})/\pi$. For $p=e^{\alpha_c\Re z}$ the real-part extrema on the upper boundary solve $\cos \alpha_c+(1+B_c)p+B_c\cos(\alpha_c)p^2=0$, and the height turns at $B_c^{-1/2}$, by differentiation. Endpoints, these extrema and the limiting ends enclose every box including the two infinite tails. The minimum of the finite-list expressions in §3 is bounded by minimizing each slack separately, then taking the minimum of the lower bounds. The program uses the smaller height at fixed radius, then minimizes by radius convexity (endpoint or stationary point), and uses the largest radius for the order difference since $\mathcal D_z$ decreases in radius. Outward running minima from the largest lower value make a unimodal step minorant. Its whole peak box is tested for the pure connections. All integrals use positive mass enclosures.

### A common curved wall at $10^6$

Use $1\le j\le1589$ on **each** half. Let $(a_\sigma,b_\sigma)=(.269,.036)$ on the left and $(.208,.032)$ on the right. Set
$$
 R_j=.0195+1.36(j-1)V,\qquad
 \delta_j=d_\sigma+.006 e^{-100(R_j-.858)^2}+a_\sigma e^{-4R_j}+\frac2\pi\log\tan R_j+
 b_\sigma/R_j+.0061/(\pi/2-R_j),
$$
$$
 q_j=A\sin(R_j+\delta_j V),\quad
 U_j=R_j+\left[\delta_j+6.22+1.35(R_j/1.56)^6\right]V,\quad
 t_j=R_j+(\delta_j-.735)V .
$$
Use $d_{+}=4.515$, $d_{-}=4.512$, and append $Y$. Here $\delta_j$ measures a delay in height units. Its order increment is denoted by $\delta q_j$. The last term of the width increases the right buffer near the equator.

In units of $V$ use the conformal change of variable on $\Re Z>0$, $|\Im Z|<1$ given by
$$
 G_{\rm wall}(Z)=Z+\sum_{k=1}^8 c_k(1-e^{-k\pi Z}),\quad
 c=10^{-6}(287080,98723,-52542,-52315,-48795,-23986,-4026,1434).
$$
Write $X_0(s)+\mathrm{i} Y_0(s)=G_{\rm wall}(\mathrm{i} s)$, so
$$
 X_0=\sum c_k(1-\cos(k\pi s)),\qquad Y_0=s+\sum c_k\sin(k\pi s).
$$
On the whole interval $[0,1]$ the replay checks $-.20<X_0<.44$ and $Y_0'>0$ by interval subdivision, including both endpoints of every cell. Use $X=X_0\circ Y_0^{-1}$ in §3, where $Y_0(0)=0$, $Y_0(1)=1$. The real derivative $\Re G_{\rm wall}'$ is positive throughout by applying the minimum principle to $1+\sum k\pi c_k w^k$ on $|w|\le1$, with $w=e^{-\pi Z}$, and taking real parts. Thus the map is injective by integration on segments. The two horizontal edges remain horizontal. The image is precisely the half-strip to the right of this graph, by the boundary parametrization and uniform boundedness of $G_{\rm wall}(Z)-Z$ at infinity. For instance, use the Jordan theorem on truncations at successively larger real parts. This permits an exact change of coordinates for the left wall contribution to harmonic measure.

Let $i_j$ be the earliest transition present at the left cut of $j$. It is the earliest meeting it since the ends increase. Bound the radius range by $[r_-,r_+]$ using horizontal coordinates from $R_j-.20V$ to $U_j+.44V$ and heights zero to $V$. Set
$$
 C_j=.49999\,\delta q_j\,\operatorname{asinh}(q_j/(2br_+))/(2L),\qquad
 \kappa_j=\min(C_{j-1},C_j)
$$
with $\kappa_1=C_1$ and terminal zero. For each step the verifier saves the unscaled product $\delta q_j\operatorname{asinh}(q_j/(2br_+))/(2L)$ before forming $C_j$. It directly compares the sum of the two caps to that product. Since the derivative decreases in radius, this proves (3.1) everywhere it is needed.

A wall through cut $a_0$ uses its own radius enclosure $[r_w^-,r_w^+]$ from $[a_0-.20V,a_0+.44V]$ and the same heights. Include the order being added or removed. The first active index $i_w$ on the wall is $i_j$ at the start and $j$ at the end. Put
$$
 f_w=\min\left(0,\min_{r_w^-\le r\le r_w^+}
 \frac{H(r,q_{i_w})-4L}{2L}-\kappa_{i_w}\right),\qquad
 \gamma_w=\min\left(-f_w,\frac{(4-r_w^+)V^2}{4L\sinh V}\right).
$$
Clip $q_{i_w}/2$ to the radius enclosure for the minimum. The wall datum is $f_w+\gamma_w(2s_w-s_w^2)$ with $s_w=|v|/V$. Indeed $\partial_v\mathcal D=(4\cosh v-r)\sinh(V-v)/\sinh V$ at fixed radius. Integrating with $\sinh(V-v)\ge V-v$ proves the bound including the corners. Since $q_{i_w}\le q_j$ the corner values lie below the top datum.

The verifier checks top monotonicity by the branch of the minimum, positive initial slack even at the upper bound for the horizontal displacement, and strict ordering of all cuts. The order $q_j$ has nonnegative slack at all earlier top points on that side by the same branch condition. For the initial pure arc raise the ordinary cut at fixed radius, then join the first upper corner along the top. This pure path can be deformed independently up to that corner, since its integrand uses no primitive. The real tail test minimizes $H(r,2q_{i_j})$ on the whole switch range with a separate check before the first start. The central interval uses $Y$.

### Integrating the capped slack

Let $\alpha=\pi/2$. Extend the top and reflected data by the constant cap $\kappa_j$ outside their horizontal interval. On the infinite strip the harmonic average at $t_j$ uses displacement $VZ$ with density $\tfrac12\operatorname{sech}(\alpha Z)$ by the half-plane map. Thus $\mathbb E Z=0$, $\mathbb E Z^2=1$ (the characteristic function is $\operatorname{sech} t$ by the beta integral). Write $\mu_j$ for top slack at the horizontal coordinate $t_j$, $M_r$ for its absolute radial derivative and $B_t=2M_r V\sin t_j>0$. Convexity in radius and $|x''|\le2$ give uncapped slack at least $\mu_j-B_t Z-M_rV^2 Z^2$ on the interval. With $\chi=\exp(-\alpha|\kappa_j-\mu_j|/B_t)$ the extended mean is at least
$$
 \min(\kappa_j,\mu_j)
 -\frac{B_t}{\alpha^2}\sum_{k=0}^6\frac{(-1)^k\chi^{2k+1}}{(2k+1)^2}
 -M_rV^2 .
$$
Apply the cap to the affine term first and use symmetry. Its loss from the central value is $B_t\mathbb E(Z-|\kappa_j-\mu_j|/B_t)_+$. For $Z\ge0$ the seven-term alternating geometric sum starting at $e^{-\alpha Z}$ bounds the density from above. Integrating gives the stated tail.

The strip solution is at most the cap. To bound the loss at the left wall, subtract the nonnegative harmonic solution to its right, zero on horizontal edges, with data $\kappa_j-f_w-\gamma_w+\gamma_w(1-s_w)^2$ on the wall. Use $G_{\rm wall}$ to pull this problem back to the straight half-strip. Writing $T_{\rm left}=(t_j-R_j)/V$, the real preimage $t'$ satisfies $t'>2$ and $t'>T_{\rm left}-.20558$. In fact the checks give $T_{\rm left}>2+.20558+e^{-2\pi}$, $\sum c_k<.20558$, $\sum|c_k|<1$ and $c_1>e^{-2\pi}\sum_{k>1}|c_k|$. Thus $G_{\rm wall}(2)<T_{\rm left}$ and the exponential sum $\sum c_k e^{-k\pi t'}$ is positive. On the straightened left wall, where $s_w = Y_0(s)$ for $0\le s\le1$, expand the data in $\cos((2k+1)\alpha s)$ with decay $e^{-(2k+1)\alpha t'}$. The first coefficient of the squared term is
$$
 2\int_0^1(1-Y_0(s))^2\cos(\alpha s)\,ds<.373311.
$$
For reproducibility the replay expands the square using product-to-sum. The basic integrals on $[0,1]$ of $\cos(n\alpha s)$ and $(1-s)\sin(n\alpha s)$ are respectively $C(n)=\sin(n\alpha)/(n\alpha)$ and $(1-C(n))/(n\alpha)$, here for nonzero odd $n$. The unperturbed squared term contributes $4(1-C(1))/\alpha^2$. This calculation avoids any numerical integration assumption. Every later coefficient is bounded in modulus by $2(\kappa_j-f_w)$. With $e_L=\exp[-\alpha(T_{\rm left}-.20558)]$ the left loss is at most
$$
 \left[\frac4\pi(\kappa_j-f_w-\gamma_w)+.373311\gamma_w\right]e_L
 +2(\kappa_j-f_w)\frac{e_L^3}{1-e_L^2}.
$$

The right loss is bounded by $\kappa_j-f_w$ times the harmonic measure of the right wall, using its own $f_w$. To reach that wall from the evaluation point one must first cross the vertical at $U_j-.20V$. By comparison to the straight half-strip extending to the left of that line, the harmonic measure is at most $(4/\pi)e_R/(1-e_R^2)$ where $e_R=\exp[-\alpha((U_j-t_j)/V-.20)]$. This follows from the same expansion with constant boundary value one and coefficients bounded by $4/\pi$. For the straight walls in §5 the identical comparison works with no horizontal offset. Subtraction of both losses gives a strictly positive lower average on every switch. The minimum ratios of the lower averages to the caps exceed $.000533$ and $.001062$ on the two halves. At most eleven steps are active at once.

All these strict tests persist under the $O(1/n)$ changes to real gap cuts. Use the **same translated graph** through each adjusted cut, preserving all intersections with the common top. The harmonic bound above is continuous in the parameters, as are the radius enclosures and cap tests. Rebuild the disk polynomial of §3 on each adjusted domain, keeping at least half the common positive margin at the chosen interior point. Its real part can be kept uniformly bounded on both sides because the original data are uniformly bounded and the approximations can stay above a fixed lower constant. A disk of fixed positive radius about the evaluation point remains inside every sufficiently close domain. The interior gradient bound from its Poisson formula gives a common positive real interval for the denominator estimate. These constants may depend on $P$.

### Real rows near the start of a switch

Let $c=\kappa_j$, $f=f_w$ at its left wall and use the local coordinate $u=R_j+V G_{\rm wall}(Z)$. We can avoid a logarithmic barrier at the vertex by using the full half-strip. On the left wall, in its straightened parameter $s\in[0,1]$,
$$
 \Re A_{\rm sw}\le f+\gamma_w(2Y_0(s)-Y_0(s)^2)
 \le c-(c-f)(1-Y_0(s))^2.
$$
Let $B$ be the bounded harmonic extension of the even data $(1-Y_0(|s|))^2$ on the vertical edge, zero on the two horizontal edges of the right half-strip and decaying at infinity. Then on the axis, for $r>0$,
$$
 B(r)=\int_0^1 (1-Y_0(s))^2
 \frac{\sinh(\alpha r)\cos(\alpha s)}
 {\sinh^2(\alpha r)+\sin^2(\alpha s)}\,ds,\qquad \alpha=\pi/2. \tag{4.1}
$$
Indeed, summing $2\sum_{k\ge0}e^{-(2k+1)\alpha r}\cos((2k+1)\alpha s)$ gives this kernel. The cosine expansion follows by odd reflection across the horizontal edges and the Poisson formula, or by separation of variables with this orthogonal basis. The data are continuous with zero corner values. The bound $0\le B\le1$ follows by the maximum principle.

The opposite wall requires a check. The image of $B$ in the physical strip is bounded above by one on the vertical line at $R_j+.44 V$ and vanishes on the horizontal edges beyond that line. The right wall is at scaled distance at least $D_j=(U_j-R_j)/V-.20-.44$ from this line. Comparison with constant data one on the vertical and the absolute sum of the odd cosine series give an upper bound $4e^{-\alpha D_j}/(\pi(1-e^{-2\alpha D_j}))$ there. The replay checks $D_j>0$ and that multiplying this expression by $c-f$ gives less than $c$. Hence $c-(c-f)B$ majorizes $\Re A_{\rm sw}$ also at the right wall, where the latter is nonpositive. It majorizes it on both horizontal edges by the cap. The maximum principle therefore gives
$$
 \Re A_{\rm sw}(R_j+V G_{\rm wall}(r))\le c-(c-f)B(r)
$$
as far along the axis as we need.

Use $s_i=(i/160)^3$, $0\le i\le160$. The integrated kernel on $[0,s_i]$ is
$$
 K_i(r)=\alpha^{-1}\arctan\big(\sin(\alpha s_i)/\sinh(\alpha r)\big).
$$
Put $b_i=(1-Y_0(s_i))^2$ and $B_-(r)=\sum_{i=1}^{160} b_i(K_i(r)-K_{i-1}(r))$. Decreasing data give $B_-\le B$. Summation by parts makes $B_-$ a nonnegative linear combination of the decreasing $K_i$, so this same lower bound works at every smaller positive real argument. No sign inference about a truncated Fourier series is used.

Try $r=\frac14(4/5)^k$, $0\le k<40$, in this order. Set $h=V G_{\rm wall}(r)$. Check $0<h<.32 V$, $R_j+h<U_j$ and, if there is a following start, $R_j+h<R_{j+1}$. Take the first successful choice satisfying
$$
 c-(c-f)B_-(r)<\min\left(0,\ \min_{R_j\le u\le R_j+.32 V}
                    S(x(u),0,q_j)\right). \tag{4.2}
$$
The inner minimum is obtained by clipping $q_j/2$ to the radius interval. The real map is increasing. Thus integrating the primitive from the start up to any point of this segment proves the required bound on $1-p_j$. The denominator can only help. The strict tests persist after the actual gap cuts are chosen.

On these real rows set $p_j=1$ while retaining the other parameters. In the moment series a change can first occur at order $Q_j$ because reaching $j$ incurs all the preceding order shifts. Below $4n$ the difference is divisible by $1-p_j$, with bounded remaining factors on the axis. Indeed the formal expansion in §3 and the geometric series for $(1-\mathcal B)^{-1}$ use boundedly many terms at fixed $P$ on this range. By §2 the squared norm before the multiplier has exponent at least $H(x,q_j)$ in units of $n$. Inequality (4.2) therefore gives squared error at most $\exp(-4Ln+o(n))$ for each modified row. Use the original positive-measure tail estimate at and above $4n$. Summation over $n$ rows is harmless. This error comparison with the original contour rule works on any subset of the selected rows.

The support on a changed row drops from $Q_{j+1}$ to $Q_j$. Thus its full segment saves $\delta q_j[F_\sigma(R_j+h)-F_\sigma(R_j)]$ in the limiting count. We also check a nonmonotone variant which keeps the original rule through $R_j+h/4$ and changes the rest. The two lists each pass the check `m==trimmed==1589`, with maximum simultaneous count eleven. The three resulting guarantees for the scaled rate at $10^6$ have the following enclosures.

| Real rows changed | $4\sqrt P L/\sqrt{C_{\rm count}}$ |
|---|---|
| None | $[3.80260008863,3.80260009126]$ |
| Last three quarters | $[3.80262001621,3.80262001885]$ |
| Whole segments | $[3.80262665881,3.80262666145]$ |

### Count for every power

On either half let $u_0$ be the ordinary cut for $q_1$, using $q_1=Y$ for an empty list. Integrate $y$ up to $u_0$, then $q_1$ until $R_1$, then $q_{j+1}$ on $[R_j,R_{j+1})$ with the last interval ending at $\pi/2$. Empty lists charge $Y$ after $u_0$. On an ordinary cell the chord gives a lower integral and evaluation at its conditional mean gives an upper one by concavity. Mass and first moment use $F_\sigma,J$. The zero-radius order is zero, while at $x=4$ the positive root is used. Prefixes use 1,408 cells for the first six powers and 512 at $10^6$, with a cubic angular mesh on the left and a linear one on the right. For the last power subtract the real-interval savings above. The sum of the two resulting costs is $C_{\rm count}$. Replacing finitely many cuts by nearby gaps changes the limiting count by zero, since $\nu$ has no atoms. On ordinary rows the ceiling in each polygon order adds at most one. The weak convergence of the node counts and the proven exponential error bound of §1 give $R_2\ge4L/\sqrt{C_{\rm count}}$.

## 5. Bounded remainder after the leading logarithm

Put $\ell_L=\log(1/L)$, $b_L=2V\ell_L/\pi$, $z_0(u)=A\sin u$ and $C_*=2A/\pi$. We show
$$
 C_{\rm count}\le C_*+C_* b_L+O(L). \tag{5.0}
$$
This gives the stated remainder for the overlapping construction. The delay can be increased near the two ends by an integrable amount in units of $V$.

On each side begin at $L^{3/5}$ and place starts a distance $w_s=W L$ apart up to $\pi/2-L^{2/5}$. Use
$$
 b_j=b_L+\frac{2V}{\pi}\log\frac1{\sin R_j\cos R_j},\quad
 t_j=R_j+b_j,\quad U_j=R_j+2b_j,\quad
 q_j=A\sin(t_j+C_{\rm step} L)
$$
followed by $Y$. Here $C_{\rm step}$ is a sufficiently large absolute constant and $W$ a sufficiently large constant depending on $C_{\rm step}$, both fixed before $L\downarrow0$. The derivative of the delay is uniformly $O(L^{2/5})$ in this range, so the starts, centers and ends are ordered. In particular every width is $O(b_L)$.

The following estimates include the indicated moving ranges. For $x=x(u)$, $r=x+2(\cosh V-1)$ and $0\le z\lesssim\sin u$, $u\gtrsim L^{3/5}$,
$$
 \frac{H(x,z)}L=x+\frac{z^2}{4x}+O(L^2/x),\quad
 S(r,V,z)=\frac{z^2-z_0(u)^2}{8x}+O(L^2/x). \tag{5.1}
$$
Indeed at fixed $x,z$, with $m_z=z/(2x)$, differentiation gives
$$
 H_L=2x\frac{\sqrt{(1+m_z^2\sinh^2 L)(1+\sinh^2 L)}-1}{\sinh^2 L}.
$$
The difference between the arithmetic and geometric means of $1+m_z^2\sinh^2L$ and $1+\sinh^2L$ is bounded by a constant times $(1+m_z^2)^2\sinh^4 L$. Since $H(0+)$ in the $L$ variable is zero by rationalization, integration gives the first expansion and also $H/L\le x+z^2/(4x)$ for all $z$. On top the exact addition to $H(r,z)$ is $(\sqrt{4a^2-1}-2a)r+2V=L(1-r/4)+O(L^3)$. Replacing $r$ by $x$ changes the divided expression by $O(L^2/x)$. The formula for $Y$ gives $Y=A+O(L^2)$, and $V=L/2+O(L^3)$.

On each active rectangle and all those meeting it, the ratios of $\sin u,\cos u,x(u)$ to their values at its start tend uniformly to one, since their arguments differ by $O(b_L)=o(L^{3/5})$. In particular $q_j\asymp\sin R_j$ and the ordinary increments $\delta q_j$ are comparable to $w_s\cos R_j$. The final increment is comparable to $L^{4/5}$, larger than the latter scale. At the first transition the ordinary cut is $u_0\sim g_0 L^{3/5}$ by substituting $u=cL^{3/5}$ in the real formula in (5.1) for $q_1$. The leading difference from 4 is $(4-x)((g_0/c)^2-1+o(1))$, including on the right where $4-x$ tends to zero. Likewise there is real tail slack for twice the earliest active order throughout every rectangle, since $2g_0>1$ and $(L^2/x)/(4-x)=o(1)$. This also covers the initial pure piece by monotonicity. Both radial bounds for the contour patch hold. On the top the slack for $q_j$ decreases towards $U_j$ because the location $q_j/(2g_0)=2\sin(t_j+C_{\rm step} L)$ lies above the left radii and below the right radii. Indeed $2\sin u$ lies between $2-2\cos u$ and $2+2\cos u$ with respective gaps $\gtrsim\sin u\cos u$, and all perturbations are $O(b_L+L^2)=o(\sin u\cos u)$. This verifies the earlier pure-order branch condition as well.

Put $M_j=\sin R_j\cos R_j/x(R_j)$. Throughout an overlap the order derivative $\partial_q S$ at the earliest active order is comparable to $\sin R_j/x(R_j)$ by the asinh formula. Thus caps $\kappa_j=\kappa_* M_j w_s$ with a sufficiently small fixed $\kappa_*>0$ satisfy (3.1) and are uniformly $o(1)$. These comparability constants can be taken independent of $W,C_{\rm step}$ for sufficiently small $L$ since the displaced arguments have ratios tending to one. At the evaluation point and throughout the top the slack at order $q_j$ satisfies
$$
 S(r(u,V),V,q_j)\ge c_1 M_j C_{\rm step} L-c_2 M_j|u-t_j|
$$
for absolute $c_1,c_2>0$. Indeed the gain over $z_0(t_j)$ is comparable to $M_jC_{\rm step} L$ and (5.1) costs $O(L^2/x)=o(M_j L)$ since $\sin R_j\cos R_j\gtrsim L^{3/5}$. The squared sine changes by $O(\sin R_j\cos R_j\,|u-t_j|)$. At the first corner $q_j-z_0(R_j)\gtrsim b_j\cos R_j$, giving positive slack by (5.1).

On these straight rectangles use $-3$ on both walls, allowed by $\mathcal D\ge H\ge0$ and the vanishing caps. Extend the capped top values by the cap. Choose $W$ so $\kappa_* W\ge c_1 C_{\rm step}$. By the first absolute moment of the strip distribution the extended mean is at least $c_1 M_j C_{\rm step} L-O(M_j V)$. The two wall corrections are
$$
 O(\exp[-\pi b_j/(2V)])=O(L\sin R_j\cos R_j)=O(M_j L).
$$
Take $C_{\rm step}$ large enough and then $W$ as above. This proves strict positivity uniformly for sufficiently small $L$. The number of active factors is fixed as $n\to\infty$ at any such power.

The charged height on $[R_j,R_{j+1})$ is $q_{j+1}$. Taylor's theorem bounds its difference from $z_0(u)+z_0'(u)b_L$ by
$$
 O\left(L\left[1+\log\frac1{\sin u\cos u}\right]+b_L^2\right).
$$
The logarithm is integrable. The initial mass costs $O(L^{6/5})$ because the initial order is $O(L^{3/5})$, and the final cap excess is $O(L^{6/5})$ by the quadratic flattening of sine and $Y=A+O(L^2)$. The missed endpoint contributions of the derivative term are $O(L)$. Since the two side densities sum to $2/\pi$, integration proves (5.0). Using $\sqrt P L=\sqrt2+O(P^{-1})$ and $b_L=(\log P)/(\sqrt2\,\pi\sqrt P)+O(P^{-1/2})$ in $4\sqrt P L/\sqrt{C_{\rm count}}$ gives the assertion of §1.

## 6. A rational degree-599 test

Use the Fourier transform $\widehat f(\xi)=\int f(x)e^{-2\pi\mathrm i x\cdot\xi}dx$. The general test in §7 is a real radial Schwartz function with $f\le0$ on $|x|\ge r_0$, $\widehat f\ge0$ everywhere and $f(0),\widehat f(0)>0$.

In dimension two put $t=2\pi|x|^2$. The Laguerre generating function for $e^{-t/2} L_j^0(t)$ is $(1-z)^{-1}\exp(-\pi |x|^2(1+z)/(1-z))$. The Gaussian transform replaces $z$ by $-z$, giving eigenvalue $(-1)^j$ by comparing coefficients near zero. Use the 600 signed integers $d_j$ of [laguerre.txt](laguerre.txt) in file order, starting at $j=0$. Write
$$
 P_0(t)=\sum_{j=0}^{599}d_j L_j^0(t),\qquad
 Q_0(t)=\sum_{j=0}^{599}(-1)^j d_j L_j^0(t),\qquad
 t_0=7.25519745693687140237631303056862292913626499237096230227954 .
$$
The last decimal is rational. The candidate search scaled the Laguerre rows at triangular shell arguments and at their first derivatives, then sought positive margins at those shells, on both sides of the near double zeros and between them. Neither the lattice samples nor the search computations enter the proof.

**Sign lemma.** $P_0(0),Q_0(0)>0$, $-P_0$ is nonnegative on $[t_0,\infty)$, and $Q_0$ is nonnegative on $[0,\infty)$.

**Proof.** At the origin sum the two coefficient lists, since $L_j^0(0)=1$. For either required sign take the signed list and form the ordinary power coefficients of $F$, the polynomial times $N!$, $N=599$. Use
$$
 p_0=1,\quad p_1=1-t,\quad
 p_{j+1}=(2j+1-t)p_j-j^2p_{j-1},\qquad p_j=j! L_j^0(t).
$$
This follows from the generating function. Multiply each $p_j$ by its signed coefficient times $N!/j!$. The leading coefficient is positive. In `ray`, `shift` computes Taylor coefficients at an integer point by nested multiplication. In particular **every coefficient** of $F(3600+x)$ is nonnegative, settling the two infinite tails.

There is a separate initial interval $[t_0,8]$ for $-P_0$. For endpoints $p/r,q/r$ compute
$$
 r^N F((p+(q-p)x)/r)=\sum c_j x^j .
$$
Scale the input coefficient of degree $j$ by $r^{N-j}$, shift by $p$ and multiply the result at index $j$ by $(q-p)^j$. The Bernstein coefficients, multiplied by $N!$, are
$$
 b_k=\sum_{j=0}^k \binom{k}{j}\frac{N!}{\binom Nj}c_j .
$$
Expand $x^j=x^j(x+(1-x))^{N-j}$ to get the identity in the basis $\binom Nk x^k(1-x)^{N-k}$. Successive reverse additions implement the binomial transform by Pascal's identity. All these $b_k$ are nonnegative.

It remains to check $[8,3600]$ or $[0,3600]$. Carry a power polynomial $W(x)=\sum_{i=0}^m w_i x^i$ in the local coordinate $0\le x\le1$. It is a lower bound for a positive multiple of the original polynomial on the cell, with equality at the root of the tree. Write $s_j=\sum_{i\le j} w_i$. The identity
$$
 W(x)=(1-x)\sum_{j<m}s_j x^j + s_m x^m
$$
accepts a cell if all partial sums are nonnegative. This is also sufficient for nonnegative Bernstein coefficients, since the displayed summands have nonnegative Bernstein expansions. A zero endpoint is allowed at acceptance. Before splitting, require $w_0>0$, $s_m>0$ and depth below 100.

To reduce integer sizes, divide by $2^s$, $s=\max(0,\operatorname{bitlength}(w_0)-190)$, rounding every coefficient down by an arithmetic right shift. This preserves the lower bound after scaling since $x\ge0$. While $m>3$ and $|w_m|\le65536$, replace $w_m x^m$ by $\min(0,w_m)x^{m-1}$ and combine terms. Each such replacement decreases the polynomial pointwise or leaves it unchanged. The children carry the exact power coefficients of $2^m W(x/2)$ and $2^m W((1+x)/2)$ for this reduced polynomial. Compute the first list by binary shifts and the second by translating the first by one. The physical midpoint is tracked on the integer grid of mesh $2^{-100}$. The descent covers every point and uses only integer operations. The finite check gives the following results, excluding the separate initial interval and tails.

| Polynomial | Leaves | Maximum depth |
|---|---:|---:|
| $-P_0$ | 5878 | 77 |
| $Q_0$ | 6020 | 81 |

This proves the lemma. In particular, no inference from a finite sampling mesh is needed.

**The coefficient.** Take $f(x)=e^{-t/2}P_0(t)$, $\widehat f(\xi)=e^{-\pi|\xi|^2}Q_0(2\pi|\xi|^2)$ and $r_0^2=t_0/(2\pi)$. The factor in Theorem 1 from (7.1) is exactly
$$
 C_{599}=\sqrt{2t_0 P_0(0)/Q_0(0)}.
$$
The replay brackets it between $3.809251227455829383335241705026227603292289264519$ and $3.809251227455829383335241705026227603292289264520$ strictly. For the difference, use
$\pi=16\arctan(1/5)-4\arctan(1/239)$ by tangent addition and the ranges of the angles. In each arctangent take 60 alternating terms and bound the remainder between zero and the next term. For every rational square root $\sqrt{p/q}$ use the lower numerator $\operatorname{isqrt}(\lfloor 10^{148}p/q\rfloor)$ over $10^{74}$ and add one unit for the upper numerator. Apply these operations also to $\sqrt{8\pi/\sqrt3}$ with the inner root enclosed first. Subtract opposite endpoints. The replay compares the resulting fractions directly to **both** rational thresholds in Theorem 1, and compares the exact squared coefficient with the squared upper endpoint. It separately checks the v6 degree-239 arithmetic using the two earlier origin sums. The latter comparison is historical and plays no role in the sign lemma.

Finally $L=2\operatorname{asinh}(1/\sqrt{2P})$ gives
$$
 \sqrt P L/\sqrt2=1-\frac{1}{12P}+\frac{3}{160P^2}+O(P^{-3}).
$$
The positive gap just proved concerns the coefficient before this power factor. Equality of the optimal limiting rate with $c_*$ is left open.

## 7. From one Fourier test to a fixed-power converse

We give the localization and counting argument explicitly. At fixed power both the kernel normalization and the spatial scales can be chosen uniformly over each compact set of centers.

Here $\omega_D$ is the volume of the Euclidean unit ball. Let $\mathfrak d_f=\omega_D(r_0/2)^D f(0)/\widehat f(0)$ for a test as in §6. We prove
$$
 R_D^+\le 2L(D!\mathfrak d_f)^{1/D}. \tag{7.1}
$$
In this section $q_{\rm H}$ is the Mehler parameter, $\eta_i$ a transformed mass, and $n$ the Hermite cutoff scale. The transformed physical sites are vectors $x_i$ with scalar masses $\rho_i$. In the localization argument $F,G$ are test functions, $\Pi$ is a smooth spectral cutoff, $z$ the rescaled displacement and $M$ the radius for truncating its distribution. The comparison ball radius is $R$ in that argument. In the entropy argument the radius is chosen anew and $H$ is the negative log of relative entropy. First consider Pearson errors $e^{-E}\to0$. In the transformed $x,\rho$ coordinates of Part II §1, let
$$
 q_{\rm H}=(K-1)/(K+1)=e^{-L},\qquad
 y_i=\sqrt{K/P}\,x_i,\qquad
 \eta_i=K^{D/2}\rho_i e^{-(K-1)|x_i|^2/(2P)}.
$$
For orthonormal probabilists' Hermites $h_\alpha$ under the standard Gaussian, Mehler's formula with parameter $q_{\rm H}$ gives
$$
 e^{-|x-x'|^2/4}=(1-q_{\rm H})^D\sum_\alpha q_{\rm H}^{|\alpha|}
 \phi_\alpha(x)\phi_\alpha(x'),\quad
 \phi_\alpha(x)=K^{D/4}e^{-(K-1)|x|^2/(4P)} h_\alpha(\sqrt{K/P}\,x).
$$
Indeed the one-dimensional Hermite sum at $s,t$ is $(1-q_{\rm H}^2)^{-1/2}\exp((2q_{\rm H}st-q_{\rm H}^2(s^2+t^2))/(2(1-q_{\rm H}^2)))$, obtained by integrating the Hermite exponential generating functions against a correlated standard Gaussian pair. Substitution uses $P=2q_{\rm H}/(1-q_{\rm H})^2$. The $\phi_\alpha$ are orthonormal for the transformed Gaussian of variance $P$. Squaring the kernel expansion and integrating the discrepancy gives
$$
 e^{-E}=(1-q_{\rm H}^2)^D\sum_{\alpha,\beta}q_{\rm H}^{|\alpha|+|\beta|}
 \left|\delta_{\alpha\beta}-\sum_i \eta_i h_\alpha(y_i)h_\beta(y_i)\right|^2 .
$$
Diagonal Cauchy–Schwarz bounds the absolute kernel series by one before integration. Take $n=\lfloor E/(2L)\rfloor$. On degrees $\le c n$ with any **fixed** $c<1$ the operator norm of the matrix difference is at most its Hilbert–Schmidt norm, $O_{P,D}(e^{-(1-c)E/2})$. Write $\varphi_1$ for the standard normal density. In Lebesgue norm the basis is $\psi_\alpha=\sqrt{\varphi_1}\,h_\alpha$ and the sampling masses are $\eta_i/\varphi_1(y_i)$. Thus the estimate is uniform for unit vectors in this subspace. The matrix expansion can also be obtained by truncating both Mehler sums and passing to the limit by domination, since the sum of absolute values of the scaled terms at a pair is at most one by the diagonal identity.

### Localized tests at every center

Fix a compact region $U\subset B_2$ and radii $r<r'$ with $4\pi^2(r')^2+\sup_U |x|^2/4<b_1<c_1<c<1$. Use a smooth $0\le\zeta\le1$ equal to one below $b_1$ and zero above $c_1$. The oscillator $\mathcal H=-\nabla_y^2+|y|^2/4$ has eigenvalues $|\alpha|+D/2$ in the above basis by the Hermite equation. Here $U$ is the center set and $x$ below is a local center. For $x\in U$ define
$$
 L_xF(y)=n^{D/4}F(\sqrt n\,y-nx),\quad \Pi=\zeta(\mathcal H/n),\quad F_x=L_x^{-1}\Pi L_xF,
\quad \sigma_x=n^{D/2}\sum_i \frac{\eta_i}{\varphi_1(y_i)}\,\delta_{\sqrt n\,y_i-nx}.
$$
For Schwartz functions supported in Fourier space in $B_{r'}$, uniformly over $x$ and any fixed compact family of such functions in Schwartz space, $F_x\to F$ in $L^2$ and locally uniformly. In fact $L_x^{-1}(\mathcal H/n)L_x=-\nabla_z^2+|x+z/n|^2/4$. Every fixed power on these functions differs in $L^2$ by $o(1)$ from the same power with potential $|x|^2/4$, by polynomial expansion. The spectral theorem bounds the limsup of the discarded $L^2$ norm by $(a_1/b_1)^k\sup\|F\|_2$ for each $k$, where $a_1=4\pi^2(r')^2+\sup_U |x|^2/4$. For derivative bounds, each derivative of a normalized Hermite function is half a difference of the two shifts with factors $\sqrt{\alpha_j},\sqrt{\alpha_j+1}$. Thus derivatives of fixed order $k$ after multiplication by $n^{-k/2}$ are uniformly bounded on the range of $\Pi$. Sobolev interpolation and embedding give uniform convergence.

We have $\sigma_x(|F_x|^2)=\|F\|_2^2+o(1)$ and $\sigma_x(|z|^2|F_x|^2)=O_F(1)$ uniformly. For the second bound, in physical coordinates
$$
 (\sqrt n\,y_j-nx_j)\Pi L_xF=\Pi L_x(z_jF)+\sqrt n[y_j,\Pi]L_xF.
$$
Multiplication by $y_j$ is the sum of the two Hermite shifts with those same square-root factors. Each commutator entry gains $\|\zeta'\|_\infty/n$ by the mean value theorem. Both terms have bounded norm and lie below degree $cn$ eventually. This proves the sample moment bound by the operator estimate. On every fixed ball $\sigma_x$ has uniformly bounded mass by testing a single narrow-band function bounded away from zero there (dilate a Schwartz function nonzero at zero). Thus for $M$ fixed, writing $\sigma_x^M$ for restriction to $|z|\le M$,
$$
 \sigma_x^M(F\overline G)=\int F\overline G+O_{F,G}(M^{-2})+o_{n\to\infty}(1).
$$
Indeed truncate the filtered product using the moment bound and Cauchy–Schwarz, then replace both factors on the ball by local uniform convergence. The big-O constant is independent of $M$, and uniform on the compact families just described.

### A finite Fourier test

Choose a Schwartz function $h$ of compact Fourier support and $W(z)=|h(z/R)|^2$ for large fixed $R$. For all $|\xi|\le2r$ the two modulations of $h(z/R)$ by frequencies $\pm\xi/2$ form a compact family inside $B_{r'}$ if $R$ is large enough. Apply the last estimate to $\mu=W\sigma_x^M$ to get $\widehat\mu=\widehat W+O_R(M^{-2})+o_n(1)$ uniformly on this frequency ball. Apply it also at zero to monomials times $h(z/R)$, whose Fourier supports do not enlarge. For any fixed integer $k\ge1$ and $M>R$ this gives
$$
 \mu(B_R)\ge R^D\int(1-|z|^{2k})|h(z)|^2dz-O_{R,k}(M^{-2})-o_n(1).
$$
This follows by integrating $1-(|z|/R)^{2k}\le\mathbf1_{B_R}$.

Scale $f$ to $f_r(\xi)=f(r_0\xi/(2r))$. For the number $N_x$ of sites with $|\sqrt n\,y_i-nx|<R$, positivity and Cauchy–Schwarz give, when the mass lower bound is positive,
$$
 \widehat f_r(0)\mu(B_R)^2/N_x
 \le\sum_{i,j}\mu_i\mu_j\widehat f_r(z_i-z_j)
 =\int f_r|\widehat\mu|^2
 \le f(0)\big(R^D\int |h|^4+O_R(M^{-2})+o_n(1)\big).
$$
Here $f\le f(0)$ by $\widehat f\ge0$, and the final inequality uses the bounded frequency ball and Plancherel. Take $n\to\infty$ then $M\to\infty$. The factor
$$
 \frac{(\int(1-|z|^{2k})|h|^2)^2}{\omega_D\int|h|^4}
$$
can approach one with positive numerator before squaring. First choose a smooth approximation from inside to the unit ball indicator, then take $k$ large, then cut its Fourier transform off smoothly far out, approximating it in Schwartz topology for that fixed $k$. Choose $R$ only after $h,k$. We obtain, for any fixed $\epsilon>0$ and all sufficiently large $n$, a radius $R$ independent of $n$ with
$$
 N_x\ \ge\ (1-\epsilon)\omega_D R^D\,\frac{\omega_D r^D}{\mathfrak d_f}
 \qquad(x\in U).
$$
The same radius works for all centers in the chosen compact region.

Integrating over $U$, a single site contributes at most $\omega_D(R/n)^D$. Sum the resulting count over disjoint compact cubes with positive gaps so their enlarged regions are disjoint eventually. Exhaust the ball by such finite families with mesh and omitted volume tending to zero. Take $r$ up to the allowed local supremum and $\epsilon$ down to zero. This yields
$$
 \liminf m/n^D\ge \frac{\omega_D}{(2\pi)^D\mathfrak d_f}
 \int_{B_2}(1-|x|^2/4)^{D/2}dx=\frac1{D!\mathfrak d_f}
$$
by integrating sections of a $2D$-ball.

### Transfer from entropy at fixed power

It suffices to treat sequences with relative entropy $\delta=e^{-H}$ and $H\gtrsim m^{1/D}$, hence $m=O(H^D)$. For output density $p$ and reference $g$, take $g(R)=\delta$. At fixed $P$, $R=O(\sqrt H)$. On $|y|\le R$ the ratio $p/g$ is polynomially bounded in $H$. Indeed $\Psi(t)=t\log t-t+1$ gives $\int_{p>2g}p\le\delta/(\log2-1/2)$. On a ball of radius $1/(1+R)$ about $y$ the density $g$ is within a constant factor of $g(y)$. Symmetrically averaging $p(y+z),p(y-z)$ bounds their average below by $e^{-|z|^2/2}p(y)$ by the Gaussian formula. The integral bound and $g(y)\ge\delta$ give the claim. Thus $(t-1)^2\le2\max(1,t)\Psi(t)$ gives interior Pearson error $\operatorname{poly}(H)\delta$.

Each component of $p/\sqrt g$ is a positive multiple of $\exp(-\alpha|y-c|^2/2)$ for $\alpha=1-1/(2T)>0$. Discard those with center outside the ball. Their individual maxima **on the ball** occur on its boundary and are $\le\operatorname{poly}(H)\sqrt\delta$ by the ratio estimate. The polynomial number of terms and ball volume keep the interior squared cost of deletion $\le\operatorname{poly}(H)\delta$. Beyond the ball every retained profile decreases at least by $e^{-\alpha t^2/2}$ at radial distance $t$ from the boundary, by expanding squared distances. The exterior squared integral is therefore $\le\operatorname{poly}(H)\delta$, including the Gaussian tail of $g$. Normalization as in §1 now gives a positive rule on at most the same sites with Pearson exponent at least $H-O(\log H)$. Apply the Pearson count above. This argument works on arbitrarily close approximants to the free KL infimum. The other four infima dominate free KL, for the capacity loss by the nonnegative power slack in the entropy identity. This proves (7.1). If a fixed-size infimum were zero, approximants of arbitrarily small divergence at that size would also contradict the count. In dimension two $\mathfrak d_f=t_0 P_0(0)/(8Q_0(0))$, so multiplying (7.1) by $\sqrt P$ proves Theorem 1.

## Part II · Lattice maps and spherical rules

**Theorem 3.** For the same five infima, each listed direct and spherical entry of [the tables](summary.md) is a strict floor for $\sqrt P R_D(P)$ at its specified power and dimension. At $10^6$ the direct rule in dimension 24 gives a floor of $21.059079$. For any reciprocal lattice of minimum one and dimension $D\ge3$ the relative large-power loss obeys (HD10) and (HD11) below. We derive the lattice rates by Poisson summation and the spherical rates by the separate quadrature in §5.

## 1. Coordinates and a common counting rule

Write $\omega_D=\pi^{D/2}/\Gamma(1+D/2)$, and let $\mathcal G$ be a lattice of minimum one, used on the **reciprocal** side in cycle frequencies. Write $\Delta$ for its packing density, so its covolume is $\omega_D/(2^D\Delta)$. Define
$$
 B_D=2\sqrt2(D!\Delta)^{1/D},\qquad J_D=\frac{\Gamma(1+D/2)^2}{D!},\qquad
 K=\sqrt{1+2P},\quad T=1+P,\quad c_P=1/(2P).
$$
The main estimate for $D\ge3$ is
$$
 \boxed{\sqrt P R_D(P)\ge B_D(1-O_D(P^{-1/3})) .} \tag{HD1}
$$

The size limit is taken at fixed $P$ first. Constants in $\operatorname{poly}(E)$ or $o(E)$ may depend on $P$. The relative loss constants follow by local optimization of the volume estimate in §3.

Throughout, $\mathrm{i}$ denotes the imaginary unit and $i$ alone a band or coordinate index. The normalized volume is $\mathfrak V$. The physical mass is $m_X$. The band endpoints $l_i,h_i$ are distinct from the cube width $H$ in §3. Lattice names in §4 use standard subscripts.

### Gaussian reduction

Send a physical input of mass $m_X$ at $X$ to a site of mass $\rho=(\sqrt T/K)^D m_X\exp(|X|^2/(2K^2))$ at $x=\sqrt T X/K$. Substitution sends the Gaussian of variance $P$ to itself. From the product calculation in Part I the raw Pearson cost is $K^D$ times the squared norm of the discrepancy for the kernel $\exp(-|x-x'|^2/2)$. Its feature $\Phi(x)(\xi)=\exp(\mathrm{i}\xi\cdot x)$ in standard Gaussian $L^2$ has entire extension of norm $\exp(|\Im x|^2)$ by the Gaussian moment generating function. The inverse change preserves positivity.

Use $s=x/\sqrt{PE}$, where $E\to\infty$ at fixed power. Target norm error $\exp(-E/2+o(E))$. In $s$ coordinates the density is $(E/(2\pi))^{D/2}\exp(-E|s|^2/2)$. Split it into positive pieces. On each use a map $\mathcal F$ having positive Jacobian and injective on a neighborhood of the compact region to be retained. In the image sample the density, including the inverse Jacobian, times the cell volume on the grid of reciprocal $EK\mathcal G/(2\pi)$. A real smooth cutoff between zero and one equals one on the retained region and vanishes off a slightly larger region. Send the cutoff enlargement down to zero **after** the count limit. The cutoff costs below follow from tail estimates on the real domain.

If the sum of image volumes including all overlaps is $\omega_D \mathfrak V$, the site bound is
$$
 m\le E^D\frac{\omega_D^2}{2^D\Delta}\left(\frac K{2\pi}\right)^D \mathfrak V+o(E^D),\qquad
 \boxed{\sqrt P R_D\ge B_D(J_D/\mathfrak V)^{1/D}/\sqrt{1+c_P}.} \tag{HD2}
$$
Tile by cells of diameter $O(1/E)$ in those coordinates. Piecewise smooth boundaries have zero volume. This proves the bound for each fixed enlargement with its volume and then gives (HD2) by continuity and inversion of the count. For any count coefficient $M_{\rm sites}$ take $E$ a fixed fraction below $(m/M_{\rm sites})^{1/D}$ and increase the fraction to one. Normalization and power adjustment apply once to the combined rule.

### Contours and the infinite sum of frequencies

For the smooth cutoff integral, Poisson summation on the image gives one error integral per nonzero $\gamma\in\mathcal G$. Pull back to real $s$ and, relabeling the signs if needed, use phase $\mathrm{i} EK\ell\, e\cdot\mathcal F$, with $\ell=|\gamma|\ge1$ and $e=\gamma/\ell$. On a deformation to $s+\mathrm{i} y$, the Gaussian, feature and phase give a lower bound for the squared norm exponent in units $E$ equal to
$$
 |s|^2-K^2 |y|^2+2K\ell\,\Im(e\cdot\mathcal F(s+\mathrm{i} y)). \tag{HD3}
$$
A multiplier of modulus $\le\operatorname{poly}(E)\exp(Eb/2)$ subtracts $b$ here. Throughout, the complex continuation of $s\cdot s$ is bilinear. Contours use only the analytic integrands after discarding the real cutoff collar. Test against arbitrary unit vectors. Stokes' theorem on the cylinder of deformation requires the top and all connecting sides. Those sides move in the same complex direction as the interior. For **compact deformations** the volumes and first derivatives are bounded independently of $\ell,E$ at fixed power. Whole-space translations have infinite unweighted volume. For them we use Gaussian domination, as detailed in §2.

Each fixed real derivative order $j$ of the image density times feature has integrated norm at most a polynomial in $E$. This follows by the chain rule on compact coordinate patches, polynomial Gaussian moments and differentiation of the Gaussian integrals defining the windows. For an even analytic radial window at zero one may use Cauchy estimates on a complex ball of radius $E^{-1}$ there and on the real compact region. The complex bounds below at this scale are polynomial. Thus integration by parts gives $\operatorname{poly}_j(E)\ell^{-j}$. For $\ell>\exp(\eta E)$ sum this with $j>D+1/\eta$, using the lattice point bound $O_{\mathcal G}((1+u)^D)$ up to length $u$. For the other $O_{\mathcal G}(\exp(D\eta E))$ shifts we prove a uniform per-mode bound $\operatorname{poly}(E)\exp(-E/2)$. Since the rule does not depend on $\eta>0$, this suffices. This also justifies summation in the Hilbert space. In each use, the zero mode is the cutoff integral and the discarded real mass has norm at most its absolute mass.

## 2. Three direct lattice rules

### 2.1. A scaled arc and a radius-dependent height

Take $R_*>R>1$ and retain $r=|s|\le R$. Set
$$
 t=1+\frac{1}{3K^2},\qquad u=\frac{t}{K},\qquad
 M(u)=\int_0^1\sqrt{1+u^2 z^2}\,dz
     =\frac{\sqrt{1+u^2}+\operatorname{asinh}(u)/u}{2},\qquad
 d_A=(1+10^{-32})\frac{1+t^2}{2t M(u)}.
$$
The replay checks $0<t<2d_A$, $d_A<1$ and $2td_A M(u)>1+t^2$ for the rows using this map. Put
$$
 \mathcal F(s)=d_A s\int_0^1\sqrt{R_*^2-h^2s\cdot s}\,dh .
$$
Its radial derivative is $d_A\sqrt{R_*^2-r^2}$ by the substitution $r'=hr$. The tangential eigenvalues are positive averages of this derivative, giving positive orientation and injectivity. Write $\lambda=\sqrt{R_*^2-r^2}$. Move to $z=s+\mathrm i y e$ through heights $0\le y\le t\lambda/K$. The principal square root $w_h=\sqrt{R_*^2-h^2 z\cdot z}$ is analytic throughout since the argument has positive real part. In particular both $\Re w_h$ and $\Re(1/w_h)$ are positive.

The key identity combines the two differentiated terms before taking bounds. For $\chi=s\cdot e$,
$$
 \frac{e^t D\mathcal F(z)e}{d_A}
 =\int_0^1\left(w_h-\frac{h^2(\chi+\mathrm i y)^2}{w_h}\right)dh
 =w_1+(r^2-\chi^2)\int_0^1\frac{h^2}{w_h}\,dh.
$$
Indeed the integrand with $z\cdot z$ in place of $(\chi+\mathrm i y)^2$ is $\partial_h(hw_h)$. The real part of the last expression is at least $\sqrt{\lambda^2+y^2}$, since $\Re\sqrt{z'}\ge\sqrt{\Re z'}$ in the right half-plane. Integration in height gives
$$
 \Im(e\cdot\mathcal F(s+\mathrm i y e))\ge d_A y\lambda M(y/\lambda).
$$
At full height (HD3) is at least $r^2+\lambda^2(2td_A M(u)-t^2)\ge R_*^2$. On the sides use $Ky\le t\lambda$ and $M\ge1$ to get at least $r^2=R^2$. The Gaussian alone handles all real omissions. Let $R,R_*$ decrease to one after the count limit. The image radius tends to $d_A\int_0^1\sqrt{1-h^2}\,dh=d_A\pi/4$, giving
$$
 \mathfrak V=(d_A\pi/4)^D. \tag{HD4}
$$

### 2.2. Radial bands and a weighted sum of shifted phases

Use $k=1.45$, $h_i=2i/25$ and the following integers $w_i$. Here the index is local to the phase.
$$
\begin{array}{c|rrrrrrrrrrr}
 i&0&2&3&4&5&6&7&8&9&10&11\\ \hline
 w_i&18955&1219&3449&3600&3310&3243&2766&2524&1911&1556&606
\end{array}
$$
Put
$$
 \delta=\sum_i w_i/10^5=.43139,\qquad
 U(z)=\frac{1}{2\cdot10^5\delta}\sum_i w_i
       \{\tanh(k(z+h_i))+\tanh(k(z-h_i))\}.
$$
The implementation `profile` returns $\delta U$. The weighted average $U$ is odd, increasing on the real axis and analytic on a neighborhood of $|\Im z|\le1$. It tends to $\pm1$ at the two real ends. Its imaginary part has the sign of $\Im z$ there, by the formula
$$
 \Im\tanh(X+\mathrm i Y)=\frac{\sin(2Y)}{\cosh(2X)+\cos(2Y)}.
$$
For $(U_b,\delta_b)=(U,.43139)$ and also for the central pair $(\tanh(.78\,\cdot),.645)$ we use
$$
 2\delta_b\upsilon\,\Im U_b(x+\mathrm i\upsilon)\ge
    (\upsilon^2-x^2)_+,\qquad |\upsilon|\le1,\quad x\in\mathbb R. \tag{HD5}
$$

It suffices by signs and symmetry to use $0\le x<u=|\upsilon|\le1$. For the central pair put $Z=x^2/u^2$, $X=2(.78)u$. The inequality reduces to
$$
 (1-Z)(\cosh(X\sqrt Z)+\cos X)\le4(.645)(.78)\operatorname{sinc} X .
$$
Use $\operatorname{sinc} X=\sin X/X$ with continuous value at zero. It decreases on $[0,\pi]$ by differentiating $\sin X-X\cos X$. On $X\in[p,q]$, $Z\in[l,h]$ the code uses $(1-l)(\cosh(q\sqrt h)+\cos p)$ and the sinc value at $q$. Bisection alternating the two variables gives 41 accepted rectangles.

For the mixture divide (HD5) by $u^2$ and use the preceding tanh formula. With $D_i^\pm(x,u)=\cosh(2k(x\pm h_i))+\cos(2ku)$, the test is
$$
 \frac{\sin(2ku)}{u}\sum_i w_i\left(\frac1{D_i^+}+\frac1{D_i^-}\right)
 \ge10^5(1-x^2/u^2).
$$
On a rectangle $[a,b]\times[l,v]$ in $(x,u)$, use $\sin(2kv)/v$ on the left and $1-a^2/v^2$ on the right. Bound the denominators from above by using $\cos(2kl)$ and the largest absolute shifted argument at the two $x$ endpoints. The verifier recursively quarters the unit square and skips rectangles with $a\ge v$. All endpoints are integers divided by $2^{17}$. Each cosine and hyperbolic cosine upper bound is rounded up on the grid $1/S$ with $S=10^{18}$. A resulting upper denominator $p/S$ gives the lower reciprocal $\lfloor S^2/p\rfloor/S$. Round the sine quotient down on the same grid and clear the positive factors. The 35,586 accepted rectangles prove (HD5), including the limit at zero by continuity.

**Mesh and windows.** In a row of `angles` the last number is $b_w>1$ and the preceding $N$ numbers are the successive angles $t_i$. The rows at $P=1000$ have 12, 17, 20 and 32 bands starting in dimension 8. Those at $10^6$ have 33, 39, 59, 73, 89 and 124 bands in the six dimensions. For $1\le i\le N$ set $l_i=\sin t_i$ and $z_i=\cos t_i$.

Use $l_0=0$, $\lambda_0=1$, $h_{N+1}=1$ and set
$$
 a_i=l_i+b_w z_i/K,\qquad
 m_i=a_i-z_i/K,\qquad \lambda_i=\sqrt{1-m_i^2},\qquad
 h_i=\sqrt{(a_i+b_w z_i/K)^2+(\lambda_{i-1}/K)^2}.
$$
The reference radius $m_i$ is farther out than $l_i$. This lets us reduce the base scale from $z_i$ to $\lambda_i$. The verifier checks increasing $l_i,a_i,h_i$, $\lambda_i<z_i<\lambda_{i-1}$, $h_N<1$, $Kz_i>b_w l_i$, $Kz_i>b_w^2 m_i$, $l_i>z_i/K$ and $a_i>1/K$.

Use the standard normal CDF $\mathcal N$ with its entire extension and $\sigma=b_w/(K\sqrt E)$. Put
$$
 V_i(r)=\mathcal N((r-a_i)/\sigma)+\mathcal N((-r-a_i)/\sigma),
 \qquad V_0=1,\qquad V_{N+1}=0.
$$
For real $r$ this is a two-sided tail with threshold $a_i$ of a normal variable centered at $r$. Weight rule $i$ by $V_i-V_{i+1}\ge0$ and retain $l_i\le r\le h_{i+1}$, $0\le i\le N$. Below $l_i$ the exponent $r^2+K^2(a_i-r)^2/b_w^2$ decreases up to $l_i$ and equals one there. Above $h_{i+1}$ use $1-V_{i+1}$ and the opposite tail, or the Gaussian outside the last ball. Indeed $h_j-a_j\ge b_w z_j/K$. These comparisons bound the discarded norm by a polynomial times $\exp(-E/2)$, using the original Gaussian beyond the unit ball. The even entire functions are entire in $s\cdot s$.

For $i>0$ write $\tau_i=\lambda_i/K$, $H_i=h_{i+1}$ and define
$$
 r_i^\flat=\sqrt{l_i^2-\tau_i^2},\quad
 \eta_i=\frac{(m_i-r_i^\flat)^2}{r_i^\flat},\qquad
 \beta_i=.999999\min\left(\frac{m_i}{2\lambda_i},
 \frac{\lambda_i(1-b_w^{-2})}{4(H_i-m_i)}\right).
$$
For the angular estimate put $\sigma_o=.423$, take $\delta_i^*=\delta/(1-\sigma_o\tau_i/r_i^\flat)$, and check positivity of this denominator. Use the radial image
$$
 f_i(r)=\lambda_i r+\beta_i\left[\eta_i r-(r-m_i)^2\right]+
 \frac{\delta_i^*\lambda_i^2}{K b_w^2}
 \sum_{j\in\{i,i+1\},\,j\le N}
 \left[1+U\left(\frac{r-a_j}{\tau_i}\right)\right].
$$
For the first ball use $\tau_0=1/K$ and
$$
 f_0(r)=r+\frac{.645}{K b_w^2}
 [\tanh(.78 K(r-a_1))+\tanh(.78 K(r+a_1))].
$$
These give $\mathcal F(s)=s f_i(r)/r$. The central map extends at zero by oddness of its radius. On the retained sets $f_i'>0$, since $2\beta_i(H_i-m_i)<\lambda_i$ and the added phase terms have positive derivatives. The endpoint radii are checked, with positive inner radius for each noncentral band. This gives the required injectivity and orientation on small enlargements, since the tangential eigenvalues are $f_i(r)/r$ with their continuous limit at zero in the first ball. The price is
$$
 \mathfrak V=\sum_{i=0}^N\big[f_i(h_{i+1})^D-f_i(l_i)^D\big]. \tag{HD6}
$$

**Phase of the bend.** Put $z=s+\mathrm{i} y e$, $0\le y\le\tau_i$, $\chi=s\cdot e$ and $w=\sqrt{z\cdot z}=\rho+\mathrm{i}\zeta$ with $\rho\ge0$. Then
$$
 \rho^2-\zeta^2=r^2-y^2,\qquad \rho\zeta=\chi y,\qquad
 0\le\rho\le r,\qquad |\zeta|\le y.
$$
Use $|z\cdot z|\le r^2+y^2$. On a noncentral band $\rho\ge r_i^\flat>0$, so the principal branch is analytic. For $y>0$ put $a'=\zeta^2/y^2$. The imaginary contribution being subtracted, before the factor $\beta_i y$, satisfies
$$
 \frac1y\Im\left((\chi+\mathrm{i} y)(w-m_i)^2/w\right)
 =\rho(1+a')-2m_i+(1-a')\frac{m_i^2\rho}{\rho^2+\zeta^2}
 \le \max\left\{\frac{(\rho-m_i)^2}{\rho},\,2(\rho-m_i)\right\}.
$$
Indeed replace the last denominator by $\rho^2$ and use linearity in $a'$. If $\rho\le m_i$ the maximum is bounded by $\eta_i$, and otherwise by $2(r-m_i)$. Thus the linear and bent terms together supply imaginary phase at least
$y[\lambda_i-2\beta_i(r-m_i)_+]$, positive for $y>0$.

**Paying for the windows.** For $w\ne0$ and $y>0$ we have
$$
 \Re\frac{\chi+\mathrm{i} y}{w}
 =\frac{\zeta}{y}\frac{\rho^2+y^2}{\rho^2+\zeta^2},\qquad
 \Im\frac{\chi+\mathrm{i} y}{w}
 =\frac{\rho}{y}\frac{y^2-\zeta^2}{\rho^2+\zeta^2}\ge0 .
$$
Write $B=(\chi+\mathrm i y)/w$. For a noncentral term take $x=(\rho-a_j)/\tau_i$, $u=|\zeta|/\tau_i\le1$. To use a real shift of only 1 we must allow for a possible negative real part of $1+U$ off axis. For $u>0$ the elementary tanh formula gives
$$
 |\Re\tanh(X+\mathrm i k u)|-1
 =\frac{-e^{-2|X|}-\cos(2ku)}{\cosh(2X)+\cos(2ku)}
 \le (-\cot(2ku))_+\Im\tanh(X+\mathrm i k u).
$$
Averaging yields the same upper bound for $|\Re U|-1$ in terms of $|\Im U|$. Also
$$
 \frac{\Im B}{|\Re B|}=
 \frac{\rho(y^2-\zeta^2)}{|\zeta|(\rho^2+y^2)}
 \le\frac{\tau_i}{r_i^\flat}\frac{1-u^2}{u},\qquad
 (1-u^2)(-\cot(2ku))_+\le\sigma_o u .
$$
For the latter inequality the verifier uses 1,024 equal cells, skips those with positive cosine and otherwise clears the positive sine. Since $|\Re B|\ge u$ and its sign matches that of $\Im U$,
$$
 \Im\{B(1+U(x+\mathrm i\zeta/\tau_i))\}
 \ge (1-\sigma_o\tau_i/r_i^\flat)u|\Im U|.
$$
The case $u=0$ follows directly by reality and $1+U(x)>0$. The factor $\delta_i^*$ compensates exactly for this loss.

For the central pair the real part of $\tanh(X+\mathrm i Y)$ is odd increasing in $X$ when $|Y|\le.78<\pi/4$. Thus the pair has nonnegative real part. Its imaginary parts have the sign of $\zeta$. The central quotient is even, regular at zero and agrees on the two branches. Thus by (HD5) every adjacent correction, including the central one, supplies at least
$$
 K^2(\zeta^2-(\rho-a_j)^2)_+/b_w^2
$$
in (HD3). The reflected central term has favorable sign. The bounds extend by continuity across a zero of the square root.

For a CDF integrate the density along a horizontal ray from the nearer real tail, using the complement on the right. At height $\zeta$ the Gaussian integrand differs in modulus by the factor $\exp(\zeta^2/(2\sigma^2))$. The real one-sided tail at distance $d\ge0$ is at most $\exp(-d^2/(2\sigma^2))$ by exponential Markov. The modulus of the continued CDF is therefore bounded by one plus a constant times $\exp(E K^2(\zeta^2-(\rho-a_j)^2)/(2b_w^2))$. The reflected term uses the larger $(\rho+a_j)^2$. The preceding corrections cover all positive growth. At the top the central map therefore suffices. For $i>0$ and $r\ge m_i$ the lower exponent after the corrections is at least
$$
 r^2+\lambda_i^2-4\lambda_i\beta_i(r-m_i)\ge1
$$
since $2\lambda_i\beta_i<m_i$. For $l_i\le r<m_i$ both tails in the difference use their small side, so the constant one in the CDF bound is absent. We keep the extra suppression
$$
 \frac{K^2}{b_w^2}\left[(a_i-r)^2-\tau_i^2\right]
 \ge \frac{2Kz_i}{b_w^2}(m_i-r)\ge m_i^2-r^2.
$$
Here $a_i-m_i=z_i/K\ge\tau_i$. This proves the top estimate also on the inner interval.

On the lower side $r=l_i$ the real distance is at least $b_w z_i/K$. On the upper side $r=H_i$ with $i<N$, $\rho\ge\sqrt{h_{i+1}^2-\tau_i^2}=a_{i+1}+b_w z_{i+1}/K$. Use complements there. The real Gaussian and real distance supply exponent at least one. On the last outer side use the real Gaussian alone. With $y=t\tau_i$, the remaining terms in all cases are bounded below by
$$
 \lambda_i^2[2t-t^2(1+b_w^{-2})]-4t\lambda_i\beta_i(H_i-m_i)\ge0 .
$$
Omit the last term for $i=0$. For the last side the unrestricted window bound with its phase payment also suffices. The inequality follows from the second cap in $\beta_i$ and $b_w\ge1$. Thus (HD2) applies to (HD6).

### 2.3. Improvement of a Gaussian shell list by a cubic first map

This variant is used at $P=100$ in dimensions 12, 16 and 24. Here the data are pairs $(t_i,\theta_i)$ from `cuts`, with all $t_i$ stored first, then the $\theta_i$, then the translation parameter $\tau$. Use
$$
 l_i=\sin(t_i-\theta_i),\quad h_i=\sin(t_i+\theta_i),\quad
 W_i=1+\cot^2\theta_i/K^2,\quad
 \lambda_i=\cos t_i\sqrt{W_i}.
$$
The angles satisfy $0<\theta_i<t_i<\pi/2-\theta_i$. Both endpoint lists increase and $\lambda_i$ decreases from $\lambda_0=1$. Retain $[l_i,h_{i+1}]$ with the same terminal conventions as in §2.2. Now use
$$
 V_i(s)=\Pr\{|\cos\theta_i\, s+ E^{-1/2}\sin\theta_i\, Z|\ge\sin t_i\},\quad Z\sim N(0,I_D).
$$
Again use the differences. For $d_i(r)=(\sin t_i-r\cos\theta_i)/\sin\theta_i$,
$$
 r^2+d_i(r)^2-1=(r-l_i)(r-h_i)/\sin^2\theta_i .
$$
Below $l_i$ the triangle inequality bounds the tail, above $h_i$ it bounds the complement, by the standard radial normal tail at $\sqrt E|d_i|$. The latter costs a fixed polynomial times $\exp(-E d_i^2/2)$ on bounded sets by polar integration. Both omitted differences are therefore harmless, using also the original Gaussian outside the unit ball.

For interior pieces $d_{i+1}-d_i$ is affine and strictly positive at both retained endpoints by the identity and the signs of $d_i(l_i),d_i(h_i)$. Let $\delta_i>0$ be its minimum. If $d_{i+1}\ge\delta_i/2$, projection gives a lower bound on $V_i$ by the one-dimensional tail at $\sqrt E\max(d_i,0)$, dominating the upper bound for $V_{i+1}$ uniformly. Otherwise $-d_i>\delta_i/2$. For the complement of $V_{i+1}$ put a ball of radius $E^{-1/2}$ inside the defining ball in $Z$ coordinates. Its center can be at distance at most $\sqrt E\max(-d_{i+1},0)+2E^{-1/2}$, by moving inward from a closest point. Its probability dominates the radial upper bound for the complement of $V_i$. These comparisons hold on a sufficiently small fixed enlargement by continuity of the affine gap. The two terminal pieces are positive directly.

On the real domain the discarded portion of each whole-space pulled-back mode is bounded in absolute norm by the preceding tail estimates, since the real phase has modulus one. Use the maps $\lambda_i s$ for $i>0$. The analytic continuation in $s$ comes from the integral of the translated Gaussian density over a fixed exterior. At height $y$ in direction $e$ the modulus costs the real probability times $\exp(E y^2\cot^2\theta_i/2)$. Work with the whole real integral of each tail separately after discarding the difference off the retained set. For a grid of scale $\lambda\ge\lambda_i$ translate to height $\lambda_i/(K W_i\ell)$. The lower exponent is at least
$$
 r^2+(d_i(r)_+)^2+\lambda_i^2/W_i\ge\sin^2 t_i+\cos^2 t_i=1
$$
by minimizing in $r$. This covers both tails of each noncentral rule.

For the first map take $\mathcal F(s)=(1-\beta r^2)s$, with $0<\beta<1/6$. It is increasing in radius on a neighborhood of the retained ball. Use the polynomial phase on the full space in each pulled-back integral, without any global inverse assumption. For $y=\tau/(K\ell)$ the imaginary part of the phase function satisfies
$$
 \Im(e\cdot\mathcal F(s+\mathrm{i} y e))= y[1-\beta(r^2+2(s\cdot e)^2-y^2)]\ge y(1-3\beta r^2).
$$
Take $\tau=1$ for the unrestricted Gaussian. Then (HD3) is at least $1+(1-6\beta)r^2$ since $\ell\ge1$. For $V_1$ take $\tau=.702957334546,.766517933810,.818405308730$ respectively in dimensions 12, 16, 24. Optimizing the height together with the cubic coefficient recovers some of the loss from the negative term proportional to $r^2$. Set $M_1=1-6\beta\tau$ and $A_1=2\tau-W_1\tau^2$. Here $\ell\ge1$ allows the bound $-K^2 W_1 y^2\ge-W_1\tau^2$. The exponent is at least
$$
 M_1 r^2+(d_1(r)_+)^2+A_1
 \ \ge\ \frac{M_1\sin^2 t_1}{\cos^2\theta_1+M_1\sin^2\theta_1}+A_1 .
$$
The verifier chooses $\beta$ by equating the right side to one, capping at $1/6$ and multiplying by $0.99999999$. It checks the resulting strict inequality. In all these full-space shifts the real quadratic coefficient stays positive throughout the translation. Consequently faces at infinity vanish, and the estimates after integration cost only a polynomial, using a fixed larger ball and quadratic decay beyond. The price in (HD2) becomes
$$
 \mathfrak V=(h_1-\beta h_1^3)^D+\sum_{i=1}^{N}\lambda_i^D(h_{i+1}^D-l_i^D).
$$
The gain over the same list with a linear first map is strictly positive. This proves the direct entries, using (HD4), (HD6) or this last price as recorded on each line of the receipt, with the densities below.

## 3. A cubic correction at variable contour height

Here $D\ge3$, $d_0=D/2$ and $v_s=1-|s|^2$. Normalize volume integrals over the unit ball by its volume and denote this average by $\langle\cdot\rangle$. Thus
$$
 I_\beta=\langle v_s^\beta\rangle=
 \frac{\Gamma(1+d_0)\Gamma(1+\beta)}{\Gamma(1+d_0+\beta)}
 \quad(\beta>-1),\qquad I_{d_0}=J_D
$$
by polar integration. Use the phase $U,\delta$ of §2.2 and
$$
 b_w=1.14076,\qquad C=b_w+\delta(1+U(b_w))/b_w^2<1.76589017241 .
$$
Define
$$
 A(s)=\frac{D(D-1)}{36}v_s^{d_0-1}
       +\frac{D-1}{9}(1-v_s)v_s^{d_0-2},\qquad
 B(s)=2DC\,v_s^{d_0+1/2}.
$$
For cube width $H=\theta K^{-1/3}$ at fixed $\theta>0$ we first prove
$$
 \mathfrak V\le J_D+H^2\langle A\rangle+\frac1{KH}\langle B\rangle
       +o(K^{-2/3}). \tag{HD7}
$$
Minimizing at $\theta^3=\langle B\rangle/(2\langle A\rangle)$ and applying (HD2) gives
$$
 \limsup_{P\to\infty}P^{1/3}\left(1-\sqrt P R_D(P)/B_D\right)
 \le\frac{3}{2D J_D}\langle A\rangle^{1/3}\langle B\rangle^{2/3}. \tag{HD8}
$$
Indeed $P^{1/3}K^{-2/3}\to 2^{-1/3}$, the minimum of $p x^2+q/x$ is $3p^{1/3}q^{2/3}/2^{2/3}$ and $(1+c_P)^{-1/2}=1+O(P^{-1})$. We will minimize locally as well.

### The partition and charts

Tile by axis-parallel cubes $Q$ of width $H$. A superscript $+h$ enlarges each coordinate interval by $h$ at both ends. Write $R_c=\sqrt D(H/2+2b_w/K)$. Keep cubes meeting the ball of radius $1+2R_c$. Assign each the convolution of its indicator with a centered Gaussian of standard deviation $b_w/(K\sqrt E)$ per coordinate. The weights are products of differences of normal CDFs and sum to one before omission. To reach an omitted cube from the unit ball takes a displacement of at least $2R_c$. The total missing weight there is bounded by the radial Gaussian tail with squared exponent at least $(2R_c K/b_w)^2>1$. Elsewhere the real Gaussian suffices.

Write $c$ for a cube center, $\xi=s-c$, $Q'=Q^{+2b_w/K}$. Call a cube interior if $a^2=1-|c|^2\ge8R_c$, with $a>0$. In this case put $p^2=\max_{Q'} v_s$. On all other retained cubes set $p=1$, $a^2=H+\max_{Q'}(v_s)_+$. These boundary cubes lie in a layer of thickness $O_D(H)$, and there $a^2=O_D(H)$. Thus $0<a,p\le1$ for large $K$. Integrate on $Q^{+b_w p/K}$ and place the real cutoff just outside this box, inside $Q'$. For a real omission in $Q'$ a displacement of at least $b_w p/K$ in one coordinate is required, giving exponent $|s|^2+p^2\ge1$. Beyond $Q'$ use distance $2b_w/K$. Outside the ball one can always use the original Gaussian.

The following choice uses the variation of the linearized scale within the cube. On an interior cube set
$$
 b(\xi)=a-\frac{c\cdot\xi}{a},\quad m=\max_{Q'} b,\quad
 T_c=I+\frac{cc^t}{a^2},\qquad W=\xi^t T_c\xi .
$$
Thus $b^2=v_s+W$, $7a/8\le b\le m\le9a/8$ and $\|T_c\|=1/a^2$. Define the homogeneous cubic
$$
 F_c(\xi)=\frac{2W\xi-|\xi|^2 T_c\xi}{3}.
$$
Its symmetric derivative is at most $WI$ as a quadratic form. In fact
$$
 3e^t(WI-DF_c)e=W|e|^2-2(e\cdot \xi)(e\cdot T_c\xi)+|\xi|^2 e^tT_c e .
$$
For $T_c=hh^t$ the right hand side is $|(h\cdot\xi)e-(h\cdot e)\xi|^2$, so sum a rank-one decomposition. Also $e\cdot F_c(e)=e^tT_c e/3>0$ for a unit $e$. Write
$$
 \mathcal A(s)=a\xi-\frac{(c\cdot\xi)\xi-c|\xi|^2/2}{a}-\frac{F_c(\xi)}{2m}.
$$
On the boundary cubes instead set $m=b=a$ and $\mathcal A(s)=a\xi$. For every cube define
$$
 (\mathcal F_Q)_j(s)=(\mathcal A)_j(s)+
 \frac{\delta m^2}{K b_w^2}\sum_{\alpha\in\partial_j Q}
 U\!\left(\frac{K(s_j-\alpha)}m\right), \tag{HD9}
$$
where $\partial_j Q$ is the pair of face coordinates. The symmetric derivative of the quadratic part on the interior is $bI$. On $Q'$ one has $W\le R_c^2/a^2\le a^2/64$, so $b-W/(2m)>0$. The face derivatives are diagonal and positive. Integrating the symmetric bound along segments proves injectivity. The determinant is positive by continuous removal of the skew part, since the symmetric part stays positive definite.

### The phase estimate

Use the deformation $s+\mathrm i y e$ at $y=t b(\xi)/K$, $0\le t\le1$. In (HD3) the imaginary part from the quadratic terms is $yb$. For the cubic on the interior,
$$
 \Im\{e\cdot F_c(\xi+\mathrm i y e)\}=y e^t DF_c(\xi)e-y^3 e\cdot F_c(e)
 \le yW .
$$
The base phase contribution is nonnegative for every $\ell\ge1$, so we can use $\ell=1$ in its lower bound. The ordinary exponent before windows and face terms is at least
$$
 |s|^2+(2t-t^2)b^2-tW
$$
on interior cubes, since $b/m\le1$, and the same with $W$ omitted on the remaining cubes. At $t=1$ it is at least one.

Each CDF at a face $\alpha$ in coordinate $j$ costs at most
$$
 \frac{m^2}{b_w^2}
 \left[\left(\frac{t b e_j}{m}\right)^2-
         \left(\frac{K(s_j-\alpha)}m\right)^2\right]_+
$$
in the squared exponent by the horizontal integration estimate of §2.2. Sum the two bounds to cover their difference. In the face phase, $e_j$ has the same sign as $\upsilon=t b e_j/m$ and $|e_j|\ge|\upsilon|$. Inequality (HD5) thus pays this entire cost. Analyticity holds throughout because $|\upsilon|\le1$.

On a side of the deformation the face coordinate is outside its interval by $b_w p/K$. Retain the suppression $p^2$ there using two small tails and charge at most $t^2 b^2/b_w^2$ for their growth, dropping the favorable correction in this coordinate. Pay all other windows as above. Beyond $|s|^2+p^2\ge1$ the remaining exponent is bounded below by
$$
 t\{b^2[2-t(1+b_w^{-2})]-W\}.
$$
On the interior $W/b^2\le1/49<1-b_w^{-2}$, and elsewhere the $W$ term is absent. This covers every side. The height depends affinely on $s$ for a fixed $t$ and the deformation and its derivatives are bounded at each fixed power. The cylinder argument of §1 applies.

### The volume terms

First integrate over the unexpanded interior cubes, ignoring the face derivatives. The quadratic derivative has skew part $(c\xi^t-\xi c^t)/a$ of rank at most two. Let $w=(|c|^2|\xi|^2-(c\cdot\xi)^2)/a^2$. Its addition to $bI$ yields determinant $b^D+b^{D-2}w$. The cubic derivative has norm $O(H^2/a^3)$ after dividing by $2m$, and all columns are $O_D(a)$ since $H=O_D(a^2)$. We also have $v_s\asymp a^2$ throughout $Q'$. Consequently the total determinant error relative to $v_s^{d_0}$ is bounded in absolute value by $O_D(H^2 v_s^{d_0-2})$, by multilinearity and $b^2-v_s=W$. The majorant after removing $H^2$ is integrable for $D>2$.

On compact inner balls $m=a+O(H)$, with constants allowed to depend on the ball. The quadratic terms of this error are
$$
 d_0 a^{D-2}W+a^{D-2}w-\tfrac12 a^{D-2}\operatorname{tr}DF_c.
$$
The remainder is uniformly $O(H^3)$ there. Differentiation gives
$$
 \operatorname{tr}DF_c=\frac{(2D+2) W-|\xi|^2\operatorname{tr}T_c}{3}.
$$
On the cube $\operatorname{mean}(\xi\xi^t)=H^2 I/12$. The means of $W,w,\operatorname{tr}DF_c$ divided by $H^2/12$ are respectively
$$
 D+|c|^2/a^2,\qquad (D-1)|c|^2/a^2,\qquad
 (D+2)(D+|c|^2/a^2)/3 .
$$
Substitution gives exactly $A(c)$ as the quadratic mean coefficient of $H^2$. Summation on compact inner balls and exhaustion using the majorant give $\langle A\rangle H^2+o(H^2)$. The ideal volume missing from the interior cubes and the base volume on boundary cubes are each $O_D(H^{1+d_0})=o(H^2)$.

For the added diagonal entries, expand the determinant by subsets of coordinates. Each term is a principal minor of the base multiplied by the corresponding product of entries. All derivatives are uniformly bounded, and each added derivative integrates in its own coordinate to $O(m^2/K)$ by total variation. Hence terms involving at least two different face coordinates, including intersections of collars and the extra transverse collars in single-entry integrals, total $O_D((KH)^{-2})$. The entire contribution from collars and corrections on boundary cubes is $O_D(H/(KH))$. The real cutoff enlargements first disappear at fixed $P$.

On a compact inner ball $p/a,m/a\to1$ uniformly. Per coordinate and unit cube volume the collar contributes $(2 b_w a^{D+1}+o(1))/(KH)$. Each of the two copies of $U$ increases over the enlarged interval by $1+U(b_w p/m)+o(1)$ because $KH/m\to\infty$. With the minor $a^{D-1}+o(1)$ the integrated diagonal entry contributes
$$
 \frac{2\delta\, a^{D+1}(1+U(b_w))+o(1)}{b_w^2 KH}.
$$
The uniform $O_D(1/(KH))$ bounds extend up to the layer, so exhaustion and Riemann summation give $\langle B\rangle/(KH)+o(1/(KH))$. This proves (HD7).

### Optimization by region

We claim
$$
 \limsup_{P\to\infty}P^{1/3}\left(1-\sqrt P R_D(P)/B_D\right)
 \le\frac3{2D J_D}\langle A^{1/3}B^{2/3}\rangle . \tag{HD10}
$$
Take a fixed box containing the closed ball in its interior, tiled by finitely many equal larger cubes of side $a_0$. Assign a positive $\theta$ to each larger cube. Subdivide each edge in that cube into $\lceil a_0 K^{1/3}/\theta\rceil$ equal parts. The fine widths are $(\theta+o(1))K^{-1/3}$ uniformly for each fixed partition. Use the maximum $R_c$ in the retention test, and the individual $R_c$ for interior classification. The same convolution on all boxes ensures that the sum before omission integrates the indicator of the fixed box, regardless of alignment of neighboring subdivisions. The missing exterior has positive distance to the ball. All faces have already been charged, including those between larger cubes. The preceding volume calculation therefore yields
$$
 \limsup_{K\to\infty} K^{2/3}(\mathfrak V-J_D)\le
 \langle A\theta^2+B/\theta\rangle .
$$
On compact inner balls approximate $(B/(2A))^{1/3}$ by these piecewise constants and use one elsewhere. For each such ball the approximants and their reciprocals are bounded and the sphere has zero measure. Then exhaust the ball, using integrability of $A+B$ on the omitted part. Pointwise minimization and the conversion used in (HD8) give (HD10). The bound improves strictly on (HD8) by Hölder because $A/B$ is nonconstant.

Set $a_*=D(D-1)/36$, $c_*'=(D-1)/9$, $b_*=2D(1.76589017241)$, $\alpha=d_0-1/3$ and $v=1-|s|^2$. For a partition of $[0,1]$ let $\mu_j,\nu_j$ be the integrals on each cell of $v^\alpha$ and $v^{\alpha+1}$ in the probability measure $d_0(1-v)^{d_0-1}dv$. The integrand of (HD10) is at most $b_*^{2/3}v^\alpha(c_*'+(a_*-c_*')v)^{1/3}$. Apply concavity of the cube root on each cell. Thus an explicit regional ceiling is
$$
 \frac3{2D J_D}\sum_j \mu_j
 \left[b_*^2\left(c_*'+(a_*-c_*')\frac{\nu_j}{\mu_j}\right)\right]^{1/3}.
 \tag{HD11}
$$

For even $D$, take endpoints $v=(i/128)^3$ for $0\le i\le128$. On substituting $v=x^3$ the two integrals from zero through $x^3$ are
$$
 \sum_{i=0}^{d_0-1}
 \frac{3d_0(-1)^i\binom{d_0-1}i\,x^{3(d_0+i+k)+2}}{3(d_0+i+k)+2},
 \qquad k=0,1.
$$
Differences are rational. The code checks each conditional mean lies inside its cell and the total moment ratio is $(1+\alpha)/(1+\alpha+d_0)$. It rounds each cube root **up** on the $10^{-19}$ grid by integer cubing and bisection, and compares the sum with the claimed endpoint using rational arithmetic.

In dimension three use one cell. With $d_0=3/2$ the same moment ratio holds by the beta recurrence $I_{p+1}/I_p=(p+1)/(p+1+d_0)$. For $n=128$, log convexity by Hölder gives $I_{n+7/6}^3\le I_{n+1}^2 I_{n+3/2}$. Therefore
$$
 \left(\frac{I_{7/6}}{J_3}\right)^3
 \le \left(\frac{I_{n+1}}{J_3}\right)^2
      \frac{I_{n+3/2}}{J_3}
      \prod_{i=0}^{n-1}\left(\frac{1+\alpha+i+d_0}{1+\alpha+i}\right)^3 .
$$
Use the recurrence starting at $I_1/J_3=(2/5)/(3\pi/32)$ and $I_{3/2}/J_3=1$. Replace $\pi$ in the denominator by $3.14159265$ from Part I §6. The resulting rational upper bound on the cube of (HD11) gives the first entry below by the same integer rounding.

| $D$ | 3 | 4 | 8 | 12 | 16 | 24 |
|---|---:|---:|---:|---:|---:|---:|
| Upper endpoint | 1.686549 | 1.864810 | 2.292442 | 2.572635 | 2.795635 | 3.152881 |

This completes the large-power proof. The exponent in this relative loss estimate remains $1/3$.

## 4. The reciprocal lattices

The last column gives floors of the benchmark by the displayed formula for $B_D$ in §1. One can check them by taking $D$th powers and using Part I §6. Scale every described lattice by the reciprocal of its minimum length before use. All coordinates and code parameters in this section are local to the lattice descriptions.

| $D$ | reciprocal | $\Delta$ | $B_D$ |
|---:|:---|:---|---:|
|3|FCC $D_3$|$\pi/(3\sqrt2)$|4.649789|
|4|$D_4$|$\pi^2/16$|5.548080|
|8|$E_8$|$\pi^4/384$|8.969507|
|12|Coxeter–Todd $K_{12}$|$\pi^6/(720\cdot27)$|11.643672|
|16|Barnes–Wall $BW_{16}$|$\pi^8/(40320\cdot16)$|14.775974|
|24|Leech $\Lambda_{24}$|$\pi^{12}/12!$|21.369873|

Here are direct checks of the packing inputs, independent of any optimality assertion. Write $D_j$ for the index-two sublattice of $\mathbb Z^j$ of even coordinate sum. Its minimum distance is $\sqrt2$. Adjoining the all-halves translate in dimension eight halves the covolume and preserves the minimum.

In twelve real dimensions take six copies of $\mathbb Z[\omega]$, $\omega^2+\omega+1=0$, with a unit vector of length one. Modulo 2 this is the field of four elements. Restrict the residue vector to
$$
 (a,b,c,a+b+c,a+\omega b+\omega^2 c,a+\omega^2 b+\omega c).
$$
This linear code has 64 elements and minimum weight 4, checked by enumerating its 63 nonzero triples in the replay. Thus the real minimum distance is 2, also realized by a single 2. The covolume is $4^3(\sqrt3/2)^6=27$. In dimension 16 add to $2D_{16}$ the binary words of affine functions on $\mathbb F_2^4$. They are 32 distinct cosets and are closed under addition modulo $2D_{16}$, since the overlap sizes of any two affine supports are even (0, 4, 8 or 16). Nonzero words have weight at least 8, so the minimum squared distance is 8, attained already in $2D_{16}$. The covolume is $2^{17}/32=2^{12}$ giving center density $1/16$.

For the Leech construction take all binary polynomial multiples of
$1+x+x^5+x^6+x^7+x^9+x^{11}$ by a polynomial of degree below 12, recording the 23 coefficients and appending a parity bit. Exact enumeration in the replay gives weight distribution
$$
 0^1,\quad8^{759},\quad12^{2576},\quad16^{759},\quad24^1
$$
where superscripts denote counts. Denote the resulting extended Golay code by $C$. Let $M$ consist of even integer vectors $x$ in 24 dimensions with $(x/2)\bmod 2\in C$ and $\sum x_i\equiv0\pmod8$. It has index $2^{24}2^{12}2=2^{37}$ in $\mathbb Z^{24}$, the last factor since the code is doubly even and a single 4 changes the sum by 4. For $v=(-3,1,\ldots,1)$ we have $2v\in M$. Take
$$
 \Lambda_{24}=(M\cup(v+M))/\sqrt8 .
$$
Its covolume is $2^{36}/8^{12}=1$. Before scaling a nonzero even vector has squared length at least 32 by the code minimum, or, in the zero residue case, by the sum condition on multiples of 4. Two coordinates 4 attain 32. An odd vector of squared length below 32 would have all entries $\pm1$. Its number of negative signs would be divisible by 4 by the code condition on $x-v$, so its sum would be zero modulo 8 instead of 4. Thus the minimum distance after scaling is 2. This proves directly the density input to (HD1) and (HD2), giving
$$
 B_{24}=2\sqrt2(24!\,\pi^{12}/12!)^{1/24}
 \ \in\ (21.369873889639,\ 21.369873889642).
$$

## 5. Recursive spherical quadrature

The spherical rule below improves several entries over the direct maps. It uses Gaussian quadrature recursively in the directional coordinates. The recursion keeps track of the residual radius at **every** angular step.

The notation in this section is local. In particular $b$ is the radial Hilbert feature parameter and $x$ is a scaled squared radius. Use the radial notation and the Hilbert feature from Part I §§1–2. For $0<x\le4$ and $0<f\le1$ define $z(x,f)$ by
$$
 2(a-b)x+2bxf-\sqrt{z^2+(2bxf)^2}+z\operatorname{asinh}(z/(2bxf))=4L.
$$
Use zero at either zero argument. The root is unique and positive by the positive derivative in $z$ and the strict surplus of $4L$ over $2(a-b)x$. At $f=1$ this is $y(x)$. The extension is continuous since at any fixed positive $z$ the left side diverges as $xf\to0$. At $x=4$ use the actual positive root and extend a little to the right for radial nodes differing by $O(1/n)$ at fixed power. The equivalent variational formula is
$$
 z(x,f)=\inf_{v>0}\frac{4L-2(a-b)x+2bxf(\cosh v-1)}{v}. \tag{SQ1}
$$
The optimizer has $\sinh v=z/(2bxf)$. Thus the order increases in $f$, never exceeding $y(x)$.

Start with $f=1$. In $j\ge3$ residual dimensions write the unit direction as $(t,\sqrt{1-t^2}\,e)$ and integrate in $t$ by the probability Gauss–Jacobi rule of order $\lceil n z(x,f)/2\rceil$ for weight proportional to $(1-t^2)^{(j-3)/2}$. On descending replace $f$ by $f(1-t^2)$. In two residual dimensions use a regular polygon of order $\lceil nz(x,f)\rceil$. These are positive rules. With independent $\Theta_i$ uniform on $[0,\pi]$ put $F_0=1$, $F_j=\prod_{i\le j}\sin^2\Theta_i$. Then
$$
 \mathcal C_D=2^{-(D-2)}
 \int \mathbb E\prod_{j=0}^{D-2}z(x,F_j)\,d\nu(x),\qquad
 R_D\ge 4L/\mathcal C_D^{1/D}. \tag{SQ2}
$$

**Error.** Replace one integration at a time, with later directions still exact. At any fixed real prefix the previous squared directional coordinates sum to $1-f$. With $t=\cos(\xi+\mathrm{i} w)$ the conditional feature averaged in the remaining direction is entire in $t$ by symmetry, since only even powers of the square root survive. Its norm is bounded by
$$
 \exp\big[-anx+bnx(1-f+f\cosh(2w))\big].
$$
Indeed the squared absolute trigonometric moduli sum to $\cosh(2w)$ and the exponential series gives the bound even before averaging. For order $N$ the Chebyshev tail from $2N$ is bounded by twice the maximum on this ellipse times $e^{-2Nw}/(1-e^{-w})$, by Laurent expansion in $e^{\mathrm{i} (\xi+\mathrm{i} w)}$. The integral and the positive rule each have norm one. Take $2w=v$ at the optimizer of (SQ1). Squaring gives exponent at least $4Ln$ up to bounded factors. Uniformly in the real prefixes at fixed $P$, $v$ stays away from zero because $4L-2(a-b)x$ has positive minimum and equals $2bxf(v\sinh v-\cosh v+1)$. For the final polygon the circular Laurent tail in the two residual directions has squared norm bounded by
$\exp[-2anx+2bnx(1-f)+nG(xf,z)]$,
giving the same exponent. Sum errors by positivity at previous levels and the polynomial radial weight bound in Part I. The exact-direction radial error was proved there. This proves the norm estimate uniformly even for late nodes very near a pole.

**Count.** The normalized counting measure of the Gauss–Jacobi node angles tends to the uniform law. Indeed for weight $(1-t^2)^\alpha$ the diagonal of the normalized multiplication matrix is zero and the link from index $k-1$ to $k$ is
$$
 \sqrt{\frac{k(k+2\alpha)}{(2k+2\alpha-1)(2k+2\alpha+1)}}\longrightarrow\frac12 .
$$
For example, integration by parts in the Rodrigues formula for $(1-t^2)^{-\alpha}(d/dt)^k(1-t^2)^{k+\alpha}$ gives leading magnitude $\Gamma(2k+2\alpha+1)/\Gamma(k+2\alpha+1)$ and squared norm equal to $k!$ times that magnitude times $\int_{-1}^1(1-t^2)^{k+\alpha}dt$. Ratios of monic norms give the stated link. The fixed-length trace argument of the radial proof now gives the moments of $\cos\Theta$ for uniform $\Theta$. For a precise recursion divide the remaining count by $n^{j-1}$ at dimension $j$. It is a bounded function of $x,f$. Where $z(x,f)$ is bounded below away from zero, node counts diverge uniformly and the angular averages converge uniformly for the compact continuous family of limiting inner integrands. Where $z$ is small the first factor is bounded by $z/2+1/n$ at $j\ge3$, times a uniformly bounded remaining count after scaling. Induction from the final polygon proves uniform convergence to the continuous recursion, including the zero faces. Weak convergence of the radial node counts proves (SQ2).

In particular as $P\to\infty$, $z(x,f)\to2\sqrt{x(4-x)f}$ for fixed positive $x,f$ by expanding the defining expression divided by $L$ to $x+z^2/(4xf)$ and using monotonicity in $z$. The bound $z\le4$ permits dominated convergence. For $D=3$ the resulting count is $\int 4x(4-x)d\nu/\pi=8/\pi$ since the first two moments are 1 and 2 and $\mathbb E\sin\Theta=2/\pi$. Thus the limiting scaled guarantee of this rule is $2\sqrt2\,\pi^{1/3}$.

### A smaller certified spherical count by convex interpolation

Let $g$ denote $\log f$. For fixed $x>0$ the order in (SQ1) is **increasing and convex** in $g$. Put $G_x=4L-2(a-b)x$. The optimal $v$ satisfies $2bxf(v\sinh v-\cosh v+1)=G_x$. Differentiation at the optimizer gives
$$
 \partial_g z=G_x\,\frac{\cosh v-1}{v(v\sinh v-\cosh v+1)}.
$$
Here $v$ decreases in $g$, and the fraction decreases in $v$. Indeed the derivative numerator for the quotient omitting $1/v$ simplifies to $(\cosh v-1)(v-\sinh v)<0$. Products of nonnegative increasing convex functions are increasing and convex. Thus the product in (SQ2), holding every other increment fixed, is convex increasing in each independent increment $\log\sin^2\Theta_j$. This proves the same fact for the count still to come at any given state.

Use the equally spaced grid $g_j=-0.069j$ for $0\le j\le288$, $f_j=e^{g_j}$. Equivalently sample an angle uniformly on $[0,\pi/2]$ and take $\log\cos^2$ of it. The cell from $u=\arccos\sqrt{f_j}$ to $v=\arccos\sqrt{f_{j+1}}$ has probability $2(v-u)/\pi$. Condition on this cell, let $T$ be uniform on $[u,v]$ and put $W=\cos^2 T$. Fix the other increments and denote the resulting product in (SQ2) by $A(g)$ as a function of this increment.

First use convexity of $A$ to bound it by its chord in the **logarithmic** variable. Since $\log W=\lambda g_j+(1-\lambda)g_{j+1}$ with $\lambda=\log(W/f_{j+1})/0.069$, taking conditional expectations gives
$$
 \mathbb E A(\log W)\le (\mathbb E\lambda)A(g_j)+(1-\mathbb E\lambda)A(g_{j+1}).
$$
Next apply Jensen's inequality to the concave logarithm to obtain
$$
 \mathbb E\lambda\le\frac{1}{0.069}\log\frac{\mathbb E W}{f_{j+1}}
 =\frac{1}{0.069}\log\left(\frac{J_c(v)-J_c(u)}{(v-u) f_{j+1}}\right),\qquad
 J_c(t)=(t+\sin t\cos t)/2 .
$$
This bound lies in $[0,1]$ because $f_{j+1}\le W\le f_j$. Using it as the weight of $g_j$ can only increase the chord average, since $A(g_j)\ge A(g_{j+1})$. Give the remaining weight to $g_{j+1}$. The tail goes to the final state. Clipping the sum of state indices at 288 only increases the result. First replace each independent increment in the continuous product by its two-point upper rule, then clip cumulative sums by monotonicity. This ordering avoids requiring convexity of a rounded approximation.

There are 240 equal radial angle cells in $x=2-2\cos u$. Let $[l,r]$ be a cell and $\bar x$ its exact conditional mean under $\nu$. The primitives for mass and first moment are $(u+\sin u)/\pi$ and $(u-\sin u\cos u)/\pi$. For each fixed residual state the order is concave in $x$ by (SQ1). The relative slope of its tangent at $\bar x$ lies between
$$
 s_-=-2(a-b)/G_{\bar x},\qquad s_+=1/(2\bar x).
$$
For the first bound differentiate $[G_x+2bxf(\cosh v-1)]/v$ at fixed optimizer. For the second use $(\cosh v-1)/(v\sinh v)=\tanh(v/2)/v\le1/2$. These tangent factors $1+s(x-\bar x)$ are positive throughout the cell. Divide each order by its value at $\bar x$. AM–GM bounds the product of $D-1$ resulting factors by $(1+s(x-\bar x))^{D-1}$ for the mean of their slopes. Its conditional expectation is convex in $s$, and at either extreme an upper bound is the chord in $x$ evaluated at $\bar x$. Use the larger of those two chord values. In the three cells at each end, use instead the uniform upper order from replacing $G_x$ by $G_l$ and the other $x$ in the numerator by $r$ with multiplier one.

### Exact upward arithmetic for the spherical count

The scale for probabilities and orders is $U_0=10^{24}$. The auxiliary scale for variational evaluation is $B_0=10^{40}$. Write $G$ and $v$ for **integer upper numerators** over $B_0$ for $4L-2(a-b)x$ and $2bxf$ at the evaluation arguments. Both are positive. In a boundary cell the two arguments can be different as specified above. Products of upward-rounded nonnegative factors are rounded up again. Choose any $0<t<100B_0$ and insert $t/B_0$ in (SQ1). The choice from `guesses` uses integer interpolation on an approximate exponential table. The table has no accuracy hypothesis.

For $z=t/(512B_0)$ start with the unit term and build upper terms of $\exp z$ by multiplying by $z/i$ and rounding up on the $1/B_0$ grid. Sum through order 18 and include the order-18 bound once more. This covers the whole tail, since $z<1/2$ and all subsequent term ratios are below $1/2$. Nine upward-rounded squarings give $r/B_0\ge\exp(t/B_0)$. Monotonicity of $y+y^{-1}$ for $y\ge1$ bounds the hyperbolic cosine minus one by $(r-B_0)^2/(2rB_0)$. Consequently the upward numerator
$$
 Z=\left\lceil U_0\frac{2rB_0 G+v(r-B_0)^2}{2rB_0 t}\right\rceil
$$
is sufficient. In the planar ordinary-order computation the integer table instead supplies proposals inside a bracket. Strict opposite signs of $H(x,z)-4L$ are checked by outward intervals there.

Start with the vector $Z_j$ at the logarithmic states. Let $A_h$ be the upward integer transition probabilities and $g_k$ the current upward integer count vector. For $0\le j\le K_0=288$ the next vector has entries
$$
 \left\lceil\frac{Z_j}{2U_0^2}
  \left(\sum_{h=0}^{K_0-j} A_h g_{j+h}
           +g_{K_0}\sum_{h>K_0-j} A_h\right)\right\rceil .
$$
All factors are nonnegative. Compute the first sums as digit $K_0-j$ of
$(\sum_h A_h R^h)(\sum_k g_k R^{K_0-k})$ at radix $R=2^{192}$. The inequality $\max g_k\sum_h A_h<R$ is checked before every product, excluding carries. The second sum accounts for all clipping. The final cost is the sum of products of the resulting zeroth entries and upward numerators for the cell masses times their chord factors, divided by $U_0^2$. This proves the 28 spherical guarantees by (SQ2).

## Verification scope

Every decimal input denotes a rational. The replay uses only the Python standard library. The degree-599 signs and excess in Part I §6 use integers and fractions throughout. Elsewhere the verifier encloses a real quantity by a closed interval with integer numerators over $Q=2^{224}$. The independent integer scales in the spherical count above are unchanged. Trial orders and proposed meshes are certified by sufficient inequalities at the chosen parameters. The proofs require no assumption of numerical optimality. The displayed construction floors are lower bounds. The intervals enclose the calculated guarantees, including the stated integration uncertainty on each prefix.

### Directed arithmetic

For a rational endpoint $r$ the two rounding operations are $\lfloor Qr\rfloor$ and $-\lfloor-Qr\rfloor$ on numerators. Integer division and arithmetic right shift implement the floors even for negative operands. Addition and subtraction use the appropriate endpoint pairs. Products use the minimum and maximum of the four corner products, with simplifications for known signs. Division excludes zero and reduces to a positive denominator. Its lower endpoint uses the larger denominator for a nonnegative lower numerator and the smaller denominator otherwise. The upper endpoint uses the reverse choices for the upper numerator. Minima and maxima act separately on the two endpoints. A strict comparison requires the upper endpoint on one side to be below the lower endpoint on the other.

For even powers take the absolute value interval first, including zero when appropriate. The monotone power then needs just one shift per endpoint. At a nonnegative endpoint $p/Q$ the lower numerator of the $n$th root is the largest integer $a$ satisfying $a^n\le pQ^{n-1}$. Integer square root or integer bisection gives this number. The upper numerator at the upper endpoint is one more than its floor, with equality to the floor allowed for an exact square. The enclosure of $\pi$ uses the Machin sums of Part I §6.

**Exponential.** Split at zero if necessary. Scale the magnitude down by $2^k$ until its outward interval lies in $[0,1/256]$. For this reduced argument $r$, enclose the positive terms starting at 1 by successive multiplication by $r/j$. Each step rounds the lower term down and the upper term up. Stop when the upper term is at most $1/Q$. Subsequent ratios are below $1/2$, so adding that upper term once more to the upper sum covers the entire omitted tail. For negative arguments take the reciprocal of this positive enclosure. Then square $k$ times with outward rounding.

**Logarithm and argument.** For $0\le t\le1/2$ use
$$
 \operatorname{atanh}t=\sum_{j\ge0}\frac{t^{2j+1}}{2j+1},\qquad
 \arctan t=\sum_{j\ge0}\frac{(-1)^jt^{2j+1}}{2j+1}.
$$
Enclose the odd powers by multiplication by the enclosure of $t^2$, reversing the bounds for subtracted terms. Stop when the upper power is at most $1/Q$. The ratio of successive absolute terms is at most $1/4$, so the last upper power bounds the absolute remainder in either series. For $1\le w\le2$ use $\log w=2\operatorname{atanh}((w-1)/(w+1))$. To reduce a positive interval, retain the leading six bits of its lower numerator (all bits if shorter), setting any remaining bits to zero. Factor the resulting dyadic number into a power of two and a mantissa in $[1,2)$. Evaluate the logarithms of 2, the mantissa and the residual ratio by the same series. If the residual ratio can exceed 2, evaluate the original endpoints separately by monotonicity.

For arctangent use oddness and the reciprocal identity on the positive axis above 1. On $[1/2,1]$ use $\pi/4-\arctan((1-t)/(1+t))$. Intervals straddling reduction boundaries can again use monotonicity. Every call for $\arg(x+\mathrm i y)$ has $y>0$, so $\pi/2-\arctan(x/y)$ covers both signs of $x$.

**Sine and cosine.** Reduce each endpoint by an integer multiple of $\pi/2$, retaining the interval for the remainder $r$ and checking $|r|\le1$. The quadrant determines the sign and the choice of $\cos r$ or $r(\sin r/r)$, using the continuous value at zero. In the two even series the absolute term ratios at step $j\ge1$ are respectively $r^2/((2j)(2j-1))$ and $r^2/((2j)(2j+1))$. Enclose each term as above, alternate the signs and bound the remainder by the final term's upper magnitude once it is at most $1/Q$. For the full input interval $X$, include every possible extremum. For $\sin(X+p\pi/2)$, $p=0,1$, check the enclosure of $2X/\pi+p$ for integers congruent to 1 or 3 modulo 4. Include the corresponding $+1$ or $-1$ with one additional grid unit outward. The hyperbolic functions in the construction use elementary identities in these operations, square roots and logarithms.

### Independent checks of strict enclosure

The additional tests use $W=2^{320}$ and a separate identity $\pi/4=\arctan(1/2)+\arctan(1/3)$, which follows by tangent addition in the first quadrant. For each summand take 176 exact rational terms and bound the alternating remainder by the next term. The two outward numerators for $\pi$ on this grid differ by one. Both are strictly inside the working enclosure.

The test polynomials for exponential, sine and cosine take Taylor terms through degree 110. For absolute argument at most 4 the omitted absolute sum is at most $2\cdot4^{111}/111!<1/W$, by the term ratios and an integer comparison. For sine and cosine put $y=t/4$ and evaluate the even and odd parts in $y^2$, multiplying the odd part by $y$ at the end. The coefficients include the corresponding powers of 4. For exponential divide the argument by 32, giving an interval $[a,b]/W\subset[-1,1]$, and evaluate at $a/W$. Horner evaluation floors each coefficient and each product on the $1/W$ grid. Since each multiplier has modulus at most one, the accumulated error is bounded by $(2\cdot111+2)/W$, allowing for the tail and final sine multiplication. For exponential add $3(b-a)/W$ for argument error since $\exp t<3$ on $[-1,1]$. Raise both positive bounds to power 32 as integers and round outwards once.

For each nonzero lens position $s=2j/(N_c-|j|)$ check the strict inclusions for $\pi s/2$ and its exponential. To check an angle $\theta=\arg(x+\mathrm i y)$, $y>0$, evaluate
$$
 y\cos t-x\sin t=|x+\mathrm i y|\sin(\theta-t)
$$
at both proposed endpoints $0<t<\pi$. The verifier requires a strictly positive lower bound at the left and a strictly negative upper bound at the right over the entire input rectangle. With $x=1$ and $y=e^{\pi s/2}$ this checks the raw lens angle. Cross multiplication with the separate $\pi$ bounds verifies the normalized mass $2\theta/\pi$ too. The five grids contain 17,152 nonzero positions in total, with $|j|\le\lfloor9N_c/11\rfloor$. At zero the exponential and mass are 1 and $1/2$. The same sign test also covers all boundary arguments of the lens maps, including the critical points, and all angles in the real trim calculation.

For each $1\le j\le288$ enclose $e^{-0.069j}$ and $e^{-0.069j/2}$ separately. Check that the working exponential and its square root strictly contain these enclosures. The cosine at the left angle endpoint must exceed the second enclosure and at the right endpoint fall below it. Both angles lie in $(0,\pi/2)$. For $\pi i/240$, $1\le i\le240$, the reference uses the lower numerator for $\pi$ and floors the scaled angle. The argument error is at most $2/W$, which also bounds the extra error in either trigonometric function by the derivative bound.

Finally the dyadic exponential test uses the exact sum through degree 47 at its input $0<x<1$, adding $2x^{48}/48!$ to bound the remaining positive terms. The dyadic logarithm test uses the exact first 16 terms of the series for $2\operatorname{atanh}v$ with $v=(x-1)/(x+1)\in(0,1/2)$. Its remaining terms sum to at most $2v^{33}/(33(1-v^2))$. Both tests require strict containment before decimal formatting. The receipt gives both inputs and the two individual angle regressions at $(j,N_c)=(1234,1949)$ and $j=149$.

### Comparisons and mutations

The executable first checks the two data digests. It checks strict improvement of each floor against the corresponding v6 upper endpoint and compares every new planar upper endpoint against the v6 lower endpoint. The v6 endpoints in `history` are ordered as planar construction, direct constructions, spherical constructions, planar converse. Their provenance is the supplied T171 receipt, with its digest printed by the replay. The mutation checks include invalid polynomial and gap data, failed interval tests, invalid geometric parameters, altered trim counts, one-unit increases of all 77 floors, lowered regional and fixed-power ceilings, and invalid quadrature bounds. The replay retains all 130 original mutations. For each of the four individual regressions it also moves the upper endpoint down or the lower endpoint up by $\lfloor Q/10^{49}\rfloor/Q$, widening the opposite side to preserve endpoint order. Each of the resulting eight intervals misses the true value. A rejection must raise the specified assertion. An unexpected exception or an accepted change fails the run. These tests exercise the verifier. The affirmative inequalities and the preceding arguments establish the bounds.
