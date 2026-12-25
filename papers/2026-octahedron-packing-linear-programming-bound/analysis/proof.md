# Paper E v11 · A degree-234 bound for the regular octahedron and equality on seven tori

We prove the strict LP upper bound \(0.947849951725291\) and uniqueness of the optimal dual with prescribed period \(nL\) for \(2\le n\le8\). The two proofs use independent certificates. In particular, the finite Fourier sums in the second argument make no assumption on the support of a dual measure beyond the required open gap.

## 1. The two problems

Use row vectors for lattice bases, \(\widehat F(\xi)=\int F(x)e^{-2\pi i x\cdot\xi}\,dx\), and
\[
 s(x)=|x|_2^2/2,\qquad
 {\cal F}F(y)=(2\pi)^{-3/2}\widehat F(y/(2\pi)),\qquad C_0=(2\pi)^{3/2}.
\]
The operator \({\cal F}\) is its own inverse on even Schwartz functions. The exclusion region is \(G_R=\{x:|x|_1<R\}\). The body packed is the closed one-norm ball of radius \(R/2\), of volume \(V=R^3/6\) by summing the eight orthant volumes. The primal tests are real even Schwartz functions with positive heights at both origins and
\[
 F\le0\ \text{outside }G_R,\qquad {\cal F}F\ge0.
\]
Let \(\Delta_{\rm LP}\) be the infimum of \(U(F)=VF(0)/\widehat F(0)\). Dilation makes it independent of \(R\).

**Theorem 1.** At \(R=163/20\) the test of §3 gives
\[
 18/19\ \le\ \Delta_{\rm LP}\ \le\ U(F)< 0.947849951725291.
\]
The construction uses a new Hermite block with two radial scales, three nonspherical orbits and a compact convolution square. Section 4 quantifies the improvement over v10 and gives obstructions for two fixed blocks.

A feasible dual is a positive tempered measure \(\mu\) agreeing with \(\delta_0\) on \(G_R\) and having positive Fourier transform. Its score is \(V\widehat\mu\{0\}\). Indeed
\[
 F(0)\ge\mu(F)=\widehat\mu(\widehat F)
 \ge\widehat\mu\{0\}\widehat F(0).
\]
For a period lattice \(\Gamma\) of covolume \(D_\Gamma\), let \(\nu\) be the measure on the quotient torus. Expanding a periodized Schwartz function in characters shows that the Fourier masses at \(k\in\Gamma^*\) are
\(D_\Gamma^{-1}\int e^{-2\pi i k\cdot x}d\nu(x)\), with no other spectrum. In particular the lattice comb has reciprocal weights \(D_\Gamma^{-1}\).

The same upper bound applies to translative packings. For \(m\) centers per cell sum the periodization of \(F\) over ordered differences. The spatial sign bounds the sum above by \(mF(0)\). The squared character sums on the Fourier side bound it below by \(m^2\widehat F(0)/D_\Gamma\). One can periodize centers in any large cube with a fixed extra gap greater than \(R\), at relative volume cost tending to zero. The contribution of boundary-crossing bodies is negligible by disjointness and bounded diameter.

Use \(R=6\) for the dual. Write Minkowski’s octahedron lattice in the following coordinates and introduce its scaled dual matrix.
\[
 B=\begin{pmatrix}-2&3&1\\1&-2&3\\3&1&-2\end{pmatrix},
 \quad C=\begin{pmatrix}1&11&7\\7&1&11\\11&7&1\end{pmatrix},
 \quad L=\mathbb Z^3 B .
\]
We have \(BC^T=38I\), \(\det B=38\). For \(|zB|_1\le6\) the entries of \(z\) have absolute value at most \(66/38<2\). Enumeration gives minimum six and fourteen contacts. Equivalently \(L\) is the integral kernel modulo 38 of \(x_1+11x_2+7x_3\), by inclusion and index. Its comb proves the lower bound \(36/38=18/19\).

**Theorem 2.** For each \(n=2,3,4,5,6,7,8\), every \(nL\)-periodic feasible dual has score at most \(18/19\). Equality forces the comb of \(L\). The underlying measures may have arbitrary real support and need satisfy no symmetry assumption. Sections 5 and 6 give the proof.

## 2. The Hermite block and two quantitative sign reserves

### 2.1 Coefficients and normalization

Put \(E_m(s)=\sum_{i=0}^m s^i/i!\), \(W_m(s)=e^{-s}E_m(s)\), \(W=W_{108}\) and \(\epsilon=1/10^{11}\).
The header in [coeff.json](coeff.json) gives \(n_0=117\) and the numerator and denominator of \(R=163/20\). Its 48,590 rows \((p,c_p)\) run over the nondecreasing triples of nonnegative integers of sum \(|p|\le n_0\).
Define
\[
 H_{2i}(x)=\sum_{a=0}^i\frac{(-1)^{i-a}(2i)!\,4^a}{(i-a)!(2a)!}x^{2a},
 \quad
 P_\pm(x^2)=\sum_p c_p(\pm1)^{|p|}
 \sum_{\sigma\in S_3}\prod_{j=1}^3H_{2p_j}(x_{\sigma(j)}).
\]
Squares of vector arguments are componentwise. Repeated permutations count. Put \(f=P_+(0)>0,\ g=P_-(0)>0,\ \rho=g/f\). The normalized baseline and its transform are
\[
 F_0(x)= e^{-s(x)}P_+(x^2)/f,\qquad G(y)={\cal F}F_0(y)=e^{-s(y)}P_-(y^2)/f.
\]
Indeed the one-dimensional transform of \(e^{-x^2/2}\exp(2xz-z^2)\) is \(e^{-y^2/2}\exp(2y(-iz)-(-iz)^2)\) by Gaussian integration. Comparing powers gives the factors used above. In this notation \(F_0,G,f,g,\rho\) refer to the new block until §4. Both heights and the following bounds are obtained directly from the integer coefficients.
\[
 0.94784996000000902491149806416420
 < U(F_0)=V/(C_0\rho) <
 0.94784996000000902491149806416421 .
\]

**Lemma 1.** The following two strict inequalities hold.
\[
 \begin{aligned}
 F_0(x)&<-\epsilon W(s(x)) && (|x|_1\ge R),\\
 G(y)&>\epsilon W(s(y)) && (y\in\mathbb R^3).
 \end{aligned}
\]

The proof is a finite integer calculation, detailed next. The two polynomials checked for positivity are \(-P_+-f\epsilon E_{108}(s)\) in space and \(P_- - f\epsilon E_{108}(s)\) in frequency. This step verifies the new block with the margins already removed. Strict positivity of the original polynomials by itself would give no such numerical estimate.

### 2.2 Reduction to four cubes

[replay.py](replay.py) expands one Hermite coordinate at a time, checks symmetry, then expresses six times each polynomial in the elementary symmetric functions \(e_1,e_2,e_3\) of the squared coordinates. To verify the conversion, write \(s_a\) here for the power sum of the three variables. We have \(s_0=3,\ s_1=e_1,\ s_2=e_1^2-2e_2\). The cubic with these three roots gives
\[
 s_a=e_1s_{a-1}-e_2s_{a-2}+e_3s_{a-3}\quad(a\ge3).
\]
For \(i\ge j\ge k,\ i>k\), the sum over distinct monomials with these exponents equals
\(e_3^k(s_{i-k}s_{j-k}-s_{i+j-2k})/d\), where \(d=2\) if \(i=j\) or \(j=k\), and \(d=1\) otherwise. Multiplying the power sums selects two indices and the subtraction removes coincidences. Equal exponents account for \(d\). If \(i=k\) the answer is \(e_3^k\). The factor six clears these divisors. The radial correction uses \(s=e_1/2\) and the additional positive denominator \({\rm den}(\epsilon)2^{108}108!\).

For a nonnegative triple \(z\) of sum six let \(q=\sum_{i<j}z_i z_j=12-3h^2\) and \(v=z_1z_2z_3\). The sum of squares gives \(0\le h\le2\). The numbers \(z_i-2\) sum to zero and have sum of squares \(6h^2\). Their product has absolute value at most \(2h^3\), since the cubic with these roots has the form \(t^3-3h^2t-b\) and its critical values straddle zero. This includes the degenerate case by continuity. Thus
\[
 \max(0,8-6h^2-2h^3)\le v\le8-6h^2+2h^3.
\]
Taking \(h=j+u\), \(j=0,1\), with \(u,w\in[0,1]\), we can use
\[
 v=\begin{cases}
 8-6u^2-2u^3+4u^3w&j=0,\\
 (4-6u+2u^3)w&j=1.
 \end{cases}
\]
This covers all directions. For frequency use \(y^2=\lambda z\) and elementary functions \((6,q,v)\) of \(z\). In space take \(|x_i|=\sqrt\lambda z_i\) and elementary functions \((36-2q,q^2-12v,v^2)\) of \(z^2\). In each case multiply \(e_1^a e_2^b e_3^c\) by \(\lambda^{a+2b+3c}\) after the angular substitution. The two angular degrees are bounded by \(m,\lfloor m/3\rfloor\), with \(m=117\) in frequency and \(234\) in space. The code first expands in \(h^2,v\), using the binomial theorem on \((q^2-12v)^b\), then evaluates in \(v\) by Horner's rule.

Set \(\lambda=\lambda_0+A t/(1-t)\) and multiply by \((1-t)^{117}\). The parameters \((\lambda_0,A)\) are \((0,4)\) in frequency and \((R^2/36,1)\) in space. The resulting closed cubes include the entire \(t=1\) face, where the top homogeneous terms remain.

### 2.3 Integer verification

The Bernstein basis of degree \(d\) consists of \(\binom di u^i(1-u)^{d-i}\). The functions are nonnegative and sum to one. By the binomial theorem the controls of \(u^\ell\) are \(\binom i\ell/\binom d\ell\) for \(i\ge\ell\), zero elsewhere. The radial controls of \((1-t)^{117}\lambda^\ell\) at \(i\le\ell\) are
\(\binom\ell i \lambda_0^{\ell-i}A^i/\binom{117}i\), zero elsewhere. [bernstein.cpp](bernstein.cpp) performs the three line transforms with GMP. Positive common denominators use the least common multiple of each binomial row and the radial denominator raised to power 117.

The angular transform first scales entries by the common denominator divided by \(\binom di\), then uses descending Pascal additions for indices \(i=d,\ldots,k\) in rounds \(k=1,\ldots,d\). This gives the binomial transform by induction. For the spatial radial transform put \(a=163^2,b=36\cdot20^2\). Premultiply coefficient \(j\) by \(b^{d-j}\), shift the resulting polynomial by \(t\mapsto t+a\), then multiply output \(i\) by \(b^i\) times the binomial denominator factor. The shift is Horner translation, adding \(a\) times the next coefficient in descending order from \(d-1\) to \(k\) in rounds \(k=0,\ldots,d-1\). In frequency only the diagonal multiplication by \(4^i\) and the binomial factor remains. At startup an independent evaluation of the displayed formulas checks all three routines on two signed input fibers.

Multiplying control \(i\) by \(a^ib^{d-i}\) composes the polynomial with
\(u\mapsto au/(b(1-u)+au)\) and multiplies by \((b(1-u)+au)^d\). Positive ratios \(a/b\) thus preserve the sign problem, including both endpoints. The initial ratios in axis order \(t,u,w\) are

| Domain | \(t\) | \(u\) | \(w\) |
|---|---:|---:|---:|
| Frequency, both pieces | \(5/2\) | 1 | 1 |
| Space, piece 0 | 3 | \(5/6\) | 1 |
| Space, piece 1 | 2 | \(3/4\) | 1 |

In the new radial variable bisect once, then bisect the right child. Use exact adjacent sums and the common multiplier \(2^{117}\) per bisection. In local radial coordinates of the resulting half, middle quarter and last quarter, the program applies further ratios \((5/3,5/4,2/5)\) in frequency and \((3/2,4/3,1/2)\) in space. Separate scaling protects small values when the controls in other parts of the compactification are much larger.

On each of the twelve tensors take \(q=\max(0,\text{bit length of the largest absolute control}-123)\). Apply GMP's \(\texttt{mpz\_fdiv\_q\_2exp}\) with shift \(q\) to every entry. Thus the tensor bounds the polynomial from below in units of the common positive scale. The export to signed 128 bits checks the magnitude before export and the word count afterward. In particular the rounded absolute values are at most \(2^{123}\).

To subdivide a line at \(1/2\), form successive rows of adjacent averages. Take the first entries in order and the last entries in reverse order. These are the controls of the two children by the binomial theorem. Flooring each average preserves lower bounds by monotonicity. Accept a leaf only if every lower control is strictly positive. Otherwise require both children to pass. The choice of axis uses a second difference near a minimum. This choice affects speed alone. A nonpositive corner, an unavailable axis or the depth limit defeats a trial.

At depths at least three a trial can shift all lower controls downward in precision into \([-2^{62},2^{62}-1]\), again with a common power of two and floor rounding. A failed trial is discarded, including its statistics. The pair sum is in \([-2^{63},2^{63}-2]\). Unsigned addition followed by signed interpretation recovers the sum. For 128-bit lanes the two unsigned limbs are added with a carry. The vector comparison of the new low limb with its first addend gives all ones exactly on a carry, so subtracting the comparison adds one to the high limb in that case. The high limb shifts arithmetically and sends its low bit to bit 63 of the new low limb. This computes the floor of the half, including for negative odd sums. The small-integer implementation can stream eight successive rows of the averaging triangle together. On reading column \(i\), each stage retains its new input and passes on the floor average of this and its previous input. Stage \(j\), numbered from zero, first receives valid data at column \(j\), when its input is the left endpoint of row \(j\). Its last retained input is the right endpoint. Only outputs past all eight initial positions are used for the next triangle. All unused lanes and initial entries start at zero. The program compares both vector routines with scalar division on mixed-sign tensors along all three axes at startup.

The 128-bit second differences used for ranking lie in \([0,2^{125}]\). For differences at least \(2^{111}\) the ranking code shifts by 13 bits before multiplying by \(i(d-i)<2^{14}\) and dividing by \(d\). Smaller differences can be multiplied directly. Rounding in the ranking has no bearing on sign acceptance. Child tensors have separate storage at every level. Both C++ programs are built with fatal checks for signed overflow and undefined behavior.

The [receipt](receipt.txt) gives the shifts, leaf counts and depths for 120,429 leaves in all, with 99,794 in frequency and 20,635 in space. Each block checks the identity between its number of binary splits and its number of leaves. The verification includes the face at infinity and proves Lemma 1.

## 3. The new function

### 3.1 Matched radial and anisotropic Gaussian polynomials

For a symmetric positive definite matrix \(A\), let \(q_A(y)=y^TAy/2\) in column notation, and put
\[
 K_{A,m}(y)=W_m(q_A(y)),\qquad
 h_{A,m}(x)=\frac{e^{-q_{A^{-1}}(x)}}{\sqrt{\det A}}
               L_m^{(3/2)}(q_{A^{-1}}(x)).
\]
Here \(L_m^{(3/2)}(t)=\sum_{j=0}^m(-1)^j\binom{m+3/2}{m-j}t^j/j!\). In particular its value at zero is positive. We have \({\cal F}h_{A,m}=K_{A,m}\). Indeed
\[
 \sum_{m\ge0} z^m K_{A,m}(y)=(1-z)^{-1}e^{-(1-z)q_A(y)}.
\]
The inverse transform equals \((\det A)^{-1/2}(1-z)^{-5/2}\exp(-q_{A^{-1}}(x)/(1-z))\). Expanding in \(z\) gives the displayed polynomial, by first expanding \(\exp(-tz/(1-z))\) and then the binomial series. Gaussian domination near \(z=0\) justifies coefficient extraction under the integral.

Use the five rows below, each with total weight \(1/5\) shared equally among its lines. For the radial rows take \(A=r^2I\). For the others take \(A=I+(r^2-1)vv^T\) where \(v\) is a unit vector on a line, using all distinct lines under signed permutations. These rules give \(\sqrt{\det A}=r^p\) for the indicated \(p\).

| Type | Representative | \(r\) | \(p\) | Terms |
|---|---|---:|---:|---:|
| Radial | Scalar matrix | \(1001/1000\) | 3 | 1 |
| Radial | Scalar matrix | \(201/200\) | 3 | 1 |
| Vertex axis | \((1,0,0)\) | \(101/100\) | 1 | 3 |
| Edge normal | \((1,1,0)/\sqrt2\) | \(203/200\) | 1 | 6 |
| Face normal | \((1,1,1)/\sqrt3\) | \(51/50\) | 1 | 4 |

Write \(h,K\) for the respective averages at \(m=108\). The paired polynomials have degree 216. In the radial terms the exponent in space is \(-|x|_2^2/(2r^2)\) and the matching polynomial is \(r^{-3}L_{108}^{(3/2)}(s(x)/r^2)\). In the three other rows \(A^{-1}=I+(r^{-2}-1)vv^T\). Both averages are invariant under \(O_h\). On a ray normal to a face the slowest spatial exponential has rate \(1/(2(51/50)^2)\) in squared distance. Along a vertex axis every rate is strictly larger, since the largest stretch occurs only on the face normals. The leading coefficients of the slowest terms have the same positive sign. Even after adding the baseline and the compact term, no single isotropic Gaussian times a polynomial could represent the resulting test.

The spectral estimate is immediate. Since \(W_m'(s)=-e^{-s}s^m/m!\) and \(A\succeq I\), we have \(0<K(y)\le W(s(y))\). To control oscillation in space let \(\kappa=2601/2500\), \(t=q_{A^{-1}}(x)\). For \(|x|_1\ge R\),
\[
 10<R^2/(6\kappa)\le t\le s(x)\le\kappa t .
\]
The exact univariate checks in \(\texttt{lag\_check}\) give
\[
 \begin{aligned}
 200L_{108}^{(3/2)}(t)+
 \left(1-\frac{(\kappa-1)t}{64}\right)^{64} E_{108}(\kappa t)&>0
 &&(10\le t\le450),\\
 L_{108}^{(3/2)}(t)&>0 &&(t\ge450).
 \end{aligned}
\]
For the first polynomial \(p\), clear denominators and on \([u,v]\) test all coefficients of \((1+z)^{\deg p}p((u+vz)/(1+z))\) for strict positivity. This covers both endpoints by the constant and leading coefficients. Splitting at integer midpoints gives five accepted intervals. For the tail all coefficients of \(L_{108}^{(3/2)}(450+z)\) are positive. This proves the assertions by rational arithmetic. The parenthesis in the first inequality is positive on that interval, and its 64th power is at most \(e^{-(\kappa-1)t}\). Hence
\[
 h_{A,108}(x)\ge-\tfrac1{200}W(\kappa t)\ge-\tfrac1{200}W(s(x))
 \qquad (|x|_1\ge R).
\]
This estimate also holds for the average.

### 3.2 A compact convolution square

The polar of the unit octahedron is a cube. Use the corresponding tensor of tents in space. Let \(b=203/20,\ \delta=10^{-24}\). Let \(\psi\) be the product of three identical even smooth bumps of integral one in one dimension, each proportional to \(\exp(-1/(1-(2u/\delta)^2))\) on \(|u|<\delta/2\) and zero elsewhere. With \(D=[-b/2,b/2]^3\) and \(\widetilde g(x)=g(-x)\), put
\[
 g_b=b^{-3/2}1_D*\psi,\quad
 \Phi=g_b*\widetilde g_b=
 \left(\prod_i (1-|x_i|/b)_+\right)*(\psi*\widetilde\psi).
\]
The identity follows by intersecting translated cubes. This is smooth, compactly supported and invariant under \(O_h\), with \(\widehat\Phi=|\widehat g_b|^2\ge0\). The smoothing kernel has mass one and support in \([-\delta,\delta]^3\). Therefore
\[
 (1-\delta/b)^3\le\Phi(0)\le1,\qquad
 \widehat\Phi(0)=b^3.
\]
We only need the stated bounds at zero.

For \(\eta=1/100>\delta\), a positive contribution at \(x\) requires \(|x_i|\le b+\eta\) for all \(i\). On this box,
\[
 \Phi(x)\le\prod_i(1+\eta/b-|x_i|/b)
 \le \big(1+\eta/b-|x|_1/(3b)\big)^3 .
\]
When \(s=s(x)\le65\) and \(|x|_1\ge R\), the last quantity is at most \((1+\eta/b-R/(3b))^3<\tfrac25 W(65)\). At larger \(s\) use \(2s\le(b+\eta)|x|_1\). The following 180 rational checks cover the remainder of the support, since \(3(b+\eta)^2/2<155\). For each \(130\le j<310\),
\[
 \left(1+\eta/b-\frac{j}{3b(b+\eta)}\right)_+^3
 <\tfrac25 W((j+1)/2).
\]
These are sufficient on \(j/2\le s\le(j+1)/2\). Thus \(\Phi(x)\le\tfrac25 W(s(x))\) throughout the exterior.

### 3.3 Joint choice of coefficients and amplitudes

Let the integer Hermite vector vary subject to the sign reserves of Lemma 1 and \(6<\rho<6.1\). Use the fixed five-row mixture of §3.1 and set
\[
 F_{d,a}=F_0-dh+a\Phi,\qquad 0\le d\le\epsilon,\quad
 a\ge0,\quad d/200+(2/5)a\le\epsilon .
\]
The exterior and spectral bounds give respectively
\[
 F_{d,a}(x)<(-\epsilon+d/200+(2/5)a)W(s(x))\le0,\qquad
 {\cal F}F_{d,a}(y)>(\epsilon-d)W(s(y))\ge0.
\]
Write
\[
 H=h(0)=\frac{L_{108}^{(3/2)}(0)}5\sum_{\rm rows} r^{-p}.
\]
Direct rational evaluation gives \(848<H<849\). The quotient is
\[
 U(F_{d,a})=V\frac{N}{D}
 =V\,\frac{1-dH+a\Phi(0)}{C_0(\rho-d)+a b^3}.
\]
Here \(0.99<N<1.01\) and \(75<D<100\). For fixed \(d\) the quotient decreases with \(a\), since \(D\Phi(0)-Nb^3<100-0.99b^3<0\). Hence take \(a=5\epsilon/2-d/80\). Along this edge \(N'=-H-\Phi(0)/80<-848\) and \(-30<D'=-C_0-b^3/80<0\). Therefore \(N'D-ND'<-848\cdot75+1.01\cdot30<0\). This eliminates the two amplitudes exactly and yields
\[
 \boxed{F=F_0-\epsilon h+\tfrac{199}{80}\epsilon\Phi.}
\]
With these amplitudes the quotient is strictly decreasing in \(\rho\). A target quotient for the variable Hermite block reduces to a linear condition on \(f,g\), alongside two families of linear sign inequalities after multiplication by \(f>0\). This is the joint search used here. The construction provides a feasible point, with no assertion that the Hermite vector is optimal.

The bounds on \(\Phi(0)\) suffice to obtain
\[
 0.947849951725290062242564350911324
 <U(F)<
 0.947849951725290062242564350911325 .
\]
The lower inequality uses the smaller numerator and larger denominator. The upper one uses the opposite choices. Relative to the new Hermite block the five Gaussian components and compact term lower the score by more than \(0.0000000082747189626\). This proves Theorem 1 subject to the elementary enclosures below.

### 3.4 Numerical enclosures used in the proof

Machin's formula \(\pi=16\arctan(1/5)-4\arctan(1/239)\) follows by tangent addition, since the angle after dividing the right hand side by four lies between zero and \(\pi/2\) and has tangent one. Each arctangent is enclosed by 106 and 107 alternating terms. Replay uses integer square roots on scaled squared quantities, with the appropriate endpoint for the direction of each inequality. In particular \(C_0\) is bracketed on a \(10^{-95}\) mesh in §3.3.

For \(0\le q\le512\), \(\texttt{exp\_lower}\) rounds \(q/512\) up on the \(10^{-148}\) mesh and evaluates the odd Taylor polynomial for \(e^{-t}\) through degree 99. Starting with \(v_{100}=1\) and using \(v_j=1-tv_{j+1}/j\), it rounds down for odd \(j\), up for even \(j\). The recurrence reverses the error direction at each step. The negative next omitted correction to an even partial sum, or equivalently the positive remainder after an odd one, gives the lower bound used here. Nine downward-rounded squarings give a lower bound on \(e^{-q}\). All appearances of exponential bounds in §§3–4 use this rule or the ordinary even Taylor upper bound.

## 4. Comparison and the role of the fixed baseline

### 4.1 Comparing actual quotients

In §§4.1–4.2, use \(F_0,G,f,g,\rho\) for the former degree-150 block defined by [gauss150.json](gauss150.json), using the same conventions as §2 with \(n_0=75\). Use the old \(b=43/5\), \(\epsilon=14/10^{11}\) and the corresponding \(\Phi\). The height computation gives
\[
 0.94792323855371467357836478752155
 <U_0=V/(C_0\rho)<
 0.94792323855371467357836478752156.
\]
For v9 the two orbits had \(r=21/20,41/40\) and \(m=72\). Here
\[
 450<H_9=L_{72}^{(3/2)}(0)(20/21+40/41)/2
 <L_{72}^{(3/2)}(0)<472.
\]
Using the §3.3 formula with \(d=a=\epsilon\) and these old parameters gives
\[
 l_9=0.947923177489906474940448642643<U_9<l_9+10^{-30}.
\]
Only these height computations and a Fourier evaluation are needed from the old data. None of the new feasibility inequalities depends on the old sign proof.

For v10 the degree-174 vector in [gauss174.json](gauss174.json) has \(n_0=87\) and its Hermite score lies between \(0.94789969999999982094633318132306\) and \(0.94789969999999982094633318132307\). With \(b=46/5,\ d=a=3/10^{11}\) and
\(596<H_{10}=L_{86}^{(3/2)}(0)(100/103+40/41)/2<597\),
the same enclosure gives
\[
 l_{10}=0.947899682833233931495066096466989<U_{10}<l_{10}+10^{-33}.
\]
In particular the upper rational for v10 is below \(0.947899682833234\). Subtracting that rational from \(l_9\) gives more than \(0.000023494656672543445382546176\).

Let \(l^*_{10}\) and \(u^*_{11}\) denote the lower rational for v10 and upper rational for v11 before decimal rounding. Use \(D_*=0.972912750\), the supplied Dostert 2017 comparison constant. The exact checks give
\[
 \begin{aligned}
 l^*_{10}-u^*_{11}&>0.0000497311079438692525017455556642549023,\\
 l_{10}-u^*_{11}&>0.000049731107943869252501745555664,\\
 u^*_{11}-18/19&<0.0004815306726584832951960,\\
 \frac{D_*-u^*_{11}}{D_*-18/19}&>0.9811492142286990621386811 .
 \end{aligned}
\]
For the shorter displayed endpoint the exact decimal subtraction is
\(l_{10}-0.947849951725291=0.000049731107942931495066096466989\).
These are comparisons of feasible scores. Lower bounds for individual scores do not lower-bound the LP infimum.

### 4.2 Two obstructions with the old block held fixed

These statements explain the need to change the polynomial in this approach. They apply to arbitrary finite sums in their stated classes. The proofs require feasibility only for the modified function.

For the common estimate choose
\[
 y_*=(118111,852643,1322859)/10^6=(a_1,a_2,a_3),\qquad
 0<G(y_*)<u=0.00000000014733470961.
\]
Replay evaluates the entire integer power expansion of \(P_-\) at these squared arguments, using the positive common denominator \(10^{12\cdot75}\). It multiplies by the even Taylor upper sum through degree 30 at \(s(y_*)<5/4\) and divides by \(f\). Below we use the unrounded rational upper bound from that computation.

**Proposition 3.** Every feasible function
\[
 F_0-\sum_j d_j h_{A_j,m_j}+b_0\Phi,\qquad
 d_j\ge0,\quad 0\le b_0\le\epsilon,\quad
 I\preceq A_j\preceq2I,\quad 0\le m_j\le72
\]
has score greater than \(0.947923165595313189\). The matrices may have different orientations. This class includes the v9 construction.

**Proof.** Fourier transformation of the cube yields the estimate
\[
 0\le{\cal F}\Phi(y_*)\le
 \frac{b^3}{15}\prod_{i=1}^3\min\{1,2/(b a_i)\}^2=:J<1/10 .
\]
Indeed \(C_0>15\), the normalized bump has transform bounded in modulus by one, and the interval factors are \(\sin(b a_i/2)/(b a_i/2)\). Positivity at \(y_*\) bounds \(\sum d_jK_{A_j,m_j}(y_*)\) by \(u+\epsilon J\). For every \(m=0,\ldots,72\) direct rational verification gives
\[
 L_m^{(3/2)}(0) <472\,e^{-5/2}E_m(5/2).
\]
Since \(q_{A_j}(y_*)<5/2\) and \(\det A_j\ge1\), the drop at the spatial origin is at most \(472(u+\epsilon J)\). The integral is at most \(C_0\rho+\epsilon b^3\). Writing \(U_0=V/(C_0\rho)\), we obtain the claimed bound, using the unrounded upper rational in place of \(u\), from
\[
 U\ge U_0\frac{1-472(u+\epsilon J)}{1+\epsilon b^3/(15\rho)} .
\]
Both obstruction estimates use outward rational rounding as in §3.4. \(\square\)

**Proposition 4.** For arbitrary real positive definite \(A_j\) and \(d_j\ge0\), every feasible plain Gaussian subtraction \(F_0-\sum_j d_j h_{A_j,0}\) has score greater than \(0.947916199589162866\).

**Proof.** Omit zero coefficients. Spectral positivity implies \(A_j\succeq I\). Otherwise on a direction with smaller quadratic form the corresponding positive subtraction in frequency eventually exceeds the polynomial times \(e^{-s}\), even by itself. All terms have the same subtraction sign.

Let \(r=61/10\) and first consider a matrix \(A\) with \(\sqrt{\det A}\le r\). Denote its eigenvalues in decreasing order by \(\lambda_1,\lambda_2,\lambda_3\). Align a unit top eigenvector by signed permutations so \(v_1\ge v_2\ge v_3\ge0\). The orbit of \(y_*\) allows \((\pm a_1,-a_2,a_3)\) in these coordinates. Since \(a_3\le2a_2\), we have \(|a_3v_3-a_2v_2|\le a_2v_2\). Set \(t=|a_3v_3-a_2v_2|\). The better first sign gives projection of absolute value \(|t-a_1v_1|\). Since \(a_1<a_2\) and \(v_1\ge v_2\), the two cases are
\[
 \begin{aligned}
 t\le a_1v_1 &: \quad a_1v_1-t\le a_1,\\
 t>a_1v_1 &: \quad t-a_1v_1\le a_2v_2-a_1v_1\le (a_2-a_1)v_2\le(a_2-a_1)/\sqrt2 .
 \end{aligned}
\]
Here \(2v_2^2\le v_1^2+v_2^2\le1\). The squared projection is at most \(\max\{a_1^2,(a_2-a_1)^2/2\}<27/100\). Write \(y'\) for the chosen image. If \(\lambda_1\le r\), then \(2q_A(y')\le(5/2)r\). Otherwise \(r\le\lambda_1\le r^2\) and \(\lambda_2\le r^2/\lambda_1\), so
\[
 2q_A(y')\le
 \tfrac{27}{100}\lambda_1+
 \left(\tfrac52-\tfrac{27}{100}\right)r^2/\lambda_1\le61/4 .
\]
Convexity reduces the last check to the two endpoints. Thus at least one of 24 orbit points modulo inversion has \(K_{A,0}(y')\ge e^{-61/8}>1/2100\). Summing the 24 positivity constraints bounds the sum of the coefficients of all such terms by \(\gamma=24\cdot2100\,u\), since \(G\) is invariant. This also bounds their spatial cost at zero.

Let \(D\) be the remaining coefficient sum. Its spatial cost is at most \(D/r\). Replay checks \(\rho<r(1-\gamma)\). In particular \(1-\gamma-D/r>0\) once \(0\le D<\rho\). The latter inequalities follow because the coefficients are nonnegative and the integral after all subtractions is \(C_0(\rho-\sum_j d_j)>0\). Thus the denominator \(1-D/\rho\) below is positive. Discarding the small-determinant terms in that denominator only increases it, which is valid for a lower bound with a positive numerator. Therefore
\[
 U/U_0\ge (1-\gamma-D/r)/(1-D/\rho)\ge1-\gamma .
\]
The rational calculation with the unrounded upper rational gives the stated lower bound. \(\square\)

### 4.3 Obstructions starting with v10

Use the fixed degree-174 Hermite vector from §4.1 in place of the degree-150 vector. Give the new \(F_0,G,f,g,\rho,U_0\) the same normalizations. Set \(b=46/5,\epsilon=3/10^{11}\) here. The conclusions for feasible functions are as follows.

* In the class of Proposition 3 extended through \(m_j=108\) the score is greater than \(0.947899516093176648\).
* In the class of Proposition 4 the score is greater than \(0.947888967237112531\).

**Proof.** Use \(y_*=(461454,749278,1232448)/10^6\). For each numerator \(u_i\) form the integers \(10^{12j}H_{2j}(u_i/10^6)\) by the power formula in §2.1. A term of index \(p\) uses the product of three such integers and the remaining multiplier \(10^{12(87-|p|)}\), giving common denominator \(10^{12\cdot87}\) before normalization by \(f\). Again the even degree-30 Taylor sum gives an upper rational \(u\) with
\[
 0<G(y_*)\le u<0.00000000022465630551 .
\]
The same coordinate inequalities, norm bound, \(J<1/10\) and \(\rho<r(1-24\cdot2100u)\) hold for these data. For \(0\le m\le108\) the direct comparison is now \(L_m^{(3/2)}(0)<859e^{-5/2}E_m(5/2)\). Hence the lower bounds proved in §§4.1–4.2 are
\[
 U_0\frac{1-859(u+\epsilon J)}{1+\epsilon b^3/(15\rho)}
 \quad\text{and}\quad U_0(1-24\cdot2100u)
\]
respectively. Replay checks the strict thresholds with the unrounded rationals. This comparison allows arbitrary positive definite matrices in the second class. The first class keeps \(I\preceq A_j\preceq2I\) and the old cube parameters. Neither bound applies to a refitted Hermite vector. \(\square\)

## 5. Continuous periodic equality

### 5.1 A positive Fourier test with prescribed values

Fix \(R=6,\ n\in\{2,3,4,5,6,7,8\},\ \Gamma=nL,\ M=38n\). A feasible \(\Gamma\)-periodic measure induces a finite positive measure \(\nu\) on the torus. Its mass at zero is one. The rest of its support lies in the closed set
\[
 {\cal A}_n=\{x\bmod\Gamma:|x-p|_1\ge6\ \text{for all }p\in\Gamma\}.
\]
The dual gap constrains distance from the origin class. No pairwise distance constraint is imposed on the remaining support.

For [2](period2.json), [3](period3.json) and [4](period4.json) the data are \([n,D,\mathrm{rows}]\), with rows \((k_1,k_2,k_3,w)\). For [5](period5.json), [6](period6.json), [7](period7.json) and [8](period8.json) insert a triple of positive integer scales before the rows and append an integer \(h\) to each row. For 7 and 8 append a further integer \(q\). Missing fields are zero, as are \(h\) for 6 and \(q\) for 8. Put
\[
 b_k=w+h\eta+q\eta^2,\qquad
 \eta=\begin{cases}
 2\cos(2\pi/7)& n=7,\\
 \sqrt2 & n=8,\\
 \sqrt5 & n\le6.
 \end{cases}
\]
For each cyclic shift \(k'\) of \(k\), with multiplicity, put \(t=k'C\) and give the term weight \(\alpha=b_k/(3D)\). Define
\[
 T(x)=1+\sum_{t,\alpha}\alpha\cos(2\pi t\cdot x/M).
\]
The normalization makes the constant channel one. All weights are strictly positive, by the algebraic interval check in §6. Since \(BC^T=38I\), these are characters of the torus after splitting the cosines. Inversion and cyclic permutations preserve both the lattice and this function.

For each residue \(r\bmod n\), sum over the terms and both signs \(\sigma=\pm1\) with \(\sigma k'\equiv r\). Let
\[
 m_r=\sum b_k,\qquad B_r=\sum b_k\sigma t .
\]
Both signs count even if their residues coincide. Exact addition in the indicated power basis gives \(m_0=0\) and \(m_r=6D\) for \(r\ne0\). Thus \(\sum\alpha=n^3-1\). At \(x=zB\) the character weights are one in every residue including the constant, so by finite Fourier orthogonality
\[
 T(0)=n^3,\qquad T(zB)=0 \quad(z\notin n\mathbb Z^3).
\]

For \(n>2\) put \(s_n(j)=2\sin(2\pi j/n)/\sin(2\pi/n)\). Use the value zero for all \(j\) when \(n=2\), where all these sines vanish. For \(n>2\) this function is odd and periodic of period \(n\), zero at zero and half-periods, and \(s_n(1)=2\). The remaining values for \(0<j<n/2\) are
\[
 s_5(2)=\sqrt5-1,\quad s_6(2)=2,\quad
 s_7(2)=2\eta,\quad s_7(3)=2(\eta^2-1),\quad
 s_8(2)=2\sqrt2,\quad s_8(3)=2.
\]
These follow from the double and triple angle formulas. In the first identity \(2\cos(2\pi/5)\) is the positive root of \(X^2+X-1\) by summing fifth roots of unity. For 7, pairing the six nontrivial seventh roots with their inverses in the geometric sum gives \(\eta^3+\eta^2-2\eta-1=0\). This cubic is strictly increasing from a negative to a positive value on \([1,2]\), and \(2\cos(2\pi/7)\) belongs to this interval. The integer comparisons in the power basis suffice because we test identities coefficient by coefficient.

At an allowed lattice vertex \(v=z'B\), pairing the two signs of each character gives
\[
 \partial_e T(v)=-\frac{2\pi}{6MD}\sum_{r\bmod n}
    \sin(2\pi r\cdot z'/n)\, B_r\cdot e.
\]
Thus the derivative vanishes if
\[
 \sum_r s_n(r\cdot z') B_r\cdot e=0 .
\]
For \(n=2\) it always vanishes. This is the direct check for \(n\le4\).

An additional data check for \(5\le n\le8\) verifies the design of the first moments. Take the distinct cyclic shifts \(z\) of \((1,0,0),(1,1,0),(1,1,1)\), with \(d_z\) respectively the three entries of the scales field. These are the seven positive representatives of the contacts, with no zero coordinates in \(zB\). Replay requires
\[
 B_r=3M\sum_z d_z\,\operatorname{sgn}(zB)\,s_n(r\cdot z)
 \qquad(r\ne0).
\]
By character orthogonality the gradient is supported on the contacts when restricted to lattice points. There the gradient points along the contact normal toward the excluded origin, using the lift at the contacting translate. Indeed the sum over all residues of \(s_n(r\cdot z)s_n(r\cdot z')\) is \(2n^3/\sin^2(2\pi/n)\) times \(1_{z'=z}-1_{z'=-z}\) modulo \(n\), by the product-to-sum formula. The seven contacts and their opposites are distinct modulo these periods. Differentiation contributes a minus sign. Thus the derivative is exactly zero in all directions off the contacts, and in the directions perpendicular to the corresponding normal at either sign of each contact. These are the tests used by the verifier for \(n\ge5\).

The sign theorem proved in §6 is
\[
 T\le0\text{ on }{\cal A}_n,\qquad
 \{x\in{\cal A}_n:T(x)=0\}=(L/\Gamma)\setminus\{0\}. \tag{1}
\]

Let \(m=\nu(\mathbb R^3/\Gamma)\). Spectral positivity and then (1) give
\[
 m\le\int T\,d\nu\le n^3 .
\]
The first inequality uses the nonnegative real parts of the integrals of each character. The second uses the atom of mass one at zero. The score is therefore \(36m/(38n^3)\le18/19\). Equality forces all remaining mass onto the zero set in (1). Indeed a support point of strict negativity would have a neighborhood with negative contribution bounded away from zero per unit mass. This argument uses positivity of a measure and allows diffuse and singular components.

The remaining weights on \(L/\Gamma\cong(\mathbb Z/n)^3\) have nonnegative Fourier coefficients since every group character extends to this torus via \(kC/M\). By finite Fourier inversion and the triangle inequality, each weight is at most the weight one at zero. The \(n^3\) weights have sum \(n^3\), so all are one. Conversely the comb is feasible by §1. This proves Theorem 2 given (1). It also gives the bound for any group of periods containing one of these \(nL\), with equality possible only when every period lies in \(L\).

### 5.2 Covering the allowed continuum

Use four coordinates with sum zero,
\[
 u_0=(x_1+x_2+x_3)/2,\qquad u_i=x_i-u_0\quad(1\le i\le3).
\]
Then \(x_i=u_0+u_i\), and \(2\max_i|u_i|=|x|_1\) because the four signed sums and their negatives exhaust all sign choices. Integer points in the hyperplane correspond exactly to integral \(x\) with even sum. This lattice contains \(\Gamma\) with index \(19n^3\).

Cut the hyperplane by the integer coordinate planes. In a relatively open cell let \(A\subseteq\{0,1,2,3\}\) be the fractional coordinates, \(p\) the integer floor vector, and \(j=-\sum p_i\). Either \(A=\varnothing,\ j=0\), or \(1\le j<|A|\). The closure has vertices
\[
 p+1_J,\qquad J\subseteq A,\quad |J|=j .
\]
Indeed a pair of fractional entries would allow opposite small perturbations, and exactly one fractional entry is impossible. Thus the indicated vertices generate the closed slice of the cube.

For fixed \(A,j\) label the translated cell by the integer vector \(x\) corresponding to \(p+j e_0\), reduced by \(xC^T\bmod M\). This key is complete since equal keys are equivalent to a difference in \(nL\). Use representatives \(0\le x_1,x_2<n,\ 0\le x_3<M\) with even sum. The program verifies that they produce \(19n^3\) distinct keys, exhausting the index.

The interior relative to the specified open cell lies inside the excluded ball about zero exactly when
\[
 -3\le p_i\le2\quad(i\in A),\qquad -2\le p_i\le2\quad(i\notin A).
\]
The decision is constant on that cell. Enumerating just these floors of sum \(-j\) and deleting their keys excludes the open balls around **all** translates in \(\Gamma\). All remaining closures are allowed by closedness. Conversely, each allowed point belongs to the relatively open cell determined by its fractional entries. Enumerating all dimensions is important because some allowed faces have no allowed three-dimensional neighbor.

For coverage one may omit a cell whose vertices form a subset of those of a previously kept cell, up to common period translation. The code retains the least vertex modulo the period together with all exact offsets from it, so this test uses the same translate for the whole set. It then selects representatives under the two symmetries in §5.1. The surviving shapes are triangles, tetrahedra and octahedra. In the six-vertex case, the two-element subsets of four coordinates come in three complementary pairs. The vectors from their common center to one vertex of each pair are independent, as seen from their entries \(\pm1/2\). Taking one whole opposite pair and one choice from each other pair gives four tetrahedra covering the octahedron, by the four sign choices on the two other axes. The code uses lexicographic subset order with opposite indices \(i,5-i\). It chooses the diagonal disjoint from lattice vertices, so an allowed lattice vertex can serve as a base joined to every other vertex by an edge of squared length two.

| \(n\) | 3-cells | 2-cells | Edges | Points | Maximal cells | Orbits | Simplices |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2 | 30 | 216 | 252 | 67 | 126 | 21 | 24 |
| 3 | 1,113 | 3,104 | 2,418 | 428 | 1,113 | 187 | 373 |
| 4 | 3,222 | 8,728 | 6,636 | 1,131 | 3,222 | 539 | 1,076 |
| 5 | 6,699 | 18,000 | 13,590 | 2,290 | 6,699 | 1,120 | 2,239 |
| 6 | 11,886 | 31,832 | 23,964 | 4,019 | 11,886 | 1,985 | 3,968 |
| 7 | 19,125 | 51,136 | 38,442 | 6,432 | 19,125 | 3,193 | 6,385 |
| 8 | 28,758 | 76,824 | 57,708 | 9,643 | 28,758 | 4,799 | 9,596 |

## 6. Exact signs for the trigonometric polynomials

### 6.1 One polynomial upper bound per simplex

Write the vertices as \(v,v+e_1,v+e_2,v+e_3\). Use the lattice vertex as \(v\) if there is one. The enumeration checks there is at most one and chooses a base with \(\|e_i\|_2^2\le2\) throughout. For triangles set \(e_1=0\), retaining only the face \(z_1=0\) in the argument below. We can use inversion and cyclic permutations, and reorder the non-base vertices, without changing the problem. Grouping equal triples of edges lets [torus.cpp](torus.cpp) compute the products of projections once for each shape.

Put \(x=v+\sum_{i=1}^3 z_i e_i\), \(z_i\ge0\), \(z_0=1-\sum_{i=1}^3 z_i\ge0\). For a term \(t,\alpha\) of §5 let
\[
 \omega=2\pi/M,\qquad j=t\cdot v\bmod M,\qquad
 \theta=\omega j,\qquad p_i=t\cdot e_i,\quad u_i=\omega p_i .
\]
For \(\beta\in\mathbb N^3\) of total degree \(k\le d\) set \(p_\beta^*=u^\beta/k!\), separately for each term. Define
\[
 A_\beta=
 \begin{cases}
  1_{k=0}+\displaystyle\sum_{t,\alpha}\alpha
     \cos(\theta+k\pi/2)\,p_\beta^*, & k<d,\\[2mm]
  \displaystyle\sum_{t,\alpha}\alpha |p_\beta^*|,& k=d.
 \end{cases}
\]
Taylor expansion to order \(d-1\) in \(u\cdot z\), the derivative bound one for cosine and the multinomial theorem give
\[
 T(x)\le\sum_{|\beta|\le d}\binom{|\beta|}{\beta} A_\beta z^\beta.
\]
Indeed \(|u\cdot z|^d\le(\sum_i |u_i|z_i)^d\). The last line in the definition of \(A_\beta\) covers the entire remainder. All monomials are nonnegative on this domain.

At an allowed \(v\in L\), \(A_0=0\) by the residue computation. Use this exact value. Use zero also for each first derivative that the integer test in §5.1 proves zero. These replacements are important in arbitrarily small neighborhoods of a lattice point. All other entries are bounded from above as follows.

### 6.2 Rounding proof

The number of cosine terms after cyclic replication is \(N\le17000\). Use \(S=10^{80}\), \(P=10^{100}\), \(A=2^{53}\), \(B'=2^{56}\), \(C'=2^{58}\). These scale letters are independent of the lattice matrices. All calculations use integers.

**Weights.** Bracket \(\eta\) between adjacent points of the \(1/P\) mesh. For the square roots use integer square root, and for the cubic bisect using its signs until the bounding integers differ by one. Take the lower endpoint for positive coefficients of \(\eta,\eta^2\) and the upper for negative ones. Divide by \(3D\) and round down on the \(1/S\) mesh. Since \(\max(|h|,|q|)<100D\) and both endpoints are between 1 and 3, the total error is less than \(2/S\). Replay checks this lower integer is positive and below \(2S\), giving \(\alpha<3\). The exact weight sum is \(n^3-1\le511\).

**Phase tables.** With \(\pi_0,\pi_1\) the Machin bounds in §3.4, let \(r=\lfloor P\pi_0\rfloor\). Replay checks \(P\pi_1<r+2\). For \(b=0,1\), fold \(2j+b M/2\bmod 2M\) by reflection to \(a\in[0,M]\). The angle \(a\pi/M\) has the required cosine. The rounded argument \(\lfloor ar/M\rfloor/P\) has error below \(3/P\). Taylor approximation to cosine through degree 130 has error at most \(4^{131}/131!<1/P\). Horner evaluation starts at one and sends \(c\) to
\(1-cx^2/((2i-1)2i)\) for \(i=65,\ldots,1\), flooring the subtracted product on the \(1/P\) mesh. Total propagated error from these floors is at most
\(\sum_{s\ge0}4^{2s}/((2s)!P)<100/P\). After rounding down to the \(1/S\) mesh the full error is less than \(2/S\).

For the small periods \(n\le4\), multiply the weight and cosine approximations with GMP and truncate toward zero after scaling by \(B'\). This gives the two phase tables within two integer units, by the above errors and \(B'/S<10^{-62}\). A sign change gives the other phases. The unmodulated weights at all periods have the same bound.

**Powers.** Replace \(\omega\) by \(\lfloor 2\pi_0 S/M\rfloor/S\), with error below \(2/S\). The code checks \(|p_i|\le320\) and that the integer representing the truncated angle \(u_i'\) at scale \(C'\) has absolute value below \(105C'/16\). Thus
\[
 |u_i-u_i'|<1.1/C',\qquad |u_i|,|u_i'|<6.6.
\]
Starting at \(A\), on adding index \(i\) to reach degree \(k\), multiply by \(C'u_i'\) and divide by \(kC'\) truncating toward zero. Lexicographic order supplies the predecessor. The integer representing \(A p_\beta^*\) is checked to have magnitude less than \(128 A\). Its error in integer units is bounded by the recurrence
\[
 e_0=0,\qquad e_k=(6.6/k)e_{k-1}+2.
\]
Indeed the previous error is multiplied by at most \(6.6/k\). The contribution of the angle error is at most \(1.1(A/C')6.6^{k-1}/k!<1\), and truncation costs less than one. Replay checks \(e_k<64\) and \(6.6^k/k!<127\) through 26. Absolute values for the remainder preserve the error bounds.

**Direct sums.** For \(n\le4\) compute signed dot products of the phase and power tables. Compute the order-\(d\) remainder this way for all \(n\), using unmodulated weights and absolute powers. In real units, after division by \(A B'\), the error is bounded by
\[
 E_0=64\cdot512/A+2\cdot128 N/B'.
\]
The first term multiplies the power error by the exact sum of absolute weight bounds. The second uses the checked integer power magnitude. The absolute sum in integer units is below \(512\cdot128 A B'=2^{125}\) since the sum of the absolute normalized phase entries is below 512. This also bounds every partial sum.

**Factored sums.** For \(5\le n\le8\) and \(k<d\), the repeated dot products can be evaluated by four finite sums. Write a base vertex as
\[
 v=(0,0,2r)+zB,\qquad 0\le r<19.
\]
It has even coordinate sum, and \(14r\bmod 38\) ranges over the even classes exactly once. The verifier checks integrality of \(z\) by the adjugate and recovers \(k'=tB^T/38\) by exact division. Thus the phase in turns is
\[
 2rt_3/M+\sum_{i=1}^3 z_i k'_i/n.
\]
For each multi-index first multiply the unmodulated weight and power integers and floor after division by \(2^{63}\), giving scale \(U=2^{46}\). For each \(r\), sum these integers times the complex phases of the first summand, grouped by \(k'\bmod n\). Then transform along each of the three residue coordinates, replacing that coordinate with \(z_i\bmod n\) by summing against the corresponding positive-exponent phases. Use the real part, negative imaginary part, negative real part or imaginary part for \(k\bmod4=0,1,2,3\) respectively. This is precisely the required cosine with the Taylor phase. The sine table uses the negative of the shifted cosine. No interpolation is involved.

Each real and imaginary component of a root is truncated at scale \(2^{59}\) with error less than two units. At the end of each sum floor each component after division by \(2^{59}\), returning to scale \(U\). For a fixed output, its computation tree has \(N\) inputs and respectively \(n^3,n^2,n,1\) sums in the four stages. Each intermediate result at a given stage used for this output occurs once in its tree. Put \(b=1+4/2^{59}\). An approximate root has modulus at most \(b\), with complex error at most \(b-1\). Relative to the exact sum the total absolute error is at most
\[
 E_0+b^4(N+2(n^3+n^2+n+1))/U+65536(b^4-1)<2^{-29}.
\]
Indeed the input and stage floors are propagated by products of at most four roots. The product perturbation is at most \(b^4-1\) by expansion, and the absolute unrounded input sum from the integer tables is below 65536. The same bound with a subset of the inputs and operations gives magnitude below 65537 for any intermediate normalized sum. Hence scaled values fit signed 64 bits, and even before a stage shift the sums fit signed 128 bits. A single complex multiplication also fits by the operand bounds.

Let \(Z_\beta\) be the resulting scaled sum in units of \(A B'=2^{109}\), restoring this scale exactly in the factored case and adding \(A B'\) for the constant. We have proved
\[
 |Z_\beta-A B'A_\beta|<J=2^{80}.
\]
All fixed-width arithmetic also runs under the fatal sanitizer checks.

### 6.3 From the upper polynomial to strict signs

The Bernstein control at index \((d-|\gamma|,\gamma)\) of the upper polynomial is
\[
 \sum_{\beta\le\gamma}
 \binom{\gamma}{\beta}\frac{A_\beta}{\binom d{|\beta|}},
 \qquad \binom{\gamma}{\beta}=\prod_{i=1}^3\binom{\gamma_i}{\beta_i}.
\]
This follows by homogenizing with \((z_0+z_1+z_2+z_3)^{d-|\beta|}\) and dividing by the degree-\(d\) multinomial. Use the integers
\[
 \left\lceil\frac{Z_\beta+J}{2^{40}\binom d{|\beta|}}\right\rceil
\]
or the exact zeros from §6.1. Since \(A B'=2^{109}\), these bound \(2^{69}A_\beta/\binom d{|\beta|}\) from above. Three binomial transforms implement the displayed control formula. Nonnegative multipliers preserve the direction of every error.

For a positive control the verifier can bisect an edge, replacing one endpoint and then the other by the midpoint. These two closed simplices cover the parent. If endpoint \(i\) is replaced along edge \(ij\), the new control at four-index \(a\) is bounded above by
\[
 \left\lceil 2^{-a_i}
 \sum_{r=0}^{a_i}\binom{a_i}r H_{a+r(e_j-e_i)}\right\rceil ,
\]
where \(H\) are the parent upper integers and the \(e_i\) here are index vectors. This is the binomial expansion for the \(a_i\) midpoint positions. The integer ceiling also applies to negative inputs. For a triangle the dummy index stays zero.

For completeness the binomial sums stay small in the stated units. In any partial transform the absolute binomial weights at fixed degree \(k\), divided by \(\binom dk\), sum to at most one by Vandermonde's identity. Each rounded summand before transformation has magnitude at most \(65538\cdot 2^{69}/\binom dk\), including padding and the ceiling since \(\binom dk<2^{26}\). Consequently the transformed magnitudes are below \(27\cdot65538\cdot2^{69}<2^{90}\). A midpoint numerator is below \(2^{116}\), and its rounded average remains between the extreme integer bounds. Control differences times the two exponents have magnitude below \(2^{102}\). Length comparisons sum four squares of differences between entries in \([0,2^{60}]\), giving at most \(2^{122}\).

The choice of edge uses control differences and lengths measured in original barycentric coordinates. When an upper control mixing two flat directions at an exact zero is positive at second order, the program refines the opposite face. This option helps narrow the angle between such directions. These choices only select subdivisions. The original zero is retained in a child precisely when that child retains the original base vertex.

At every accepted leaf all controls on the relevant simplex are nonpositive. For a triangle this statement and the pure vertex checks refer to the face with dummy index zero. Every pure vertex control is strictly negative except possibly the retained lattice vertex, whose pure control must then be zero. A point different from that vertex assigns positive Bernstein weight to a strictly negative pure control. Thus \(T\) is strictly negative away from the allowed lattice vertices. The character calculation proves equality at every such vertex, establishing (1).

| Period | Degree \(d\) | Cosine terms | Edge triples | Simplices with a lattice base | Accepted leaves | Maximum depth |
|---|---:|---:|---:|---:|---:|---:|
| \(2L\) | 14 | 15 | 7 | 7 | 26 | 1 |
| \(3L\) | 16 | 234 | 6 | 64 | 403 | 3 |
| \(4L\) | 18 | 738 | 6 | 188 | 1,265 | 4 |
| \(5L\) | 20 | 2,841 | 6 | 392 | 5,289 | 12 |
| \(6L\) | 20 | 5,631 | 6 | 696 | 8,639 | 14 |
| \(7L\) | 22 | 11,019 | 6 | 1,120 | 21,325 | 16 |
| \(8L\) | 24 | 16,482 | 6 | 1,684 | 34,570 | 21 |

## 7. Discovery and independent checks

The Hermite search began by extending the former coefficient vector with zero coordinates and successively increasing the degree through 234. To condition the search, divide each one-dimensional Hermite polynomial \(H_{2i}\) by \(2^i\sqrt{(2i)!}\), then normalize an orbit sum of distinct permutations by the square root of its multiplicity. Under this change the Fourier operator still acts diagonally with signs. For a target Hermite quotient, variations were projected onto the affine equation fixing the quotient. A limited-memory quasi-Newton search then reduced a sum of squared negative parts of sampled sign margins. Tensor evaluation and interpolation accelerated the search for corrections. Angular grids beyond the turning region were scaled using norms of one-dimensional Hermite functions.

Repeated minimization with derivatives added new constraints, especially on narrow valleys at small frequencies and near the shell \(|x|_1=2R\). A denser search detected spatial failures missed by a Cartesian search. New starts on that shell and a simultaneous coefficient update removed them. The reserve formulation in §3.3 reduces the joint search to the Hermite coefficients and explicit endpoint choices for the other two variables. The integer rows were formed by undoing the normalizations and rounding after a common scaling. No optimizer, approximate interpolation, or search grid is used in the proof.

For the periodic search the variables were nonnegative orbit weights and three contact scales. Equations on the mass and first moment of each residue class left an affine space for optimization. Fast Fourier evaluation on quotient grids and subsequent searches for maxima were used to add violated inequalities. The weights for the new periods were adjusted within the residue equations as more points were added. Rounding was followed by exact solution for pivot weights in the separate residue classes. Only the resulting data and their continuum verification enter Theorem 2.

The 125 rejection tests consist of seven changes to Hermite structure including the leading degree, 66 to torus data, 28 to filter, kernel, tail and score conditions, eight to tensor polynomials and 16 to trigonometric sign or range inputs. They include a frequency shift preserving its residue while changing first moments, a change to a cubic-field weight, a forbidden quadratic power for period eight, a leading form failing only at infinity, a wrong line count for each Gaussian row, a reversed Laguerre tail, a non-character and a point outside the even lattice used by the finite transforms. C++ rejections require the expected status and empty diagnostics. A crash or sanitizer message is a failure.

The [reproduction instructions](summary.md) use only the delivered files. The stricter target \(\Delta_{\rm LP}<0.94780\) and the unrestricted LP optimum remain open here. Any feasible dual of score greater than \(18/19\) must lack every period lattice treated in Theorem 2. The question of its existence remains open.
