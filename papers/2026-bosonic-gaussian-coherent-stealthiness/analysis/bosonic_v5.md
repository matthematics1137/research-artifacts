# Bosonic Gaussian constellations and classical information capacity

**Paper F v5 · Wave 6 · T195**

*Thermal pruning, the cost of squeezing and geometric bounds on the alphabet size*

How many coherent letters are needed to approach the classical information capacity of a bosonic channel? For $k$ modes, the relevant alphabet scale is $m^{1/(2k)}$. The geometry is that of a spectral gap in $2k$ real dimensions. Two signal-to-noise ratios occur even with a single mode. Heterodyne detection gives $P=S/(b+1)$ and a quadratic quantum calculation gives
$$
 X=S/v,\qquad v=\sqrt{(S+b)(S+b+1)}-S .
$$
Here $S$ is the received signal energy per mode and $b$ is the mean number of noise photons in the output of a coherent input. All logarithms are natural. Write $R$ for the liminf of the negative log capacity gap divided by the alphabet scale, and $R^+$ for the limsup.

At the indicated finite power and mode count, each Table A construction floor $A$ gives
$$
 \boxed{\sqrt P\,R_k^{\rm bos}(S,b)\ \ge\
 A\,\frac{L(X)}{L(P)},\qquad L(p)=\operatorname{arcosh}(1+1/p).} \tag{1}
$$
At $P=10^6$ the one-mode classical floor $3.802597$ gives quantum floors $2.688841$ for pure loss and $3.293145$ for $b=1$. The unconditional planar converse has coefficient below $3.8092512274558294561503$ before the factor $\sqrt P L(P)/\sqrt2$. The finite-power limit in this statement takes $m$ to infinity with $S,b,k$ fixed. No equality of the liminf and limsup at fixed power is presumed.

**Main results.** Theorems Q1–Q3 address three different comparisons.

* **Pruning (§4a).** Small relative entropy to the thermal target yields an exact-power classical rule at the measured noise with an additive loss of order $O(\log H)$ in log accuracy $H$. The quantum power itself can be repaired on the original centers. A separate reverse estimate at the smaller noise $v$ specifies its loss. At high power the two-tilt argument of §7 identifies the leading constant.
* **Squeezing (§8a).** On every nonidentity channel considered here, allowing a different multimode Gaussian state for each letter leaves both optimal coherent exponents unchanged at fixed power. A fixed nonzero squeeze has a positive absolute gap even under pure loss with attenuation. At the identity the critical squeeze changes the dimension. Number-state truncation attains the optimal pure-letter exponent there, while noisy number-state alphabets face an explicit floor.
* **Efficiency (§8b).** An interpolation bound applies to near-optimal classical rules with no assumed quadrature structure. The tables give ratio intervals for the exponents and separate two-letter bounds for normalized gaps. At $b=0$ we compute the optimal binary coherent gap exactly for every $k$. The change of receiver benchmark alone measures neither quantity.

Sections 1–3 give the channel, quadratic identity and constructions. Sections 4–5 connect the converses to stationary sampling and compare all mode counts from 1 through 27. Sections 6–8 distinguish the conditional entropy price, the displacement budget and the residual gap to the best continuous modulation at a given squeeze. Section 9 states the computational and external dependencies. The four appendices supply the detailed geometric arguments. Their numbering and symbols are local.

**Dimension and scale.** At full rank, $D=2k$. The three sharp even dimensions $2,8,24$ and 24 strict comparisons now reach $D=54$. At $D=50,52,54$ the margins in density exceed $68,22,1$ units of $10^{-15}$ respectively. The separate real bound $W_3<0.75899727375$ improves the three-active-quadrature example in §8. At very large dimension 39 overlapping closed bands give eight sufficient cutoffs. The largest rate $1.09024\cdot10^{-11}$ applies from $58{,}273{,}933{,}052{,}588$ full modes. The fixed-power theorems always take the alphabet limit at fixed mode count.

Section 7 proves the two-factor estimate and gives a counterexample to the earlier mixed trace. The binary optimum in §8 is restricted to two displaced copies of a common squeezed vacuum. The pure-output rank converse applies on the identity channel. These restrictions are essential to interpreting the improvements.

## 1. Channel, photon conventions and the objective

Use $[q_j,p_l]=i\delta_{jl}$, vacuum covariance $I/2$, and real displacement $z(\alpha)=\sqrt2(\Re\alpha_1,\Im\alpha_1,\ldots,\Re\alpha_k,\Im\alpha_k)$. Let $d=D=2k$, $n=m^{1/d}$. The input constraint is $\sum p_i|\alpha_i|^2\le kN_s$ for coherent words. Assume $0<\eta\le1$ and let
$$
 \beta_i=\sqrt\eta\,\alpha_i,\quad S=\eta N_s,\quad b=N_B\ge0,\quad
 B=S+b,\quad P=\frac{S}{b+1}=\frac{\eta N_s}{N_B+1}.
$$
In an input-budget convention with $S_{\rm in}=N_s$ this reads $P=\eta S_{\rm in}/(N_B+1)$. Taking $\eta=1$ identifies the two budgets. Here $N_B$ is **added output** noise on coherent words. In a beam splitter model with environment occupation $N_{\rm env}$ it equals $(1-\eta)N_{\rm env}$, plus any subsequent classical displacement noise. The covariance map is $V\mapsto\eta V+[(1-\eta)/2+b]I$ and the means scale by $\sqrt\eta$. Equivalently, mix with independent vacuum at the loss port and add Gaussian displacement of complex variance $b$. The formulas include pure loss $b=0$. We assume $S>0$ and integer $m\ge1$. At zero signal the coherent capacity and gap are zero. We exclude the constant channel $\eta=0$.

Write $\tau_u$ for the one-mode thermal state of occupation $u$, with probabilities $(1+u)^{-1}(u/(1+u))^j$ on $j\ge0$ and vacuum at $u=0$. The coherent letter $|\alpha_i\rangle$ gives
$R_{\beta_i}=D(\beta_i)\tau_b^{\otimes k}D(\beta_i)^*$.
For positive masses of sum one on at most $m$ sites, put $\rho=\sum p_iR_{\beta_i}$, $\sigma=\tau_B^{\otimes k}$,
$$
 g(u)=(1+u)\log(1+u)-u\log u,\quad g(0)=0,\quad
 C_Q=k[g(B)-g(b)],\qquad \chi=H_{\rm vN}(\rho)-kg(b).
$$
$H_{\rm vN}$ denotes von Neumann entropy. $C_Q$ is the classical information benchmark for optimal quantum reception. The task is transmission of classical information. For coherent encodings the Gibbs bound below and Gaussian modulation already prove this benchmark. The extension of the unrestricted classical capacity statement to this gauge-covariant channel uses the [Gaussian optimizer theorem](https://arxiv.org/abs/1312.2251) and is separate from the finite-alphabet claims.

**Notation in §§1–8.** $L(p)$ converts SNRs, $L_D$ is a lower LP endpoint, and $P_L$ uses an integer occupation cutoff $L$. $H_{\rm vN}$ denotes entropy, $H_m$ a classical infimum, and bare $H$ a log accuracy. In §3, $h_\alpha$ is Hermite and $U_j$ is a normalized squared input. In §4, $\Omega$ is a cube, $U_{\rm aux}$ an auxiliary random vector and $\mu_{\rm sites}$ a limiting measure. In §§6–8, $h$ counts squeeze photons, $\lambda$ is the symplectic eigenvalue, $U$ is the covariance in (16), and $U_0$ is the square-root difference in the lemma. $T=B+1/2$ is the thermal quadrature variance, $T_p=1+p$ the classical output variance, and $T_*$ the symplectic variance after the optimal allocation. The tilt $a_0$, separation rate $a$ and noise $a_b=b+1/2$ are distinct. $j$ is a local integer or multi-index, with $J_m$ reserved for the rank cutoff. We reserve $c_d$ for the geometric coefficient in §4. Appendix symbols and equation numbers are local to the indicated proof.

Write $G_m^q=\inf(C_Q-\chi)$ over feasible coherent ensembles, and
$$
 R_k^{\rm bos}=\liminf_{m\to\infty}\frac{-\log G_m^q}{n},
 \qquad R_k^{\rm bos,+}=\limsup_{m\to\infty}\frac{-\log G_m^q}{n}.
$$
Use $R_k^{\rm het},R_k^{\rm het,+}$ for the corresponding heterodyne gap exponents, and use analogous exponents for errors defined by the infimum of $D(\rho\Vert\sigma)=\operatorname{Tr}\rho(\log\rho-\log\sigma)$ on at most $m$ coherent words with or without the energy constraint. The coherent lower bounds work for all three quantum errors. The coherent converse works even for free relative entropy. Q1 proves equality of the corresponding exponents at fixed power. We do not assume existence of a fixed-power exponent limit.

### Exact gap at any alphabet size

For $N$ the total number operator, $\sigma=(1+B)^{-k}e^{-tN}$ with $t=\log(1+1/B)$. Its full support and finite mean of $N$ make the cross entropy finite. The entropy bound follows from nonnegativity of relative entropy against this Gibbs state, or first by truncation in energy. Since $\operatorname{Tr}N\rho=kb+\sum p_i|\beta_i|^2$, define the received slack $e=kS-\sum p_i|\beta_i|^2$. Then
$$
 \boxed{ C_Q-\chi=kg(B)-H_{\rm vN}(\rho)=D(\rho\Vert\sigma)+te.} \tag{2}
$$
The slack is essential unless exact energy is used. The complex density $\phi_u(w)=(\pi u)^{-k}\exp(-|w|^2/u)$ has real covariance $uI/2$ in complex amplitude coordinates. The identity
$R_\beta=\int |w\rangle\langle w|\phi_b(w-\beta)\,dw$
follows by integrating the number coefficients $e^{-|w|^2/2}w^j/\sqrt{j!}$, displacing and using a point mass at $b=0$. This also proves that Gaussian modulation of variance $S$ gives $\sigma$ exactly.

Heterodyne detection has POVM $|y\rangle\langle y|\,dy/\pi^k$ by the same coefficients. Since $|\langle y|w\rangle|^2=e^{-|y-w|^2}$, the measured laws are $f_h=\sum p_i\phi_{b+1}(\cdot-\beta_i)$ and $g_h=\phi_{B+1}$. Integrating the quadratic log density gives
$$
 \boxed{G^{\rm het}(\mu)=k\log(1+P)-I(\mu;Y)
 =D_{\rm KL}(f_h\Vert g_h)+e/(B+1)\ \le\ C_Q-\chi.} \tag{3}
$$
Here $I(\mu;Y)$ is the mutual information of the random letter and the observation. Measurement decreases relative entropy. For clarity, for a finite partition with effects $M_j$ and positive $q_j^{\rm test}$, put $A=\sum q_j^{\rm test}M_j$. Operator concavity of log gives $\log A\ge\sum(\log q_j^{\rm test})M_j$ by compression of a diagonal operator under the isometry with components $\sqrt{M_j}$ (also follows by integrating the compression inequality for inverses). The Gibbs variational inequality at $\log\sigma+\log A$ and the trace exponential inequality of Golden and Thompson give
$D\ge\operatorname{Tr}\rho\log A-\log\operatorname{Tr}\sigma A$.
One may use increasing number projections, compressing the bounded $\log A$ in the trace exponential, with convergence by bounded perturbation of the Gibbs operator. Equivalently use the trace-class form of Golden–Thompson for a bounded second summand. Optimize the $q_j^{\rm test}$ to obtain classical partition KL, then take the supremum over partitions by simple approximation of the clipped log likelihood. The second ingredient is $t=\int_B^{B+1}du/u>1/(B+1)$ and $e\ge0$. For the free problem just retain the comparison of divergences. In particular (3) is an **upper** bound on a negative-log exponent.

For $k=1$ and $b=0$, $C_Q=g(S)$, $\chi=H_{\rm vN}(\rho)$ and the heterodyne benchmark is $\log(1+S)$. For $b>0$ the benchmarks are $g(S+b)-g(b)$ and $\log(1+S/(b+1))$. The former exceeds the latter by integration of $g'(u)>1/(u+1)$. The unitary invariance of the conditional entropy is what makes (2) independent of this difference.

## 2. A quantum construction and its exact noise

Use the number basis with $\sigma_{ii}=s_i$ and define
$$
 Q(\rho)=\sum_{i,j}\frac{|\rho_{ij}|^2}{\sqrt{s_i s_j}}
  =\|\sigma^{-1/4}\rho\sigma^{-1/4}\|_{\rm HS}^2 .
$$
A divergent sum is allowed. If $(\mu_l,u_l)$ are the positive eigenpairs of $\rho$, use probability weights $\mu_l|\langle i|u_l\rangle|^2$. Jensen applied to the two signs of $\tfrac12\log(\mu_l/s_i)$ gives
$$
 \|\sqrt\rho-\sqrt\sigma\|_{\rm HS}^2\le D(\rho\Vert\sigma)
 \le \log Q(\rho)\le Q(\rho)-1. \tag{4}
$$
Indeed the negative sign gives $\operatorname{Tr}\sqrt\rho\sqrt\sigma\ge e^{-D/2}$. For the positive sign the expectation of the exponential is bounded by $\sqrt Q$ by Cauchy–Schwarz. To see the latter, truncate $\sigma^{-1/2}$ to finitely many number states, obtaining $A$. Pair $\sqrt{\mu_l}$ with the diagonal of $\sqrt\rho A\sqrt\rho$ in the eigenbasis of $\rho$. Its squared diagonal norm is at most the squared Hilbert–Schmidt norm, the corresponding partial sum of $Q$. Pass monotonically to the limit. This proof avoids rearranging unbounded operators.

Put $T=B+1/2$, $C=\sqrt{B(B+1)}$, $\delta=T-C=1/[4(T+C)]$. For any finite coherent mixture,
$$
 \boxed{Q-1=\chi^2(f_v\Vert g_v),\quad
 f_v=\sum p_i\phi_v(\cdot-\beta_i),\quad g_v=\phi_{S+v},\quad
 v=C-S=b+\frac{1}{1+\sqrt{1+1/B}}.} \tag{5}
$$
Here $\chi^2(f\Vert g)=\int(f-g)^2/g$. This is a quadratic identity. Ordinary quantum relative entropy still obeys the one-sided measurement comparison in (3).

**Proof.** Set $a_0=\sqrt{(B+1)/B}$, $F=(1+b)^2-b^2a_0^2=1+2b-b^2/B>0$. The coherent matrix element of $a_0^N$ is $\exp[-(|z|^2+|w|^2)/2+a_0z^*w]$. Integrating two such overlaps in the coherent representation gives
$$
 \operatorname{Tr}(R_\beta a_0^N R_\gamma a_0^N)
 =F^{-k}\exp\!\frac{(ba_0^2-1-b)(|\beta|^2+|\gamma|^2)+2a_0\Re(\beta^*\gamma)}{F}.
$$
For $b>0$ the Gaussian matrix per complex mode has diagonals $1+1/b$ and off-diagonals $-a_0$, determinant $F/b^2$. Its inverse applied to the sources $(\beta,\gamma)/b$ gives the exponent after subtracting $(|\beta|^2+|\gamma|^2)/b$. The same positive matrix dominates absolute series after replacing the coordinates by moduli. For $b=0$ use the matrix elements directly. Multiplying by $(1+B)^k$, using $v(2S+v)=BF$ and $Ba_0=C$, gives
$$
 \left(\frac{C^2}{v(2S+v)}\right)^k
 \exp\!\frac{-S(|\beta|^2+|\gamma|^2)+2C\Re(\beta^*\gamma)}{v(2S+v)}
 =\int\frac{\phi_v(y-\beta)\phi_v(y-\gamma)}{\phi_C(y)}\,dy
$$
by completing the square. Sum against $p_i p_j$ and subtract one. In particular $0<v<b+1/2<b+1$, $X>P$, and in pure loss $L(X)=\operatorname{arsinh}(1/\sqrt S)$.

For exact power, (2), (4) and (5) give the constructive bound $G_m^q\le\log(1+\chi^2_v)\le\chi^2_v$ for **each** such rule. In canonical coordinates the unit-noise sites are $z(\beta_i)/\sqrt v$ with total second moment $dX$, versus $z(\beta_i)/\sqrt{b+1}$ with moment $dP$ for heterodyne. Conversely, the free measured KL is positive at finite $m$ and $P>0$. Otherwise Pinsker gives convergence to the reference and dividing characteristic functions by the nonvanishing noise transform gives weak convergence of the centers to a nondegenerate Gaussian. A weak limit of measures on at most $m$ sites cannot charge $m+1$ disjoint open balls. This also justifies taking logarithms.

**A direction check with two pure words.** At $S=1/4$ use equal probabilities at $\pm\sqrt S$. The eigenvalues of $\rho$ are $(1\pm e^{-2S})/2$ by its two-vector Gram matrix. Put
$Q_w=(S+w)^2[e^{2S/(2S+w)}+e^{-2S/w}]/[2w(2S+w)]$.
On the heterodyne side replacing the output by the Gaussian of identical covariance lowers KL by its entropy increase, and Jensen bounds KL above by $\log Q_1$. Thus
$$
 0<\log(1+S)-\tfrac12\log(1+2S)\le D_{\rm KL}(f_h\Vert g_h)
 \le\log Q_1<D(\rho\Vert\sigma)<\log Q_v.
$$
The two strict comparisons on the right here are certified directly in the receipt. General data processing and (4) need no strictness assumption.

## 3. Finite-photon exponents

### Positive rules and transport between signal powers

Let $p>0$ be a classical SNR, $\varphi_u$ the real centered Gaussian density of covariance $uI$, and $H_m(p)$ the infimum of Pearson error for mixtures of translates of $\varphi_1$ against $\varphi_{1+p}$. Use free masses of total one unless specified. Write $\ell=\sqrt{1+2p}$, $T_p=1+p$, $q=(\ell-1)/(\ell+1)=e^{-L(p)}$. For sites $u_i$ with raw masses $a_i$ set
$$
 x_i=\sqrt{T_p}u_i/\ell,\quad
 w_i=(\sqrt{T_p}/\ell)^d a_i e^{|u_i|^2/(2\ell^2)},\quad
 y_i=\sqrt{\ell/p}\,x_i,\quad
 v_i=\ell^{d/2}w_i e^{-(\ell-1)|x_i|^2/(2p)}.
$$
For the moment, allow arbitrary positive raw mass. The raw squared error equals
$$
 (1-q^2)^d\sum_{\alpha,\gamma}q^{|\alpha|+|\gamma|}
 \left|\delta_{\alpha\gamma}-\sum_i v_i h_\alpha(y_i)h_\gamma(y_i)\right|^2,
 \tag{6}
$$
where $h$ are the orthonormal probabilists' Hermites. Indeed completion of the output square gives $\ell^d$ times the kernel energy of $\sum w_i\delta_{x_i}-\varphi_p\,dx$ for $e^{-|x-x'|^2/2}$. Expand **each of the two factors** $e^{-|x-x'|^2/4}$ by Mehler. In one dimension
$$
 \sum_{j\ge0}q^jh_j(y)h_j(y')=
 (1-q^2)^{-1/2}\exp\left(\frac{2qyy'-q^2(y^2+y'^2)}{2(1-q^2)}\right)
$$
by expansion of the correlated Gaussian density against the Hermite generating functions. Use $p=2q/(1-q)^2$ and $q/(1-q^2)=p/(2\ell)$. Orthogonality gives the identity matrix for the reference and diagonal Cauchy–Schwarz justifies integration. The same identity holds coordinate by coordinate with different positive $p_j$ and the corresponding products.

**Normalization and energy repair.** For raw error $\epsilon^2$, the total mass differs from one by at most $\epsilon$ by Cauchy–Schwarz. Normalization costs at most $2\epsilon/(1-\epsilon)$ in norm. For normalized output $f$, write $\epsilon'$ for its error norm. Under the discrete input let $U_j=u_j^2/p_j$ and $J_j=e^{-cU_j/2}$ with $0<c<\min_j p_j/2$. The means of $U_j$ differ from their Gaussian means by $O(\epsilon')$, by testing against $(Y_j^2-1)/p_j$. The moments of $J_j,J_j^2$ are similarly controlled by the bounded tests
$$
 \sqrt{p_j/(p_j-lc)}\exp[-lc\,Y_j^2/(2(p_j-lc))],\qquad l=1,2 ,
$$
whose conditional expectations are $J_j^l$. In particular $-\operatorname{Cov}(U_j,J_j)\ge2\operatorname{Var}(J_j)/c$ by comparing two independent copies. For $j\ne i$ test products of the displayed functions and the quadratic in coordinate $i$. The off-diagonal covariances $\operatorname{Cov}(U_i,J_j)$ are $O(\epsilon')$. The covariance matrix is therefore invertible with bounded inverse for sufficiently small error. Solve
$\sum_j\operatorname{Cov}(U_i,J_j)b_j=1-\mathbb E U_i$.
Multiplication of masses by $1+\sum b_j(J_j-\mathbb EJ_j)$ preserves mass and positivity, gives exact coordinate powers and costs $O(\epsilon')$ in norm by domination by $O(\epsilon') f$. Constants are uniform with all $p_j$ bounded below, by choosing a common fixed small $c$. This works without adding sites or changing the centers. Only total energy is required here.

**Transport lemma.** Suppose a positive raw construction at $p$ has exponent at least $r$ and in (6)
$$
 \sum_i v_i e^{|y_i|^2/2}=\exp(o(n))\quad\text{or is bounded above by such a quantity}.
 \tag{7}
$$
At any fixed $x\ge p$ the exponent is at least $r L(x)/L(p)$. Keep $y_i,v_i$ and invert the four transformations at $x$. To prove this, let $F(q)$ denote the nonnegative series in (6) without the prefactor. For fixed $q_x=e^{-L(x)}<\theta<1$, the trace of the sampled positive matrix weighted on both sides by $\theta^{|\alpha|/2}$ is
$(1-\theta^2)^{-d/2}\sum_i v_i\exp(\theta |y_i|^2/(1+\theta))$.
It bounds its Hilbert–Schmidt norm. The weighted identity also has finite norm. Thus $F(\theta)\le\exp(o(n))$. Hölder bounds $F(q_x)$ by $F(q)^{\theta_{\rm int}} F(\theta)^{1-\theta_{\rm int}}$ with $\theta_{\rm int}=\log(\theta/q_x)/\log(\theta/q)$. First take the alphabet limit at fixed $x,p,\theta$, then increase $\theta$ to one. Repair mass and energy at $x$. For $0<x\le p$ one can instead scale the centers by $\sqrt{x/p}$ and send the noisy observation through the same scaling with independent Gaussian of variance $1-x/p$ added. Conditional expectation of the likelihood ratio contracts its squared norm and the exact-power scaling is automatic.

For the planar and spherical rules in Appendices A and B, $|y_i|^2=2u$ on a Laguerre ring of abscissa $u$, and $\sum_{\text{ring}}v_i$ is its Laguerre quadrature mass. Its product with $e^u$ is polynomially bounded by Appendix A. For the finite shell lists in Appendix B, the left side of (7) is $\ell^{d/2}\sum w_i e^{|x_i|^2/(2p)}$. The Gaussian weight cancels, leaving at most cell volumes times constant densities on polynomially many sites. These facts prove (7) for every finite row used here. The transport does not presume the validity of a contour test at a different SNR.

For all $X>0$ one elementary baseline is $R_k^{\rm bos}\ge2L(X)$. In (6) use $j=\lfloor n\rfloor$ point Gauss–Hermite quadrature per coordinate for $y,v$. Its discrepancy is zero in total degree $<2j$. For fixed $\theta<1$ its weighted trace is bounded independently of $j$ since the quadrature underestimates $e^{\theta y^2/(1+\theta)}$ by the double-node interpolation remainder with nonnegative derivative of order $2j$. The series at $q$ is bounded by $(q/\theta)^{2j}F(\theta)$ when $\theta>q$. Let $\theta\uparrow1$, after the limit and the mass and power corrections. A tensor product of planar rules also gives the planar exponent in every even dimension. With different $p_j$ one can choose $j_i$ approaching $n(\prod L(p_j))^{1/d}/L(p_i)$ from below. The independent rules then give $2(\prod L(p_j))^{1/d}$, since one plus Pearson error multiplies.

### Reading the construction tables

Columns are mode counts. At $P=p$ each finite entry $A$ in the six mode columns of Table A is rounded **down** and certifies $\sqrt P R^{\rm het}\ge A$. By transport to $X$ and (5) it also certifies (1). It therefore also certifies $\sqrt X R_k^{\rm bos}\ge A$ because $\sqrt x L(x)$ is increasing. Indeed $\operatorname{arsinh}(z)/z$ decreases by integrating its decreasing derivative kernel, with $z=1/\sqrt{2x}$. More generally take the maximum of the baseline and
$$
 \frac{A(p)}{\sqrt p}\min\{1,L(X)/L(p)\}
$$
over all finite rows for a bound at **any** $S,b$. If using a row **directly at $X=p$**, take $J_p=(1+1/p)^2-1$ and
$S=[2b+1+\sqrt{(2b+1)^2+4J_p b(b+1)}]/(2J_p)$ from $C=(1+1/p)S$. At $b=0$ this is $p^2/(2p+1)$.

The rightmost column of Table A is an upward-rounded ceiling for $\sqrt P R_1^{\rm bos,+}$ and the corresponding heterodyne exponent. The limit row uses the constructive limits in the same units as the lower columns, and the degree-239 ceiling in the last column. The finite lower columns combine shell and spherical rules, so the best finite entries need not come from their limiting lattices. At $10^6$ all five higher-dimensional entries are direct lattice rules.

**Table A. Classical coefficients and their quantum use in (1)**

| P | 1 | 2 | 4 | 6 | 8 | 12 | plane upper |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.1 | 2.171629 | 2.574209 | 3.250959 | 3.792602 | 4.500645 | 6.344070 | 2.631105699827617924928 |
| 0.5 | 2.886948 | 3.560475 | 4.927423 | 6.157993 | 7.641805 | 10.771822 | 3.357373418201341584683 |
| 1 | 3.118543 | 3.901918 | 5.625981 | 7.031008 | 8.725180 | 12.298937 | 3.547288485163763410100 |
| 10 | 3.523034 | 4.506673 | 6.579278 | 8.222380 | 10.203622 | 14.382936 | 3.778201142539054483545 |
| 100 | 3.637898 | 4.640014 | 6.701030 | 8.705781 | 11.125666 | 16.284885 | 3.806083972594086281380 |
| 1000 | 3.704452 | 4.660308 | 7.719637 | 10.192034 | 13.075695 | 19.162674 | 3.808933861255752233480 |
| 1000000 | 3.802597 | 5.390096 | 8.762950 | 11.414135 | 14.517104 | 21.054943 | 3.809250910018298591604 |
| limit | 3.809251 | 5.548080 | 8.969507 | 11.643672 | 14.775974 | 21.369873 | 3.809251227455829456151 |

**Tables B. Quantum floors.** Each panel gives lower bounds on $\sqrt P R_k^{\rm bos}(S,b)$ rounded down at $S=(1+b)P$ using only the printed six decimals in Table A and (1). The 84 entries for $b=0,1$ and 168 further thermal entries all use the same exact-power construction.

**Added occupation $b=0$**

| P | 1 | 2 | 4 | 6 | 8 | 12 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.1 | 1.313641 | 1.557166 | 1.966540 | 2.294185 | 2.722488 | 3.837596 |
| 0.5 | 1.877220 | 2.315177 | 3.204027 | 4.004198 | 4.969038 | 7.004312 |
| 1 | 2.087083 | 2.611357 | 3.765185 | 4.705499 | 5.839323 | 8.231059 |
| 10 | 2.471552 | 3.161615 | 4.615632 | 5.768335 | 7.158257 | 10.090217 |
| 100 | 2.570251 | 3.278267 | 4.734418 | 6.150816 | 7.860516 | 11.505613 |
| 1000 | 2.619224 | 3.295060 | 5.458153 | 7.206256 | 9.245142 | 13.548928 |
| 1000000 | 2.688841 | 3.811373 | 6.196340 | 8.071011 | 10.265141 | 14.888091 |

**Added occupation $b=0.5$**

| P | 1 | 2 | 4 | 6 | 8 | 12 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.1 | 1.841914 | 2.183371 | 2.757371 | 3.216777 | 3.817319 | 5.380860 |
| 0.5 | 2.364321 | 2.915919 | 4.035407 | 5.043206 | 6.258402 | 8.821789 |
| 1 | 2.540730 | 3.178959 | 4.583583 | 5.728283 | 7.108554 | 10.020156 |
| 10 | 2.873140 | 3.675327 | 5.365599 | 6.705598 | 8.321360 | 11.729717 |
| 100 | 2.969925 | 3.788037 | 5.470620 | 7.107268 | 9.082826 | 13.294735 |
| 1000 | 3.024630 | 3.805072 | 6.302969 | 8.321645 | 10.676112 | 15.646040 |
| 1000000 | 3.104807 | 4.400994 | 7.154918 | 9.319602 | 11.853165 | 17.191288 |

**Added occupation $b=1$**

| P | 1 | 2 | 4 | 6 | 8 | 12 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.1 | 1.957342 | 2.320198 | 2.930169 | 3.418365 | 4.056542 | 5.718067 |
| 0.5 | 2.529487 | 3.119619 | 4.317312 | 5.395514 | 6.695601 | 9.438061 |
| 1 | 2.714227 | 3.396038 | 4.896579 | 6.119445 | 7.593970 | 10.704394 |
| 10 | 3.051343 | 3.903285 | 5.698394 | 7.121504 | 8.837483 | 12.457238 |
| 100 | 3.150515 | 4.018374 | 5.803268 | 7.539435 | 9.635119 | 14.103139 |
| 1000 | 3.208149 | 4.035945 | 6.685401 | 8.826560 | 11.323884 | 16.595362 |
| 1000000 | 3.293145 | 4.667960 | 7.588937 | 9.884930 | 12.572180 | 18.234115 |

**Added occupation $b=2$**

| P | 1 | 2 | 4 | 6 | 8 | 12 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.1 | 2.044091 | 2.423028 | 3.060033 | 3.569866 | 4.236327 | 5.971489 |
| 0.5 | 2.666767 | 3.288926 | 4.551621 | 5.688338 | 7.058984 | 9.950282 |
| 1 | 2.865114 | 3.584828 | 5.168784 | 6.459632 | 8.016126 | 11.299462 |
| 10 | 3.217955 | 4.116415 | 6.009542 | 7.510359 | 9.320035 | 13.137439 |
| 100 | 3.321116 | 4.235970 | 6.117517 | 7.947698 | 10.156864 | 14.866828 |
| 1000 | 3.381705 | 4.254283 | 7.047071 | 9.304063 | 11.936488 | 17.493145 |
| 1000000 | 3.471280 | 4.920461 | 7.999442 | 10.419632 | 13.252242 | 19.220445 |

**Added occupation $b=5$**

| P | 1 | 2 | 4 | 6 | 8 | 12 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.1 | 2.113613 | 2.505438 | 3.164108 | 3.691281 | 4.380408 | 6.174585 |
| 0.5 | 2.784252 | 3.433820 | 4.752143 | 5.938939 | 7.369968 | 10.388643 |
| 1 | 2.998682 | 3.751949 | 5.409748 | 6.760773 | 8.389830 | 11.826231 |
| 10 | 3.374735 | 4.316968 | 6.302329 | 7.876266 | 9.774110 | 13.777500 |
| 100 | 3.483197 | 4.442699 | 6.416071 | 8.335571 | 10.652551 | 15.592377 |
| 1000 | 3.546760 | 4.461927 | 7.391027 | 9.758178 | 12.519088 | 18.346956 |
| 1000000 | 3.640709 | 5.160624 | 8.389885 | 10.928202 | 13.899068 | 20.158573 |

**Added occupation $b=10$**

| P | 1 | 2 | 4 | 6 | 8 | 12 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.1 | 2.141175 | 2.538110 | 3.205369 | 3.739417 | 4.437531 | 6.255105 |
| 0.5 | 2.832537 | 3.493370 | 4.834554 | 6.041932 | 7.497778 | 10.568803 |
| 1 | 3.054690 | 3.822025 | 5.510788 | 6.887046 | 8.546530 | 12.047114 |
| 10 | 3.443125 | 4.404453 | 6.430048 | 8.035882 | 9.972186 | 14.056706 |
| 100 | 3.554372 | 4.533479 | 6.547174 | 8.505896 | 10.870221 | 15.910985 |
| 1000 | 3.619292 | 4.553174 | 7.542174 | 9.957735 | 12.775105 | 18.722154 |
| 1000000 | 3.715169 | 5.266169 | 8.561475 | 11.151706 | 14.183332 | 20.570856 |

These are the construction floors from Paper D v6 carried over from Paper F v4. All 77 individual six-place construction floors improve on the earlier T152 intervals. Taking the better available rule in each even dimension gives the 42 finite entries of Table A. The auxiliary FCC calculation has three real dimensions. The lattice benchmarks themselves are unchanged, in particular $B_{24}=21.3698738896\ldots$ and $B_8=8.9695073942\ldots$. The five higher-dimensional lattices are $D_4,E_8,K_{12},BW_{16},\Lambda_{24}$ with respective reciprocal packing densities
$$
 \pi^2/16,\quad \pi^4/384,\quad \pi^6/(720\cdot27),\quad
 \pi^8/(40320\cdot16),\quad \pi^{12}/12!.
$$

**Regional loss coefficients.** Let $p$ be the local classical SNR and $B_d=2\sqrt2(d!\Delta)^{1/d}$ for any reciprocal lattice of packing density $\Delta$. For fixed $k\ge2$, $d=2k$, Appendix B proves
$$
 \limsup_{p\to\infty}p^{1/3}\left(1-\sqrt p R_k^{\rm class}(p)/B_d\right)\le H_d.
$$
The same bound holds with $p=X$ and $R_k^{\rm bos}$ by (5). This yields a relative loss of order $O_k(P^{-1/3})$ against $\xi B_d$ on the $\sqrt P$ quantum scale at fixed $b$, with $\xi=\sqrt{(b+1/2)/(b+1)}$. More precisely the limsup after multiplication by $P^{1/3}$ on this latter scale is at most $\xi^{2/3} H_d$, since $\sqrt{P/X}=\xi+O(P^{-1})$. The following upper endpoints for $H_d$ are for the regional estimate (HD11).

| $k$ | 2 | 4 | 6 | 8 | 12 |
|---:|---:|---:|---:|---:|---:|
| $d$ | 4 | 8 | 12 | 16 | 24 |
| $H_d$ upper | 1.964000 | 2.377704 | 2.655975 | 2.878898 | 3.237319 |

The count uses a cubic perturbation on the interior of each cube and a separate phase on its faces. With $K=\sqrt{1+2p}$ and local side $\theta K^{-1/3}$ the excess volume has integrand $K^{-2/3}(A\theta^2+B/\theta)$ to leading order, with $A,B$ defined in Appendix B §3. Choosing the width separately in each region gives the integral of $A^{1/3}B^{2/3}$ in (HD10). Jensen gives (HD11), which the replay bounds by cubing. These are one-sided errors relative to a lattice. They give bounds relative to the exact limiting coefficient when the lattice is sharp.

**Logarithmic loss.** Write $c_*=\sqrt{8\pi/\sqrt3}$ and $a_*=c_*/(2\sqrt2\,\pi)=0.42869137905\ldots$. Overlapping changes of angular order give the classical Pearson bound in Appendix A. Applying (5) at $X$ gives
$$
 \liminf_{S\to\infty}\frac{\sqrt X}{\log X}
  [\sqrt X R_1^{\rm bos}-c_*]\ge -a_* . \tag{8}
$$
Here and in the conversions below $b$ is fixed. In fact Appendix A §5 gives the constructive lower bound $c_*-a_*\log X/\sqrt X-O(1/\sqrt X)$ for $\sqrt X R_1^{\rm bos}$. If $\xi=\sqrt{(b+1/2)/(b+1)}$, then $\sqrt{P/X}=\xi+O(P^{-1})$ and $X\sim P/\xi^2$. Consequently the bound for
$\frac{\sqrt P}{\log P}[\sqrt P R_1^{\rm bos}-\xi c_*]$
is $-\xi^2 a_*$ in liminf. For heterodyne replace $X$ by $P$ in (8) with no extra factor. This log term quantifies the performance guarantee of the construction. The second term of the optimum remains open.

## 4. The geometric converse and high-power theorem

Use cycles for frequency. Let $\omega_d$ be unit-ball volume. For a stationary locally finite positive atomic random measure $\Xi$ with mean Lebesgue measure, finite local second mass moments and finite positive intensity $\rho_s$ of **distinct** sites, let $R$ be a radius on whose open ball, including zero, the centered diffraction vanishes. Equivalently all Schwartz tests of Fourier support compactly in that ball integrate almost surely as against Lebesgue measure. Indeed the variance is the integral of the squared Fourier modulus against the nonnegative covariance spectrum, by the Fourier representation of the translation invariant second moment. Define
$$
 W_d=\sup\frac{\omega_d(R/2)^d}{\rho_s},\qquad
 c_d=2\sqrt2(d!W_d)^{1/d}.
$$
For an open origin-centered ellipsoid $K$ replace the numerator by $|K|/2^d$. Under $x\mapsto Mx$ multiply masses by $|\det M|$. The frequency body becomes $M^{-t}K$, while intensity and volume are both divided by $|\det M|$. Thus every ellipsoid gives the same supremum. Random translation of a lattice carrying its cell volume as mass gives the reciprocal packing density by Poisson summation.

Write $\Delta_{\rm LP,d}$ for the infimum of $\omega_d(r_0/2)^d f(0)/\widehat f(0)$ over radial Schwartz tests with $\widehat f\ge0$, $f\le0$ outside radius $r_0$ including the boundary and positive values at zero on both sides. Then $W_d\le\Delta_{\rm LP,d}$. Indeed the autocorrelation $\gamma$ counts mass-weighted displacements per unit volume, $\gamma\{0\}\ge1/\rho_s$ by Cauchy–Schwarz on site marks, and $\widehat\gamma=\delta_0+\Sigma$ with $\Sigma$ supported outside the open gap. Pair the scaled function $f(r_0\,\cdot/R)$ with $\widehat\gamma$. Its integral is at most $f(0)$ and at least $(R/r_0)^d\widehat f(0)/\rho_s$ by positivity of its transform. The second moment identities follow by expanding expectations of products of convolutions and using stationarity. No process maximizing the score is required.

The same infimum results if one also allows continuous integrable tests with integrable transform and the same signs. Convolve such a test with the autocorrelation of a nonnegative smooth bump of integral one supported in a ball of radius $\epsilon/2$. The sign radius increases by at most $\epsilon$ and the transform stays nonnegative. Multiplication by $e^{-\epsilon |x|^2}$ preserves the spatial sign, preserves Fourier positivity by convolution, and gives a Schwartz test because all derivatives of the convolution are bounded. The two origin values converge by continuity and $L^1$ approximation. Thus either test convention can be used in the sharp rows.

### Classical theorem with unequal quadrature powers

Let $p_1,\ldots,p_d>0$ denote SNRs of a real unit-noise channel, target covariance $\operatorname{diag}(1+p_j)$. Write
$\bar L=(\prod L(p_j))^{1/d}$ and $\bar p=(\prod p_j)^{1/d}$.
For fixed powers the free KL and Pearson exponents obey
$$
 R^+\le 2(d!W_d)^{1/d}\bar L. \tag{9}
$$
For $\min p_j\to\infty$, bounded ratios, and $n/\sqrt{\bar p}\to\infty$, the optimal free Pearson error and its exact-coordinate-power version both have
$$
 -\log H_m=(c_d+o(1))\,n/\sqrt{\bar p}. \tag{10}
$$
Here $d$ is fixed. We give details so that neither the finite converse nor the anisotropic use of this assertion depends on a claim about the existence of a stationary optimizer.

**Counting argument.** Suppose a sequence of raw Pearson errors is at most $e^{-E}$ with $E\to\infty$. Put $N_*=E/(2\bar L)$ and $a_j=L(p_j)/\bar L$. The weights have product one and stay in a compact positive interval. Pass to a subsequence on which they tend to $a_j^0$. In (6) restrict both indices to $\sum a_j\alpha_j\le cN_*$ with fixed $c<1$. For the discrepancy matrix $A$ this gives
$$
 N_*^{-d}\|A\|_{\rm HS}^2\le
 \frac{e^{-(1-c)E}}{N_*^d\prod_j(1-e^{-2L(p_j)})}=o(1),\qquad
 N_*^{-d}\operatorname{Tr}|A|=o(1).
$$
The denominator is bounded below by a positive constant times $E^d$ and the rank is $O(N_*^d)$. This argument permits arbitrary relative growth of the power and accuracy parameters under the stated limits.

In Lebesgue space the basis is $\psi_\alpha=\sqrt{\varphi_1}h_\alpha$ and the sample masses are $b_i=v_i/\varphi_1(y_i)$. By the Hermite equation the operator $\mathcal H=\sum a_j(-\partial_j^2+y_j^2/4)$ has eigenvalues $\sum a_j(\alpha_j+1/2)$. Fix a closed cube $\Omega$ strictly inside $\sum a_j^0 x_j^2/4<1$ and a frequency ellipsoid
$K=\{\xi:\sum a_j^0\xi_j^2<r^2\}$ such that
$$
 4\pi^2r^2+\sup_{x\in \Omega}\sum a_j^0 x_j^2/4<b_1<b_2<c<1.
$$
Take smooth $0\le\zeta\le1$ equal to one below $b_1$ and zero above $b_2$, and $S_*=\zeta(\mathcal H/N_*)$. With $N_*$ abbreviated by $N'$ set
$$
 \mathcal L_xF(y)=(N')^{d/4}F(\sqrt{N'}\,y-N'x),\quad
 F_x=\mathcal L_x^{-1}S_*\mathcal L_xF,\quad
 \mu_x=(N')^{d/2}\sum_i b_i\delta_{\sqrt{N'}y_i-N'x}.
$$
For Schwartz $F$ supported in Fourier space inside $K$, $F_x\to F$ in $L^2$ and locally uniformly, uniformly on $\Omega$. The conjugated operator is $\sum a_j[-\partial_{z_j}^2+(x_j+z_j/N')^2/4]$. On $F$ every fixed power converges in $L^2$ uniformly to the corresponding power at the limiting constant potential by polynomial expansion. The spectral theorem bounds the discarded norm in limsup by $(a_{\rm loc}/b_1)^l\|F\|_2$ for every $l$, with $a_{\rm loc}$ the left side of the preceding strict inequality. Derivatives of order $j$ on the filtered space have operator norm $O_j((N')^{j/2})$ by the Hermite raising and lowering formulas, whose coefficients are bounded by the square root of degree plus one. Rescaling then Sobolev interpolation and embedding give local uniform convergence.

Let $x$ be uniform on $\Omega$. For every bounded operator $M$ independent of $x$ and every $h$,
$$
 \int_{\mathbb R^d}|\langle h,M\mathcal L_x F\rangle|^2dx
 \le (N')^{-d}\|h\|_2^2\|M\|^2\|F\|_1^2
$$
by Young's convolution inequality after scaling. Summing over eigenvectors of $A$ with the absolute eigenvalues and $M=S_*$ gives $\mathbb E|\mu_x(|F_x|^2)-\|F\|_2^2|=o(1)$. Also
$$
 (\sqrt{N'}\,y_j-N'x_j)S_*\mathcal L_xF
 =S_*\mathcal L_x(z_jF)+\sqrt{N'}[y_j,S_*]\mathcal L_xF .
$$
The second operator including $\sqrt{N'}$ has uniformly bounded norm, because cutoff differences are $O(1/N')$ and the ladder coefficients are $O(\sqrt{N'})$. Both outputs lie in the restricted degree space eventually. The same averaged inequality gives $\mathbb E\mu_x(|z|^2|F_x|^2)=O_F(1)$.

Take a subsequence achieving finite liminf of $m/(N')^d$, as otherwise the count is automatic. Along a further subsequence let $(N')^{-d}\sum\delta_{y_i/\sqrt{N'}}$ converge vaguely to $\mu_{\rm sites}$, using only occupied sites. Choose $\mu_{\rm sites}(\partial \Omega)=0$. The unweighted local counts against each nonnegative continuous compactly supported $\phi$ have expectations tending to $\mu_{\rm sites}(\Omega)\int\phi/|\Omega|$, by integrating $\phi(z)$ times the scaled count on $\Omega+z/N'$. Expected local mass is bounded on every compact by applying the sampled norm test to a narrow-band function bounded away from zero there. Markov on a compact exhaustion gives joint vague tightness of counts and masses. Pass to an almost surely convergent coupling using the representation theorem for weak convergence on Polish spaces. The count limit remains integer valued by testing continuity balls. A compact set away from its support has zero count eventually, by a surrounding cutoff with integral less than one. Thus the mass limit is supported on the count limit. It is stationary since a fixed translation changes the distribution of the random center by $o(1)$ in total variation. Fatou bounds its distinct intensity by $\mu_{\rm sites}(\Omega)/|\Omega|$.

Cut off each sampled norm continuously on a ball of radius $M$ and use the sample moment bound to lose $O_F(M^{-2})$ in expected absolute error. Local uniform convergence and Fatou give the same bound in the limit, then send $M$ to infinity. Intersect the resulting events on a countable dense family of tests, closed under rational complex linear combinations. The limit samples the band isometrically. Include translates by rational vectors of a test nonzero near zero to bound local mass uniformly. Continuity now extends the identity to all these Schwartz tests, giving local second moments. Polarization gives exact integration of products $F\overline G$. These imply exact integration for every smooth Fourier test compactly supported in $2K$. In fact near any frequency $\xi$ there, two bumps about $\pm\xi/2$ in $K$ have a convolution after reflection nonzero near $\xi$. Common spatial translations of the two functions show that the Fourier distribution of the discrepancy times that convolution is zero. Cover the support by finitely many such neighborhoods. The mean intensity is one by stationarity and any nonzero norm test. The ellipsoid definition therefore gives $\mu_{\rm sites}(\Omega)/|\Omega|\ge\omega_d r^d/W_d$.

Refine cubes avoiding charged faces, take $r$ to the allowed supremum, and exhaust the spatial ellipsoid. Since $\prod a_j^0=1$, changing variables by the diagonal square roots preserves volume, giving
$$
 \liminf\frac m{(N')^d}\ge
 \frac{\omega_d}{(2\pi)^d W_d}\int_{|x|<2}(1-|x|^2/4)^{d/2}dx
 =\frac1{d!\,W_d}.
$$
The integral follows by sections of the $2d$-ball. This proves the Pearson upper exponent in (9) and the converse in (10) since $L(p)\sim\sqrt{2/p}$.

**Fixed-power transfer from KL.** It suffices to consider $D_{\rm KL}=e^{-H}$ with $H\gtrsim m^{1/d}$, hence polynomially many sites in $H$. Standardize the reference to $\varphi_1=g$. The conditional covariance is now a fixed $0<A<I$. For $H>(d/2)\log(2\pi)$, as holds eventually, write $g(R)=e^{-H}$ as shorthand for the value on the sphere of radius $R=\sqrt{2H-d\log(2\pi)}$. Put $E_0=\{f>2g\}$. Since $u\log u-u+1\ge(\log2-1/2)u$ on $u\ge2$, $f(E_0)=O(e^{-H})$. On $|y|\le R$ integrate over a ball of radius $(1+R)^{-1}$ around $y$. The density $g$ varies by a bounded factor, and the symmetric average of $f(y\pm z)$ is at least $f(y)e^{-z^tA^{-1}z/2}$ by the Gaussian formula. Thus $f/g\le\operatorname{poly}(H)$. Using $(u-1)^2\le2\max(1,u)(u\log u-u+1)$ bounds the interior Pearson cost by $\operatorname{poly}(H)e^{-H}$.

Each term of $f/\sqrt g$ is a positive Gaussian profile with precision $A^{-1}-I/2>0$. Remove terms whose maxima are outside the ball. Their individual interior maxima occur on the boundary, so each is at most $\operatorname{poly}(H)e^{-H/2}$ there and throughout the ball. The interior squared cost of removal is of the required order. For any retained term with center $z$ inside, and exterior point $y$, use the segment from $z$ to $y$, crossing the sphere at $w$. The difference of squared distances in the precision metric is at least $\lambda_{\min}(A^{-1}-I/2)(|y|-R)^2$ by collinearity. Thus exterior integration, including the Gaussian tail, also costs at most $\operatorname{poly}(H)e^{-H}$. Normalization gives Pearson exponent at least $H-O(\log H)$ on no more sites. Taking approximants proves (9) for free KL. This proof handles unequal powers without assuming radial monotonicity along a ray from the origin for anisotropic profiles.

**Existence for the matching joint exponent.** This part of the proof uses the stationary sampling method of Paper B. It is separate from the explicit fixed-power lattice and angular rules. Fix any admissible law of positive score $W$ and gap $R$. Target error $e^{-E+o(E)}$ with $E=(1-\epsilon)2\sqrt2(d!W)^{1/d}n/\sqrt{\bar p}$, $0<\epsilon<1$. Let $D_p=\operatorname{diag}(p_j)$, $p_{\min}=\min p_j$, $\theta=p_{\min}^{1/8}$, $K=\lfloor\min(\theta,\sqrt E)\rfloor$. Under the ideal Gaussian law take independent standard normal $Z,Z'$ and set
$$
 X_0\sim N(0,D_p),\qquad Y=X_0+Z,\qquad U_{\rm aux}=X_0+\theta Z'.
$$
Divide $U_{\rm aux}$-space into shells $A_i$ according as $| (D_p+\theta^2 I)^{-1/2}U_{\rm aux}|^2/(2E)$ lies between $(i-1)/K$ and $i/K$, for $1\le i\le K$. Use their conditional probabilities $\chi_i(x)=\Pr(U_{\rm aux}\in A_i\mid X_0=x)$ as smooth windows, and keep sites only within $\theta\sqrt{2E}$ of the shell. The conditional covariance of $X_0$ given $(Y,U_{\rm aux})$ has lower bound $s^2 I$ with $s^2=(1+p_{\min}^{-1}+\theta^{-2})^{-1}$. For shell $i$ use the scaled law $\Xi_i=h_i^d(h_i I)_*\Xi$ with
$$
 4\pi^2 s^2 (R/h_i)^2=E_i=(1-(i-1)/K)E .
$$
Weight each retained atom by the prior density times its window. No independence of the shell samples is needed.

For an untruncated shell the output divided by its reference, minus its ideal contribution, is integration against $\Xi_i-dx$ of the joint conditional density in $x$ with $U_{\rm aux}\in A_i$ given $Y=y$. By conditioning on $U_{\rm aux}$ its Fourier modulus is at most $e^{-2\pi^2 s^2|\xi|^2}\Pr(U_{\rm aux}\in A_i\mid Y=y)$. Its expected squared discrepancy is at most
$C_\Xi e^{-E_i}\Pr(U_{\rm aux}\in A_i\mid Y=y)^2$.
Indeed the spectral integral is over $|\zeta|\ge R$, and $E_i\ge1$ eventually, so one may factor $e^{1-E_i}$ times the finite Gaussian spectral moment $\int e^{-|\zeta|^2/R^2}\,d\Sigma$ (variance of a Gaussian test). Integrate over $Y$, use $u^2\le u$ on probabilities and the fixed-dimensional Gaussian radial tail to obtain $\operatorname{poly}(E)e^{-E}$. The omitted continuous part beyond the last shell has the same bound. Outside the retained region each window is bounded by $\operatorname{poly}(E)e^{-E}$ from the $Z'$ tail. The unwindowed conditional density given $Y$ integrated against $\Xi_i$ has uniformly bounded second moment by the same spectral argument, since its covariance dominates $s^2I$. The squared truncation error is thus negligible. Summing by Cauchy–Schwarz costs only a polynomial in $E$.

The expected site count is at most the sum of $\rho_s h_i^{-d}$ times the enlarged shell volumes. In standardized $U_{\rm aux}$-space divided by $\sqrt{2E}$, the buffer adds at most $\theta/\sqrt{p_{\min}}$ to each radial endpoint. Its aggregate volume error is $O_d(K\theta/\sqrt{p_{\min}})=o(1)$. The determinant contributes $(1+o(1))\bar p^{d/2}$ and $s\to1$. The remaining normalized sum tends to
$\int_0^1(1-t)^{d/2}d(t^{d/2})=\Gamma(1+d/2)^2/d!$.
Consequently
$$
 \mathbb E[\#\text{ sites}]\le
 (1+o(1))\frac{1}{W d!}
 \left(\frac{E\sqrt{\bar p}}{2\sqrt2}\right)^d .
$$
There is fixed fractional slack below $m$. Markov applied to the count and to the raw squared error gives a common realization with at most $m$ sites and at most a fixed multiple of the expected error. Normalize and correct power, then send $\epsilon$ to zero and take the supremum over $W$. This proves (10) including its order of quantifiers. At fixed powers taking $m$ sufficiently large along any prescribed diverging sequence of powers transfers the joint result to the high-power limits of the fixed-power liminf and limsup. No assertion uniform in growing dimension is being made.

## 4a. Thermal pruning at fixed power

The distinction between the two noises in (3) and (5) matters here. At finite power we can prune at the **measured** noise without losing an exponential factor. We can also repair the quantum energy at the level of relative entropy. A further comparison at the smaller quadratic noise will be useful in Q3.

**Theorem Q1 (thermal pruning and energy repair).** Fix $k\ge1$, $S>0$, $b\ge0$. Letters at the output are displacements of $\tau_b^{\otimes k}$, including pure coherent states when $b=0$. For this statement the channel is specified entirely at the output. Take any probability law on at most $m$ centers, even without a power bound. Suppose
$$
 D(\rho\Vert\sigma)\le \epsilon=e^{-H},\qquad H\ge1.
$$

1. There is a positive classical rule on a subset of these centers at SNR $P$, with total power **exactly** $2kP$ in unit-noise coordinates, of Pearson error at most $C(H)e^{-H}$. The function $C$ is given below and grows at most polynomially in $H$ at fixed $P,k$. This conclusion requires only measured KL at most $\epsilon$.
2. On the original centers there is a probability reweighting with received signal power **exactly** $kS$ and quantum relative entropy at most $C_q(H)e^{-H}$, where $C_q(H)=O_{S,b,k}(1+H)$ is explicit below. Each conclusion applies once its stated small-error tests hold. The two rules can differ.
3. Consequently free quantum relative entropy, its constrained and exact-power versions, and the coherent Holevo gap have the same liminf exponents and the same limsup exponents, separately. The analogous assertion holds for classical KL, Pearson error and capacity gap at $P$. Writing $R_k^{\rm class}=R_k^{\rm het}$, for either choice of limit,
$$
 R_k^{\rm class}(X)\ \le\ R_k^{\rm bos}(S,b)
 \ \le\ R_k^{\rm class}(P)
 \ \le\ \frac{c_{2k}}{\sqrt2} L(P).
 \tag{Q1}
$$
Here the index on the classical exponent counts complex modes. The result also holds for a common isotropic displaced thermal input of fixed occupation $u$ after replacing $b$ by $b+\eta u$ and $S$ by $S-\eta u>0$, **relative to that family's own benchmark**. Those substitutions keep $B$ unchanged. Relative to the original capacity there is an additional penalty $k[g(b+\eta u)-g(b)]$.

### The measured rule

Standardize the real observation to target density $g_0(y)=c_0 e^{-|y|^2/2}$, $c_0=(2\pi)^{-k}$, in $d=2k$ dimensions. Conditional means are $\xi=z(\beta)/\sqrt{B+1}$ and conditional covariance is $aI$, $a=(1+P)^{-1}$. Write $f$ for the mixture. Define
$$
 R=\sqrt{2H},\quad r=\min\{\sqrt a,(1+R)^{-1}\},\quad d_1=\log2-1/2,\quad
 K=e^{1/2}\left(2e+\frac{1}{d_1c_0\omega_d r^d}\right).
$$
On the closed ball of radius $R$ we have $f/g_0\le K$. Indeed the mass under $f$ of $\{f>2g_0\}$ is at most $\epsilon/d_1$ by the scalar KL integrand. Average over the radius-$r$ ball at $y$. The reference is at most $e g_0(y)$ there. The average of $f$ is at least $e^{-1/2} f(y)$ by pairing opposite offsets in each Gaussian. Use $g_0(y)\ge c_0\epsilon$. Thus the interior squared error is at most $2K\epsilon$ by the scalar inequality in §4.

In $f/\sqrt{g_0}$ each summand is a positive constant times $\exp(-\kappa|y-z|^2/2)$ with
$$
 \kappa=1/a-1/2,\qquad z=\xi/(1-a/2).
$$
Delete exactly the summands with $|z|>R$ and denote the remaining unnormalized density by $f_0$. We bound the cost independently of the number of sites. Put
$$
 u=\kappa^{-1/2},\qquad
 J=e^2 K(1+2R/u)^d+a^{-k}.
$$
For $R<|z|\le4R$, use a maximal $u$-separated set on the sphere $|w|=R$. Its size is at most $(1+2R/u)^d$ by volume, and it covers the sphere within distance $u$. Assign the peak to a point $w$ within $u$ of $w_0=Rz/|z|$. Since
$$
 |z-w|^2=(|z|-R)^2+(|z|/R)|w-w_0|^2,
$$
the maximum of the profile inside is at most $e^2$ times its value at $w$. Sum first at each assigned point using the boundary ratio. For $|z|>4R$ we have $|\xi|>2R$. On the ball the corresponding unit-mass density divided by $\sqrt{g_0}$ is at most $\sqrt{c_0}a^{-k}e^{-R^2/(2a)+R^2/4}$. Summing with the original probabilities gives
$$
 0\le (f-f_0)/\sqrt{g_0}\le J\sqrt{c_0\epsilon}.
$$
Outside the ball write $y=(1+s/R)w$, $s>0$, $|w|=R$. Every retained squared distance increases from $w$ to $y$ by at least $s^2$. Hence $f_0/\sqrt{g_0}\le K\sqrt{c_0\epsilon}e^{-\kappa s^2/2}$. Since $\kappa\ge1/2$, polar integration gives
$$
 \begin{aligned}
 T_R&=2^{d-1}\big(R^{d-1}\sqrt{\pi/2}+2^{k-1}(k-1)!\big),\\
 M_H&=4K+2c_0\omega_d R^d J^2+2c_0 d\omega_d(K^2+1)T_R,\\
 \int (f_0-g_0)^2/g_0&\le M_H\epsilon .
 \end{aligned} \tag{Q1a}
$$
Here $T_R$ bounds $\int_0^\infty(R+s)^{d-1}e^{-s^2/2}\,ds$. We used the squared triangle inequality inside and outside. In particular the bound permits arbitrarily many very small masses.

### An explicit power adjustment

For normalized weights put $U=|\xi|^2/(1-a)$, $c=(1-a)/4$, $J_0=e^{-cU/2}$. Exact power means $\mathbb E U=d$. For $j=1,2$ the conditional mean of the bounded test
$$
 (1-ja/4)^{-k}\exp[-j|y|^2/(8(1-ja/4))]
$$
is $J_0^j$. This follows by a Gaussian integral. For the target the two means are $(1+jc)^{-k}$, with variance difference
$V_0=(1+2c)^{-k}-(1+c)^{-2k}>0$.
If the output $L^1$ distance is at most $v_0$ and $3\cdot2^k v_0\le V_0/2$, the variance of $J_0$ is at least $V_0/2$. Two independent copies and the Lipschitz constant $c/2$ give $-\operatorname{Cov}(U,J_0)\ge V_0/c$. Multiply probabilities by
$$
 1+\theta(J_0-\mathbb E J_0),\qquad
 \theta=(d-\mathbb E U)/\operatorname{Cov}(U,J_0).
$$
This preserves mass and gives exact power whenever $|\theta|<1$.

For (Q1a) put $v_0=4\sqrt{M_H\epsilon}$ and $A_0=\sqrt{2d}/(4V_0)$. Require $v_0\le1$, the variance test above and $A_0 v_0\le1/2$. Normalization gives Pearson **norm** at most $v_0$ by §3. Testing $|y|^2-d$ gives $|\mathbb E U-d|\le\sqrt{2d}v_0/(1-a)$ and $|\theta|\le A_0v_0$. The output perturbation is pointwise bounded by $A_0v_0$ times the normalized output, whose weighted norm is at most $1+v_0$. Thus one may take
$$
 C(H)=16(1+2A_0)^2 M_H .
$$
Here and below every smallness condition holds eventually at fixed parameters.

### A quantum entropy estimate

We give explicit constants because a small change in trace norm alone would lose an exponential factor. Write $h(\rho,\sigma)=\|\sqrt\rho-\sqrt\sigma\|_{\rm HS}$. Two elementary facts will also be used in Q2.

* If $AA^*=\rho$ and $DD^*=\rho'$ are Hilbert–Schmidt factorizations on a common source space, then $h(\rho,\rho')^2\le2\|A-D\|_{\rm HS}^2$. Apply the absolute value map to the self-adjoint block matrices with off-diagonal entries $A,A^*$ and $D,D^*$. This map contracts Hilbert–Schmidt distance by expanding in the two eigenbases and using $||x|-|y||\le |x-y|$. The desired square roots form one diagonal block. Equivalently the columns can encode purifications, including a classical label and any discarded environment.
* Let $c_\sigma=k\log(1+B)$, $L_0=\max(1,4H/t)$, $P_>=\mathbf1_{\{N>L_0\}}$ and
$$
 T_0=\frac2t\left[1+\left(\frac{1-e^{-t}}{1-e^{-t/4}}\right)^k\right].
$$
If $D(\rho\Vert\sigma)\le\epsilon$, then $\operatorname{Tr}\rho N P_>\le T_0\epsilon$. Indeed measure $N$ and test the classical entropy inequality with $(t/2)NP_>$, first clipped. The log moment under $\sigma$ is at most $e^{-tL_0/4}\operatorname{Tr}\sigma e^{3tN/4}$ by $\log(1+x)\le x$. The same tail bound holds for $\sigma$.

For any state $\rho'$ satisfying
$h(\rho',\sigma)^2\le M\epsilon$ and $\operatorname{Tr}\rho' N P_>\le T'\epsilon$ we have
$$
 D(\rho'\Vert\sigma)
 \le \mathcal B_H(M,T')\epsilon,\quad
 \mathcal B_H(M,T')=(2+c_\sigma+tL_0)M+(c_\sigma+t)T'+T_0.
 \tag{Q1b}
$$
To prove this, use complete eigenbases of $\rho'$ and $\sigma$ with eigenvalues $r_l,s_i$, including zero eigenvalues of $\rho'$. Under the squared overlaps the divergence sums $s_i F(r_l/s_i)$, where $F(x)=x\log x-x+1$. For $|i|\le L_0$ use
$$
 F(x)\le(2+\log_+ x)(\sqrt x-1)^2,
$$
which follows by integrating the second derivative of $F(v^2)$ from $v=1$ and taking the limit at zero. Now $\log_+(r_l/s_i)\le c_\sigma+tL_0$. Beyond the cutoff use $s_i F(r_l/s_i)\le r_l(c_\sigma+t|i|)+s_i$. This proves (Q1b) by the two tail estimates. The finite cross entropy justifies the expansion.

Apply the power adjustment to the original ensemble, now using $v_0=\sqrt{2\epsilon}$ by Pinsker and (3) for the divergence part alone. With $z=(1-a)(\mathbb E U/d-1)$, the output's mean square radius is $d(1+z)$. Gaussian entropy maximization gives $\epsilon\ge(d/2)(z-\log(1+z))$. Require $\epsilon<(d/2)(1-\log2)$, so $-1<z<1$ and $z-\log(1+z)\ge z^2/4$. The variance test gives $|\theta|\le 2A_0\sqrt\epsilon$. Require this upper bound at most $1/2$. The repaired quantum state satisfies $\rho'\le(3/2)\rho$. In the first fact above use the columns of the weighted square roots of each letter, and change only the square roots of the probabilities. The squared change of the factors is at most $\theta^2$. By (4) and the triangle inequality we can take
$$
 C_q(H)=\mathcal B_H\big((1+2\sqrt2 A_0)^2,3T_0/2\big).
$$
This proves part 2. Both repairs preserve the cardinality bound. Taking approximants within a factor two and using $\log(1+H)=o(H)$ proves the exponent assertions by (2)–(5), (9) and the constructions. For the classical equivalences the measured argument starts at arbitrary free KL and ends at exact-power Pearson. The comparison at $X$ uses the same equivalences at that power. The same arguments at the effective output occupation prove the assertion for a fixed thermal input. For a noiseless identity this family also pays its conditional entropy if the chosen input thermal occupation is positive.

**Scope.** The observed density in this proof is the Husimi density of the average output. It is a positive sum of at most $m$ translates of one Gaussian for the specified letters. A classical mixture *inside* a letter may introduce infinitely many centers. A general state can have a non-Gaussian Husimi density even for a single letter. Measurement monotonicity alone gives no $m$-site conclusion in either case. The quantum $Q$ in (5) is a weighted quadratic form, distinct from the Husimi density. In particular Q1 does not replace $P$ by $X$ on the right of (Q1).

### A quantitative reverse bound for the quantum quadratic form

There is also a finite-$S$ reduction at the noise $v$ of (5), with an explicit loss in log accuracy. It provides a direct converse from a lower bound on $Q-1$ for **exact-power** rules. Use $a_b=b+1/2$, $H'=vH/(2a_b)$ and $C=S+v$ of §2. Standardize $f_v,g_v$ in real canonical coordinates by dividing by $\sqrt C$, and call the resulting densities $f_*,g_0$. Now $a=v/C$. In radian Fourier coordinates,
$$
 |\widehat f_*-\widehat g_0|(\zeta)
 \le 2\min\{e^{-H/2}e^{(a_b-v)|\zeta|^2/(2C)},\ e^{-v|\zeta|^2/(2C)}\}.
$$
For the first term, the Weyl characteristic function at $\zeta/\sqrt C$ has the letter factor $e^{-a_b|\zeta|^2/(2C)}$. Multiplying its discrepancy by $e^{(a_b-v)|\zeta|^2/(2C)}$ gives the required Fourier discrepancy. The trace norm of $\rho-\sigma$ is at most $2h(\rho,\sigma)$ by factoring the square-root difference on both sides and using Hilbert–Schmidt Cauchy–Schwarz. For the second term bound the center characteristic functions by one. Split the Fourier inversion integral at $|\zeta|^2=CH/a_b$ and use the integer-shape Gaussian tail. Then
$$
 \|f_*-g_0\|_\infty\le c_0 D_H e^{-H'},\qquad
 D_H=\frac{2}{(2\pi)^d c_0}
 \left[\omega_d(CH/a_b)^k+(2\pi C/v)^k\sum_{j=0}^{k-1}(H')^j/j!\right].
$$
Keep $H$ as the original quantum log accuracy in $D_H$ and in the Fourier split. In the pruning and power adjustment use log accuracy $H'$, so $R=\sqrt{2H'}$, $\epsilon'=e^{-H'}$ replaces $\epsilon$, and $a=v/C$ replaces the measured variance. Run (Q1a) with these substitutions, $K=1+D_H$, and replace the term $4K$ in $M_{H'}$ by $2c_0\omega_d R^d D_H^2$. Indeed on this ball $g_0\ge c_0 e^{-H'}$, giving both the ratio bound and the required interior integral directly. All remaining terms and the power adjustment apply unchanged with the new $a$. By (5) the adjusted subensemble thus has
$$
 Q-1\le 16(1+2A_0)^2 M_{H'} e^{-H'}.
$$
This formula holds for $H'\ge1$ under the corresponding smallness tests. In particular $R_k^{\rm bos,+}\le (2a_b/v)R_k^{\rm class,+}(X)$. The same comparison holds for liminfs. The coefficient here is usually weaker than the measured bound. Its purpose is to give a direct finite-noise comparison at the quantum quadratic form. The two-tilt proof in §7 achieves asymptotically unit log-accuracy transfer in the joint limit.

## 5. Unconditional planar converse and mode separation

By Q1 and (9) the geometric coefficient gives
$$
 R_k^{\rm bos,+}\le 2((2k)!\,W_{2k})^{1/(2k)}L(P)
 =c_{2k} L(P)/\sqrt2 . \tag{11}
$$
In the plane one can dispense with any sharp packing theorem. We get
$$
 \boxed{\sqrt P R_1^{\rm bos,+}
 \le c_{\mathrm{LP},239}^{(2)}\frac{\sqrt P L(P)}{\sqrt2}
 <3.8092512274558294561503\frac{\sqrt P L(P)}{\sqrt2}
 <3.8092512274558294561503.} \tag{12}
$$
Here $\sqrt P L(P)/\sqrt2<1$ by the integral for $\operatorname{arsinh}$. For the Laguerre pair $A,B_0$ of Appendix A §8, the sign conditions give $W_2\le t_0 A(0)/(8B_0(0))$. Thus the bound is $\sqrt{2t_0 A(0)/B_0(0)}$ at the chosen degree. Its excess is below $7.282\cdot10^{-17}$. More precisely the excess over $c_*=\sqrt{8\pi/\sqrt3}$ is strictly between $7.2814908\cdot10^{-17}$ and $7.2814909\cdot10^{-17}$. The narrower bracket here is nested in the rounded excess bracket in Appendix A §8. The seven steps from degree 99 through degree 239, including both full-ray tests at each step, are in Appendix A. This proves an upper bound at $P$. The coefficient calculation alone would not justify substituting $X$ for $P$.

### Table C. Three externally sharp rows and 24 strict rows

The equality labels use sharp Fourier theorems. The triangular lattice gives $\pi/(2\sqrt3)$ from the cell of a triangular frequency lattice of area $\sqrt3/2$ at minimum distance one. The [sharp planar Fourier test](https://github.com/openai/math/tree/main/preprints/A-sharp-Fourier-certificate-for-planar-circle-packing-September-23-2026) supplies an admissible test with $r_0=1$, $\widehat f(0)=1$, $f(0)=2/\sqrt3$. The star on the A2 row indicates this separate external input. Without it the triangular lower bound and (12) remain. For the other two equalities combine the lattice lower bounds with [Viazovska's dimension-eight theorem](https://arxiv.org/abs/1603.04246) and [the dimension-24 theorem of Cohn, Kumar, Miller, Radchenko and Viazovska](https://arxiv.org/abs/1603.06518). The replay computes the normalizations, without re-proving these outside Fourier theorems.

At every other row the assertion is the direct comparison
$$
 W_D<U_D<L_D\le\Delta_{\rm LP,D},\qquad
 \frac{c_D}{2\sqrt2(D!\Delta_{\rm LP,D})^{1/D}}
 <(U_D/L_D)^{1/D}.
$$

Here $L_D$ is a density endpoint. The ratio compares the actual geometric coefficient to the value obtained by using ordinary linear programming (LP). The difference column subtracts the displayed rationals exactly. The last two columns round up. At $k=1$ the independent degree-239 bound already gives the displayed coefficient rounding. Equality still uses the separate sharp theorem.

**Sources and scope.** Label 187 refers to Paper B v3.9. That paper gives 17 direct strict comparisons, precisely $D=3,4,5,6,7$ and $43\le D\le54$. Eight are even. The B, 102 and 112 rows preserved by Paper F v4 give the other 16 strict even comparisons in the table. All strict rows rely on the corresponding Paper B compact spatial covers, including the all-mark and triangle tests. Appendix C details their hypotheses and proof method. Each has a separate ordinary LP measure. Section 9 distinguishes the replayed inequalities from the spatial inputs.

| k | D | basis | U or equality | LP lower | L minus U | c upper | ratio upper |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 2 | A2* | π/(2√3) | same | 0 | 3.8092512275 | 1 |
| 2 | 4 | 187 | 0.63901409178 | 0.64770484400 | 0.00869075222 | 5.5972591221 | 0.996628546672 |
| 3 | 6 | 187 | 0.41337513143 | 0.41767333300 | 0.00429820157 | 7.3084363204 | 0.998277462316 |
| 4 | 8 | E8 | π⁴/384 | same | 0 | 8.9695073943 | 1 |
| 5 | 10 | B | 0.14725136974 | 0.14794431376 | 0.00069294402 | 10.5761409749 | 0.999530628194 |
| 6 | 12 | B | 0.08329278083 | 0.08377103700 | 0.00047825617 | 12.1606564845 | 0.999522993262 |
| 7 | 14 | B | 0.04627000342 | 0.04636068613 | 0.00009068271 | 13.7298877042 | 0.999860156810 |
| 8 | 16 | B | 0.02518764276 | 0.02519272434 | 0.00000508158 | 15.2812168410 | 0.999987392044 |
| 9 | 18 | B | 0.01346465640 | 0.01348472181 | 0.00002006541 | 16.8167262405 | 0.999917274597 |
| 10 | 20 | B | 0.00711778577 | 0.00712682179 | 0.00000903602 | 18.3429199162 | 0.999936567333 |
| 11 | 22 | 102 | 0.00372496203 | 0.00372582405 | 0.00000086202 | 19.8606961957 | 0.999989482313 |
| 12 | 24 | Leech | π¹²/12! | same | 0 | 21.3698738897 | 1 |
| 13 | 26 | 102 | 0.00099095338 | 0.00099100366 | 0.00000005028 | 22.8718670826 | 0.999998048551 |
| 14 | 28 | 102 | 0.00050519976 | 0.00050523933 | 0.00000003957 | 24.3678135733 | 0.999997202776 |
| 15 | 30 | 112 | 0.0002558818808 | 0.0002558945305 | 0.0000000126497 | 25.8583998764 | 0.999998352186 |
| 16 | 32 | 112 | 0.0001288390875 | 0.0001288394145 | 0.0000000003270 | 27.3441450630 | 0.999999920687 |
| 17 | 34 | 112 | 0.0000645217203 | 0.0000645217486 | 0.0000000000283 | 28.8254754973 | 0.999999987100 |
| 18 | 36 | 112 | 0.0000321525402 | 0.0000321525832 | 0.0000000000430 | 30.3027822926 | 0.999999962851 |
| 19 | 38 | 112 | 0.0000159504100 | 0.0000159504133 | 0.0000000000033 | 31.7764456565 | 0.999999994556 |
| 20 | 40 | 112 | 0.0000078800510 | 0.0000078800520 | 0.0000000000010 | 33.2467613437 | 0.999999996828 |
| 21 | 42 | 112 | 0.0000038780846 | 0.0000038780847 | 0.0000000000001 | 34.7139800887 | 0.999999999387 |
| 22 | 44 | 187 | 0.000001901767865 | 0.000001901769978 | 0.000000000002113 | 36.1783335372 | 0.999999974749 |
| 23 | 46 | 187 | 0.000000929513887 | 0.000000929515006 | 0.000000000001119 | 37.6400244887 | 0.999999973830 |
| 24 | 48 | 187 | 0.000000452906358 | 0.000000452906672 | 0.000000000000314 | 39.0992357531 | 0.999999985557 |
| 25 | 50 | 187 | 0.000000220039198 | 0.000000220039266 | 0.000000000000068 | 40.5561286484 | 0.999999993820 |
| 26 | 52 | 187 | 0.000000106612314 | 0.000000106612336 | 0.000000000000022 | 42.0108482401 | 0.999999996032 |
| 27 | 54 | 187 | 0.000000051522850 | 0.000000051522851 | 0.000000000000001 | 43.4635258834 | 0.999999999641 |

In particular, for **real dimensions D = 46, 48, 50, 52, 54 (k = 23, 24, 25, 26, 27)**, the respective lower margins are $1119,314,68,22,1$ in units of $10^{-15}$. Here $L_D-U_D$ strictly bounds the density gap $\Delta_{\rm LP,D}-W_D$ from below. Taking $D$-th roots gives the different comparison in the ratio column. The $D=50$ upper endpoint improves by 64 units over Paper B v3.8. The bounds $W_4<0.63901409178$ and $W_6<0.41337513143$ retain the sharper earlier values.

The nine odd rows below include $W_3<0.75899727375$, improving the v4 endpoint by $0.00140352307$. In particular the three-dimensional gap exceeds $0.02074936425$. The rows at 49, 51 and 53 have no full-mode interpretation. They apply to real problems such as the active coordinates of §8.

| D | U | L | L minus U |
| ---: | ---: | ---: | ---: |
| 3 | 0.75899727375 | 0.77974663800 | 0.02074936425 |
| 5 | 0.51555751044 | 0.52497990000 | 0.00942238956 |
| 7 | 0.32410599272 | 0.32745541500 | 0.00334942228 |
| 43 | 0.000002716903404 | 0.000002716905694 | 0.000000000002290 |
| 45 | 0.000001330088916 | 0.000001330089378 | 0.000000000000462 |
| 47 | 0.000000649074934 | 0.000000649075685 | 0.000000000000751 |
| 49 | 0.000000315796275 | 0.000000315796376 | 0.000000000000101 |
| 51 | 0.000000153213575 | 0.000000153213618 | 0.000000000000043 |
| 53 | 0.000000074137664 | 0.000000074137670 | 0.000000000000006 |

**Classification through 54.** Combining Paper B's 17 rows with earlier comparisons gives equality exactly for $D\in\{1,2,8,24\}$ and strict separation in every other integer dimension from 1 to 54. Equality uses the one-dimensional argument in §8 and the three sharp inputs above. The earlier strict ranges are $9$–$23$ and $25$–$42$. The 17 odd dimensions within those two ranges are cited from Paper B's earlier classification, outside this replay. Thus the 33 individual strict computations here consist of 24 even and nine odd rows. No classification beyond 54 follows from this finite table.

### Table D. Effective separation

For each pair $(a,D_0)$ in Table D and each integer $k\ge k_0=\lceil D_0/2\rceil$,
$$
 W_{2k}\le e^{-2ak}\Delta_{\rm LP,2k},\qquad
 c_{2k}\le e^{-a}\,2\sqrt2((2k)!\Delta_{\rm LP,2k})^{1/(2k)}.
$$
Taking the root removes the factor $2k$ in the log ratio. These are sufficient cutoffs in the dimension of the geometric problem. The alphabet asymptotics keep $k$ fixed. The last column rounds $e^{-a}$ up.

| rate | D0 | first mode | last band | coefficient ratio upper |
| ---: | ---: | ---: | ---: | ---: |
| 1.09024e-11 | 116,547,866,105,175 | 58,273,933,052,588 | 11 | 0.999999999989098 |
| 1.090126e-11 | 99,054,085,741,227 | 49,527,042,870,614 | 14 | 0.999999999989099 |
| 1.088106e-11 | 79,649,796,401,632 | 39,824,898,200,816 | 17 | 0.999999999989119 |
| 1.08e-11 | 50,081,526,977,054 | 25,040,763,488,527 | 20 | 0.999999999989201 |
| 1.05e-11 | 22,610,669,664,440 | 11,305,334,832,220 | 23 | 0.999999999989501 |
| 1e-11 | 12,231,838,805,122 | 6,115,919,402,561 | 26 | 0.999999999990001 |
| 9.2268e-12 | 7,352,081,646,405 | 3,676,040,823,203 | 29 | 0.999999999990774 |
| 8.8560847e-12 | 6,116,157,312,582 | 3,058,078,656,291 | 39 | 0.999999999991144 |

**How to read the cutoffs.** The band number is the final index at the indicated rate, ordered from larger to smaller dimensions. Paper A v8, proved in Appendix D, uses its own $n=D$ and $m=D/2$. For a full bosonic problem this local $m$ equals $k$ and has no connection to alphabet size. In Appendix D the symbol $k$ itself is used locally for $\pi/2$ in the contour. At $D\ge4{,}950{,}000{,}000{,}000$ put $r_0=\sqrt D/\pi$ and $I_D=2^D\Delta_{\rm LP,D}/\omega_D$. The Mellin and Airy argument gives
$$
 \log(I_D/r_0^D)\ge 2.70\,(D/2)^{1/3}.
$$
This start applies to the LP lemma alone. The separation proof uses the gain in the physical atom bound. The 39 bands comprise $[N_1,\infty)$ starting at $N_1=1{,}234{,}500{,}690{,}934{,}142{,}505$, followed by $[N_i,N_{i-1}]$ for $2\le i\le39$. Both endpoints are tested on each finite band. Rates are nonincreasing down the list. Hence all larger dimensions satisfy each displayed target. No least possible start is claimed. For odd $D_0$ (rows 1, 2 and 7), the first admissible full dimension is $D_0+1$. The final even cutoff $6{,}116{,}157{,}312{,}582$ corresponds exactly to $3{,}058{,}078{,}656{,}291$ modes.

**Scope of the rate ceilings.** In Appendix D2 the target $\eta$ is the rate $a$ of Table D. The unbounded band needs $R_a\ge\eta$ and passes strictly. Negative $R_a$ may occur on finite bands. A separate bound concerns any finite degree of lip displacement with the specific price (D2, Part IV, (4)), including $(.11991-.04z_b)z_b^2$. Keep the same short-contour comparison, last wing cell, amplitude correction and infinite-band tests. The assumptions in the notation of D2 are
$$
 \begin{gathered}
 5.25\le s_1\le5.34,\quad A_s=x(s_1),\quad 0<\tau\le\nu_c,\quad
 0\le z_b\le.014,\quad \sum |d_j|\le.046,\quad
 |h|\le.030,\quad |v|\le.031,\quad |b_2|\le.02,\\
 b=\pi^2/48,\quad V/\sqrt\tau>2,\quad 0<j\le U_0<1.125,\quad
 \gamma\ge0,\quad M+N_3<1.76,\quad M>3N_3>0,\\
 F_2,F_4<0,\quad -F_2-F_4<.002,\quad R_a\ge\eta>0,\quad R_u\ge\eta.
 \end{gathered}
$$
Here $v$ on the first line is signed displacement on the lip. The short-cut variable later denoted $v$ is $V/\sqrt\tau$. Under these hypotheses $\eta<1.09631\cdot10^{-11}$, improving to $\eta<1.09594\cdot10^{-11}$ for $\gamma\ge.5$. The tabulated degree-63 constructions satisfy the latter restriction. These ceilings concern the specified sufficient tests only. They give no general upper limit on separation or capacity.

**Conditional transport in Appendix D4.** For the finite-site inequality with $2.4\le d\le2.586$ a sufficient upper bound on $\#\operatorname{supp}(Y\mid X,Z)$ is $K^{D/2}$ with $K=6.31749292896$, at **each** pair of positive probability. No additional restriction is placed on $V$. Separate radial polynomials give the following alternative sufficient integer counts.

| $D$ | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| count | 9 | 26 | 76 | 208 | 570 | 1,531 | 4,086 | 10,820 | 28,439 |

These conditional counts are independent of the channel alphabet size, the positive-rule transport in §3 and the unconditional separation in Table D.

## 6. Fixed squeezing, ellipsoidal distances and optimal modulation

Fix the same real $r\ge0$ and axes on every mode and letter, with words $D(\alpha)S(r)|0\rangle$ (tensor product over modes). Write $y=e^{2r}$, $h=\sinh^2r=(y+y^{-1}-2)/4$ and $a_b=b+1/2$. The photon operator is $(q^2+p^2-1)/2$. Its expectation from the variances $y/2,1/(2y)$ and the squared displacement is $|\alpha|^2+h$ per mode. Therefore $h\le N_s$ and the available **input** and **received** displacement powers per mode are
$$
 N_s-h,\qquad S-\eta h .
$$
Here $S_{\rm in}=N_s$, so the input remainder is $S_{\rm in}-\sinh^2r$ and the received remainder is $\eta(S_{\rm in}-\sinh^2r)$. The order of displacement and squeezing matters.

In each output mode set
$$
 V=\operatorname{diag}(\nu_+,\nu_-),\quad
 \nu_\pm=\eta e^{\pm2r}/2+(1-\eta)/2+b,\qquad
 \lambda=\sqrt{\nu_+\nu_-}.
$$
Direct multiplication yields
$$
 \tfrac12\operatorname{tr}V=a_b+\eta h,\quad
 \lambda^2=a_b^2+\eta(2a_b-\eta)h,\quad
 (\nu_+-\nu_-)^2=4\eta^2 h(1+h). \tag{13}
$$
A positive diagonal covariance $A=\operatorname{diag}(u,w)$ is reduced by
$$
 M_A=\operatorname{diag}((w/u)^{1/4},(u/w)^{1/4}),\qquad
 M_A A M_A^t=\sqrt{uw}\,I,\quad M_A^t J M_A=J ,
 \quad J=\begin{pmatrix}0&1\\-1&0\end{pmatrix}.
$$
The block direct sum has determinant one. The corresponding canonical unitary is the coordinate dilation on the position wave function (with the square-root Jacobian for normalization). Thus the output letters are unitarily equivalent to displaced thermal states of occupation $\lambda-1/2$, giving conditional entropy $kg(\lambda-1/2)$. This follows also from the centered characteristic function, $\exp(-t^tVt/2)$ for $\operatorname{Tr}R e^{i t\cdot(q,p)}$, which determines the state by Fourier inversion. The phase-space distance between centers $z,z'$ in this geometry is
$$
 |M_A(z-z')|^2=\sqrt{\det A}\,(z-z')^tA^{-1}(z-z').
$$
Use $A=V$ for the state covariance and $A=V+I/2$ for **ordinary heterodyne**. The latter adds the vacuum covariance, as follows by integrating the Wigner density against the coherent projector, or by multiplying the characteristic function by $e^{-|t|^2/4}$. A third metric $V-\delta I$ will appear in (16). They generally have different axes ratios. Unit-variance normalization by a further scalar is an SNR convention and is not symplectic in general.

For a transmitted center $\alpha$, use $z=\sqrt\eta\,z(\alpha)$ in the received frame. In frequency, a radius $R$ gap after $M_A$ corresponds to $\{\xi: |M_A^{-t}\xi|<R\}$ before the map. Its volume is $\omega_d R^d$. Thus in the received coordinates before whitening, at site intensity $\rho_s$, the exact distortion ceiling is
$$
 \frac{\omega_d R^d}{2^d\rho_s}\le W_d,\qquad
 R\le 2(\rho_s W_d/\omega_d)^{1/d}. \tag{14}
$$
Equivalently a prescribed ellipsoid needs at least its volume divided by $2^d W_d$ sites per unit volume. Back in the input quadratures $z(\alpha)$ the frequency body is the image of the round ball by $\sqrt\eta\,M_A^t$. Its volume and the site intensity are both multiplied by $\eta^k$, so their ratio is unchanged. At $\eta<1$ the attenuation changes the symplectic form. Equation (14) concerns stationary sampling and its local limits. It makes no minimum-spacing assertion about a finite alphabet. At fixed determinant any increase of one semiaxis requires a reciprocal decrease of its mate. No axis ratio alone can be bounded by $W_d$.

**What is invariant.** Without a power restriction the common unitary gives a bijection of alphabets and preserves Holevo information and divergences with the reference also transformed. It reduces the family to the isotropic one at noise $\lambda-1/2$, which equals $b$ only when $\eta(2a_b-\eta)h=0$. For fixed $m$ the unrestricted supremum of $\chi$ is $\log m$ by the entropy-of-mixing inequality and equiprobable centers separated to infinity (heterodyne error tends to zero). A round physical energy ball becomes an ellipsoid, so at fixed energy the bijection does not preserve the optimization.

For example, require the centers **after** $M_V$ to have mean zero and isotropic covariance $p'I$ in received quadratures. Then the consumed received displacement is $p'(\nu_++\nu_-)/(2\lambda)$ per mode. The largest $p'/\lambda$ relative to the unsqueezed $S/a_b$ is exactly
$$
 \frac{1-h/N_s}{1+\eta h/a_b}. \tag{15}
$$
This is strictly smaller than one for $h>0$, including in pure identity transmission. It is a geometric power factor for this restricted modulation. It is not a multiplicative formula for Holevo gaps.

### Exact continuous optimum and strict penalties

Let $C_r$ denote the supremum of $\chi$ over arbitrary displacement distributions at this fixed squeezing, including continuous distributions. Let
$$
 T=S+a_b,\quad z_0=(\nu_+-T)_+,\quad
 T_\pm=T\pm z_0,\quad T_*=\sqrt{T_+T_-},\quad
 M_\pm=T_\pm-\nu_\pm .
$$
Then
$$
 C_r=k[g(T_*-1/2)-g(\lambda-1/2)],\qquad
 C_Q-C_r=k\{g(B)-g(T_*-1/2)+g(\lambda-1/2)-g(b)\}.
$$
The optimal independent real Gaussian displacements have variances $M_\pm$ in each received pair. These are nonnegative and add to $2(S-\eta h)$. If $T\ge\nu_+$, equivalently $y\le1+2N_s$, both output variances are $T$. Otherwise put all displacement power in the smaller quadrature.

Here is a direct proof covering correlated, discrete and noncentered modulation. The stated Gaussian displacement gives the Gaussian reference $\sigma_*$ with covariance $\operatorname{diag}(T_+,T_-)$ per mode. Transform it symplectically to $T_* I$ as above. When $T_*>1/2$, put $t_*=\log[(T_*+1/2)/(T_*-1/2)]$, $\gamma_\pm=T_*/T_\pm$. The Gibbs calculation now gives exactly
$$
 C_r-\chi
 =D(\rho\Vert\sigma_*)+\frac{t_*}2
 \sum_{j,\pm}\gamma_\pm(M_\pm-\mathbb E z_{j,\pm}^2).
$$
The correction is nonnegative because the positive $M$ are all on coordinates having maximal $\gamma$, and the total second moment is at most $\sum M$. This proves optimality including arbitrary allocation over modes. If no power remains then all centers vanish, $C_r=0$ and there is no residual to estimate. It covers the possible pure reference degeneracy directly. Positive-power Gaussian modulation can be approximated with finite rules by the construction below.

In particular the optimizer of the **continuous** problem is uniquely $r=0$ among squeezing strengths for $0<\eta\le1$ with $\eta(2b+1-\eta)>0$. Any feasible fixed $r>0$ then pays at least $k[g(\lambda-1/2)-g(b)]>0$ at every $m$, independent of $S$. At large $S$ that floor is exactly the continuous penalty. For $\eta=1,b=0$ all $0\le r\le\tfrac12\log(1+2N_s)$ attain the continuous benchmark, while larger feasible $r$ pay the strict first term. Equality of covariances by itself never proves that a finite mixture has Gaussian entropy. In the full modulation range the exact loss to $C_Q$ is (2) with $e=k(S-\eta h)-\sum p_i|\beta_i|^2$ and the extra term $k[g(\lambda-1/2)-g(b)]$.

## 7. Quantum Pearson identity for anisotropic words and the high-power limit

Consider the full range $T\ge\nu_+$ first. Canonical real Gaussian densities are denoted by $\varphi_A$ for covariance $A$. Use repeated diagonal blocks when there is more than one mode. Set $U=V-\delta I$, with $C,\delta$ from §2. Then
$$
 \boxed{
 Q(\rho)-1=\chi^2\left(\sum_i p_i\varphi_U(\cdot-z_i)\ \Big\Vert\
                   \varphi_{CI}\right),\qquad z_i=z(\beta_i).} \tag{16}
$$
Indeed $\nu_-\ge1/(4\nu_+)\ge1/(4T)>\delta$ and $U\le CI$. The Gaussian densities in (16) need not be physical Wigner functions. Interpreting this operation as a measurement would give an invalid proof.

**Proof by an isometry.** Use the real Hilbert space $L^2(1/\varphi_{CI})$ of real densities and their linear combinations. The translates of $\varphi_{(1/2-\delta)I}$ span a dense subspace. If a function is orthogonal to these translates, multiplying it by the centered translate and dividing by $\varphi_{CI}$ gives an integrable function with all exponential moments by Cauchy–Schwarz, since $0<1/2-\delta<2C$. Its bilateral Laplace transform vanishes on the real axes and hence, by analytic continuation, its Fourier transform vanishes. This proves density. By the pair kernel in §2 with conditional noise zero and **reference occupation $B$**, the map from a translate to $\sigma^{-1/4}|z\rangle\langle z|\sigma^{-1/4}$ is isometric into self-adjoint Hilbert–Schmidt operators. Here $|z\rangle$ denotes the coherent state with canonical center $z$. Extend it by continuity, calling it $\mathcal T$.

Use the normalized Wigner transform, the inverse Fourier transform of $\operatorname{Tr}\rho e^{i t\cdot(q,p)}$ in radian variables. It is injective and continuous from Hilbert–Schmidt operators to $L^2$, by taking the Fourier transform in $s$ of the position kernel $\rho(x+s/2,x-s/2)$ with factor $(2\pi)^{-k}$ and applying Plancherel. The change of the two position variables has unit absolute Jacobian. For every $f$ in the Hilbert space,
$$
 \mathcal W(\sigma^{1/4}\mathcal T(f)\sigma^{1/4})=f*\varphi_{\delta I}.
$$
This holds on the dense span by the vacuum Wigner Gaussian. Both sides are continuous, the right side because $\|f\|_1\le\|f\|_{L^2(1/\varphi_{CI})}$ and convolution maps $L^1$ into $L^2$ here. Apply this to the finite Gaussian mixture in (16), which belongs to the space since $0<U<2CI$. Its smoothed density is exactly the output Wigner density. Injectivity and the strictly positive eigenvalues of $\sigma$ identify every matrix element of $\mathcal T(f)$ and give (16). In particular the proof does not require a positive coherent-state representation of a squeezed word.

For $T>\nu_+$ the active quantum and heterodyne SNRs are respectively
$$
 p_\pm^q=\frac{T-\nu_\pm}{\nu_\pm-\delta},\qquad
 p_\pm^h=\frac{T-\nu_\pm}{\nu_\pm+1/2}.
$$
Write $G_{m,r}=\inf(C_r-\chi)$ and let $R_{k,r}^{\pm}$ denote its two exponents on the scale $n$ (minus for liminf). From the tensor construction, (4), (16), the energy repair, and heterodyne data processing with (9),
$$
 2\sqrt{L(p_+^q)L(p_-^q)}
 \ \le\ R_{k,r}^-\le R_{k,r}^+
 \ \le\ \frac{c_d}{\sqrt2}\sqrt{L(p_+^h)L(p_-^h)}. \tag{17}
$$
In the upper bound we compare measured KL to the quantum divergence to $\sigma_*$, discarding the nonnegative correction. In the lower bound exact coordinate powers force zero correction. For $\epsilon=0,1/2,-\delta$ the product of the two SNRs with noise $\nu_\pm+\epsilon$ equals
$$
 \frac{S^2-\eta(2S+\eta)h}
 {(a_b+\epsilon)^2+\eta(2(a_b+\epsilon)-\eta)h}.
$$
This formula quantifies the change of phase-space volume and does not by itself decide a finite-alphabet optimization.

### Sharp leading coefficient at fixed squeezing

For every fixed $r,b,\eta,k$ with $S\to\infty$ and $n/\sqrt S\to\infty$,
$$
 \boxed{-\log G_{m,r}=(c_d+o(1))\,n\sqrt{\lambda/S}.} \tag{18}
$$
The same limit holds for the infimal relative entropy to the isotropic thermal reference with or without a displacement constraint in the full modulation regime. For fixed $r$ this regime holds eventually. The constructive direction follows from (10), since the geometric mean of the quantum SNRs is asymptotic to $S/\lambda$, together with (16) and exact powers. We prove the other direction to avoid inferring sharp quantum behavior just from heterodyne.

### Pruning with two number tilts

**Lemma.** At fixed $k$, suppose every letter $R_z$ is a phase-space displacement by $z$ of **one common centered Gaussian state**. Its covariance $V$ is diagonal in the canonical axes, with eigenvalues in a fixed compact subinterval of $(0,\infty)$ and product at least $1/4$ in each conjugate pair. The common state may vary within these bounds as $B\to\infty$. Let $\rho$ be any finite mixture, $\sigma=\tau_B^{\otimes k}$ and $t=\log(1+1/B)$. If $D(\rho\Vert\sigma)\le e^{-H}$ with $H\to\infty$, a renormalized subensemble $\tau$ on no more sites satisfies
$$
 \log(Q(\tau)-1)\le -H+O(H/\sqrt B+\sqrt H+\log(2+H)). \tag{19}
$$
The constants are uniform over the stated covariances and independent of the site count. Here $H$ is a positive accuracy parameter. We use $\log 0=-\infty$ for a vanishing quadratic error.

**Why the Gaussian assumption matters.** In one mode, admix to the vacuum a fraction $\epsilon_0>0$ of a number-diagonal state with masses proportional to $(j+1)^{-3}$. Displace the same resulting state to every coherent center. The mean occupation is finite, so second quadrature moments remain bounded. For any finite rule and $B>0$, finite cross entropy and convexity make the increase in the KL upper estimate arbitrarily small as $\epsilon_0\downarrow0$. For example, for original mixture $\rho$ and heavy mixture $\rho_{\rm tail}$, convexity gives a divergence at most $(1-\epsilon_0)D(\rho\Vert\sigma)+\epsilon_0D(\rho_{\rm tail}\Vert\sigma)$, and lower semicontinuity gives convergence. But every surviving mixture has infinite $Q$. Finite $Q$ would imply $\sum_j e^{uj}\tau_{jj}<\infty$ for $0<u<t/2$, by diagonal Cauchy–Schwarz with $\sum_j e^{2uj}s_j<\infty$. Angular integration in the heterodyne amplitude $\alpha$ gives the moment of $e^{c|\alpha|^2}$ for number state $j$ as $(1-c)^{-j-1}$ when $0<c<1$. Choosing $-\log(1-c)=u$ gives a finite moment under the supposed bound. The power-law component has infinite moment for every such $c$, even after displacement since $|\alpha+\beta|^2\ge|\alpha|^2/2-|\beta|^2$. This rules out a covariance-only version of the lemma.

**1. Deletion and local mass.** Write $f$ for the heterodyne density in canonical coordinates and $g=\varphi_{(B+1)I}$. On $E_0=\{f>2g\}$, the scalar integrand $s\log s-s+1$ at $s=f/g$ dominates $(\log 2-1/2)s$. Data processing gives $f(E_0)=O(e^{-H})$. Outside radius $R=\sqrt{2(B+1)H}$ the reference mass is $e^{-H}\sum_{j=0}^{k-1}H^j/j!$. The observation mass there is at most twice this plus $f(E_0)$. Delete centers outside that radius, each of which sends at least half its probability outside by symmetry across a supporting hyperplane through the center. Delete also centers whose closed unit ball lies entirely in $E_0$. Each such ball costs a uniformly positive conditional probability by compactness. The total removed mass is $\epsilon=O((1+H)^{k-1}e^{-H})$. Write $p'_z$ for the remaining weights divided by $1-\epsilon$.

In every occupied unit cube $C_0$ there is an observation $v$ outside $E_0$ at distance at most one from a surviving center. Every other center in this cube is within $1+\sqrt{2k}$ of $v$. Its conditional Gaussian density there is bounded below uniformly. Comparing with $2g(v)$ and allowing for renormalization proves
$$
 \sum_{z\in C_0}p'_z\le C_1(B+1)^{-k}\exp[-|v|^2/(2(B+1))].
$$

**2. A trace-class tilt and domination.** For a positive scalar $s$ near one define $A_s(R_z)=s^{N/2}R_z s^{N/2}$, first as a matrix on the finite number vectors. Let $J_s=I-(s-1)(V-I/2)$. The trace, normalized center and covariance are
$$
 d_s(z)=(\det J_s)^{-1/2}\exp[(s-1)z^tJ_s^{-1}z/2],\qquad
 z_s=\sqrt{s}J_s^{-1}z,\qquad
 V_s=(V+I/2)J_s^{-1}-I/2. \tag{20}
$$
Indeed $s^{N/2}$ applied to a coherent ket centered at $w$ gives the ket at $\sqrt s\,w$ times $e^{(s-1)|w|^2/4}$. With $H_V=V+I/2$, the resulting heterodyne density has precision $sH_V^{-1}-(s-1)I=H_V^{-1}J_s$ and linear term $\sqrt{s}H_V^{-1}z$. Completing the square gives (20), including the **positive** sign in the exponent for $s>1$. For rigorous existence, expand the positive letter spectrally. For a normalized eigenvector $u$, write $y\in\mathbb C^k$ in complex amplitude units, so that $|z(y)|^2=2|y|^2$ in real canonical units. The trace integrand for this component is
$$
 e^{(s-1)|y|^2}\,|\langle \sqrt{s} y \mid u \rangle|^2\,\frac{d^2 y}{\pi^k}.
$$
Here $d^2 y=\prod_{j=1}^k d^2 y_j$ denotes product area measure on $\mathbb C^k$, so the denominator is $\pi^k$. At fixed radii integrate over the angles to remove unequal occupation indices. The residual exponential is $e^{-|y|^2}$, whose radial integrals cancel the occupation factorials. Summing against the eigenvalues gives $\sum_i s^{|i|}(R_z)_{ii}$ by Tonelli. Finiteness of the Gaussian integral thus makes $s^{N/2}R_z^{1/2}$ Hilbert–Schmidt and $A_s$ positive trace class. The heterodyne characteristic function identifies the state by division by a nonvanishing Gaussian. Uniformly in a fixed neighborhood of one, $J_s,J_s^{-1},V_s,V_s^{-1}$ and the linear center map and its inverse have bounded norm, by continuity and the compact hypotheses. In particular $V_s$ is physical since it is the covariance of the normalized positive tilt.

At $s=e^t=1+1/B$, the form $\sigma^{-1/2}\tau\sigma^{-1/2}$ is the sum of normalized tilted letters with weights $(B+1)^k p'_z d_s(z)$. For $z$ in the cube of step 1, the residual exponent after applying its mass bound is
$$
 \frac{z^tJ_s^{-1}z}{2B}-\frac{|v|^2}{2(B+1)}
 = O\left(\frac{|z|^2}{B^2}+\frac{1+|z|}{B}\right)
 = O(1+H/B+\sqrt H).
$$
Here $J_s^{-1}=I+O(1/B)$, $|v-z|=O(1)$ and $|z|^2\le2(B+1)H$. The transformed unit cubes have preimages covered by boundedly many unit cubes. Thus the transformed weight per cube is at most $J_0=\exp[O(1+H/B+\sqrt H)]$.

A sum of translates of this common Gaussian with such weights has operator norm $O(J_0)$. For each diagonal pair divide its two variances by twice their geometric mean, obtaining a pure covariance below $V_s$. The difference is realized by a common random Gaussian displacement. Conditional on that displacement the absolute pure overlaps are at most $e^{-c|z_s-w_s|^2}$ for a uniform $c>0$. Schur's test on the weighted Gram matrix, with the square roots of the weights as test vector, sums Gaussian suprema over cubes and gives the norm bound. Averaging preserves it. Thus $\tau\le M\sigma$ with $M\ge1$ and $\log M=O(1+H/B+\sqrt H)$, first on finite number vectors and then by density.

**3. The negative tilt.** For $Y=\tau-\sigma$ set
$$
 Z_c(Y)=\sum_{i,j}\frac{|Y_{ij}|^2}{\sqrt{s_i s_j}}
             e^{ct\,\big||i|-|j|\big|},\qquad
 s_i=(1+B)^{-k}e^{-t|i|}.
$$
Then $Z_0(Y)=Q(\tau)-1$ by expansion on the diagonal. From $\rho\ge(1-\epsilon)\tau$, operator monotonicity of the square root gives $\operatorname{Tr}\sqrt\rho\sqrt\tau\ge\sqrt{1-\epsilon}$. Hence $\|\sqrt\rho-\sqrt\tau\|_{\rm HS}^2\le2\epsilon$. By (4) and the squared triangle inequality, $U_0=\sqrt\tau-\sqrt\sigma$ has $\|U_0\|_{\rm HS}^2\le2e^{-H}+4\epsilon$. The weight at $-1/2$ is $1/\max(s_i,s_j)$. In $Y=\sqrt\tau U_0+U_0\sqrt\sigma$, bound it by $1/s_i$ on the first squared term and $1/s_j$ on the second. The bound $\|\sigma^{-1/2}\sqrt\tau\|\le\sqrt M$ follows by truncating rows and bounding the product with its adjoint using domination. Thus
$$
 Z_{-1/2}(Y)\le2(M+1)\|U_0\|_{\rm HS}^2,\qquad
 \log Z_{-1/2}(Y)\le-H+O(1+H/B+\sqrt H+\log(2+H)).
$$

**4. The positive tilt and the v2 error (T143 §1).** Set $a_1=\sqrt B$, $x=e^{(1/2+a_1)t}$ and $y=e^{(1/2-a_1)t}$ locally. With $p=|i|$, $q=|j|$, the two signed sums, after dividing by $(1+B)^k$, are $S_{xy}=\sum_{i,j}x^p y^q|\tau_{ij}|^2$ and $S_{yx}=S_{xy}$. In v2 §7, lines 549–559, the proposed trace was
$$
 \operatorname{Tr}(A_x(\tau)A_y(\tau))
 =\sum_{i,j}(xy)^{(p+q)/2}|\tau_{ij}|^2=Z_0(\tau)/(1+B)^k.
$$
Since $xy=e^t$, this loses all dependence on $a_1$. Pairing $i,j$ and $j,i$ shows that it removes exactly
$$
 (x^{p/2}y^{q/2}-x^{q/2}y^{p/2})^2|\tau_{ij}|^2
$$
per unordered pair. The removed cross-occupation weight is positive whenever $p\ne q$ and $\tau_{ij}\ne0$. For a single coherent mode of mean $|\beta|^2=B$, the Poisson law gives $S_{xy}=e^{B(x+y-2)}$ versus $e^{2B(\sqrt{xy}-1)}$. At $B=100$ these are approximately **7.34017473415247** and **2.71152829497233**. Their ratio $e^{B(\sqrt x-\sqrt y)^2}$ tends to $e$ since $\sqrt x-\sqrt y=B^{-1/2}+O(B^{-1})$. The example diagnoses a false identity independently of the deletion premise.

**Two-factor estimate.** On the finite projection $P_L=\mathbf1_{\{N\le L\}}$ put $D_s=P_Ls^N$. For each ordered pair apply Hilbert–Schmidt Cauchy–Schwarz in the trace product of $R_w^{1/2}D_xR_z^{1/2}$ and $R_z^{1/2}D_yR_w^{1/2}$. Their squared Hilbert–Schmidt norms give
$$
 |\operatorname{Tr}(D_xR_zD_yR_w)|
 \le\sqrt{\operatorname{Tr}(D_xR_zD_xR_w)
           \operatorname{Tr}(D_yR_zD_yR_w)} .
$$
Each trace on the right is the trace of the product of the two compressions $P_LA_s(R)P_L$ at the **same** $s$. By (20) both tilts exist for all sufficiently large $B$. The compressions converge in trace norm, hence these traces converge to $K_s(z,w)=\operatorname{Tr}(A_s(R_z)A_s(R_w))$. First split $\operatorname{Tr}(D_x\tau D_y\tau)$ into the finite weighted sum of pair traces, take absolute values by the triangle inequality and apply the estimate. The unsplit trace increases to $S_{xy}$ as $L\to\infty$ by its nonnegative number expansion. This argument uses cyclicity only with bounded compressed tilts and makes no assumption of absolute convergence of infinite mixed pair expansions. It proves
$$
 S_{xy}\le\sum_{z,w}p'_z p'_w\sqrt{K_x(z,w)K_y(z,w)} .
$$

By integration of the two normalized Gaussian Wigner functions,
$$
 K_s(z,w)=\frac{d_s(z)d_s(w)}{\sqrt{\det(2V_s)}}
 \exp\left[-\frac{s}{4}(z-w)^t J_s^{-t}V_s^{-1}J_s^{-1}(z-w)\right].
$$
The exponential is bounded by $e^{-c|z-w|^2}$ with uniform $c>0$. Since $x-1=B^{-1/2}+O(B^{-1})$ and $y-1=-B^{-1/2}+O(B^{-1})$, both $x+y-2$ and $(x-1)^2+(y-1)^2$ are $O(B^{-1})$. From $J_s^{-1}=I+O(|s-1|)$,
$$
 \log[d_x(z)d_y(z)]
 =-\tfrac12\log\det(J_xJ_y)+\tfrac12(x+y-2)|z|^2+
 O\big(((x-1)^2+(y-1)^2)|z|^2\big)=O(1+|z|^2/B).
$$
First-order growth cancels **at each center**. The retained radius bounds the square root of the product by $C_2e^{C_3H-c|z-w|^2}$. For fixed $z$, summing the Gaussian suprema over unit cubes gives a uniform finite constant. Step 1, even with its exponential dropped, therefore yields $\sum_w p'_w e^{-c|z-w|^2}\le C_4(B+1)^{-k}$. This cancels the outside factor $(B+1)^k$ even if $\log B\gg H$. Bounding the absolute-difference exponential by the sum of the two signed ones gives $Z_{a_1}(\tau)\le(1+B)^k(S_{xy}+S_{yx})$. Since $Z_{a_1}(\sigma)=1$, the squared triangle inequality gives
$$
 \log Z_{a_1}(\tau-\sigma)\le O(1+H).
$$

**5. Interpolation.** In Hölder's inequality on the entry sums use weights $\theta=2\sqrt B/(2\sqrt B+1)$ on $-1/2$ and $1-\theta=1/(2\sqrt B+1)$ on $a_1$. Their weighted tilt is zero. Thus
$$
 \log Z_0(Y)\le\theta\log Z_{-1/2}(Y)+(1-\theta)\log Z_{a_1}(Y)
 \le -H+O(H/\sqrt B+\sqrt H+\log(2+H)).
$$
This proves (19) after deletion. No uniform pointwise Pearson bound by relative entropy is needed.

**Converse in (18).** For the free divergence infimum $D_m^{\rm free}$ choose an ensemble with divergence at most $2D_m^{\rm free}=e^{-H}$. The infimum is positive by heterodyne and the finite-site argument in §2, since all target displacement variances are positive eventually. The constructive direction gives $H\to\infty$. Apply (19) and use (16) to obtain a free Pearson rule at $p_\pm^q$, with no energy correction needed. Then $(1-o(1))H\le-\log H_m$ for that infimum of Pearson error. Equation (10) applies since the powers have bounded ratios and geometric mean asymptotic to $S/\lambda$. Hence $-\log D_m^{\rm free}=H+\log 2\le(c_d+o(1))n\sqrt{\lambda/S}$. The constrained gap is at least $D_m^{\rm free}$ by the nonnegative slack. Together with the construction this restores (18), including its coherent specialization and the optimization conclusion below.

For $r=0$ the result is Paper F's leading law with $\lambda=b+1/2$. In units $\sqrt S$ the coherent limits of both exponents are $c_{2k}\sqrt{b+1/2}$. In units $\sqrt P$ they are $\xi c_{2k}$, in particular $c_{2k}/\sqrt2$ in pure loss. The heterodyne leading constant on the $\sqrt P$ scale is $c_{2k}$. For the latter joint assertion the upper exponent for measured KL also follows by the uniform classical pruning argument just below. In all cases the fixed-power extrema follow by the diagonal choice of alphabet sizes after (10).

**Uniform classical pruning for the joint comparison.** For unit conditional noise and reference variance $1+P$ with $P\to\infty$, apply step 1 directly with $B=P$ to an output with KL at most $e^{-H}$. Its pruned output $f'$ has squared Hellinger distance $\int(\sqrt{f'}-\sqrt g)^2=O((1+H)^{k-1}e^{-H})$ by Jensen as in (4) and the removed mass. At any observation $w$ the contribution of a cube to $f'/g$ is bounded by a constant times the maximum over surviving centers $z$ in the cube of
$$
 \exp\left[-|w-z|^2/2+
 \frac{|w|^2-|z|^2}{2(1+P)}+O(1+\sqrt H)\right].
$$
Expand $w=z+(w-z)$ and use $|z|\le\sqrt{2(1+P)H}$. The exponent is at most $-|w-z|^2/4+O(1+H/P+\sqrt H)$ for large $P$. Summing the cube bounds gives $\sup f'/g\le e^{o(H)}$. Multiplying the squared Hellinger bound by $(1+\sqrt{\sup f'/g})^2$ bounds Pearson error. This proves the joint comparison by (10), as the reverse direction uses exact power and KL at most Pearson. The same proof works for diagonal reference variances with bounded ratios tending to infinity by using the reference ellipsoid for the deletion radius. In the coherent case one can allow varying $b$ when $P,n/\sqrt P\to\infty$. Bounded noise uses (19) uniformly, and on subsequences with $b\to\infty$ use the classical comparisons at $P$ and $X$ since $X/P\to1$.

### What squeezing improves and what it costs

Relative to the coherent leading coefficient on the $\sqrt S$ scale, the coefficient for the **residual** $G_{m,r}$ is multiplied by
$$
 \sqrt{\lambda/a_b}=\left(1+\frac{\eta(2b+1-\eta)h}{(b+1/2)^2}\right)^{1/4}.
 \tag{21}
$$
This factor is larger than one for $0<\eta\le1$ with $\eta(2b+1-\eta)h>0$. The absolute gap to the coherent benchmark is **exactly** $C_Q-C_r+G_{m,r}$. Its exponent at fixed power is zero whenever the first term is positive. In particular a nonzero fixed squeeze at $0<\eta\le1$ with $\eta(2b+1-\eta)>0$ cannot improve the high-accuracy absolute gap. For the identity channel the factor in (21) is one at every fixed $r$.

For a fixed channel with $0<\eta\le1$ and $\eta(2b+1-\eta)>0$, even allowing the common squeeze to depend on $m,S$ cannot increase the leading joint exponent relative to $C_Q$. Take multiplicative near-minimizers (within a factor two) for the absolute gap, which tends to zero since $r=0$ is available. The penalty and strict increase of $g$ force $h\to0$, so eventually $T>\nu_+$ and the covariance lies in a common compact set. By the uniform proof of (19), (16) and the count in (10), the limiting upper coefficient is the coherent one. In particular, writing the joint infimum over feasible common squeezes as $G_m^{\rm common}=\inf_{r:h\le N_s}(C_Q-C_r+G_{m,r})$, one gets
$$
 -\log G_m^{\rm common}=(c_{2k}+o(1))\sqrt{b+1/2}\,m^{1/(2k)}/\sqrt S .
$$
For the factor-two argument the fixed-$m$ infimum is positive. Otherwise the penalty would force $h\to0$ at that $m$ and heterodyne would approach the nondegenerate Gaussian reference. Dividing the measured characteristic functions by the converging conditional Gaussian factors would make laws on at most $m$ sites converge to a full Gaussian, impossible as in §2. The same argument at fixed $S$ forces any asymptotically capacity-achieving sequence of squeezing strengths to tend to zero, without proving exact optimality of $r=0$ at a prescribed finite $m$.

**Table E. A numerical ellipsoid.** Choose $N_s=8$, $\eta=b=1/2$, $e^{2r}=4$. Then $S=4$, $h=9/16$, $(\nu_+,\nu_-)=(7/4,13/16)$, $\lambda=\sqrt{91}/8$, $T=5$, and $M_V$ has diagonal $( (13/28)^{1/4},(28/13)^{1/4})$. At this energy (15) gives $119/164$. The penalty per mode is in $[0.1902227881,0.1902227884]$ nats and the leading residual factor (21) is in $[1.0919816855,1.0919816858]$. At site intensity one, the gap radius in (14) and the last two positive ceilings below are rounded up. The heterodyne ceiling is the right side of (17) on the unscaled finite-power exponent. The last column is the ceiling on $\lim\sqrt S R_{k,r}^{\pm}$ at the same fixed noise and squeeze as the signal increases.

| k | D | gap radius | heterodyne ceiling | residual leading ceiling |
| ---: | ---: | ---: | ---: | ---: |
| 1 | 2 | 1.074569932 | 2.502610025 | 4.159632577 |
| 2 | 4 | 1.199748366 | 3.677299279 | 6.112104452 |

In the first row the sharp radius is $\sqrt{2/\sqrt3}$ using the external triangular theorem. Even using $W_2\le(c_{\mathrm{LP},239}^{(2)}/4)^2$ all three upward roundings still hold. The second row uses $W_4<0.63901409178$ and therefore depends on Paper B’s compact spatial cover in dimension four (§9). The determinant normalization is essential in converting ellipsoid area or volume into these bounds.

## 8. One active quadrature and a finite-alphabet gain

Suppose $T\le\nu_+$ and $N_s>h$. In the canonical frame giving $\sigma_*$ covariance $T_* I$, the conditional covariance is $\operatorname{diag}(T_*,w_*)$ with $w_*=T_*\nu_-/T_-<T_*$. Use
$$
 C_*'=\sqrt{T_*^2-1/4},\quad \delta_*=T_*-C_*',\qquad
 p_*=\frac{T_*-w_*}{w_*-\delta_*}>0 .
$$
The positivity proof for (16) still applies. Use zero displacement along the first coordinate of each pair. The first factor of the Pearson density then agrees with its reference and cancels. The remaining dimension is **$k$**. Thus the residual $G_{m,r}$ has lower exponent at least $2L(p_*)$ on scale $m^{1/k}$ by the tensor construction, with energy repaired in the active coordinates and inverse scaling to physical means. For the converse, homodyne the active quadratures, which have classical Gaussian noise $w_*$ in these coordinates and Gaussian reference variance $T_*$. This applies even to alphabets that also move on the inactive axes. By nonnegative slack and (9) the limsup on this scale is at most
$2(k!W_k)^{1/k}L((T_*-w_*)/w_*)$.
The infimum at fixed $m$ is positive by the characteristic-function argument. In the full-rank case (17) gives the corresponding conclusion on scale $m^{1/(2k)}$.

**Three active quadratures.** When $k=3$ and only one quadrature per mode is active, $D_{\rm active}=3$ even though the ambient dimension is six. The $W_3$ row and its spatial cover give
$$
 2(3!W_3)^{1/3}<2(6\cdot0.75899727375)^{1/3}<3.315078507318.
$$
The v4 endpoint gives an upper bound of $3.317120642083$ on the coefficient multiplying $L((T_*-w_*)/w_*)$. The sharper endpoint improves the residual converse on the $m^{1/3}$ scale. For full three-mode modulation the relevant endpoint is $W_6$.

### Critical squeezing on the identity channel

Take $\eta=1,b=0$ and $e^{2r_c}=1+2S$. This is an allowed finite-energy choice. Then
$$
 h_c=S^2/(1+2S)<S,\quad \nu_+=T=S+1/2,\quad
 \nu_-=1/(4T),\quad C_{r_c}=C_Q,\quad
 1+1/p_*=T/C,\quad L(p_*)=t/2,\quad t=\log(1+1/S).
$$
Indeed $T-1/(4T)=C^2/T$ and $\cosh(t/2)=T/C$. No quantum penalty remains. For $k=1$ this gives the **exact optimum exponent $t$ on scale $m$** even when optimizing the squeeze, by the rank argument below. At fixed $S$ this changes the alphabet scale from $\sqrt m$ under the coherent restriction to $m$. Thus a universal strict finite-energy penalty for squeezing would be false.

On the identity channel ($\eta=1,b=0$), for **every** feasible mixture of at most $m$ pure outputs, let $\Pi$ project onto its support. The two-outcome measurement $\{\Pi,I-\Pi\}$ gives $D\ge-\log\operatorname{Tr}\Pi\sigma$. The trace is at most the sum of the largest $m$ eigenvalues by the elementary variational principle (diagonal entries of $\Pi$ lie in $[0,1]$ with sum at most $m$). Let $J_m$ be the least integer with $\binom{J_m+k}{k}>m$. The thermal distribution is decreasing in total occupation. The tail beyond the first $m$ includes all occupations of degree $>J_m$ and, in particular, all outcomes with first occupation at least $J_m+1$. Their mass is $e^{-t(J_m+1)}$. Thus the gap is at least $e^{-t(J_m+1)}$ by (2) with the actual total output energy and pure conditional states. Since $J_m\sim(k!m)^{1/k}$ at fixed $k$, for the identity channel optimum $G_m^{\rm opt}$ over all common squeezes,
$$
 t\ \le\ \liminf\frac{-\log G_m^{\rm opt}}{m^{1/k}}
 \ \le\ \limsup\frac{-\log G_m^{\rm opt}}{m^{1/k}}
 \ \le\ (k!)^{1/k}t .
$$
The lower exponent already holds for $r_c$ alone. For $k=1$ the upper bound uses exactly the geometric tail $e^{-tm}$. In the joint high-power regime $p_*=C/(T-C)\sim 8S^2$, so (10) in the active dimension also gives a constructive coefficient $(k!W_k)^{1/k}$ on $m^{1/k}/S$. The rank upper coefficient is $(k!)^{1/k}$. Here $m^{1/k}/S\to\infty$ is the square of the original density parameter. In one dimension $W_1=1$ follows from the unit lattice and the limiting test given by autocorrelation of smooth functions supported in $(-1/2,1/2)$ tending in $L^2$ to its indicator.

**Binary optimum within the common-squeeze family.** Restrict to two displaced copies of one common squeezed vacuum. In one noiseless mode with probabilities $p,1-p$ the smaller eigenvalue of the mixture of two pure states increases with
$p(1-p)(1-|\langle\psi_1|\psi_2\rangle|^2)$, the determinant on their span. Removing the displacement mean leaves $p(1-p)|\alpha_1-\alpha_2|^2\le S-h$. The smallest squared overlap at fixed $p,r$ is
$\exp[-y(S-h)/(p(1-p))]$, by undoing the squeeze and aligning the displacement difference along the narrow quadrature. Since $x(1-e^{-c/x})$ increases for $c>0$ by $e^u>1+u$, equal antipodes are optimal. The exponent of their squared overlap is
$$
 4y(S-h)=4S(S+1)-(y-1-2S)^2 .
$$
It is maximized at $r_c$. Thus the optimum **over two displaced letters sharing a common squeeze** on the one-mode identity channel is
$$
 \chi_{\rm bin,sq}=h_2\!\left(\frac{1+e^{-2S(S+1)}}{2}\right),\qquad
 h_2(v)=-v\log v-(1-v)\log(1-v).
$$
This strictly improves on the coherent formula with $S(S+1)$ replaced by $S$ for $S>0$. The family restriction is essential. At $S=1/2$ the equiprobable number states $|0\rangle,|1\rangle$ use exactly the budget and give $\chi=\log2\approx0.693147>0.668043\approx\chi_{\rm bin,sq}$. The optimization above does not decide other cardinalities or noisy channels.

### Scope for other inputs

For arbitrary finite-energy words with output states $\rho_i$, write $\bar\rho=\sum p_i\rho_i$. The exact accounting is
$$
 C_Q-\chi=D(\bar\rho\Vert\sigma)+t(kB-\operatorname{Tr}N\bar\rho)
 +\sum p_i H_{\rm vN}(\rho_i)-kg(b).
$$
Capacity optimality for unrestricted inputs uses the separate minimum-output-entropy theorem cited in §1. The coherent Gaussian convolution, the anisotropic order-two reduction for a common Gaussian covariance, and the ensuing constellation converses have no such general extension here. Even on the identity channel a number-state alphabet can approximate a thermal state by truncation, with a different alphabet scale. The rank converse covers every alphabet of at most $m$ pure outputs on the identity channel ($\eta=1,b=0$), including non-Gaussian ones. We make no rank inference for arbitrary mixed letters or noisy outputs. The next section gives separate results for Gaussian and number-state families.

## 8a. Squeezing and the Fock frontier at fixed energy

We now let the covariance vary from letter to letter. Throughout this section $k,S,\eta,b$ are fixed and the constraint is the average **total** input photon number $kN_s$.

**Theorem Q2.** Let $G_m^{\rm G}$ denote the infimum of the absolute Holevo gap to $C_Q$ with at most $m$ Gaussian input states. Allow mixed states, different squeezing parameters, arbitrary passive mode mixing and entanglement within each $k$-mode letter.

* If $J=\eta(2b+1-\eta)>0$, both exponents of $G_m^{\rm G}$ on scale $m^{1/(2k)}$ equal the corresponding coherent exponents. In fact, from any such ensemble with gap at most $e^{-H}$, $H\ge1$, one obtains an admissible coherent ensemble of the same size or smaller with gap at most an explicit factor of order $1+H$ times $e^{-H}$.
* For a **fixed common pure covariance** (same axes on every letter) with nonzero squeezing spectrum $r_1,\ldots,r_k$, the continuous optimum falls strictly short of $C_Q$ throughout this same region. At $\eta=1,b=0$ it equals $C_Q$ precisely if $\max_j e^{2r_j}\le 1+2S$, with $r_j\ge0$. Thus for a squeeze in the equality range at unit transmissivity the exact boundary is $b_*(S)=0$ for every $S>0$. For $0<\eta<1$ the penalty is already strict at $b=0$. A squeeze beyond the equality range at $\eta=1$ also pays a penalty at zero. There is no positive crossover in this absolute-gap problem. The threshold concerns the continuous optimum and the resulting large-alphabet floor. It makes no ordering claim for individual small $m$.
* On the identity channel, unrestricted pure words attain exponent $(k!)^{1/k}\log(1+1/S)$ on scale $m^{1/k}$. A Fock alphabet attains it and the optimum at each finite $m$ is given below. At $J>0$ any ensemble of **product number eigenstates** has a strictly positive uniform gap. A separate estimate treats arbitrary superpositions and mixtures with a common finite total-number cutoff.

### The entropy price of a Gaussian letter

We record the normal form used here. A physical Gaussian covariance $V_{\rm in}$ is $M\,\operatorname{diag}(\lambda_j I_2)M^t$ for symplectic $M$ and $\lambda_j\ge1/2$. In fact, putting the real skew matrix $V_{\rm in}^{1/2}\mathcal J V_{\rm in}^{1/2}$ in orthogonal two-by-two normal form with blocks $\lambda_j\mathcal J_2$ gives $M=V_{\rm in}^{1/2}O\operatorname{diag}(\lambda_j^{-1/2}I_2)$. Here $\mathcal J$ is the block symplectic matrix, $O$ is the orthogonal change of basis, and the lower bound follows by congruence from $V_{\rm in}+i\mathcal J/2\ge0$. Thus
$$
 V_{\rm in}=W+Z,\qquad W=MM^t/2,\qquad Z\ge0.
$$
The positive symplectic matrix $2W$ is orthogonally symplectically diagonalizable into reciprocal pairs. Indeed $\mathcal J$ takes each eigenspace to the reciprocal eigenspace, and the unit eigenspace admits orthonormal conjugate pairs. This proves the pure squeeze form of $W$ using passive rotations and the dilations of §6. A passive change is unitary on the complex one-particle space and acts by its symmetric tensor powers in Fock space. It preserves $N$ and commutes with isotropic loss and added noise by the characteristic functions. Adding a centered real Gaussian displacement of covariance $Z$ realizes the original covariance, also when $Z$ is singular.

Write $a_b=b+1/2$, $h_j=\sinh^2r_j$, $h=\sum_j h_j$, $z_0=\operatorname{Tr}Z/2$. The input photon cost beyond its means is $w=h+z_0$. Define
$$
 f(x)=g(\sqrt{a_b^2+Jx}-1/2)-g(b),\quad
 K_b=a_b+1/2+\eta(1+\sqrt2)^2/2,\qquad
 \gamma=\min\{f(1),\tfrac12\log(1+2\eta/K_b)\}.
$$
For $J>0$, $\gamma>0$. If $R$ is the output of the letter, then
$$
 H_{\rm vN}(R)-kg(b)\ \ge\ \gamma\min(w,1). \tag{Q2a}
$$
Indeed the pure part alone pays $\sum_j f(h_j)\ge f(1)\min(h,1)$ by (13), monotonicity and concavity. The extra random displacement cannot lower entropy. If $h\le1$, the heterodyne covariance $H_W$ of each displaced pure-part output satisfies $H_W\le K_b I$, since $e^{r_j}\le1+\sqrt2$. The additional entropy is the Holevo information of this Gaussian displacement modulation. Its heterodyne information is
$$
 \tfrac12\log\det(I+\eta H_W^{-1/2}ZH_W^{-1/2})
 \ge\tfrac12\log(1+2\eta z_0/K_b).
$$
Here $\det(I+A)\ge1+\operatorname{Tr}A$ for positive $A$. The measurement bound follows by integrating the relative entropy to the average state. Restrict to its support, which contains the conditional supports almost everywhere by positivity, and use finite average cross entropy. This proves (Q2a) by concavity on $0\le z_0\le1$ and monotonicity thereafter.

For any common pure covariance, the conditional price is exactly $\sum_j f(h_j)$. At $J=0$ all these prices vanish. If the largest wide variance is at most $T=S+1/2$, independent centered Gaussian shifts of covariance $TI-W$ are feasible and reach the benchmark. If a wide variance $u$ exceeds $T$, homodyning this quadrature gives second moment at least $u$. Its divergence to the target is at least $(u/T-1-\log(u/T))/2>0$ by Gaussian entropy maximization. This bound applies even to noncentered modulations. These facts prove the stated fixed-squeeze boundary. In particular the common critical choice of §8 is a genuine gain on the noiseless identity. The entropy price depends on $J$ even when the received energy is held fixed.

### Replacing all the covariances

Suppose the absolute gap is at most $\epsilon=e^{-H}$. Write $\rho$ for the average output. The identity at the end of §8 and (Q2a) imply
$$
 D(\rho\Vert\sigma)\le\epsilon,\qquad
 0\le kB-\operatorname{Tr}N\rho\le\epsilon/t,\qquad
 \sum_i p_i\min(w_i,1)\le\epsilon/\gamma .
$$
Call letters with $w_i>1$ exceptional. Their total mass is at most $\epsilon/\gamma$. Their total weighted **output energy** is at most $(L_0/\gamma+T_0)\epsilon$ by splitting at the cutoff in Q1. This step prevents a small probability from concealing a large photon cost.

Replace each ordinary letter by the coherent state of the same means. Replace every exceptional letter by the input vacuum. Denote the new average output by $\rho_c$. The energy decreases and its slack is at most
$$
 \left[t^{-1}+(\eta+L_0)/\gamma+T_0\right]\epsilon . \tag{Q2b}
$$
For an ordinary letter remove its mean. Its vacuum probability is at least $1-w_i$ since $I-|0\rangle\langle0|\le N$ with the multimode vacuum. Purify it and choose a vacuum purification with overlap equal to the square root of that probability by projecting onto the vacuum sector. After restoring the mean the squared vector distance is at most $2w_i$. For exceptional letters choose phases to give squared distance at most two. Implement the common channel by an isometry and include a label with amplitudes $\sqrt{p_i}$. Such an isometry is obtained by retaining the loss port and representing the added displacement by the vector-valued function of the random shift in its probability $L^2$ space. The two purifications have squared distance at most $2\epsilon/\gamma$. Consequently
$$
 h(\rho_c,\sigma)^2\le (1+2/\sqrt\gamma)^2\epsilon .
$$
To see why an additional tail estimate is needed, observe that the diagonal photon laws obey
$(\sqrt{p_n}-\sqrt{q_n})^2\le\|P_n(\sqrt{\rho_c}-\sqrt\rho)\|_{\rm HS}^2$
for $P_n=\mathbf1_{\{N=n\}}$, by reverse triangle inequality. This alone controls probabilities. To control the energy tail we use the Gaussian form once more.

Here is a direct tail argument that avoids any uniform pointwise comparison of squeezed and vacuum densities. For an ordinary letter the received coherent mean photon number from its center is $u_i=|\beta_i|^2$, and its original total output energy is at least $u_i$. The indices with $u_i>2L_0$ therefore have
$$
 \sum_{u_i>2L_0,\ {\rm ordinary}} p_i u_i\le2T_0\epsilon ,
$$
since the contribution below the cutoff is at most $L_0$ per letter. The corresponding replacement outputs have total weighted energy at most $(2+kb)T_0\epsilon$ since $L_0\ge1$. All other replacement outputs have $u_i\le2L_0$, including the new vacuum letters. Put $s=t/2$, $D_s=1-b(e^s-1)>0$, $A_s=(e^s-1)/D_s$. By the coherent Gaussian representation in §1,
$$
 \mathbb E_{R_{\beta_i}} e^{sN}=D_s^{-k}e^{A_s u_i}.
$$
This follows by averaging the Poisson exponential moment over the complex displacement. Take
$$
 L_1=\max\{L_0,\,2(H+2A_s L_0)/s\},\qquad
 T_1=(2+kb)T_0+(2/s)D_s^{-k}.
$$
For $n>L_1$ use $n\le(2/s)e^{sn/2}$ to obtain $\operatorname{Tr}\rho_c N\mathbf1_{\{N>L_1\}}\le T_1\epsilon$. Formula (Q1b) holds with the larger cutoff $L_1$ throughout its right-hand side, since the reference tail only decreases. Combining it with (Q2b) gives the promised coherent gap bound, with multiplier
$$
 (2+c_\sigma+tL_1)(1+2/\sqrt\gamma)^2+(c_\sigma+t)T_1+T_0
 +1+t\big[(\eta+L_0)/\gamma+T_0\big].
 \tag{Q2c}
$$
It is bounded by an affine function of $H$ at fixed channel and power. The constants need not stay bounded as $J\downarrow0$. Q1 also allows reweighting to exact power after this step. The bound rules out zero infimum at fixed $m$ by the coherent positivity argument. Apply it to factor-two approximants as $m\to\infty$. The reverse comparison follows by including coherent letters. Thus even optimally varying Gaussian inputs cannot beat the **optimal coherent exponent** for $J>0$. They can exceed a particular constructive floor without contradicting this theorem. No uniform joint-limit assertion for these varying covariances is needed.

### Fock alphabets

First take the identity channel and let $e_1\le e_2\le\cdots$ be total occupations listed with multiplicities $\binom{j+k-1}{k-1}$ at energy $j$. Among spectra of rank at most $m$, moving the largest eigenvalues to the lowest levels minimizes energy. For a direct proof, each spectral projection onto the first $l$ levels has mass at most the sum of the largest $l$ eigenvalues, and summing the complementary masses at the energy thresholds gives the mean energy. For an alphabet of at most $m$ pure outputs the **average output state** $\bar\rho=\sum_i p_i|\psi_i\rangle\langle\psi_i|$ has rank at most $m$ because its range lies in the span of the output vectors. Every such passive spectrum is realized by the corresponding number-state ensemble. Maximize its Shannon entropy by taking
$$
 p_i=e^{-t' e_i}/\sum_{j\le m}e^{-t'e_j},\qquad i\le m.
$$
Use $t'=0$ if the uniform law is feasible. Otherwise choose the positive $t'$ giving mean $kS$. The derivative of the mean is minus the energy variance, and optimality follows by KL to this truncated law. This proves the finite-$m$ assertion, including a partial last shell. It uses the pure-output condition.

One can see the exponent without solving for $t'$. Put $r=S/(1+S)$ and use all $m_J=\binom{J-1+k}{k}$ words with total occupation $<J$, $J\ge1$. Condition the thermal law on this set. With $p_j=\binom{j+k-1}{k-1}(1-r)^k r^j$ now denoting **shell** mass, the omitted probability and resulting absolute gap are exactly
$$
 q_J=r^J\sum_{\ell=0}^{k-1}\binom{J+\ell-1}{\ell}(1-r)^\ell,\qquad
 -\log(1-q_J)+t\,\frac{S(J+k-1)p_{J-1}}{1-q_J}. \tag{Q2d}
$$
For the first identity count failures before the $k$-th success in independent trials of success probability $1-r$, stopping instead at the $J$-th failure. For the second, use (2) with actual power and sum the recurrence $j p_j=r(j+k-1)p_{j-1}$ to compute the conditional mean. The slack is positive. The rank lower bound at $m_J$ is $-\log(1-q_J)$. These two bounds differ by at most a polynomial factor at fixed $S,k$, and $J\sim(k!m_J)^{1/k}$. Monotonicity between successive shells proves the limit on the full sequence. For instance $k=2,S=1,J=10$ uses 55 words and (Q2d) lies in $[0.043325621190,0.043325621193]$ nats. The formula retains the energy slack even in this example.

For a noisy channel the one-mode photon generating function of a number-$j$ input is
$$
 \frac{1}{1+b(1-z)}
 \left(1-\frac{\eta(1-z)}{1+b(1-z)}\right)^j . \tag{Q2e}
$$
To see this for $0\le z<1$, phase-average a coherent state of intensity $x$. Its input number law is Poisson. The output generating function is $[1+b(1-z)]^{-1}\exp[-\eta x(1-z)/(1+b(1-z))]$. Multiply by $e^x$ and compare coefficients. The output of each number state is diagonal by phase covariance. Equivalently it has the law of $G+\sum_{i=1}^j Y_i$ with independent summands, $G$ geometric of mean $b$ on the nonnegative integers, and $Y_i$ zero with probability $1-p$ and distributed as $1+G$ otherwise, $p=\eta/(1+b)$. This representation also proves (Q2e) up to the positive moment singularity.

Convolution with independent integer noise cannot decrease Shannon entropy by conditioning. The first increment gives
$$
 H(G+Y_1)-H(G)=I(Y_1;G+Y_1)\ge\gamma_F=2p(1-p)/(1+b)^2 .
$$
Indeed test the event of zero and use Pinsker on the conditional laws. The variance of its conditional probability is $p(1-p)/(1+b)^2$. Hence every nonvacuum product number letter pays at least $\gamma_F$. For total nonvacuum probability $w$ let $d_F=(1+b)^{-k}-(1+B)^{-k}>0$. The aggregate output vacuum probability exceeds the reference value by at least $d_F-w$. The exact gap identity yields
$$
 C_Q-\chi\ \ge\ \max\{\gamma_F w,2(d_F-w)_+^2\}
 \ \ge\ \min\{\gamma_F d_F/2,d_F^2/2\}>0\qquad(J>0). \tag{Q2f}
$$
The same floor holds for number-diagonal mixed letters by refining the labels. Thus simply increasing the number cutoff in a diagonal alphabet cannot restore a positive exponent in this region.

**A Hilbert-space cutoff is a different restriction.** Suppose every input is supported on $N\le J$, even with arbitrary coherent superpositions within these levels. For $1+1/B<z<1+1/b$ (infinite upper endpoint at zero noise), put
$$
 M_J(z)=(1-b(z-1))^{-k}\left(1+\frac{\eta(z-1)}{1-b(z-1)}\right)^J .
$$
Phase averaging in each mode leaves the output number measurement unchanged. Thus (Q2e) and Markov imply output probability at most $M_J(z)z^{-l}$ on $N\ge l$. The reference probability is at least $e^{-tl}$ by its first mode. For any integer
$l\ge \log(2M_J(z))/(\log z-t)$ the gap is at least $e^{-2tl}/2$ by Pinsker and the nonnegative conditional entropy excess. For arbitrary non-Gaussian inputs on a noisy channel the latter step uses the external minimum-output-entropy theorem of §1. This gives a positive floor for every fixed cutoff and excludes a positive exponent on scale $n$ for $J=o(n)$, by taking the least such $l$. A per-mode cutoff $J$ implies a total cutoff $kJ$. The argument leaves growing general superposition spaces with $J$ of order $n$ or larger open on noisy channels. Counting available energy levels as if they were the rank of a noisy average would give an invalid converse.

## 8b. Comparing efficiencies

**Theorem Q3.** Use matching liminfs, or matching limsups, at the indicated fixed powers. Put $\lambda_0=L(X)/L(P)$ and let $\bar c_{2k}$ be an upper bound for $c_{2k}$. For each Table A construction floor $A$ at the same finite $P$ and $k$, we have
$$
 \boxed{\displaystyle
 \max\left\{
 \frac{\sqrt2\,A\lambda_0}{\bar c_{2k}\sqrt P L(P)},
 \ \lambda_0-\frac{1-\lambda_0}{2P}
 \right\}
 \ \le\ \frac{R_k^{\rm bos}(S,b)}{R_k^{\rm class}(P)}
 \ \le\ 1 .} \tag{Q3a}
$$
The second lower bound holds at **every** $P>0$ independently of those floors. For any fixed $b$ the ratio tends to $\xi=\sqrt{(b+1/2)/(b+1)}$ as $P\to\infty$ by §7. This is also the ratio for the joint laws of the negative log gaps. Dividing gaps by their respective capacities changes neither fixed-power exponent, since the log of a positive fixed normalization is constant.

**Proof.** The upper bound follows from (3), the first lower bound from (1) and (9). For the second, start at an arbitrary classical near-optimum at $P$, with KL at most $e^{-H}$, $H$ bounded below by a positive multiple of $n$. Such sequences exist by §3. Use the **raw** retained weights of (Q1a), namely $a_i=p_i\mathbf1_{\{|z_i|\le R\}}$ with $z_i$ the peak of the $i$-th term of $f/\sqrt{g_0}$ in §4a. Their sum can be less than one. Apply the forward change of variables in §3 to these unit-noise sites and raw masses to obtain $y_i,v_i$ in (6). The discrepancy includes any missing mass. Normalize and adjust power only after interpolation to $X$. For each retained unit-noise site $u_i$, put $w=|u_i|$, $p=P$, $T_p=1+p$, $\ell=\sqrt{1+2p}$. The peak constraint reads $w\le\ell^2 R/(2\sqrt{T_p})$. Compare the individual density to the reference along the radius through $u_i$ in standardized observation space. At radius $s\le R$ the ratio is
$$
 a_i T_p^k \exp\{s^2/2-(\sqrt{T_p}s-w)^2/2\}\le K .
$$
Here $a_i$ is the original probability on a surviving site, before any rescaling. Choose $s=\min(R,\sqrt{T_p}w/p)$. Completing the square yields
$$
 a_i e^{w^2/(2p)}
 \le K T_p^{-k}
 \exp\left\{\frac{T_p}{2p}(w-pR/\sqrt{T_p})_+^2\right\}
 \le K T_p^{-k} e^{H/(4p)}.
$$
The last inequality uses $\ell^2-2p=1$. Thus $v_i e^{|y_i|^2/2}=(T_p/\ell)^k a_i e^{w^2/(2p)}$ in (6). In the proof of the transport lemma the weighted trace at any fixed $\theta\in(e^{-L(X)},1)$ is at most a constant times $m K e^{H/(4p)}$. Consequently
$$
 \log F(\theta)\le H/(2p)+O_\theta(\log(2+H)),\qquad
 \log F(e^{-L(p)})\le-H+O(\log(2+H))
$$
by (Q1a), since $m=O(H^{2k})$. Interpolate as in §3 and let $\theta\uparrow1$ after taking the alphabet limit. If the resulting coefficient is positive, normalize and repair at $X$ using §3 and apply (5). If it is nonpositive the bound follows from positivity of the exponent. This proves (Q3a) along any relevant subsequence, with the exact original power budget. No regularity of the optimal rules in (7) was assumed.

### Using all the powers and combining modes

For a fixed mode count $j$ in Table A let $A_j(p)$ be its printed construction floor at a finite tabulated power $p$. Define
$$
 r_j(X)=\max\left\{2L(X),\ \max_{p\ {\rm in\ Table\ A}}
 \frac{A_j(p)}{\sqrt p}\min\left(1,\frac{L(X)}{L(p)}\right)\right\}.
$$
The two directions of transport in §3 and exact-power repair give this lower bound on $R_j^{\rm bos}$ for the specified $S,b$. In particular one may replace the first term of the maximum in (Q3a) by $\sqrt2\,r_k(X)/(\bar c_{2k}L(P))$. This improves 11 printed ratio floors, all at $b=0$. For example, at $P=0.1$ and $k=12$ the lower endpoint increases from $0.259991$ to $0.326364$. Here $X<0.5$, so contraction of the rule at $p=0.5$ gives a stronger guarantee than upward transport from $0.1$.

More generally, partition $k=\sum_i j_i$ into available mode counts, with repeated blocks allowed. Write
$$
 r=\left(\prod_i r_{j_i}(X)^{j_i}\right)^{1/k},\qquad
 m_i=\left\lfloor m^{j_i/k}\left(r/r_{j_i}(X)\right)^{2j_i}\right\rfloor.
$$
Then $\prod_i m_i\le m$ and every $m_i$ tends to infinity. Use independent letters in each block with its own exact budget. Entropies of product states add, so the total gap is the sum of the block gaps. For each block, $r_{j_i}(X)m_i^{1/(2j_i)}=(r+o(1))m^{1/(2k)}$. Taking the sum of finitely many errors at those rates proves $R_k^{\rm bos}\ge r$. The same lower bound holds for the limsup. Using (9), either matching ratio in (Q3a) is at least $\sqrt2\,r/(\bar c_{2k}L(P))$.

**Three further ratios at $P=S=0.1$, $b=0$.** The product floor is on $R_k^{\rm bos}$ without the $\sqrt P$ factor. Put $c(d,u)=2\sqrt2(d!u)^{1/d}$. The ratio floor uses $\bar c_D=c(D,U_D)$ from Table C and therefore the three new Paper B spatial inputs. The last column gives a lower bound on the gain in this particular guarantee over using $c(D,\Delta_{\rm LP,D})$. Indeed the gain is at least
$$
 \frac{\sqrt2\,r}{L(P)}\left(\frac1{c(D,U_D)}-\frac1{c(D,L_D)}\right)>0 .
$$
The LP lower endpoint $L_D$ is used only to bound this improvement. It would not supply an exponent converse by itself.

| k | D | blocks | product floor | ratio floor | gain over LP exceeds |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 25 | 50 | 12 + 12 + 1 | 14.4620905706 | 0.163258539030 | 0.0000000010090 |
| 26 | 52 | 12 + 12 + 2 | 13.9901056675 | 0.152461737575 | 0.0000000006050 |
| 27 | 54 | 12 + 12 + 2 + 1 | 13.3748750489 | 0.140885435755 | 0.0000000000506 |

### Table Q. Relative exponent

Each of the six mode entries is a **lower endpoint** in (Q3a) after taking all seven powers as above, with the common **upper endpoint 1**. The last column is the construction multiplier $\lambda_0$ rounded down for comparison. It need not be an endpoint for the optimum ratio. We use the unrounded degree-239 coefficient in the plane, the external sharp inputs for 8 and 24, and the exact $U_D$ of Table C elsewhere. All rows use $S=(1+b)P$.

| P | b | 1 | 2 | 4 | 6 | 8 | 12 | L ratio |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.1 | 0 | 0.499273 | 0.411859 | 0.355686 | 0.327867 | 0.323783 | 0.326364 | 0.604910 |
| 0.1 | 0.5 | 0.700053 | 0.564746 | 0.445069 | 0.382970 | 0.361661 | 0.364544 | 0.848171 |
| 0.1 | 1 | 0.743924 | 0.600137 | 0.472961 | 0.407948 | 0.407948 | 0.407948 | 0.901324 |
| 0.1 | 2 | 0.776894 | 0.647626 | 0.647626 | 0.647626 | 0.647626 | 0.647626 | 0.941271 |
| 0.1 | 5 | 0.839707 | 0.839707 | 0.839707 | 0.839707 | 0.839707 | 0.839707 | 0.973284 |
| 0.1 | 10 | 0.915860 | 0.915860 | 0.915860 | 0.915860 | 0.915860 | 0.915860 | 0.985976 |
| 0.5 | 0 | 0.571651 | 0.486768 | 0.437974 | 0.403719 | 0.398690 | 0.401869 | 0.650244 |
| 0.5 | 0.5 | 0.704217 | 0.637938 | 0.637938 | 0.637938 | 0.637938 | 0.637938 | 0.818969 |
| 0.5 | 1 | 0.753412 | 0.752361 | 0.752361 | 0.752361 | 0.752361 | 0.752361 | 0.876180 |
| 0.5 | 2 | 0.847465 | 0.847465 | 0.847465 | 0.847465 | 0.847465 | 0.847465 | 0.923732 |
| 0.5 | 5 | 0.928855 | 0.928855 | 0.928855 | 0.928855 | 0.928855 | 0.928855 | 0.964427 |
| 0.5 | 10 | 0.962305 | 0.962305 | 0.962305 | 0.962305 | 0.962305 | 0.962305 | 0.981152 |
| 1 | 0 | 0.588360 | 0.503874 | 0.503874 | 0.503874 | 0.503874 | 0.503874 | 0.669249 |
| 1 | 0.5 | 0.722075 | 0.722075 | 0.722075 | 0.722075 | 0.722075 | 0.722075 | 0.814717 |
| 1 | 1 | 0.805526 | 0.805526 | 0.805526 | 0.805526 | 0.805526 | 0.805526 | 0.870351 |
| 1 | 2 | 0.878102 | 0.878102 | 0.878102 | 0.878102 | 0.878102 | 0.878102 | 0.918734 |
| 1 | 5 | 0.942347 | 0.942347 | 0.942347 | 0.942347 | 0.942347 | 0.942347 | 0.961565 |
| 1 | 10 | 0.969287 | 0.969287 | 0.969287 | 0.969287 | 0.969287 | 0.969287 | 0.979524 |
| 10 | 0 | 0.686617 | 0.686617 | 0.686617 | 0.686617 | 0.686617 | 0.686617 | 0.701540 |
| 10 | 0.5 | 0.806306 | 0.806306 | 0.806306 | 0.806306 | 0.806306 | 0.806306 | 0.815530 |
| 10 | 1 | 0.859417 | 0.859417 | 0.859417 | 0.859417 | 0.859417 | 0.859417 | 0.866112 |
| 10 | 2 | 0.909074 | 0.909074 | 0.909074 | 0.909074 | 0.909074 | 0.909074 | 0.913404 |
| 10 | 5 | 0.955801 | 0.955801 | 0.955801 | 0.955801 | 0.955801 | 0.955801 | 0.957905 |
| 10 | 10 | 0.976184 | 0.976184 | 0.976184 | 0.976184 | 0.976184 | 0.976184 | 0.977318 |
| 100 | 0 | 0.705053 | 0.705053 | 0.705053 | 0.705053 | 0.705053 | 0.705053 | 0.706520 |
| 100 | 0.5 | 0.815466 | 0.815466 | 0.815466 | 0.815466 | 0.815466 | 0.815466 | 0.816384 |
| 100 | 1 | 0.865356 | 0.865356 | 0.865356 | 0.865356 | 0.865356 | 0.865356 | 0.866026 |
| 100 | 2 | 0.912486 | 0.912486 | 0.912486 | 0.912486 | 0.912486 | 0.912486 | 0.912921 |
| 100 | 5 | 0.957262 | 0.957262 | 0.957262 | 0.957262 | 0.957262 | 0.957262 | 0.957475 |
| 100 | 10 | 0.976925 | 0.976925 | 0.976925 | 0.976925 | 0.976925 | 0.976925 | 0.977040 |
| 1000 | 0 | 0.706901 | 0.706901 | 0.706901 | 0.706901 | 0.706901 | 0.706901 | 0.707047 |
| 1000 | 0.5 | 0.816393 | 0.816393 | 0.816393 | 0.816393 | 0.816393 | 0.816393 | 0.816485 |
| 1000 | 1 | 0.865958 | 0.865958 | 0.865958 | 0.865958 | 0.865958 | 0.865958 | 0.866025 |
| 1000 | 2 | 0.912832 | 0.912832 | 0.912832 | 0.912832 | 0.912832 | 0.912832 | 0.912876 |
| 1000 | 5 | 0.957410 | 0.957410 | 0.957410 | 0.957410 | 0.957410 | 0.957410 | 0.957431 |
| 1000 | 10 | 0.977000 | 0.977000 | 0.977000 | 0.977000 | 0.977000 | 0.977000 | 0.977011 |
| 1000000 | 0 | 0.707106 | 0.707106 | 0.707106 | 0.707106 | 0.707106 | 0.707106 | 0.707106 |
| 1000000 | 0.5 | 0.816496 | 0.816496 | 0.816496 | 0.816496 | 0.816496 | 0.816496 | 0.816496 |
| 1000000 | 1 | 0.866025 | 0.866025 | 0.866025 | 0.866025 | 0.866025 | 0.866025 | 0.866025 |
| 1000000 | 2 | 0.912870 | 0.912870 | 0.912870 | 0.912870 | 0.912870 | 0.912870 | 0.912870 |
| 1000000 | 5 | 0.957427 | 0.957427 | 0.957427 | 0.957427 | 0.957427 | 0.957427 | 0.957427 |
| 1000000 | 10 | 0.977008 | 0.977008 | 0.977008 | 0.977008 | 0.977008 | 0.977008 | 0.977008 |

### Normalized gaps at a prescribed alphabet size

There is no single value of $G_m^q/C_Q$ without an alphabet size. The following bounds hold for every $m$, and we give a full finite comparison at $m=2$. Write $C_h=k\log(1+P)$, $r_m=\min(2k,m-1)$, and
$$
 B_m=C_h-\tfrac{r_m}2\log(1+2kP/r_m)
$$
with the second term zero for $r_m=0$. All $m$ centers lie in an affine space of dimension at most $r_m$. The centered covariance has trace at most $2kP$ after whitening the heterodyne noise. Gaussian entropy maximization and the arithmetic-geometric mean bound on the active eigenvalues give $I_{\rm het}\le C_h-B_m$. Thus, with $C=C_Q$ or $C_h$ and $G_m$ its corresponding optimum gap,
$$
 \frac{\max(B_m,C-\log m)}{C}\le \frac{G_m}{C}
 \le 1-\frac{I_2}{C}\qquad (m\ge2). \tag{Q3b}
$$
The lower bound uses (3) and the entropy of the label. For $m=1$ the normalized gap equals one.

For the upper bound take equal antipodes in one real direction with received amplitude $\sqrt{kS}$. Use $I_2=\log2-\log(1+e^{-kP})$ for heterodyne and $I_2=\log2-\log(1+e^{-kS/a_b})$ for quantum reception. Indeed homodyne in that direction has means $\pm\sqrt{2kS}$, variance $a_b$, and the heterodyne marginal has variance $b+1$. For the two conditional densities the affinity $\int\sqrt{f_+f_-}$ is the exponential just specified by completion of the square. With posterior probability $v$ the conditional binary entropy is at most $2\log(\sqrt v+\sqrt{1-v})$ by Jensen. Averaging and applying Jensen again gives at most the log of one plus the affinity. For the quantum rows at $b=0$ use instead the exact information of this ensemble, $I_2=h_2((1+e^{-2kS})/2)$ by its Gram matrix.

**Exact binary coherent gap when $b=0$.** In fact for every $k$ the quantum binary choice here is optimal among coherent letters. Let $p,1-p$ be the two probabilities, $x=p(1-p)$ and $\beta_1,\beta_2$ their received amplitudes in $\mathbb C^k$. The energy constraint gives
$x\|\beta_1-\beta_2\|^2\le kS$ after subtracting the mean. For $x>0$ the product of the two eigenvalues of the average output on their span is
$$
 x\big(1-e^{-\|\beta_1-\beta_2\|^2}\big)
 \le x(1-e^{-kS/x})\le (1-e^{-4kS})/4.
$$
To see this, form the two-column operator $T=[\sqrt p\,|\beta_1\rangle,\sqrt{1-p}\,|\beta_2\rangle]$. The average state $TT^*$ and the Gram matrix $T^*T$ have the same nonzero spectrum. In the determinant use $|\langle\beta_1|\beta_2\rangle|^2=e^{-\|\beta_1-\beta_2\|^2}$. A degenerate span gives determinant zero after padding by a zero eigenvalue. The last step uses $x\le1/4$ and the increasing function from §8. A zero probability gives no information. Entropy increases with this product at fixed trace one, and equal antipodes attain both inequalities. This argument includes pure attenuation since coherent outputs stay pure. Thus
$$
 \boxed{\frac{G_2^q}{C_Q}
 =1-\frac{h_2((1+e^{-2kS})/2)}{k g(S)}\qquad(b=0).} \tag{Q3c}
$$
The common-squeeze optimum of §8 concerns a different alphabet. In particular it involves $S(S+1)$ for one identity mode. Formula (Q3c) tightens 14 displayed lower endpoints at six places. For example, at $k=1$, $S=0.1$ the normalized coherent gap lies in $[0.092796,0.092797]$.

All finite quantum intervals below concern the **optimal coherent** gap divided by $C_Q$. The rows marked het give the corresponding classical gap divided by $C_h$. These are outward enclosures. A narrow interval at high power typically reflects the $\log 2$ label bound. The exponent tables concern a different limit.

| P | b | 1 | 2 | 4 | 6 | 8 | 12 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.1 | het | [0.043535,0.488507] | [0.117428,0.501584] | [0.229113,0.527512] | [0.310621,0.552935] | [0.373419,0.577634] | [0.465003,0.624153] |
| 0.1 | 0 | [0.092796,0.092797] | [0.332125,0.332126] | [0.560956,0.560957] | [0.678167,0.678168] | [0.749095,0.749096] | [0.828651,0.828652] |
| 0.1 | 0.5 | [0.027385,0.523551] | [0.073867,0.541992] | [0.144121,0.578168] | [0.237546,0.612812] | [0.428160,0.645366] | [0.618773,0.702911] |
| 0.1 | 1 | [0.032035,0.502447] | [0.086408,0.519515] | [0.168590,0.553131] | [0.228567,0.585609] | [0.331073,0.616504] | [0.554048,0.672366] |
| 0.1 | 2 | [0.036172,0.492628] | [0.097568,0.508254] | [0.190364,0.539119] | [0.258087,0.569129] | [0.310265,0.597935] | [0.496452,0.650922] |
| 0.1 | 5 | [0.039975,0.488836] | [0.107824,0.503118] | [0.210375,0.531389] | [0.285217,0.559008] | [0.342879,0.585700] | [0.443520,0.635452] |
| 0.1 | 10 | [0.041619,0.488359] | [0.112260,0.502076] | [0.219029,0.529249] | [0.296950,0.555843] | [0.356984,0.581610] | [0.444536,0.629880] |
| 0.5 | het | [0.145244,0.459707] | [0.322622,0.531544] | [0.572622,0.650883] | [0.715081,0.735054] | [0.786311,0.791907] | [0.857540,0.858050] |
| 0.5 | 0 | [0.346582,0.346583] | [0.641819,0.641820] | [0.818548,0.818549] | [0.879003,0.879004] | [0.909252,0.909253] | [0.939501,0.939502] |
| 0.5 | 0.5 | [0.099665,0.481672] | [0.413474,0.583906] | [0.706737,0.727294] | [0.804491,0.807608] | [0.853368,0.853893] | [0.902245,0.902264] |
| 0.5 | 1 | [0.112549,0.467219] | [0.337649,0.561218] | [0.668824,0.700921] | [0.779216,0.784998] | [0.834412,0.835563] | [0.889608,0.889662] |
| 0.5 | 2 | [0.124208,0.460789] | [0.275895,0.546686] | [0.634520,0.680308] | [0.756346,0.765823] | [0.817260,0.819422] | [0.878173,0.878305] |
| 0.5 | 5 | [0.135034,0.458892] | [0.299943,0.537361] | [0.602664,0.663950] | [0.735109,0.749327] | [0.801332,0.804959] | [0.867554,0.867829] |
| 0.5 | 10 | [0.139742,0.459001] | [0.310401,0.534357] | [0.588811,0.657649] | [0.725874,0.742585] | [0.794405,0.798863] | [0.862937,0.863306] |
| 1 | het | [0.207518,0.451942] | [0.499999,0.591560] | [0.749999,0.756547] | [0.833333,0.833929] | [0.874999,0.875061] | [0.916666,0.916668] |
| 1 | 0 | [0.506626,0.506627] | [0.750060,0.750061] | [0.875000,0.875001] | [0.916666,0.916667] | [0.937500,0.937501] | [0.958333,0.958334] |
| 1 | 0.5 | [0.274017,0.484973] | [0.637008,0.662454] | [0.818504,0.819153] | [0.879002,0.879025] | [0.909252,0.909253] | [0.939501,0.939502] |
| 1 | 1 | [0.196859,0.467949] | [0.598429,0.637348] | [0.799214,0.800611] | [0.866143,0.866209] | [0.899607,0.899611] | [0.933071,0.933072] |
| 1 | 2 | [0.181199,0.458490] | [0.563412,0.618108] | [0.781706,0.784288] | [0.854470,0.854628] | [0.890853,0.890864] | [0.927235,0.927236] |
| 1 | 5 | [0.194731,0.453699] | [0.530810,0.603179] | [0.765405,0.769688] | [0.843603,0.843928] | [0.882702,0.882731] | [0.921801,0.921802] |
| 1 | 10 | [0.200624,0.452595] | [0.516610,0.597536] | [0.758305,0.763545] | [0.838870,0.839303] | [0.879152,0.879193] | [0.919435,0.919436] |
| 10 | het | [0.710935,0.710955] | [0.855467,0.855468] | [0.927733,0.927734] | [0.951822,0.951823] | [0.963866,0.963867] | [0.975911,0.975912] |
| 10 | 0 | [0.793151,0.793152] | [0.896575,0.896576] | [0.948287,0.948288] | [0.965525,0.965526] | [0.974143,0.974144] | [0.982762,0.982763] |
| 10 | 0.5 | [0.753998,0.753999] | [0.876999,0.877000] | [0.938499,0.938500] | [0.958999,0.959000] | [0.969249,0.969250] | [0.979499,0.979500] |
| 10 | 1 | [0.741523,0.741525] | [0.870761,0.870762] | [0.935380,0.935381] | [0.956920,0.956921] | [0.967690,0.967691] | [0.978460,0.978461] |
| 10 | 2 | [0.730466,0.730470] | [0.865233,0.865234] | [0.932616,0.932617] | [0.955077,0.955078] | [0.966308,0.966309] | [0.977538,0.977539] |
| 10 | 5 | [0.720355,0.720363] | [0.860177,0.860178] | [0.930088,0.930089] | [0.953392,0.953393] | [0.965044,0.965045] | [0.976696,0.976697] |
| 10 | 10 | [0.715998,0.716011] | [0.857999,0.858000] | [0.928999,0.929000] | [0.952666,0.952667] | [0.964499,0.964500] | [0.976333,0.976334] |
| 100 | het | [0.849809,0.849810] | [0.924904,0.924905] | [0.962452,0.962453] | [0.974968,0.974969] | [0.981226,0.981227] | [0.987484,0.987485] |
| 100 | 0 | [0.876447,0.876448] | [0.938223,0.938224] | [0.969111,0.969112] | [0.979407,0.979408] | [0.984555,0.984556] | [0.989703,0.989704] |
| 100 | 0.5 | [0.863082,0.863083] | [0.931541,0.931542] | [0.965770,0.965771] | [0.977180,0.977181] | [0.982885,0.982886] | [0.988590,0.988591] |
| 100 | 1 | [0.859101,0.859102] | [0.929550,0.929551] | [0.964775,0.964776] | [0.976516,0.976517] | [0.982387,0.982388] | [0.988258,0.988259] |
| 100 | 2 | [0.855670,0.855671] | [0.927835,0.927836] | [0.963917,0.963918] | [0.975945,0.975946] | [0.981958,0.981959] | [0.987972,0.987973] |
| 100 | 5 | [0.852606,0.852607] | [0.926303,0.926304] | [0.963151,0.963152] | [0.975434,0.975435] | [0.981575,0.981576] | [0.987717,0.987718] |
| 100 | 10 | [0.851306,0.851307] | [0.925653,0.925654] | [0.962826,0.962827] | [0.975217,0.975218] | [0.981413,0.981414] | [0.987608,0.987609] |
| 1000 | het | [0.899671,0.899672] | [0.949835,0.949836] | [0.974917,0.974918] | [0.983278,0.983279] | [0.987458,0.987459] | [0.991639,0.991640] |
| 1000 | 0 | [0.912351,0.912352] | [0.956175,0.956176] | [0.978087,0.978088] | [0.985391,0.985392] | [0.989043,0.989044] | [0.992695,0.992696] |
| 1000 | 0.5 | [0.905811,0.905812] | [0.952905,0.952906] | [0.976452,0.976453] | [0.984301,0.984302] | [0.988226,0.988227] | [0.992150,0.992151] |
| 1000 | 1 | [0.903934,0.903935] | [0.951967,0.951968] | [0.975983,0.975984] | [0.983989,0.983990] | [0.987991,0.987992] | [0.991994,0.991995] |
| 1000 | 2 | [0.902341,0.902342] | [0.951170,0.951171] | [0.975585,0.975586] | [0.983723,0.983724] | [0.987792,0.987793] | [0.991861,0.991862] |
| 1000 | 5 | [0.900937,0.900938] | [0.950468,0.950469] | [0.975234,0.975235] | [0.983489,0.983490] | [0.987617,0.987618] | [0.991744,0.991745] |
| 1000 | 10 | [0.900346,0.900347] | [0.950173,0.950174] | [0.975086,0.975087] | [0.983391,0.983392] | [0.987543,0.987544] | [0.991695,0.991696] |
| 1000000 | het | [0.949828,0.949829] | [0.974914,0.974915] | [0.987457,0.987458] | [0.991638,0.991639] | [0.993728,0.993729] | [0.995819,0.995820] |
| 1000000 | 0 | [0.953214,0.953215] | [0.976607,0.976608] | [0.988303,0.988304] | [0.992202,0.992203] | [0.994151,0.994152] | [0.996101,0.996102] |
| 1000000 | 0.5 | [0.951413,0.951414] | [0.975706,0.975707] | [0.987853,0.987854] | [0.991902,0.991903] | [0.993926,0.993927] | [0.995951,0.995952] |
| 1000000 | 1 | [0.950918,0.950919] | [0.975459,0.975460] | [0.987729,0.987730] | [0.991819,0.991820] | [0.993864,0.993865] | [0.995909,0.995910] |
| 1000000 | 2 | [0.950505,0.950506] | [0.975252,0.975253] | [0.987626,0.987627] | [0.991750,0.991751] | [0.993813,0.993814] | [0.995875,0.995876] |
| 1000000 | 5 | [0.950147,0.950148] | [0.975073,0.975074] | [0.987536,0.987537] | [0.991691,0.991692] | [0.993768,0.993769] | [0.995845,0.995846] |
| 1000000 | 10 | [0.949998,0.949999] | [0.974999,0.975000] | [0.987499,0.987500] | [0.991666,0.991667] | [0.993749,0.993750] | [0.995833,0.995834] |

### Capacity benchmarks

These intervals give capacity per mode in nats, the ratio of the two continuous benchmarks and the large-power limit of (Q3a). They are independent of $k$. In particular $1-C_h/C_Q$ is a comparison of receiver benchmarks and is distinct from a finite-alphabet penalty.

| P | b | CQ per mode | Chet/CQ | xi |
| ---: | ---: | ---: | ---: | ---: |
| 0.1 | 0 | [0.3350996,0.3350999] | [0.2844232,0.2844235] | [0.7071066,0.7071069] |
| 0.1 | 0.5 | [0.1515167,0.1515170] | [0.6290399,0.6290402] | [0.8164964,0.8164967] |
| 0.1 | 1 | [0.1295258,0.1295261] | [0.7358383,0.7358386] | [0.8660253,0.8660256] |
| 0.1 | 2 | [0.1147105,0.1147108] | [0.8308745,0.8308748] | [0.9128708,0.9128711] |
| 0.1 | 5 | [0.1037993,0.1037996] | [0.9182142,0.9182145] | [0.9574270,0.9574273] |
| 0.1 | 10 | [0.0996981,0.0996984] | [0.9559868,0.9559871] | [0.9770083,0.9770086] |
| 0.5 | 0 | [0.9547711,0.9547714] | [0.4246724,0.4246727] | [0.7071066,0.7071069] |
| 0.5 | 0.5 | [0.5908921,0.5908924] | [0.6861911,0.6861914] | [0.8164964,0.8164967] |
| 0.5 | 1 | [0.5232480,0.5232483] | [0.7749001,0.7749004] | [0.8660253,0.8660256] |
| 0.5 | 2 | [0.4741352,0.4741355] | [0.8551672,0.8551675] | [0.9128708,0.9128711] |
| 0.5 | 5 | [0.4361215,0.4361218] | [0.9297064,0.9297067] | [0.9574270,0.9574273] |
| 0.5 | 10 | [0.4214287,0.4214290] | [0.9621198,0.9621201] | [0.9770083,0.9770086] |
| 1 | 0 | [1.3862942,1.3862945] | [0.4999998,0.5000002] | [0.7071066,0.7071069] |
| 1 | 0.5 | [0.9547711,0.9547714] | [0.7259823,0.7259826] | [0.8164964,0.8164967] |
| 1 | 1 | [0.8630461,0.8630464] | [0.8031401,0.8031404] | [0.8660253,0.8660256] |
| 1 | 2 | [0.7938246,0.7938249] | [0.8731739,0.8731742] | [0.9128708,0.9128711] |
| 1 | 5 | [0.7386644,0.7386647] | [0.9383787,0.9383790] | [0.9574270,0.9574273] |
| 1 | 10 | [0.7169656,0.7169659] | [0.9667786,0.9667789] | [0.9770083,0.9770086] |
| 10 | 0 | [3.3509969,3.3509972] | [0.7155765,0.7155768] | [0.7071066,0.7071069] |
| 10 | 0.5 | [2.8176545,2.8176548] | [0.8510251,0.8510254] | [0.8164964,0.8164967] |
| 10 | 1 | [2.6816683,2.6816686] | [0.8941802,0.8941805] | [0.8660253,0.8660256] |
| 10 | 2 | [2.5716580,2.5716583] | [0.9324314,0.9324317] | [0.9128708,0.9128711] |
| 10 | 5 | [2.4786730,2.4786733] | [0.9674107,0.9674110] | [0.9574270,0.9574273] |
| 10 | 10 | [2.4406497,2.4406500] | [0.9824822,0.9824825] | [0.9770083,0.9770086] |
| 100 | 0 | [5.6101535,5.6101538] | [0.8226370,0.8226373] | [0.7071066,0.7071069] |
| 100 | 0.5 | [5.0625066,5.0625069] | [0.9116274,0.9116277] | [0.8164964,0.8164967] |
| 100 | 1 | [4.9194938,4.9194941] | [0.9381290,0.9381293] | [0.8660253,0.8660256] |
| 100 | 2 | [4.8025382,4.8025385] | [0.9609751,0.9609754] | [0.9128708,0.9128711] |
| 100 | 5 | [4.7026870,4.7026873] | [0.9813793,0.9813796] | [0.9574270,0.9574273] |
| 100 | 10 | [4.6615684,4.6615687] | [0.9900358,0.9900361] | [0.9770083,0.9770086] |
| 1000 | 0 | [7.9082550,7.9082553] | [0.8736129,0.8736132] | [0.7071066,0.7071069] |
| 1000 | 0.5 | [7.3591154,7.3591157] | [0.9388022,0.9388025] | [0.8164964,0.8164967] |
| 1000 | 1 | [7.2153577,7.2153580] | [0.9575067,0.9575070] | [0.8660253,0.8660256] |
| 1000 | 2 | [7.0976579,7.0976582] | [0.9733850,0.9733853] | [0.9128708,0.9128711] |
| 1000 | 5 | [6.9970636,6.9970639] | [0.9873790,0.9873793] | [0.9574270,0.9574273] |
| 1000 | 10 | [6.9556074,6.9556077] | [0.9932639,0.9932642] | [0.9770083,0.9770086] |
| 1000000 | 0 | [14.8155109,14.8155112] | [0.9325031,0.9325034] | [0.7071066,0.7071069] |
| 1000000 | 0.5 | [14.2662049,14.2662052] | [0.9684082,0.9684085] | [0.8164964,0.8164967] |
| 1000000 | 1 | [14.1223640,14.1223643] | [0.9782717,0.9782720] | [0.8660253,0.8660256] |
| 1000000 | 2 | [14.0045810,14.0045813] | [0.9864993,0.9864996] | [0.9128708,0.9128711] |
| 1000000 | 5 | [13.9039035,13.9039038] | [0.9936425,0.9936428] | [0.9574270,0.9574273] |
| 1000000 | 10 | [13.8624096,13.8624099] | [0.9966167,0.9966170] | [0.9770083,0.9770086] |

## 9. What is proved and what is replayed

The mathematical arguments above use standard facts of Fourier analysis, Gaussian integration, spectral theory, entropy and weak convergence, with their roles indicated in the proofs. The extension to capacity over arbitrary channel inputs and the arbitrary-superposition noisy cutoff bound use the Gaussian optimizer theorem cited in §1. The coherent benchmark, Q1, the Gaussian and number-state parts of Q2, and the direct thermal tables do not require that extension. The exact planar, dimension-eight and dimension-24 LP equalities use the three external Fourier inputs of §5. Neither (12) nor any strict row uses the planar equality. In Q3 only the sharp rows at 8 and 24 supply external sharp constants.

**Paper B dependency.** The compact radial, all-mark and triangle inequalities of Appendix C are cleared spatial inputs for the exact upper arrays used here. The resulting bounds are unconditional mathematical comparisons using those proofs. The standard-library replay recomputes Gram positivity or scalar sign conditions, the origin calculations, both radial tail signs, rounding and **the full independent LP lower calculations**, including compact intervals and both infinite tails. It binds every array pair, cost and row to a digest and checks node totals and zero open counts. For Paper B v3.9 it also checks 182 level counts for 17 dimensions with 46,295,348 nodes, along with scalar angular, grid and curvature checks in dimensions 43 through 54. The 16 middle rows retain the spatial results of earlier Paper B calculations as recorded in Paper F v4. The counters and digests check transcription. They cannot prove coverage, and this replay does not run the native compact box searches. The same dependency applies to the ratios using $U_D$ in §8b, the $k=2$ row of Table E and the real three-coordinate example in §8. The odd middle dimensions in the broader classification are quoted only. No external spatial assertion is needed for (12) or for Appendix D.

**Execution.** Run the commands in [summary.md](summary.md). The single file [replay.py](replay.py) has no runtime input other than Python's standard library. It sets the five thread controls, requires assertions, and buffers the result until all checks pass. There is no native compiler step, installed numerical package, reference directory or network access. The recorded run used Python 3.14.4. Success means exit status zero, the last PASS line in [receipt.txt](receipt.txt), and [stderr.txt](stderr.txt) empty.

### What the computation checks

* **Quantum and scalar algebra.** Rational polynomial checks and outward comparisons cover the power, entropy, Mehler, tilt and variance identities at the recorded test parameters. For $S=1/2$ the binary check evaluates both entropies. It distinguishes the optimization domain in §8 from the pure-state rank bound.
* **Two different tilts.** For a coherent letter the Poisson calculation is evaluated directly. For the five four-letter tests of T143, the center coordinates and probabilities are exact rationals. With $H_i=V_{ii}+1/2$, $r=1/H_1$, $s=1/H_2$ and $D=(rz_1+\mathrm i sz_2)/\sqrt2$, use the Husimi generating function
$$
 \sum_{i,j\ge0}\frac{(R_z)_{ij}u^iv^j}{\sqrt{i!j!}}
 =(R_z)_{00}\exp\left[\frac{s-r}{4}(u^2+v^2)
 +\left(1-\frac{r+s}{2}\right)uv+Du+\bar Dv\right].
$$
Here $u=\bar\alpha,v=\alpha$ before continuation. At zero the prefactor is $d_0(z)$ by the continuous extension of (20). For a common denominator $m_0$ of $rz_1,sz_2,s-r,2-r-s$, multiply the derivatives at zero by $(\sqrt2 m_0)^{i+j}$ and divide out that prefactor. The resulting two real components are integers. The first-variable recurrence has coefficients $m_0(rz_1+\mathrm i sz_2)$, $i m_0^2(s-r)$ and $j m_0^2(2-r-s)$ on entries $(i,j),(i-1,j),(i,j-1)$ to obtain $(i+1,j)$. The initial row uses the conjugate. Check Hermitian symmetry exactly, then divide by $\sqrt{(2m_0^2)^{i+j}i!j!}$ with integer square roots and restore the prefactor. This reconstruction uses no eigensolver.

For $n=96,144$ use occupations $0\le i,j<n$. In addition to checking trace and agreement between cutoffs, bound the omitted part of $S_{xy}$ by
$$
 d_x(\tau)d_y(\tau)-
 \left(\sum_{i<n}x^i\tau_{ii}\right)
 \left(\sum_{j<n}y^j\tau_{jj}\right),\qquad
 d_s(\tau)=\sum_z p_z d_s(z),
$$
since $|\tau_{ij}|^2\le\tau_{ii}\tau_{jj}$. Require this upper error below $10^{-11}$. Check the truncated mixed trace against the analytic Gaussian overlap using $V_x+V_y$ within $10^{-11}$ and check the reconstructed sums between cutoffs within $10^{-11}$. At both sizes the mixed value plus $10^{-9}$ is below the required sum, whose upper enclosure lies strictly below the same-tilt Cauchy–Schwarz sum. The tolerance never licenses a reversed order.

* **Fixed powers.** The signed Laguerre tests cover both rays at seven degrees. The finite construction tests rebuild seven planar values, 42 direct lattice values and 28 spherical values. They compare each new six-place floor to the T152 outward endpoint retained in T171. The angular transition guard compares the sum of caps with the slope times the increment **before** scaling. The finite spherical count uses upward integer rounding. The lattice checks enumerate the Golay, hexacode and affine binary codes. The 42 mode floors and all 252 transported floors are generated from the verified bounds. The (HD11) checks compare cubes with rational upper endpoints.
* **Effective dimensions.** The separate 192-bit calculation checks Gaussian packets, the degree-63 displacement, cubic price, restricted ceilings, horizontal and local inequalities, Airy and Mellin estimates, and all 39 bands with 38 shared junctions and 77 atom endpoints. The complete local transcript is compared by SHA-256 to the cleared T185 output before selecting the lines shown in the receipt. The program extracts and separately checks all eight rate, dimension and band triples, then verifies the mode cutoffs by $2k-2<D_0\le2k$. The conditional-support calculation tests the base and nine separate radial profiles.
* **Quantum checks.** To check the cross term of (5), work in rational pairs representing $a+b'C$ with $C^2=B(B+1)$. Independently of the thermal formula, the real Gaussian integral has precision $A=2/v-1/C$, source $J=(z+y)/v$ and log kernel, apart from normalization, $-(z^2+y^2)/(2v)+J^2/(2A)$. Both terms use the factor $1/2$ in canonical coordinates. The replay compares this with the trace expression, including its mixed coefficient, on a rational grid. For example, the raw variances tested in `frontier()` are $\eta y/2+(1-\eta)/2+b$ and $\eta/(2y)+(1-\eta)/2+b$ at $y=e^{2r}$. Their product must equal $a_b^2+\eta(2a_b-\eta)(y+y^{-1}-2)/4$. The Q1–Q3 checks also cover the transport boundary, the zero set of $J$ in Q2, products of the raw output variances, the number-state generating function, finite Fock tails and slack, the product ratios, the binary determinant, and normalized-gap and benchmark intervals. Numerical tests of identities supplement the analytic proofs.
* **Adversarial changes.** Exactly 160 distinct interventions must fail. The first 41 are the T185 tests. The next 26 cover the v4 checks with current targets, including the unscaled cap comparison under the change from $.49999$ to $.51$. For the mixed-trace test the code replaces $\sqrt{K_xK_y}$ inside the computed sum by the mixed Gaussian overlap. The occupation enclosure then violates that upper estimate. Four further source changes exercise the determinant and Gaussian precision checks. Changing $\eta(2a-\eta)$ to $\eta(2a-1)$ fails at $(\eta,b)=(1/2,0)$. Doubling $J$ preserves the zero set but fails the independent raw determinant. Four base or cutoff changes and 35 changes of Paper B data, margins and coverage records bring the count to 110. The remaining 50 apply ten scalar guard changes in each dimension from 50 to 54, including both kernel allowances and the auxiliary mean-value estimate. Only assertion failures count. Selected source changes must also give the designated failure reason. Native implementation tests belong to the upstream spatial proofs.

### Arithmetic

In the quantum and construction work the endpoints lie on $2^{-256}\mathbb Z$. Use integer floor and ceiling for rational operations, integer square roots enclosing the scaled radicand, and monotonicity or interval evaluation for powers. Machin's formula with 60 alternating terms for each arctangent bounds $\pi$. For exponential reduce the argument to modulus at most $1/8$, evaluate through degree 45 with the signed remainder bounded by $2/(8^{46}46!)$, and square outwards. Logarithms use binary scaling and the atanh series. Arctangents use quadrant reduction and two half-angles. The odd series have 84 terms with tail at most $2(.333334)^{169}/169$. In the integer Horner evaluation the squared argument incurs less than one grid unit, each multiply and coefficient round costs less than two together, and the inner sums have modulus below two. The error recursion is bounded by $4+E/8$ in grid units. Eight units cover the final multiply and tail, with a further derivative allowance across the argument interval. Trigonometric evaluation reduces endpoints to within one radian of a multiple of $\pi/2$ and includes every possible interior extremum. The sine and cosine Taylor degrees 59 and 60 have error at most $1/61!$ on this range. The two-tilt occupation sums use a separate $2^{-160}$ grid after exact Gaussian-integer recursion.

Appendix D uses the separate $2^{-192}$ grid of Paper A. Here exponential uses degree 32 at radius $1/8$, Machin uses 45 terms, and the 64-term odd series uses the bound $2(.333334)^{129}/129$. The program tests the grid-unit remainder inequalities. Integer approximations to Newton steps in the finite rules only propose parameters. The final root brackets have strict signs, and every positive trial in the spherical variational formula is valid. The trusted arithmetic consists of Python integer, rational and standard-library operations. The calculations do not use a binary floating-point shortcut for certified inequalities.

The executable parses its own source with the standard `ast` module. It rejects floating-point and complex literals, calls to the corresponding constructors, and unguarded compound division and exponentiation. It routes every true division and power in the calculation through checked operators. The division guard rejects two integers **before** evaluation and accepts only an exact rational or a closed interval as the result. The power guard rules out negative integer powers of integer bases. Source mutations are recompiled with the same guards. Data, decisions and emitted digits are independent of a binary floating-point rounding mode.

### Provenance

The four supplied manuscripts and certificate sets below are the only project sources. Each manifest was checked in its own directory. The links to the named external theorems are bibliographic references carried by those sources. No numerical data are imported from them.

| Input | Role | SHA-256 of input manifest |
|---|---|---|
| T177 | Paper F v4, channel proofs, two-tilt repair, middle rows and standard-library construction checks | `e8e132d63fbdb8a14ff57430fc60c14ac651e0b98e3a05d63c09e360a4580bb3` |
| T185 | Paper A v8, packet, Mellin and contour estimates and conditional support | `0567872e603a07397c2a600b08958088a0882cff748690c2046954f52e13468c` |
| T187 | Paper B v3.9, 17 marked upper certificates and separate LP measures | `f4ab8c8484ec3f041619adf8f19484993e0770e1945da8d40a817bdc93cbb4f6` |
| T171 | Paper D v6, construction floors, sign certificates and regional loss | `a8ba49ceafbcdb780a90c12340c4f9be96a48da2b233133a1559c851971c1fb9` |

## Guide to the appendices

Appendices A and B give the construction arguments used in (1), with $D$ counting real coordinates. In particular $R_D$ there corresponds to $R_{D/2}^{\rm class}$ in even dimension. Appendix C treats the marked upper comparisons and the separate LP measures. Appendix D proves the effective separation, with the atom and cut parameters of the 39 bands stored as exact strings. All references to program variables below are local to the indicated calculation. In Appendix C references to the spatial verifier describe the upstream method whose outputs enter as specified in §9.

## Appendix A. Positive planar rules and the two Fourier signs

### 1. Result and conventions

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

**Theorem.** For all five criteria there is an absolute $C_{\rm rem}$ such that for all sufficiently large $P$
$$
 \sqrt P R_2(P)\ge c_*-\frac{c_*}{2\sqrt2\,\pi}\frac{\log P}{\sqrt P}
 -\frac{C_{\rm rem}}{\sqrt P}.
$$
Section 5 controls the remainder by using a variable delay near the two ends. The leading loss coefficient remains $c_*/(2\sqrt2\,\pi)$, between $0.428691379051$ and $0.428691379054$. Section 4 gives improved certified plans at seven powers, including $\sqrt P R_2>3.802597$ at $10^6$. A separate real-axis estimate in §4 allows the charged profile to drop inside an active transition. We retain the numbering of the construction and Fourier sections of Paper D. The separate obstructions of its §§6–7 are omitted. Section 8 gives the integer Fourier certificate. The general converse is proved in §§4–5 of the main text. The degree-239 unconditional upper coefficient is below $3.8092512274558294561503$, within $7.282\cdot10^{-17}$ of $c_*$.

**Notation.** The channel constants are fixed throughout. $K=\sqrt{1+2P}$ is a scale, $T=1+P$ the output variance, $T_0$ a contour constant, $m$ the allowed support size and $n$ the radial degree through §5. The ring index is $i$ and the imaginary unit is $\mathrm{i}$. The Laguerre variable is $u$ in §1. After defining the contour in §2, $u$ is a complex angle and $x(u)$ its real scaled squared radius on the axis. We write $S(r,v,q)$ for normalized slack and $\partial_q S$ for its order derivative. The common curved wall is denoted by $G_{\rm wall}$, distinct from the Bessel exponent $G$. The cap on a multiplier is $\kappa_j$, separate from the Fourier coefficients of §8. Local variables of the converse are defined in §§4–5 of the main text.

#### Hilbert space and the radial rule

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

If the raw norm error is $\epsilon_{\rm raw}$, mass differs from one by at most $\epsilon_{\rm raw}$ and normalization costs at most $2\epsilon_{\rm raw}/(1-\epsilon_{\rm raw})$ in norm. Here is an exact power correction. For normalized error $\mathcal E_{\rm norm}$ in squared norm set $U_X=|X|^2/P$, $\tau=P/4$, $J_X=e^{-\tau U_X/2}$. Testing the output against $|Y_{\rm out}|^2/T-D$ gives $|\mathbb E U_X-D|=O_{D,P}(\sqrt{\mathcal E_{\rm norm}})$. For $j=1,2$ the conditional expectation of
$(P/(P-j\tau))^{D/2}\exp(-j\tau |Y_{\rm out}|^2/(2(P-j\tau)))$ is $J_X^j$. Thus $\operatorname{Var}J_X$ tends to its strictly positive Gaussian value. Comparing independent copies and using the Lipschitz constant $\tau/2$ gives $-\operatorname{Cov}(U_X,J_X)\ge 2\operatorname{Var}J_X/\tau$. Multiply masses by $1+(D-\mathbb E U_X)(J_X-\mathbb E J_X)/\operatorname{Cov}(U_X,J_X)$. Here $Y_{\rm out}=X+Z$. The multipliers are $1+O_{D,P}(\sqrt{\mathcal E_{\rm norm}})$, preserve total mass and give exact power. The output norm change is $O_{D,P}(\sqrt{\mathcal E_{\rm norm}})$ by pointwise domination by the normalized density times that order. KL is at most Pearson and equals the capacity loss at exact power by the entropy formula. Hence a count $\le C n^D+o(n^D)$ at raw norm error $\le e^{-2Ln+o(n)}$ gives $R_D\ge4L/C^{1/D}$ by using $\lfloor(m/(C+\epsilon))^{1/D}\rfloor$ and decreasing $\epsilon$ to zero.

### 2. Exact alternating contour in the plane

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
where $\mathcal D$ uses nonnegative height. Its contribution beyond $2a\Re s-G(r,z)$ is $2|\Im\Xi_0|$. In particular $\partial_q S(r,v,q)=\operatorname{asinh}(q/(2br))/(2L)$ is increasing in $q$. Integrate the product by residues, testing against unit vectors. Adjacent sides use the **difference** of multipliers because their orientations reverse. Use the same phase on the full patch. All counts of transitions are fixed as $n\to\infty$ and all contours have bounded length. For each isolated curved switch transport its domain and primitive by the increasing real affine map matching the two gap cuts. The scaled bounds change by $o(1)$. For simultaneous switches keep the original height and use the perturbation arguments of §§3–4, so all top arcs coincide.

Set
$$
 V=\operatorname{atanh}((\tanh L)/2),\qquad T_0=\operatorname{asinh}(g_0/b),\qquad Y=(4L-2V)/T_0.
$$
At fixed radius $\mathcal D_v=(\cosh v-2a\sinh v)(4\cosh v-r)\ge0$ up to $V$ for $r<4$. On the top the function is convex in $r$, minimized at $r=z/(2g_0)$ with value $zT_0+2V$. Thus the cap $Y$ works on the full top. The coordinate towards the equator is $u=w$ or $\pi-w$ according as $\sigma=+1,-1$. On the real line $x(u)=2-2\sigma\cos u$, and at height $v$ the radius is $x(\Re u)+2(\cosh v-1)$. Use
$$
 F_\sigma(u)=(u+\sigma\sin u)/\pi,\qquad J(u)=(u-\sin u\cos u)/\pi
$$
as primitives of $d\nu$ and $x\,d\nu$ towards the equator. For orders near the cap the ordinary cut is the root $y(x(u))=q$ on that half. Our finite checks bracket these roots directly.

### 3. Simultaneous transitions

#### The circle measure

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

#### Producing a switch

On a symmetric Jordan domain meeting the axis in $(R,U)$ let $h$ be bounded reflected piecewise continuous boundary data, nondecreasing then nonincreasing on the rectifiable upper path from $R$ to $U$. The domains used below are piecewise smooth with finitely many corners. If the harmonic average at some real $t$ is positive, there is a holomorphic $A_{\rm sw}$, continuous on the closure and real on the real axis, with $\Re A_{\rm sw}\le h$ on the boundary and $A_{\rm sw}(t)>0$. Map to the disk taking $t$ to zero with positive derivative. Reflection is preserved, the map extends homeomorphically by the Jordan boundary theorem and harmonic measure becomes uniform. Smooth jumps from below, approximate the continuous even data by a cosine polynomial, subtract a small constant and use the resulting real coefficients for an analytic polynomial. Isolated endpoint values can always be taken at the lower adjacent limit. The strict average permits these changes.

Put
$$
 p(u)=\frac{\int_u^U e^{nL A_{\rm sw}(z)}dz}{\int_R^U e^{nL A_{\rm sw}(z)}dz}.
$$
This decreases from 1 to 0 on the axis. The denominator is at least $e^{nL\gamma}$ eventually for some fixed $\gamma>0$ by a small real interval. Measure log costs in units $nL$, allowing $o(1)$. The upper path up to a maximum of $h$ gives cost at most $h$ for $1-p$, and the remaining path gives cost at most $h$ for $p$. This follows by integrating from the respective endpoint, using monotonicity. Integrals can be taken as limits from the interior. For isolated switches an analytic primitive continuous on the closure suffices by inner contour approximation (on each open smooth edge use uniform continuity, then shrink the corner neighborhoods). For straight rectangles one can perturb the sides to the actual gaps, keeping height fixed. To justify uniformity, first choose the polynomial on the disk for the unperturbed rectangle with strict uniform boundary slack and positive central margin. Equivalently one can uniformly approximate $A_{\rm sw}$ there by a holomorphic function on a neighborhood, by precomposing with a small dilation **toward** a real interior point. The strict margins persist on slightly shifted rectangles with the original boundary data carried by the horizontal affine identification. Thus $\gamma$ can be kept positive. A boundary estimate involving a continuous majorant of $h$ is unchanged up to $o(1)$. For any $o(1)$ loss in a cap or gap inequality, the same $o(1)$ convention applies to each of the boundedly many factors below.

#### A sufficient test for overlapping switches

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

On top the stronger allowance $\mathcal S(q_j+e/n)$ holds. The truncated terminal value 1 satisfies it because the next transition has yet to start and its order has nonnegative top slack, or is $Y$. This pure-order condition is checked below. For the constant term use $h_j$. For other terms, if $h_j\ge0$, use $(\ell+1)h_j+\ell\kappa_{j+1}$ together with the further increments. The same argument leaves $h_j\le\mathcal S(q_j)$. If $h_j<0$, charge zero for the $p_j$ factors and apply the strong bound to one copy of $B_{j+1}$. Start the order accounting at $q_{j+1}$ with allowance $\mathcal S(q_{j+1})$. The $\ell-1$ additional jumps pay the remaining $\ell-1$ caps, and all further increments are covered by convexity. Terms from a completed prefix just shift the order. This proves the contour estimate on every subinterval. Wall integrals cancel except for the differences just bounded. Only the polynomial coefficients are continued in $u$.

#### Separated switches on curved contours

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

### 4. Finite tests and counts

All parameter strings in [replay.py](replay.py) are exact decimals. The first pure piece begins at the ordinary cut $u_0$ for $q_1$. If a side has no jump begin the cap at the ordinary cut $u_Y$ for $Y$. Ordinary orders fill the two exterior intervals. In the first three rows the left transition extends **past the equator**, ending before the opposite cap cut. Its larger order is $Y$ throughout and $2q_1>4$. Thus it changes no count on the right half. At 10, 100 and 1000 the lists end on their own halves. The lens orders are lower than in T152. The final integer in each row is the integration parameter $N_c$. Use strip coordinates $s=2j/(N_c-|j|)$ for $|j|<N_c$, $|s|\le9$, and two end cells extending to infinity. At each of these powers the real tail test follows from the last endpoint using the lower order, by monotonicity of $y$, or from twice that order exceeding 4.

For a row $(q,R,U,t,k_c,\beta,N_c)$ of `plans` put $\alpha_c=k_c\pi/2$, $H_c=\beta V$, $B_c=e^{-\alpha_c(U-R)/H_c}$. The map of $|\Im z|<1$ is
$$
 u=R+\frac{H_c}{\alpha_c}\log\frac{1+e^{\alpha_c z}}{1+B_c e^{\alpha_c z}}.
$$
It is one-to-one because $\pi/2<\alpha_c<\pi$ and the fractional linear map preserves the upper and lower half-planes, with positive values on the positive axis. Use the principal log. The ends are $R,U$ with nontangential departures. The evaluation point is the image of real $t$. Under the exponential map from the strip to the right half-plane, the reflected harmonic mass up to $t+s+\mathrm{i}$ is $2\arctan(e^{\pi s/2})/\pi$. For $p=e^{\alpha_c\Re z}$ the real-part extrema on the upper boundary solve $\cos \alpha_c+(1+B_c)p+B_c\cos(\alpha_c)p^2=0$, and the height turns at $B_c^{-1/2}$, by differentiation. Endpoints, these extrema and the limiting ends enclose every box including the two infinite tails. The minimum of the finite-list expressions in §3 is bounded by minimizing each slack separately, then taking the minimum of the lower bounds. The program uses the smaller height at fixed radius, then minimizes by radius convexity (endpoint or stationary point), and uses the largest radius for the order difference since $\mathcal D_z$ decreases in radius. Outward running minima from the largest lower value make a unimodal step minorant. Its whole peak box is tested for the pure connections. All integrals use positive mass enclosures.

#### A common curved wall at $10^6$

Use $1\le j\le1589$ on **each** half. Let $(a_\sigma,b_\sigma)=(.269,.036)$ on the left and $(.208,.032)$ on the right. Set
$$
 R_j=.0195+1.36(j-1)V,\qquad
 \delta_j=4.519+.006 e^{-100(R_j-.858)^2}+a_\sigma e^{-4R_j}+\frac2\pi\log\tan R_j+
 b_\sigma/R_j+.0061/(\pi/2-R_j),
$$
$$
 q_j=A\sin(R_j+\delta_j V),\quad
 U_j=R_j+\left[\delta_j+6.22+1.35(R_j/1.56)^6\right]V,\quad
 t_j=R_j+(\delta_j-.735)V .
$$
Append $Y$. Here $\delta_j$ measures a delay in height units. Its order increment is denoted by $\delta q_j$. The last term of the width increases the right buffer near the equator.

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

#### Integrating the capped slack

Let $\alpha=\pi/2$. Extend the top and reflected data by the constant cap $\kappa_j$ outside their horizontal interval. On the infinite strip the harmonic average at $t_j$ uses displacement $VZ$ with density $\tfrac12\operatorname{sech}(\alpha Z)$ by the half-plane map. Thus $\mathbb E Z=0$, $\mathbb E Z^2=1$ (the characteristic function is $\operatorname{sech} t$ by the beta integral). Write $\mu_j$ for top slack at the horizontal coordinate $t_j$, $M_r$ for its absolute radial derivative and $B_t=2M_r V\sin t_j>0$. Convexity in radius and $|x''|\le2$ give uncapped slack at least $\mu_j-B_t Z-M_rV^2 Z^2$ on the interval. With $\chi=\exp(-\alpha|\kappa_j-\mu_j|/B_t)$ the extended mean is at least
$$
 \min(\kappa_j,\mu_j)
 -\frac{B_t}{\alpha^2}\sum_{k=0}^6\frac{(-1)^k\chi^{2k+1}}{(2k+1)^2}
 -M_rV^2 .
$$
Apply the cap to the affine term first and use symmetry. Its loss from the central value is $B_t\mathbb E(Z-|\kappa_j-\mu_j|/B_t)_+$. For $Z\ge0$ the seven-term alternating geometric sum starting at $e^{-\alpha Z}$ bounds the density from above. Integrating gives the stated tail.

The strip solution is at most the cap. To bound the loss at the left wall, subtract the nonnegative harmonic solution to its right, zero on horizontal edges, with data $\kappa_j-f_w-\gamma_w+\gamma_w(1-s_w)^2$ on the wall. Use $G_{\rm wall}$ to pull this problem back to the straight half-strip. Writing $T_{\rm left}=(t_j-R_j)/V$, the real preimage $t'$ satisfies $t'>2$ and $t'>T_{\rm left}-.206$. In fact the checks give $T_{\rm left}>2+.206+e^{-2\pi}$, $\sum c_k<.206$, $\sum|c_k|<1$ and $c_1>e^{-2\pi}\sum_{k>1}|c_k|$. Thus $G_{\rm wall}(2)<T_{\rm left}$ and the exponential sum $\sum c_k e^{-k\pi t'}$ is positive. Expand the data in $\cos((2k+1)\alpha s)$ with decay $e^{-(2k+1)\alpha t'}$. The first coefficient of the squared term is
$$
 2\int_0^1(1-Y_0(s))^2\cos(\alpha s)\,ds<.374.
$$
For reproducibility the replay expands the square using product-to-sum. The basic integrals on $[0,1]$ of $\cos(n\alpha s)$ and $(1-s)\sin(n\alpha s)$ are respectively $C(n)=\sin(n\alpha)/(n\alpha)$ and $(1-C(n))/(n\alpha)$, here for nonzero odd $n$. The unperturbed squared term contributes $4(1-C(1))/\alpha^2$. This calculation avoids any numerical integration assumption. Every later coefficient is bounded in modulus by $2(\kappa_j-f_w)$. With $e_L=\exp[-\alpha(T_{\rm left}-.206)]$ the left loss is at most
$$
 \left[\frac4\pi(\kappa_j-f_w-\gamma_w)+.374\gamma_w\right]e_L
 +2(\kappa_j-f_w)\frac{e_L^3}{1-e_L^2}.
$$

The right loss is bounded by $\kappa_j-f_w$ times the harmonic measure of the right wall, using its own $f_w$. To reach that wall from the evaluation point one must first cross the vertical at $U_j-.20V$. By comparison to the straight half-strip extending to the left of that line, the harmonic measure is at most $(4/\pi)e_R/(1-e_R^2)$ where $e_R=\exp[-\alpha((U_j-t_j)/V-.20)]$. This follows from the same expansion with constant boundary value one and coefficients bounded by $4/\pi$. For the straight walls in §§5–7 the identical comparison works with no horizontal offset. Subtraction of both losses gives a strictly positive lower average on every switch. The minimum ratios to the caps exceed $.00230$ and $.00570$ on the two halves. At most eleven steps are active at once.

All these strict tests persist under the $O(1/n)$ changes to real gap cuts. Use the **same translated graph** through each adjusted cut, preserving all intersections with the common top. The harmonic bound above is continuous in the parameters, as are the radius enclosures and cap tests. Rebuild the disk polynomial of §3 on each adjusted domain, keeping at least half the common positive margin at the chosen interior point. Its real part can be kept uniformly bounded on both sides because the original data are uniformly bounded and the approximations can stay above a fixed lower constant. A disk of fixed positive radius about the evaluation point remains inside every sufficiently close domain. The interior gradient bound from its Poisson formula gives a common positive real interval for the denominator estimate. These constants may depend on $P$.

#### Reducing the charge on real subintervals

We now use the same analytic switches for three different support profiles. The unaltered rule is the comparison. For each $j$ we certify an initial length $h_j^*>0$ on which setting $p_j=1$ in the real circle measure costs at most the target error. This statement holds on **any subset of the rows in that segment**. It allows a nonmonotone profile and also a fully delayed charge. The contour proof is applied to the original auxiliary rule.

Here is a bound close to the foot of a left wall. Use the scaled coordinate $u=R_j+V G_{\rm wall}(Z)$ and put $f=f_w$ at this wall, $c=\kappa_j$. The half disk $\Re Z>0$, $|Z|<1/4$ maps inside the domain. In fact the map stays in the half-strip and $|G_{\rm wall}(Z)|\le1/4+2\sum|c_k|<2.25$. The right wall lies farther away by the width formula and the lower bound on $t_j-R_j$ in height units. The replay checks $Y_0(s)\le2.5s$ on $[0,1]$ by bounding its derivative on the initial eight of 256 equal cells and the sine sum directly on the rest. Thus on $Z=\mathrm i s$ the wall allowance is at most $f+5(c-f)|s|$, using $\gamma_w\le-f$. Throughout the half disk,
$$
 \Re A_{\rm sw}(u)\le f+(c-f)\frac{10}{\pi}\Re(-Z\log Z).
 \tag{4.1}
$$
Indeed the right side agrees with this majorant on the diameter. On the semicircle the factor of $c-f$ is at least $(10/\pi)\log(4)/4>1$. For $0\le\theta\le\pi/2$ use
$\log(4)\cos\theta+\theta\sin\theta\ge\log(4)$, since $\theta\cot(\theta/2)\ge\pi/2>\log(4)$ by differentiation. The global cap and the maximum principle prove (4.1). At zero use continuity.

Try $s=2^{-5-k}$, $k=0,\ldots,10$, in that order. Take $h_j^*=V G_{\rm wall}(s)$ at the first success. For the real radii traced from $R_j$ to $R_j+.02V$ let $m_j$ be the minimum of $S(r,0,q_j)$, obtained by clipping $q_j/2$. Require
$$
 0<h_j^*<.02V,\qquad
 f-(c-f)\frac{10}{\pi}s\log s<\min(0,m_j).
$$
All 3,178 switches pass. The preimage coordinate increases on the axis and $-s\log s$ increases in this range. Integrate from the start to bound $1-p_j$ by the exponential with the indicated log cost, using the denominator bound of §3. All inequalities are strict and persist for the adjusted gap cuts.

To see why this suffices even with other active switches, in the expansion of the moments a change at $j$ can first appear at degree $Q_j$. Reaching that parameter contributes all the order shifts through $j-1$. Below $4n$, the difference is divisible by $1-p_j$ and the remaining factors are bounded on the real axis. The number of terms is bounded at fixed power, since both $Q_1$ and the minimum integer gap grow linearly in $n$. The squared exponent bound of §2 with $q_j$ therefore pays for the change at each affected real row separately. At and above $4n$ use the real tail for both positive measures. There are only $n$ rows. The allowed segments are disjoint, ending before the next start, and the support on a modified row changes from $Q_{j+1}$ to $Q_j$. These facts also show that further real subsets need no new contour argument.

The nonmonotone trial keeps the higher charge for the first quarter of each segment, drops to $q_j$ until the segment ends, then returns to $q_{j+1}$. Its count saving is the sum of
$$
 \delta q_j\big[F_\sigma(R_j+h_j^*)-F_\sigma(R_j+h_j^*/4)\big].
$$
Using the entire segment replaces the second argument by $R_j$, the largest saving under this segment test. The charged start then differs from the endpoint used by the analytic switch. The following enclosures are for the resulting guarantees at $10^6$.

| Support profile | $4\sqrt P L/\sqrt{C_{\rm count}}$ |
|:---|:---|
| Before modifying real rows | $[3.80259442694,3.80259443740]$ |
| Nonmonotone | $[3.80259638001,3.80259639047]$ |
| Full segments | $[3.80259703103,3.80259704149]$ |

Both changes lie outside the precise charged-start test for the earlier unmodified profile. Their gains are small and the value $3.805$ remains open. The short real segments do not change the large-power statement of §5.

#### Count for every power

On either half let $u_0$ be the ordinary cut for $q_1$, using $q_1=Y$ for an empty list. Integrate $y$ up to $u_0$, then $q_1$ until $R_1$, then $q_{j+1}$ on $[R_j,R_{j+1})$ with the last interval ending at $\pi/2$. Empty lists charge $Y$ after $u_0$. On an ordinary cell the chord gives a lower integral and evaluation at its conditional mean gives an upper one by concavity. Mass and first moment use $F_\sigma,J$. The zero-radius order is zero, while at $x=4$ the positive root is used. Prefixes use 1,152 cells for the first six powers and 256 at $10^6$, with a cubic angular mesh on the left and a linear one on the right. For the last power subtract the real-interval savings above. The sum of the two resulting costs is $C_{\rm count}$. The weak convergence of the node counts and the proven exponential error bound of §1 give $R_2\ge4L/\sqrt{C_{\rm count}}$.

### 5. Bounded remainder after the leading logarithm

Put $\ell_L=\log(1/L)$, $b_L=2V\ell_L/\pi$, $z_0(u)=A\sin u$ and $C_*=2A/\pi$. We show
$$
 C_{\rm count}\le C_*+C_* b_L+O(L). \tag{5.0}
$$
This strengthens the remainder for the overlapping construction. The delay can be increased near the two ends by an integrable amount in units of $V$.

On each side begin at $L^{3/5}$ and place starts a distance $w_s=W L$ apart up to $\pi/2-L^{2/5}$. Use
$$
 b_j=b_L+\frac{2V}{\pi}\log\frac1{\sin R_j\cos R_j},\quad
 t_j=R_j+b_j,\quad U_j=R_j+2b_j,\quad
 q_j=A\sin(t_j+C_{\rm step} L)
$$
followed by $Y$. Here $C_{\rm step}$ is a sufficiently large absolute constant and $W$ a sufficiently large constant depending on $C_{\rm step}$, both fixed before $L\downarrow0$. The derivative of the delay is uniformly $O(L^{2/5})$ in this range, so the starts, centers and ends are ordered. In particular every width is $O(b_L)$.

Here the following estimates include their indicated moving ranges. For $x=x(u)$, $r=x+2(\cosh V-1)$ and $0\le z\lesssim\sin u$, $u\gtrsim L^{3/5}$,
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

For clarity, the three planar limits printed in the log refer to ordinary polygons, a single alternating cap and the overlapping rule, in that order. By (5.1) the ordinary height tends to $4\sin u$ pointwise in the interior, and it is bounded by four. The ordinary and capped counts therefore tend to $8/\pi$ and $(8/\pi)(1/2+g_0\pi/6)$ respectively. For the latter, integrate $\min(\sin u,g_0)$ on the half interval, splitting at $\pi/3$. The pure cap argument of §3 applies at the two ordinary cuts for all sufficiently small $L$ since the limiting cuts are interior and $2Y>4$. The third construction gives the limiting guarantee $c_*$ by (5.0).

### 8. Exact sign certificates through degree 239

Let $f$ be radial Schwartz, nonpositive outside radius $r_0$ including the boundary, with $\widehat f\ge0$, $f(0),\widehat f(0)>0$. Frequencies are in cycles. The argument in §4 of the main text applies directly to such a test.

In dimension two $e^{-\pi |x|^2}L_j^0(2\pi |x|^2)$ has Fourier eigenvalue $(-1)^j$, by transforming the Laguerre generating function as a Gaussian. For integers $d_j$ write $P_0=A$, $Q_0=B_0$ in the notation of the main text and define
$$
 P_0(t)=\sum_j d_j L_j^0(t),\qquad Q_0(t)=\sum_j(-1)^j d_j L_j^0(t).
$$
The coefficients below are completely specified by the integer arrays in [the verifier](replay.py). Use $t_0=7255197456927240/10^{15}$ for all six degrees from 119 through 239 in the table. At degree 99 use $7255197456936872/10^{15}$. The two older coefficient lists are `ce` and `new_ce` respectively in order of increasing degree.

For $N=139,159$ pad the degree-119 list with zeros through index $N$. For the 39 entries $v_j$ of `odd_moves`, starting at zero, subtract $\lfloor v_j p_0/100\rfloor$ at index $2j+1$ and separately subtract $10^6p_0$ at index 2. Multiply the resulting list by $b_0$ and add $\binom{k_0}{j}$ at indices $N-2j$ for $0\le j\le k_0$. Use $(p_0,k_0,b_0)=(96,17,1)$ at degree 139 and $(100,30,80)$ at degree 159. The perturbations were selected using approximate locations of small values on both rays. Their verification uses only the resulting integers and cutoff.

For $N=199,219,239$ take the list at key $N$ of `certificates` directly. The upstream search optimized both signs together. In a scaled Laguerre basis it minimized a weighted sum of samples at the squared shell radii of the triangular lattice and its reciprocal. The search imposed further inequalities on both rays and added trial locations of intervening minima. This process supplied candidates only. The lists specify the rounded coefficients without any need to recover a numerical optimizer or assume the sampling grid is sufficient.

The integer tests give $-P_0\ge0$ on $[t_0,\infty)$ and $Q_0\ge0$ on $[0,\infty)$ with $P_0(0),Q_0(0)>0$. Thus $e^{-\pi |x|^2}P_0(2\pi|x|^2)$ works at $r_0^2=t_0/(2\pi)$. By §4, $W_2\le t_0P_0(0)/(8Q_0(0))$. The classical converse in main §4 (9), with $D=2$ real dimensions and $L=L(P)$, gives the following bound. By (11) the same bound applies to $R_1^{\rm bos,+}$ at the corresponding $P$.
$$
 \boxed{\sqrt P R_2^+(P)\le
 \underbrace{\sqrt{2t_0 P_0(0)/Q_0(0)}}_{<3.8092512274558294561503\text{ at degree }239}
 \frac{\sqrt P L}{\sqrt2}.} \tag{8.1}
$$

| Degree | Coefficient enclosure | Leaves for $-P_0$ | Leaves for $Q_0$ |
|---:|:---|---:|---:|
|99|$[3.80925122747867,3.80925122747870]$|235|203|
|119|$[3.8092512274761562,3.8092512274761565]$|249|215|
|139|$[3.8092512274757805308,3.8092512274757805311]$|264|230|
|159|$[3.8092512274757653791,3.8092512274757653794]$|262|230|
|199|$[3.8092512274558336159137,3.8092512274558336159140]$|375|360|
|219|$[3.8092512274558331883850,3.8092512274558331883853]$|388|371|
|239|$[3.8092512274558294561500,3.8092512274558294561503]$|519|510|

For degree $N$ multiply the Laguerre sum by $N!$ and convert by the binomial formula. The tail begins at $T=704$ through degree 159, at $1024$ in degrees 199 and 219, and at $1280$ in degree 239. Check nonnegative Taylor coefficients at $T$ for the infinite ray. For $[p/r,q/r]$ substitute $(p+(q-p)t)/r$ clearing $r^N$, then $t=z/(1+z)$ clearing $(1+z)^N$. Nonnegative coefficients suffice to accept a leaf. On an unresolved box the code requires **strictly positive endpoint values** before subdivision. Replace the last polynomial $B_{\rm box}(z)$ by
$$
 (2+z)^N B_{\rm box}(z/(2+z)),\qquad B_{\rm box}(1+2z).
$$
These correspond exactly to the two halves. The right child uses nested additions for the unit shift (Horner multiplication by $1+z$), then binary shifts to dilate by two. Reversing the degree-$N$ array before and after this operation gives the left child. A positive cutoff numerator directs a separate test of $[t_0,8]$ and begins subdivision at 8. Zero begins at 0. The leaf counts concern just this subdivision through $T$. The diagnostic endpoints for the bisections are integer multiples of $2^{-56}$ with a depth guard at 56. A leaf with nonnegative coefficients can have a zero endpoint. Every attempted split checks positivity first. Only integer operations determine the signs. Square roots and endpoint comparisons use outward intervals.

The change in (8.1) strictly reduces the bound at every fixed power. At degree 239 the gap above $c_*$ lies in $[7.28148,7.28151]\,10^{-17}$. The tighter open interval $(7.2814908,7.2814909)\,10^{-17}$ in main §5 lies inside this bracket and concerns the same excess. For degrees 199, 219 and 239 the replay squares the respective printed upper endpoint $a/10^{22}$ and checks $2\,(10^{15}t_0)P_0(0)10^{44}<10^{15}Q_0(0)a^2$ by integer cross multiplication.

## Appendix B. Radial lattice maps and recursive angular counts

The five costs, the order of limits and the normalization and exact power adjustment are defined in the planar chapter, §1. This chapter derives three direct radial formulas, a logarithm-free estimate by local changes of coordinates, and an independent spherical count. A radial band means one annulus of a sampling rule, including any overlap.

### 1. Coordinates and a common counting rule

Write $\omega_D=\pi^{D/2}/\Gamma(1+D/2)$, and let $\mathcal G$ be a lattice of minimum one, used on the **reciprocal** side in cycle frequencies. Write $\Delta$ for its packing density, so its covolume is $\omega_D/(2^D\Delta)$. Define
$$
 B_D=2\sqrt2(D!\Delta)^{1/D},\qquad J_D=\frac{\Gamma(1+D/2)^2}{D!},\qquad
 K=\sqrt{1+2P},\quad T=1+P,\quad c_P=1/(2P).
$$
The main estimate for $D\ge3$ is
$$
 \boxed{\sqrt P R_D(P)\ge B_D(1-O_D(P^{-1/3})) .} \tag{HD1}
$$
These statements take the size limit at **fixed $P$**. Constants in $o(E)$ and $\operatorname{poly}(E)$ can depend on $P$. No joint limit in size and power is asserted. Section 3 gives the explicit constant in (HD8) using a cubic correction on interior cubes and a different phase at each face. The finite results in §2 are independent. The separate obstruction for the earlier tanh family is omitted. The new annular maps in §2.2 use differences of log cosh and an estimate for oblique directions. For example, the radial construction in 24 dimensions at $10^6$ gives $\sqrt P R_{24}>21.054943$.

Throughout, $\mathrm{i}$ denotes the imaginary unit and $i$ alone a band or coordinate index. The normalized volume is $\mathfrak V$. The physical mass is $m_X$. The band endpoints $l_i,h_i$ are distinct from the cube width $H$ in §3. Lattice names in §4 use standard subscripts.

#### Gaussian reduction

Send a physical input of mass $m_X$ at $X$ to a site of mass $\rho=(\sqrt T/K)^D m_X\exp(|X|^2/(2K^2))$ at $x=\sqrt T X/K$. Substitution sends the Gaussian of variance $P$ to itself. From the product calculation in the planar chapter the raw Pearson cost is $K^D$ times the squared norm of the discrepancy for the kernel $\exp(-|x-x'|^2/2)$. Its feature $\Phi(x)(\xi)=\exp(\mathrm{i}\xi\cdot x)$ in standard Gaussian $L^2$ has entire extension of norm $\exp(|\Im x|^2)$ by the Gaussian moment generating function. The inverse change preserves positivity.

Use $s=x/\sqrt{PE}$, where $E\to\infty$ at fixed power. Target norm error $\exp(-E/2+o(E))$. In $s$ coordinates the density is $(E/(2\pi))^{D/2}\exp(-E|s|^2/2)$. Split it into positive pieces. On each use a map $\mathcal F$ having positive Jacobian and injective on a neighborhood of the compact region to be retained. In the image sample the density, including the inverse Jacobian, times the cell volume on the grid of reciprocal $EK\mathcal G/(2\pi)$. A real smooth cutoff between zero and one equals one on the retained region and vanishes off a slightly larger region. Send the cutoff enlargement down to zero **after** the count limit. The cutoff costs below follow from tail estimates on the real domain.

If the sum of image volumes including all overlaps is $\omega_D \mathfrak V$, the site bound is
$$
 m\le E^D\frac{\omega_D^2}{2^D\Delta}\left(\frac K{2\pi}\right)^D \mathfrak V+o(E^D),\qquad
 \boxed{\sqrt P R_D\ge B_D(J_D/\mathfrak V)^{1/D}/\sqrt{1+c_P}.} \tag{HD2}
$$
Tile by cells of diameter $O(1/E)$ in those coordinates. Piecewise smooth boundaries have zero volume. This proves the bound for each fixed enlargement with its volume and then gives (HD2) by continuity and inversion of the count. For any count coefficient $M_{\rm sites}$ take $E$ a fixed fraction below $(m/M_{\rm sites})^{1/D}$ and increase the fraction to one. Normalization and power adjustment apply once to the combined rule.

#### Contours and the infinite sum of frequencies

For the smooth cutoff integral, Poisson summation on the image gives one error integral per nonzero $\gamma\in\mathcal G$. Pull back to real $s$ and, relabeling the signs if needed, use phase $\mathrm{i} EK\ell\, e\cdot\mathcal F$, with $\ell=|\gamma|\ge1$ and $e=\gamma/\ell$. On a deformation to $s+\mathrm{i} y$, the Gaussian, feature and phase give a lower bound for the squared norm exponent in units $E$ equal to
$$
 |s|^2-K^2 |y|^2+2K\ell\,\Im(e\cdot\mathcal F(s+\mathrm{i} y)). \tag{HD3}
$$
A multiplier of modulus $\le\operatorname{poly}(E)\exp(Eb/2)$ subtracts $b$ here. Throughout, the complex continuation of $s\cdot s$ is bilinear. Contours use only the analytic integrands after discarding the real cutoff collar. Test against arbitrary unit vectors. Stokes' theorem on the cylinder of deformation requires the top and all connecting sides. Those sides move in the same complex direction as the interior. For **compact deformations** the volumes and first derivatives are bounded independently of $\ell,E$ at fixed power. Whole-space translations have infinite unweighted volume. For them we use Gaussian domination, as detailed in §2.

Each fixed real derivative order $j$ of the image density times feature has integrated norm at most a polynomial in $E$. This follows by the chain rule on compact coordinate patches, polynomial Gaussian moments and differentiation of the Gaussian integrals defining the windows. For an even analytic radial window at zero one may use Cauchy estimates on a complex ball of radius $E^{-1}$ there and on the real compact region. The complex bounds below at this scale are polynomial. Thus integration by parts gives $\operatorname{poly}_j(E)\ell^{-j}$. For $\ell>\exp(\eta E)$ sum this with $j>D+1/\eta$, using the lattice point bound $O_{\mathcal G}((1+u)^D)$ up to length $u$. For the other $O_{\mathcal G}(\exp(D\eta E))$ shifts we prove a uniform per-mode bound $\operatorname{poly}(E)\exp(-E/2)$. Since the rule does not depend on $\eta>0$, this suffices. This also justifies summation in the Hilbert space. In each use, the zero mode is the cutoff integral and the discarded real mass has norm at most its absolute mass.

### 2. Three direct lattice rules

#### 2.1. A single ball with a corrected arc integral

Take $R_*>R>1$, retain $r=|s|\le R$, and put
$$
 \epsilon=\frac1{10 R_*(K^2+1/3)},\qquad
 \mathcal F(s)=s\int_0^1\left(\sqrt{R_*^2-t^2 s\cdot s}
                    -\epsilon(R_*^2-t^2s\cdot s)\right)dt.
$$
The radial eigenvalue is $\lambda-\epsilon\lambda^2>0$ for $\lambda=\sqrt{R_*^2-r^2}$, by integrating in the radius. Its averages give positive tangential eigenvalues. The principal square root is analytic through our contour. Translate to $z=s+\mathrm{i} y e$ with final $y=\lambda/K$ depending on the real radius.

For the square-root part write $\chi=e\cdot s$, $w_t=\sqrt{R_*^2-t^2z\cdot z}$ and $b_t=\sqrt{R_*^2-t^2r^2}$. Then $\chi\Im w_t\le0$ and
$$
 \Re w_t\ge\sqrt{b_t^2+t^2 y^2}
 \ge b_t+\frac{t^2y^2}{(1+\sqrt2)R_*},\qquad
 \Re\frac{(\chi+\mathrm{i} y)^2}{w_t}\le \frac{\chi^2}{b_t}-\frac{y^2}{2 R_*}.
$$
In the first chain use $y\le R_*$. In the last bound the cross term has favorable sign and $\Re(1/w_t)\ge1/(2R_*)$. Indeed $|\arg w_t|\le\pi/4$ and $|w_t|^2\le R_*^2+t^2(r^2+y^2)\le 2R_*^2$. This retains a second positive contribution from the height. With $C_a=1/(1+\sqrt2)+1/2$, integration of the real directional derivative $\Re(w_t-t^2(\chi+\mathrm{i} y)^2/w_t)$ gives at least
$\lambda+(r^2-\chi^2)/(3R_*)+C_a y^2/(3R_*)$.
Here $\int_0^1(b_t-t^2r^2/b_t)dt=\lambda$. The polynomial subtraction in this derivative costs exactly $\epsilon[\lambda^2+2(r^2-\chi^2)/3+y^2]$.

Average this derivative from height zero to $y$. It is at least
$$
 \lambda+\frac{C_a y^2}{9R_*}
 -\epsilon(\lambda^2+y^2/3),
$$
since the perpendicular coefficient is nonnegative. At full height the result is at least $\lambda$ by $10 C_a>9$. Throughout the motion it is at least $\lambda/2$. Multiplying by $y$ bounds the imaginary phase from below. Thus (HD3) is at least $R_*^2$ on top, and at least $r^2=R^2$ on the sides since $Ky\le\lambda$. The unwindowed real tail is sufficient. Send $R,R_*$ down to one. The normalized image volume becomes
$$
 \mathfrak V=\left(\frac\pi4-\frac{2}{3\cdot10(K^2+1/3)}\right)^D. \tag{HD4}
$$
This reduces the image radius at every finite power compared with the previous denominator 22. The log calls the rule “bent-arc”.

#### 2.2. Radial bands with an inward tail estimate

**The phase used on the annuli.** Put
$$
 k=1.27,\qquad h=.61,\qquad C_h=2kh,\qquad \delta=.472,\qquad
 U(z)=\frac{\log\cosh(k(z+h))-\log\cosh(k(z-h))}{C_h}.
$$
The principal logs are analytic on a neighborhood of $|\Im z|\le 1$, since both hyperbolic cosines have positive real parts there. Equivalently $U$ is the average of $\tanh(k(z+s))$ for $-h\le s\le h$. It is odd, increasing on the real line, tends to $\pm1$ at the two real ends and has imaginary part of the sign of $\Im z$ in this strip. The spread of the transition and the estimate in oblique directions below change the price of the interface.

For $(U_b,\delta_b)=(U,.472)$ and also for the central pair $(\tanh(.78\,\cdot),.645)$ we have
$$
 2\delta_b\upsilon\,\Im U_b(x+\mathrm{i}\upsilon)
 \ge (\upsilon^2-x^2)_+,\qquad x\in\mathbb R,\quad |\upsilon|\le1.\tag{HD5}
$$
Only $0<u=|\upsilon|\le1$, $Z=x^2/u^2\le1$ need checking. For the central pair set $X=2(.78)u$. The inequality reduces to
$$
 (1-Z)(\cosh(X\sqrt Z)+\cos X)\le4(.645)(.78)\operatorname{sinc}X,
 \qquad \operatorname{sinc}X=\sin X/X .
$$
Use the continuous value at zero. For the new pair set $X=2ku$, $q=C_h/(2\delta)$ and $T=q u(1-Z)$. Twice the product of the first hyperbolic cosine and the conjugate of the second at $x+\mathrm i u$ is
$$
 \cosh(X\sqrt Z)+\cosh C_h\cos X+\mathrm i\sinh C_h\sin X.
$$
Its argument in $(0,\pi)$ equals $C_h\Im U(x+\mathrm i u)$ by continuity from zero. Since $0\le T<\pi$, the argument is at least $T$ if the imaginary part after rotation by $-T$ is nonnegative. After dividing by $u$, the test is
$$
 2k\sinh C_h\operatorname{sinc} X\cos T
 \ge [\cosh(X\sqrt Z)+\cosh C_h\cos X]q(1-Z)\operatorname{sinc} T .
$$
Interval subdivision on the two unit squares accepts 41 central and 350 log cosh boxes, using monotone sinc on $[0,\pi]$ by differentiating $\sin X-X\cos X$.

**Mesh and windows.** Each row of `radial_lists` gives $(N,b_w,t_0,t_*,d_1,d_2)$ with $b_w\ge1$. For $1\le i\le N$ write
$$
 \xi_i=(i-1)/N,\quad
 t_i=t_0+(t_*-t_0)\xi_i[1+(1-\xi_i)(d_1+d_2\xi_i)],\qquad
 l_i=\sin t_i,\quad z_i=\cos t_i .
$$
For instance at $10^6$ in dimension 24 the row is $(123,1.266882766,0.060284623,1.570064099,0.831458213,-0.523709317)$. Use $l_0=0$, $\lambda_0=1$, $h_{N+1}=1$ and set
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
 \beta_i=.999\min\left(\frac{m_i}{2\lambda_i},
 \frac{\lambda_i(1-b_w^{-2})}{4(H_i-m_i)}\right).
$$
For the angular estimate put $\sigma_o=.23$, take $\delta_i^*=\delta/(1-\sigma_o\tau_i/r_i^\flat)$, and check positivity of this denominator. Use the radial image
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
These give $\mathcal F(s)=s f_i(r)/r$. The central map extends at zero by oddness of its radius. On the retained sets $f_i'>0$, since $2\beta_i(H_i-m_i)<\lambda_i$ and the added phase terms have positive derivatives. The endpoint radii are checked, with positive inner radius for each noncentral band. This gives the required injectivity and orientation on small enlargements. The price is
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

For a CDF integrate the density along a horizontal ray from the nearer real tail, using the complement on the right. Its modulus is bounded by one plus a constant times $\exp(E K^2(\zeta^2-(\rho-a_j)^2)/(2b_w^2))$. The reflected term uses the larger $(\rho+a_j)^2$. The preceding corrections cover all positive growth. At the top the central map therefore suffices. For $i>0$ and $r\ge m_i$ the lower exponent after the corrections is at least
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

#### 2.3. Improvement of a Gaussian shell list by a cubic first map

This variant is used at $P=100$ in dimensions 12, 16 and 24. Here the data are pairs $(t_i,\theta_i)$ from the optimized lists in the replay, with the angles $t_i$ stored first. Use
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

Use the maps $\lambda_i s$ for $i>0$. The analytic continuation in $s$ comes from the integral of the translated Gaussian density over a fixed exterior. At height $y$ in direction $e$ the modulus costs the real probability times $\exp(E y^2\cot^2\theta_i/2)$. Work with the whole real integral of each tail separately after discarding the difference off the retained set. For a grid of scale $\lambda\ge\lambda_i$ translate to height $\lambda_i/(K W_i\ell)$. The lower exponent is at least
$$
 r^2+(d_i(r)_+)^2+\lambda_i^2/W_i\ge\sin^2 t_i+\cos^2 t_i=1
$$
by minimizing in $r$. This covers both tails of each noncentral rule.

For the first map take $\mathcal F(s)=(1-\beta r^2)s$, with $0<\beta<1/6$. It is increasing in radius on a neighborhood of the retained ball. Use the polynomial phase on the full space in each pulled-back integral, without any global inverse assumption. For $y=\tau/(K\ell)$ the imaginary part of the phase function satisfies
$$
 \Im(e\cdot\mathcal F(s+\mathrm{i} y e))= y[1-\beta(r^2+2(s\cdot e)^2-y^2)]\ge y(1-3\beta r^2).
$$
Take $\tau=1$ for the unrestricted Gaussian. For $V_1$ take $\tau=.739,.787,.876$ respectively in dimensions 12, 16, 24. Optimizing the height together with the cubic coefficient recovers some of the loss from the negative term proportional to $r^2$. Set $M_1=1-6\beta\tau$ and $A_1=2\tau-W_1\tau^2$. Here $\ell\ge1$ allows the bound $-K^2 W_1 y^2\ge-W_1\tau^2$. The exponent is at least
$$
 M_1 r^2+(d_1(r)_+)^2+A_1
 \ \ge\ \frac{M_1\sin^2 t_1}{\cos^2\theta_1+M_1\sin^2\theta_1}+A_1 .
$$
The verifier chooses $\beta$ by equating the right side to one, capping at $1/6$ and multiplying by $0.99999999$. It checks the resulting strict inequality. In all these full-space shifts the real quadratic coefficient stays positive throughout the translation. Consequently faces at infinity vanish, and the estimates after integration cost only a polynomial, using a fixed larger ball and quadratic decay beyond. The price in (HD2) becomes
$$
 \mathfrak V=(h_1-\beta h_1^3)^D+\sum_{i=1}^{N}\lambda_i^D(h_{i+1}^D-l_i^D).
$$
The gain over the same list with a linear first map is strictly positive.

### 3. A cubic correction and an explicit leading bound

Here is a quantitative version of (HD1). For this result take $b_w=1.17$ and use $U,\delta$ of §2.2 on each face. We use the interior slack of the quadratic chart to reduce its volume. A second refinement at the end of the calculation allows different cube widths in different regions. Let
$$
 I_\alpha=\frac1{\omega_D}\int_{|s|<1}(1-|s|^2)^\alpha ds
 =\frac{\Gamma(1+D/2)\Gamma(1+\alpha)}{\Gamma(1+D/2+\alpha)}
 \quad(\alpha>-1),\qquad d_0=D/2.
$$
Thus $I_{d_0}=J_D$. Define
$$
 C_{\rm base}=\frac{D(D-1)}{36} I_{d_0-1}
  +\frac{3D/2-1}{12}(I_{d_0-2}-I_{d_0-1}),\qquad
 C_{\rm face}=2D\left[b_w+\frac{\delta}{b_w^2}(1+U(b_w))\right]I_{d_0+1/2}.
$$
For a fixed $\theta>0$ use cube width $H=\theta K^{-1/3}$. We prove
$$
 \mathfrak V\le J_D+C_{\rm base}H^2+\frac{C_{\rm face}}{KH}
      +o_D(K^{-2/3}). \tag{HD7}
$$
For fixed $\theta$ the little-oh can also depend on $\theta$. The minimizing choice $\theta=(C_{\rm face}/(2C_{\rm base}))^{1/3}$ gives
$$
 \limsup_{P\to\infty} P^{1/3}
 \left(1-\frac{\sqrt P R_D(P)}{B_D}\right)
 \le \frac{3 C_{\rm base}^{1/3} C_{\rm face}^{2/3}}{2 D J_D}. \tag{HD8}
$$
Indeed $(1+c_P)^{-1/2}=1+O(P^{-1})$ and $K^{-2/3}\sim(2P)^{-1/3}$. The face cost uses the local scale on both the retained collar and the integrated coordinate correction.

#### Boxes and phase

Set $R_c=\sqrt D(H/2+2b_w/K)$. Tile by $Q=H(j+[-1/2,1/2]^D)$ with $j\in\mathbb Z^D$, retaining cubes meeting the ball of radius $1+2R_c$. Denote coordinate enlargement by $Q^{+v}$. Use weights $W_Q$ given by convolving the indicators with a Gaussian of standard deviation $b_w/(K\sqrt E)$ in each coordinate. These products of interval probabilities sum to one on the full tiling. On the unit ball reaching missing cubes requires displacement at least $2R_c$, and outside it the original Gaussian suffices. The omission costs $\operatorname{poly}(E)e^{-E/2}$ in norm.

Write $c$ for the center, $\xi=s-c$, $v_s=1-|s|^2$. A cube is interior when $1-|c|^2\ge8R_c$. On these cubes put
$$
 a_Q^2=1-|c|^2,\qquad c_Q=c,\qquad
 b_Q^2=\max_{s\in Q^{+2b_w/K}}v_s.
$$
On the others put $c_Q=0$, $b_Q=1$ and $a_Q^2=H+\max_{s\in Q^{+2b_w/K}}(v_s)_+$. These other cubes lie in a layer of thickness $O_D(H)$, hence all $0<a_Q,b_Q\le1$ for large $K$. Retain $Q^{+b_w b_Q/K}$ for integration, with a real cutoff on a slightly larger box inside $Q^{+2b_w/K}$. A real omission inside the larger box has squared exponent at least $|s|^2+b_Q^2\ge1$ from one coordinate. Beyond the larger box the same argument uses distance at least $2b_w/K$.

Let $\iota_Q$ be one on interior cubes and zero on the others. With the bilinear convention of §1 put
$$
 \mathcal A_Q(s)=a_Q\xi-\frac{(c_Q\cdot\xi)\xi-c_Q(\xi\cdot\xi)/2}{a_Q}
       -\iota_Q\frac{(\xi\cdot\xi)\xi}{6a_Q},\qquad
 (\mathcal F_Q)_j=(\mathcal A_Q)_j+
 \frac{\delta a_Q^2}{K b_w^2}
 \sum_{\alpha\in\partial_j Q}
 U\left(\frac{K(s_j-\alpha)}{a_Q}\right). \tag{HD9}
$$
Here $\partial_j Q$ consists of the two scalar endpoints in coordinate $j$. The base derivative has symmetric part
$$
 (a_Q-c_Q\cdot\xi/a_Q)I-
 \frac{\iota_Q}{6a_Q}(|\xi|^2 I+2\xi\xi^t).
$$
It is positive on the enlarged cube for large $K$ since on interior cubes $|c\cdot\xi|\le a_Q^2/8$ and $|\xi|^2/a_Q^2\le R_c/8=o(1)$. Each added derivative is diagonal and nonnegative. Integration along segments gives injectivity. Interpolation to the positive symmetric part gives positive determinant.

Move by $\mathrm i t a_Q e/K$ for $0\le t\le1$. Before window and face corrections, (HD3) equals
$$
 |s|^2-t^2a_Q^2+2t\ell(a_Q^2-c_Q\cdot\xi)
 -\frac{\iota_Q t\ell}{3}
 \left(|\xi|^2+2(e\cdot\xi)^2-\frac{t^2a_Q^2}{K^2}\right).
$$
The coefficient of $\ell$ is nonnegative by the preceding size bounds. Use $\ell=1$ and bound the last term below by $-\iota_Q t|\xi|^2$. On interior cubes at $t=1$ the other terms sum to $1+|\xi|^2$, leaving at least one after the cubic subtraction. The other cubes have $|s|^2+a_Q^2\ge1$ at the top. Each coordinate window is a CDF difference. Its growth in the squared exponent is at most the sum over its endpoints of
$$
 \frac{a_Q^2}{b_w^2}
 \left((t e_j)^2-\frac{K^2(s_j-\alpha)^2}{a_Q^2}\right)_+ .
$$
Each term is paid by (HD5) with $\upsilon=t e_j$, since replacing $t e_j$ by $e_j$ in the phase factor only increases its nonnegative contribution.

On a connecting side the face coordinate lies at distance $b_w b_Q/K$ from its interval. Use its real suppression $b_Q^2$ and charge growth at most $t^2 a_Q^2/b_w^2$ by direct horizontal integration, ignoring the favorable phase correction in this coordinate. Pay for the others as on top. For interior cubes the residual beyond $|s|^2+b_Q^2$ is at least
$$
 a_Q^2\big(7t/4-t^2(1+b_w^{-2})\big)-t|\xi|^2\ge0
$$
for all sufficiently large $K$, since $|c\cdot\xi|\le a_Q^2/8$, $|\xi|^2/a_Q^2=o(1)$ and $b_w^2>4/3$. For the remaining cubes $c_Q=0$ and $b_w\ge1$ suffice. This proves the contour estimate. A rigid translation of each box has only these faces up to sets of side measure zero.

#### Volume calculation

All matrix norms below are Euclidean operator norms. On interior cubes $v_s\asymp a_Q^2\gtrsim_D H$, since $|\xi|\le R_c$. Write $a_Q=a_c$ temporarily and $b_c=a_c-c\cdot\xi/a_c$. The skew part of $D\mathcal A_Q$ is $(c\xi^t-\xi c^t)/a_c$, of rank at most two, with squared norm
$w_c=(|c|^2|\xi|^2-(c\cdot\xi)^2)/a_c^2$.
Write $\mathcal A_2$ for the degree-two truncation. Then
$$
 \det D\mathcal A_2=b_c^D+b_c^{D-2}w_c,\qquad
 b_c^2-v_s=|\xi|^2+(c\cdot\xi)^2/a_c^2.
$$
The cubic derivative has norm at most $|\xi|^2/(2a_c)$ and trace $-(D+2)|\xi|^2/(6a_c)$. The other columns have size $O_D(a_c)$, so this changes the determinant by $O_D(H^2 a_c^{D-2})$ by multilinearity. The total difference from $v_s^{d_0}$ is bounded by $O_D(H^2 v_s^{d_0-2})$. This majorant after division by $H^2$ is integrable precisely in the indicated range $D>2$. Away from the boundary, Taylor expansion gives the quadratic terms
$$
 d_0 a_c^{D-2}(|\xi|^2+(c\cdot\xi)^2/a_c^2)
   +a_c^{D-2} w_c
   -\frac{D+2}{6}a_c^{D-2}|\xi|^2 .
$$
On the unexpanded cube the mean of $\xi\xi^t$ is $H^2 I/12$. Summing by Riemann integration gives $C_{\rm base}H^2$ after division by $\omega_D$, first on compact inner balls and then on exhaustion by the integrable bound. The ideal volume missing from these interior cubes and the uncorrected contribution of the other cubes are both $O_D(H^{1+d_0})=o(H^2)$.

For completeness, expanding the determinant by its added diagonal entries gives one term per subset of coordinates, each a principal minor of the base times the corresponding product of derivatives. The base and the added derivatives are uniformly bounded. In one coordinate the integral of an added derivative is $O(a_Q^2/K)$ by total variation. Terms with at least two entries and collar intersections thus total $O_D((KH)^{-2})$. On noninterior cubes all single-entry and collar costs are $O_D(H/(KH))$ by the layer volume. Cutoff enlargements disappear in the fixed-power count limit.

On compact inner balls $b_Q/a_c\to1$ uniformly. The collar volume, weighted by the base determinant, contributes per coordinate and per unit cube volume
$(2b_w a_c^{D+1}+o(1))/(KH)$. For one diagonal entry integrate from the left enlarged end to the right enlarged end. The increase of each $U$ is
$1+U(b_w b_Q/a_c)+o(1)$, since $KH/a_c\to\infty$. The corresponding minor tends uniformly to $a_c^{D-1}$ in absolute difference. This gives
$$
 \frac{2\delta a_c^{D+1}(1+U(b_w))+o(1)}{b_w^2 KH}
$$
per coordinate per unit cube volume. The bounds just given are uniformly $O_D(1/(KH))$ even near the sphere, so exhaustion and Riemann integration give $C_{\rm face}$. This proves (HD7).

The coefficient of $I_{d_0-1}$ in $C_{\rm base}$ has fallen from $D^2/24$ to $D(D-1)/36$. The bracket in $C_{\rm face}$ has fallen from $1.29+.502(1+\tanh 1.29)/1.29^2$ to $1.17+.472(1+U(1.17))/1.17^2$. The old and new brackets lie respectively in $[1.85083259549,1.85083259552]$ and $[1.81393778806,1.81393778809]$. Thus both leading terms decrease strictly for every $D\ge3$. For the six dimensions in the tables the replay evaluates (HD8) using $I_{d_0-1}=2J_D$ and $I_{d_0-2}-I_{d_0-1}=2D J_D/(D-2)$.

#### Different widths in different regions

There is a further analytic improvement of (HD8). Write $\langle f\rangle=\omega_D^{-1}\int_{|s|<1}f(s)\,ds$ and $v=1-|s|^2$. The two integrands obtained above are
$$
 A(s)=\frac{D(D-1)}{36}v^{d_0-1}
     +\frac{3D/2-1}{12}(1-v)v^{d_0-2},\qquad
 B(s)=2D\left[b_w+\frac{\delta}{b_w^2}(1+U(b_w))\right]v^{d_0+1/2}.
$$
Thus $\langle A\rangle=C_{\rm base}$ and $\langle B\rangle=C_{\rm face}$. We have
$$
 \limsup_{P\to\infty}P^{1/3}
 \left(1-\frac{\sqrt P R_D(P)}{B_D}\right)
 \le \frac{3}{2D J_D}\langle A^{1/3}B^{2/3}\rangle
 < \frac{3}{2D J_D} C_{\rm base}^{1/3} C_{\rm face}^{2/3}.
 \tag{HD10}
$$

Indeed, partition a fixed large box containing the closed unit ball in its interior into finitely many equal macro cubes of side $a_0$. Choose a positive constant $\theta$ on each macro cube. Divide each of its edges into $\lceil a_0 K^{1/3}/\theta\rceil$ equal parts. The new widths are $H=(\theta+o(1))K^{-1/3}$ uniformly for this fixed partition. Convolve every small cube with the same Gaussian as before. Additivity of integrals preserves the partition of unity even where two grids do not align. The omitted complement of the large box has a fixed positive distance to the ball, so the same tail estimate applies. Use the maximum $R_c$ in the retention test and the individual $R_c$ for interior classification. The boundary layer still has thickness $O(K^{-1/3})$. All phase estimates apply separately on each box, and the volume proof by integration on compact subsets and exhaustion now gives
$$
 \limsup_{K\to\infty} K^{2/3}(\mathfrak V-J_D)
 \le \langle A\theta^2+B/\theta\rangle .
$$
There is no extra count on a macro face, as every individual cube already pays for all its faces.

On a compact inner ball approximate the positive continuous minimizer $(B/(2A))^{1/3}$ by these piecewise constant choices and use 1 elsewhere. This is justified by first fixing the inner ball, taking the macro mesh to zero and using boundedness of the choices and their reciprocals for that ball. Then exhaust the full ball, using integrability of $A+B$ on the omitted region. Optimizing pointwise and using the same power conversion as in (HD8) proves the first inequality. The second is strict by Hölder since $A/B$ is nonconstant. The replay compares this uniform-width bound (HD8) and also checks (HD11). Formula (HD10) needs no numerical quadrature.

For explicit endpoints let $a=D(D-1)/36$, $c=(3d_0-1)/12$, and take $b=2D(1.81393778809)$, an upward bound for the face prefactor. Put $\alpha=d_0-1/3$. Then $A^{1/3}B^{2/3}\le b^{2/3}v^\alpha(c+(a-c)v)^{1/3}$. Jensen for the concave cube root under the normalized $v^\alpha$ weight and the ratio $I_{\alpha+1}/I_\alpha$ give the upper bound
$$
 \frac{3 b^{2/3} I_\alpha}{2D J_D}
 \left(c+(a-c)\frac{d_0+2/3}{D+2/3}\right)^{1/3}.
 \tag{HD11}
$$
For even $D$ use $I_\alpha=\prod_{j=1}^{d_0}j/(j+\alpha)$. For $D=3$, Hölder gives $I_{7/6}^3\le I_1^2 J_3$ with $I_1=2/5$. Cubing (HD11) thus permits entirely rational comparisons with the following upper endpoints, using $\pi>3.14159265$ for $J_3$. See the rational calculation in the replay. These bound the coefficient of the **relative** loss in the limsup. The logarithm-free power remains $P^{-1/3}$.

| $D$ | T152 | Cubic with one width (HD8) | Regional widths (HD11) |
|---:|---:|---:|---:|
| 3 | 2.852525024 | 2.648535999 | 1.811895 |
| 4 | 2.720467628 | 2.468494924 | 1.964000 |
| 8 | 2.901660258 | 2.559218592 | 2.377704 |
| 12 | 3.156008674 | 2.760872299 | 2.655975 |
| 16 | 3.386476839 | 2.950991797 | 2.878898 |
| 24 | 3.779089530 | 3.280753512 | 3.237319 |

#### Why Taylor matching alone runs into a second-order error

For these cubic tilings the strictly positive face and base terms balance at $H\asymp K^{-1/3}$. There is a local obstruction even to replacing the quadratic map by a smoother map matching the target metric through second order. Suppose a $C^3$ real chart had
$$
 (D\mathcal F)^t D\mathcal F=(1-|c+\xi|^2)I+o(|\xi|^2)
$$
at an interior center $c$. Rotate the range to make its derivative at zero $a_c I$. The linear metric identity forces the quadratic Taylor term to be that of (HD9). Indeed a difference with zero symmetric gradient has zero second derivatives by differentiating the skew relations and cycling the three indices. Rotate coordinates so $c$ lies along the first axis, and restrict to the first two coordinates $(x_1,x_2)$. The derivative of the quadratic term has first two columns orthogonal with equal squared lengths $|c|^2(x_1^2+x_2^2)/a_c^2$ on this plane. Thus the symmetric gradient $E_{ij}$ of the first two components of the cubic term restricted to this plane must equal
$$
 -\frac{1+|c|^2/a_c^2}{2a_c}(x_1^2+x_2^2)I_2.
$$
This violates $\partial_{11}E_{22}+\partial_{22}E_{11}-2\partial_{12}E_{12}=0$, which follows by commuting partial derivatives. The same obstruction applies if one demands a pointwise lower metric bound in every direction and a volume excess $o(|\xi|^2)$, since then all squared singular values must match to that order. This calculation concerns that local test. Other phase estimates and gluing methods are outside its scope. An exponent above $1/3$ remains open here.

### 4. The reciprocal lattices

The last column gives certified floors of the benchmark. All coordinates and code parameters in this section are local to the lattice descriptions.

| $D$ | reciprocal | $\Delta$ | $B_D$ |
|---:|:---|:---|---:|
|3|FCC $D_3$|$\pi/(3\sqrt2)$|4.649789|
|4|$D_4$|$\pi^2/16$|5.548080|
|8|$E_8$|$\pi^4/384$|8.969507|
|12|Coxeter–Todd $K_{12}$|$\pi^6/(720\cdot27)$|11.643672|
|16|Barnes–Wall $BW_{16}$|$\pi^8/(40320\cdot16)$|14.775974|
|24|Leech $\Lambda_{24}$|$\pi^{12}/12!$|21.369873|

Here are direct checks of the packing inputs, independent of any optimality assertion. Write $D_j$ for the index-two sublattice of $\mathbb Z^j$ of even coordinate sum. Its minimum distance is $\sqrt2$. Adjoining the all-halves translate in dimension eight halves the covolume and preserves the minimum.

For the two intermediate cases see also the [lattice constructions in Conway and Sloane](https://neilsloane.com/doc/Me108.pdf). In twelve real dimensions take six copies of $\mathbb Z[\omega]$, $\omega^2+\omega+1=0$, with a unit vector of length one. Modulo 2 this is the field of four elements. Restrict the residue vector to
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

For **optimality of the limiting coefficient** we invoke the sharp Fourier bounds of [Viazovska in dimension 8](https://arxiv.org/abs/1603.04246) and [Cohn, Kumar, Miller, Radchenko and Viazovska in dimension 24](https://arxiv.org/abs/1603.06518). The relevant input is sharpness of the Fourier relaxation. The Fourier converse in main §4 (9) therefore gives
$$
 \sqrt P R_D^+(P)\le B_D\sqrt P L/\sqrt2,\qquad D=8,24.
$$
The ratio tends to 1. No corresponding optimality assertion is made here for dimensions 3, 4, 12 and 16, and no finite-$P$ equality follows for 8 or 24.

### 5. Recursive spherical quadrature

The spherical rule below improves several entries over the direct maps. It uses Gaussian quadrature recursively in the directional coordinates. The recursion keeps track of the residual radius at **every** angular step.

The notation in this section is local. In particular $b$ is the radial Hilbert feature parameter and $x$ is a scaled squared radius. Use the radial notation and the Hilbert feature from the planar chapter, §§1–2. For $0<x\le4$ and $0<f\le1$ define $z(x,f)$ by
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
giving the same exponent. Sum errors by positivity at previous levels and the polynomial radial weight bound in the planar chapter. The exact-direction radial error was proved there. This proves the norm estimate uniformly even for late nodes very near a pole.

**Count.** The normalized counting measure of the Gauss–Jacobi node angles tends to the uniform law. Indeed for weight $(1-t^2)^\alpha$ the diagonal of the normalized multiplication matrix is zero and the link from index $k-1$ to $k$ is
$$
 \sqrt{\frac{k(k+2\alpha)}{(2k+2\alpha-1)(2k+2\alpha+1)}}\longrightarrow\frac12 .
$$
For example, integration by parts in the Rodrigues formula for $(1-t^2)^{-\alpha}(d/dt)^k(1-t^2)^{k+\alpha}$ gives leading magnitude $\Gamma(2k+2\alpha+1)/\Gamma(k+2\alpha+1)$ and squared norm equal to $k!$ times that magnitude times $\int_{-1}^1(1-t^2)^{k+\alpha}dt$. Ratios of monic norms give the stated link. The fixed-length trace argument of the radial proof now gives the moments of $\cos\Theta$ for uniform $\Theta$. For a precise recursion divide the remaining count by $n^{j-1}$ at dimension $j$. It is a bounded function of $x,f$. Where $z(x,f)$ is bounded below away from zero, node counts diverge uniformly and the angular averages converge uniformly for the compact continuous family of limiting inner integrands. Where $z$ is small the first factor is bounded by $z/2+1/n$ at $j\ge3$, times a uniformly bounded remaining count after scaling. Induction from the final polygon proves uniform convergence to the continuous recursion, including the zero faces. Weak convergence of the radial node counts proves (SQ2).

In particular as $P\to\infty$, $z(x,f)\to2\sqrt{x(4-x)f}$ for fixed positive $x,f$ by expanding the defining expression divided by $L$ to $x+z^2/(4xf)$ and using monotonicity in $z$. The bound $z\le4$ permits dominated convergence. For $D=3$ the resulting count is $\int 4x(4-x)d\nu/\pi=8/\pi$ since the first two moments are 1 and 2 and $\mathbb E\sin\Theta=2/\pi$. Thus the limiting scaled guarantee of this rule is $2\sqrt2\,\pi^{1/3}$.

#### A smaller certified spherical count by convex interpolation

Let $g$ denote $\log f$. For fixed $x>0$ the order in (SQ1) is **increasing and convex** in $g$. Put $G_x=4L-2(a-b)x$. The optimal $v$ satisfies $2bxf(v\sinh v-\cosh v+1)=G_x$. Differentiation at the optimizer gives
$$
 \partial_g z=G_x\,\frac{\cosh v-1}{v(v\sinh v-\cosh v+1)}.
$$
Here $v$ decreases in $g$, and the fraction decreases in $v$. Indeed the derivative numerator for the quotient omitting $1/v$ simplifies to $(\cosh v-1)(v-\sinh v)<0$. Products of nonnegative increasing convex functions are increasing and convex. Thus the product in (SQ2), holding every other increment fixed, is convex increasing in each independent increment $\log\sin^2\Theta_j$. This proves the same fact for the count still to come at any given state.

Use the equally spaced grid $g_j=-0.092j$ for $0\le j\le216$, $f_j=e^{g_j}$. Equivalently sample an angle uniformly on $[0,\pi/2]$ and take $\log\cos^2$ of it. On the cell from $u=\arccos\sqrt{f_j}$ to $v=\arccos\sqrt{f_{j+1}}$, use the chord in the **logarithmic** variable. The probability is $2(v-u)/\pi$. The larger endpoint $g_j$ receives conditional weight at most
$$
 \frac{1}{0.092}\log\left(\frac{J_c(v)-J_c(u)}{(v-u) f_{j+1}}\right),\qquad
 J_c(t)=(t+\sin t\cos t)/2
$$
by Jensen applied to the log. Give it that weight and the rest to the smaller endpoint. The tail goes to the final state. Clipping the sum of state indices at 216 only increases the result. Formally, first replace each independent increment in the continuous product by its two-point upper rule, then clip cumulative sums by monotonicity. This ordering avoids requiring convexity of a rounded approximation.

There are 176 equal radial angle cells in $x=2-2\cos u$. Let $[l,r]$ be a cell and $\bar x$ its exact conditional mean under $\nu$. The primitives for mass and first moment are $(u+\sin u)/\pi$ and $(u-\sin u\cos u)/\pi$. For each fixed residual state the order is concave in $x$ by (SQ1). The relative slope of its tangent at $\bar x$ lies between
$$
 s_-=-2(a-b)/G_{\bar x},\qquad s_+=1/(2\bar x).
$$
For the first bound differentiate $[G_x+2bxf(\cosh v-1)]/v$ at fixed optimizer. For the second use $(\cosh v-1)/(v\sinh v)=\tanh(v/2)/v\le1/2$. These tangent factors $1+s(x-\bar x)$ are positive throughout the cell. Divide each order by its value at $\bar x$. AM–GM bounds the product of $D-1$ resulting factors by $(1+s(x-\bar x))^{D-1}$ for the mean of their slopes. Its conditional expectation is convex in $s$, and at either extreme an upper bound is the chord in $x$ evaluated at $\bar x$. Use the larger of those two chord values. In the three cells at each end, use instead the uniform upper order from replacing $G_x$ by $G_l$ and the other $x$ in the numerator by $r$ with multiplier one.

For each resulting state bound $Z_j$ take any positive trial $v$ in the variational formula. The verifier proposes a rational $v$ by integer interpolation on a table of approximate values of $v\sinh v-\cosh v+1$. It checks $v>0$ and uses only the interval evaluation of the variational upper bound. No table error estimate is needed. Start with the vector $Z$ and at each new dimension multiply the transition average componentwise by $Z/2$, using the entry at state zero for the price. Multiply by the upper cell factors and masses, then sum. Transition probabilities, orders, recursions and cell products use upward integer rounding on the $10^{-24}$ grid (the final products keep both factors of the grid). This proves all 28 spherical entries in the log. Their improvement is in the integration bound on this construction.

## Appendix C. The marked comparisons and their ordinary LP lower bounds

For each of 33 dimensions the list pair `arrays[d]` contains the upper array at index 0 and its independent lower array at index 1. The first 17 rows treated here, $3$–$7$ and $43$–$54$, are Paper B v3.9. Sections C4–C7 cover the 16 retained middle rows. Throughout Appendix C, $d$ denotes real dimension and $D$ can be a local endpoint or a mesh denominator. Equation numbers in C2 refer to C1.

**Scope of the geometric input.** The spatial conclusions for the exact arrays are inputs as explained in §9. This appendix gives the reductions, the continuous covering method and the lower-measure arguments. Names in angle brackets refer to the corresponding upstream Paper B algorithms and records. For instance, ⟨cert50.txt⟩ and ⟨dual50.txt⟩ are stored here as `arrays[50][0]` and `arrays[50][1]`. No such files are needed by [the Paper F replay](replay.py). The columns $n,m$ in the following certificate table denote polynomial degrees, independent of the alphabet size.

| $d$ | Fourier scale $s$ | $h$ | $q$ | $C$ | $u$ | $\alpha$ | $\tau$ | $n$ | $m$ | Profiles |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 1.10 | 1.62 | 0.71 | 12.90 | 0.760000 | 0.56 | 0.00 | 119 | 30 | 12 |
| 4 | 1.15 | 1.67 | 0.68 | 24.50 | 0.639000 | 0.68 | 0.42 | 41 | 18 | 5 |
| 5 | 1.22 | 1.79 | 0.65 | 48.00 | 0.517000 | 0.71 | 0.32 | 41 | 18 | 5 |
| 6 | 1.28 | 1.79 | 0.45 | 84.00 | 0.413000 | 0.74 | 0.33 | 39 | 18 | 4 |
| 7 | 1.35 | 1.91 | 0.44 | 143.00 | 0.324300 | 0.77 | 0.34 | 41 | 18 | 4 |
| 43 | 2.49 | 6.22 | 0.35 | 183402911.00 | 0.000002716905 | 0.92 | 0.70 | 179 | 21 | 1 |
| 44 | 2.52 | 6.33 | 0.35 | 259063553.00 | 0.000001901769 | 0.92 | 0.70 | 179 | 21 | 1 |
| 45 | 2.54 | 6.45 | 0.35 | 365553666.00 | 0.000001330091 | 0.92 | 0.70 | 179 | 21 | 1 |
| 46 | 2.56 | 6.56 | 0.35 | 515296690.00 | 0.000000929515 | 0.92 | 0.70 | 179 | 21 | 1 |
| 47 | 2.58 | 6.68 | 0.35 | 725672444.00 | 0.000000649076 | 0.92 | 0.70 | 179 | 21 | 1 |
| 48 | 2.61 | 6.79 | 0.35 | 1020976586.00 | 0.000000452907 | 0.92 | 0.70 | 179 | 21 | 1 |
| 49 | 2.63 | 6.90 | 0.35 | 1435148323.00 | 0.000000315796 | 0.92 | 0.70 | 179 | 21 | 1 |
| 50 | 2.649220 | 7.02 | 0.35 | 2015564623.00 | 0.000000220039 | 0.92 | 0.70 | 239 | 22 | 1 |
| 51 | 2.670540 | 7.13 | 0.35 | 2828318984.00 | 0.000000153214 | 0.92 | 0.70 | 239 | 22 | 1 |
| 52 | 2.691665 | 7.25 | 0.35 | 3965550889.00 | 0.000000106612 | 0.92 | 0.70 | 239 | 22 | 1 |
| 53 | 2.712600 | 7.36 | 0.35 | 5555631264.00 | 0.000000074138 | 0.92 | 0.70 | 239 | 22 | 1 |
| 54 | 2.733351 | 7.47 | 0.35 | 7777298212.00 | 0.000000051523 | 0.92 | 0.70 | 239 | 22 | 1 |

**Rounding at the closest comparisons.** Write $B$ here for the rational upper estimate from the origin calculation and $c$ for the LP origin cost. For these six rows the strict upper numerator is $\lfloor10^{15}B\rfloor+1$ and the lower numerator is $\lfloor10^{15}/c\rfloor$. The following floors allow an independent check by discarding the final six digits before adding one on the upper side.

| $d$ | $\lfloor10^{21}B\rfloor$ | $\lfloor10^{21}/c\rfloor$ | $10^{15}(L_d-U_d)$ |
|---:|---:|---:|---:|
| 49 | 315796274634540 | 315796376727071 | 101 |
| 50 | 220039197762680 | 220039266737679 | 68 |
| 51 | 153213574495825 | 153213618610972 | 43 |
| 52 | 106612313789574 | 106612336053595 | 22 |
| 53 | 74137663991586 | 74137670598049 | 6 |
| 54 | 51522849965109 | 51522851405291 | 1 |

In dimension 54 the numerators are $51522849+1=51522850$ and $51522851$. The remaining unit is a lower margin for the density comparison. For dimension 3 the degree is 119 and the upper estimate has $\lfloor10^{21}B\rfloor=758997273747429929296$, giving the strict numerator $75899727375$ on scale $10^{11}$.

### C1. Marked squares with polynomial radial profiles

For $d\in\{3,4,5,6,7,43,44,45,46,47,48,49,50,51,52,53,54\}$ the coefficients in this package prove $W_d<U_d<L_d\le\Delta_{\rm LP,d}$. Table C gives the numbers. This section proves the first inequality. C2 specifies how to check the hypotheses on continuous domains, and C3 proves the last inequality independently.

#### Normalization and ordered integrals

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

#### Sampling at arbitrary centers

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

##### Charging mark deviations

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

#### A test oriented by a pair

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

#### Sufficient inequalities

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
$VF(0)\ge u(H(0)-R_0)+M(u-u^2/W)$, hence $uM+s_0\le u^2M/W$. The two guards justify division. The same constants apply to every law, proving (6) for the supremum. The two checkers ⟨fixed.py⟩ and ⟨fixed_high.py⟩ use a rational lower enclosure of $s_0$ for both the guard and the quotient. Each takes the floor of the resulting upper estimate times $10^{11}$ for the five smaller dimensions or $10^{15}$ in 43 through 54 and adds one, so the reported decimal is strict even for an integral product.

#### Polynomial Gram matrices and affine center rows

Set $x_t=(t-h)/q$, $g(t)=(1-x_t^2)_+^2$ and $\mathbf p(x)=(1,x,\ldots,x^{p-1})^\top$. The five smaller dimensions use the profile counts in the certificate table above. For degree $\ell$ take vectors $u_{\ell,i}$ with Gram matrix $A_\ell$ and set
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

#### Scalar specialization in dimensions 43 through 54

For these twelve dimensions use nonnegative numbers $p_\ell$ with $p_0>0$. Set $P(z)=\sum_\ell p_\ell P_{\ell,d}(z)$ and $f_\ell(t)=\sqrt{p_\ell}g(t)$. With $\theta=.12$ take
$$
 L(w)=C\sqrt{p_0}(1+\theta(Y-1)),\qquad
 R_0=C^2p_0,\quad D_1=\theta R_0,\quad D_2=\theta^2 R_0 .
$$
This gives $\mathcal K_t=g(r)g(s)P(z_t)$ and $D_f(t)=P(1)g(t)^2$. Use the constant $E=M-D_2/u>0$. Since $Y\le1/u$, (3) follows from the same computation. The midpoint map is spherical at each distance. Equations (4) through (6) apply without any changes. In particular these twelve upper tests require no information from the separate lower tests. Only the final comparison uses both endpoints.

### C2. Spatial inequalities of the v3.9 certificates

Use the notation of C1. The upstream spatial checker takes a finite Gram and Fourier certificate, constructs its own radial multipliers, and proves (4) and (5) on the entire continuous domains. All sign and rounding decisions use integer or rational operations. Timing is separate.

#### Dimensions 3 through 7

##### Input and origin tests

For dimension $d$, the two lists in `cert{d}.txt` are a header
$$
 (d,100\sigma,100h,100C,10^6u,100q,100\alpha,100\tau,n,m,p)
$$
and integer numerators with common denominator $10^{32}$. Read $n+1$ Laguerre coefficients $\lambda_i$, then $R_0,D_1,D_2$, the $p$ entries of $\eta$, the $p$ entries of $\zeta$, and finally $p(p+1)/2$ entries of each $A_\ell$ for $\ell=0,\ldots,m$. Within each upper triangle advance by row, then by column from the diagonal to column $p-1$, using zero-based indices. For example, ⟨cert3.txt⟩ has two center rows, each of length equal to the profile count. ⟨fixed.py⟩ checks the dimension, lengths, integer types, parameter ranges, nonzero center minor and every rational pivot of the full degree-zero block and the remaining radial matrices. A positive pivot followed by a positive definite Schur complement proves positive definiteness by completing the square.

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

#### Sampling smooth functions

After origin and tail tests, truncate the approximation of $\pi$ to 130 decimal places. Use $Q=10^{150}$. Flooring coefficients and multiply-divides in Horner evaluation at arguments of magnitude at most one costs at most $2/Q$ per coefficient. For $K(\sqrt y)$ use powers of $y/64$, with successive coefficient ratios $-64\pi^2/[2i(2i+d)]$. At $y=64$ the term of index 80 has absolute value checked below $10^{-52}$, with later terms decreasing. Use terms through 79. Perturbing $\pi$ changes the exact characteristic function by less than $2\cdot10^{-129}$ on the table. Angular coefficients are exact rationals before flooring.

The argument $Y_F$ in the Gaussian evaluation lies in $[0,68]$ and has error below $10^{-127}$, including the effect of truncating $\pi$. Approximate $\exp(-Y_F/128)$ through degree 102 with initial series error at most $1/103!$, then square seven times. Each squaring amplifies the error by at most three plus $1/Q$ for flooring. The checked absolute monomial sum for $V_*$ weighted at 68 is less than $10^{83}$. Its derivative is bounded throughout by $119\cdot10^{83}/68$. In total the direct $H$ error is below $10^{-42}$.

For a table of mesh denominator $G'$ interpolate on blocks of 16 samples with stride $\lfloor G'/400\rfloor$. Integer Lagrange weights have common denominator $15!$ times the fifteenth power of the stride. The checked absolute row sums after division are below $10^6$. The product estimate in C3 bounds the interpolation error by $\sup |f^{(16)}|/(16\cdot400^{16})$. The characteristic function gives a bound $4^{16}$ for radial derivatives of $K$ through order 16. In squared radius each derivative shifts ball dimension by two and has factor $-\pi^2/[2(d+2)]$ with the current dimension. Thus all these derivatives have magnitude at most one in squared radius. In particular $|J''|\le4$ there.

For $H$, Laguerre orthogonality gives
$$
 \|F\|_2^2=(2\sigma^2)^{-d/2}\sum_i \lambda_i^2 L_i^\beta(0).
$$
The code checks $\sqrt{v_d}\|F\|_2<300$ by squaring twice with an upper volume enclosure. Since $|F|=2F_+-F$ and $F_+$ is supported inside the unit ball, absolute coordinate moments give for even $k$
$$
 \sup |H^{(k)}|\le |H^{(k)}(0)|+2(2\pi)^k\sqrt{v_d}\|F\|_2 .
$$
Take $k!$ times the origin power coefficient of degree $k$, using one spare unit for the $\pi$ error by the scaled coefficient sum. The code checks bounds $10^8$ and $10^{19}$ at orders 6 and 16. These estimates, the row bound, and the final flooring give absolute sample errors below $10^{-22}$.

#### Radial coefficients and all marks

In ⟨radial.py⟩ set $G=12800$, $\delta=1/G$, $T=10^{21}$ and $S=2^{34}$. Use half-open cells. Write $b_*=h+q$ and $t_{\min}=h-q$. The multiplier vanishes from $2b_*+0.1$ onward. In each cell the two nonnegative stored ordinates divided by $S$ define the linear interpolant for $\mu/p_0$. Use the following dimension-three menu.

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

##### Chord losses

On a cell with second derivative bounded by $B_2$, the chord error is at most $B_2\delta^2/8$. This also holds piecewise with a continuous first derivative.

* For $H$ use centered differences. An order-$k$ difference divided by $\delta^k$ averages the $k$th derivative shifted by a sum of $k$ uniforms on $[-\delta/2,\delta/2]$, by repeated integration. The variance bounds the error at the center by $k\delta^2\sup|H^{(k+2)}|/24$. Thus absolute fourth differences with $10^8\delta^6$ added bound $\delta^4|H^{(4)}|$ using neighboring maxima, including the extra chord loss $10^8\delta^6/8$. The next step uses at most $1/12+1/8$ of the fourth derivative bound for second differences and their chord. For each cell take both endpoint second differences and fourth differences within one step of either endpoint. The nested maxima in `fourth`, `second` and `base` cover all shifts. The pads of 100 and 200 on scale $T$ exceed the sample and flooring errors with difference weights of absolute sums 16 and 4. Four steps of table overhang suffice on both sides.
* For each of the three window polynomials, multiply by $(1-x^2)^2$ or $(1-x^2)^4$ before taking two derivatives in $x$. On each of the 16 segments $x=(j+z)/8$ for $-8\le j<8$ and $0\le z\le1$, convert the differentiated polynomial $\sum_k d_k z^k$ of degree at most $n'$ to Bernstein ordinates $\sum_{k\le i} d_k\binom ik/\binom{n'}k$. Their largest absolute value bounds the derivative in $x$ on that segment. For the two terms contributing to $\mathsf c_1$, add their upward-rounded chord allowances on each segment before taking any maximum over segments. For dimensions 3, 4, 6 and 7 take the maximum over all segments touched by the two adjoining cells, clipping segment indices into $[0,15]$. For dimension 5 use the global maximum. Divide by $q^2$ for the radial derivative and round each chord allowance up. The first derivatives match zero at the cutoffs. Inside, $|x|\le1$, every floored scalar prefactor has magnitude at most $50000T$ and the degree before the window factor is at most 22. The normalized window has at most one unit of error, its square at most two, and each Horner step costs at most two including coefficient flooring. In dimension three, $2(23\cdot 50001+46)+10$ units per product suffice. Even their sum for the two products in the linear term fits the $10^7$-unit reserve, including final floors. In dimensions four through seven the script checks the sharper prefactor bound $10T$. The same estimate with $11$ in place of $50001$ fits the $10000$-unit reserve. Outside, the product is exactly zero.
* For $J_t=J(\beta_\parallel^2t^2/4)$ the second derivative is bounded by $2\pi^2/(4(d+2))<1$ from the second moment of the difference of two ball coordinates. At each knot use the minimum over immediate neighboring samples and the knot itself, within one scale interval, subtracting $\delta^2/8$ and ten fixed-point units and clipping at zero. This bounds $J_t$ below throughout either adjoining cell in the interval. It works for a varying nonnegative multiplier without charging a derivative of that multiplier. At scale switches construct both one-sided lists.
* The tapered transform divided by its origin is a convex combination of two characteristic functions with coordinate second moment in angular frequency units at most $\pi^2/(d+2)$. The loss parameter $A$ stored as `loss` divided by $T$ exceeds $10u\kappa/(d+2)$. Hence $|J_u''|\le2A$ by the second moment of the difference of independent samples, and $\sqrt{J_u}$ is Lipschitz with constant $\sqrt A$ by Cauchy–Schwarz. The stored charge uses the floor of $Tu/N_\alpha$ and an approximation to $T[\omega K(\alpha t)+\tau K(t)]$. The latter has error below four units and magnitude below $4T$. Since $N_\alpha>10^{-4}$ and $u<1$, the reserve $10^7$ covers all these floors and sample errors. Subtract also $A\delta^2/2$ with the division floored, then drop values at most $16A\delta^2$ to zero. If one end survives, the true square root there exceeds $4\sqrt A\delta$, so at the other end it exceeds $3\sqrt A\delta$. Zero at that other end is then a valid padded ordinate. When both ends are zero, positivity suffices.

##### Quadratics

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

#### Triangle domain and integer arithmetic

⟨cover.cpp⟩ sorts sides $x\le y\le z$. At least two windows must be active for (4) to require checking. Thus $x<b_*$, $t_{\min}<y<b_*$, $z<2b_*$, and either $x>t_{\min}$ or $z<b_*$. Start with equally sized sorted blocks of 512 grid steps and reject blocks only by these necessary conditions, sorting, or $z\le x+y$ using both upper endpoints on the right. Half-open ownership excludes unsorted lower indices even at ties. All eight equal children of an undecided block are considered. Equality in a triangle inequality is retained. Counts include internal nodes after geometric rejection. Every open width-one cell increments the actual failure count, including after the limit on diagnostic lines.

All real intervals use integer endpoints divided by $S$. Form product extrema over four corners in signed 128-bit arithmetic. For division by a positive interval pick the denominator end according to each numerator sign. Implement floor division by subtracting one for negative nonmultiples or using the arithmetic right shift for $2^{34}$ in C++20. For the ceiling with a positive divisor, add one to the truncating quotient only for a positive nonmultiple. On the power-of-two path add one to the arithmetic shift whenever any of the low 34 bits are set. Neither rule needs to negate a minimum-width integer. If the second interval in a product lies on one side of zero, multiplying by it preserves or reverses the order of the first interval. Use the corresponding extreme of the first interval and select the second endpoint according to its sign. Otherwise the four-corner test applies directly. Squaring also uses nonnegativity. The ellipsoid coefficients use rational division since the scale need not be divisible by 10,000.

Reads, EOF, dimensions, both nonnegative multiplier lists, scale components, positive divisors, query domains, interpolation weights, wide reductions and conversion to `int` are guarded even under `-DNDEBUG`. Errors report to standard error and return one. The build contract is `g++ -O3 -DNDEBUG -std=c++20 -fsanitize=signed-integer-overflow -fno-sanitize-recover=all cover.cpp -o cover`. Both paths use this build. The interval sums, differences, magnitudes, table padding and triangle-face shifts use checked `__int128` operations before narrowing. Values outside the symmetric range $[-(2^{63}-1),2^{63}-1]$ call `fail()` independently of sanitizer instrumentation. The default standalone check compiles its own executable. Only `--trust-local-build PATH` enables reuse, which replay restricts to its private fresh build. Each full-width corner product has magnitude at most $2^{126}$, reduced before addition. Grid lengths are below 600,001. The five smaller dimensions start at level nine, the other twelve at ten. Subcenter weights sum to at most 32. The weighted numerator uses 128 bits. Each multiplier is capped at $3\cdot10^{17}$. Slopes are formed wide and narrowed with a range check. The gradient loss is wide from its first addition and final wide comparisons use only small grid and index factors. Even $200^3$ roots times $1+8+\cdots+8^{10}$ nodes fits the counters. For the sampled functions the input range limit for a function value is $10^7 S$, with nonnegative curvature entries capped at $2048 S$. Scale and product conversions are checked in addition to these bounds. The native stream is written and read on the same 64-bit Linux host.

##### Function tables

⟨boxes.py⟩ samples $J$ on $[0,32]$ with denominator $N=16000$ in all five dimensions. In dimensions four through seven it also samples each upper entry of $Z$ on $[-1.04,1.04]$ with denominator $D=40000$. For a polynomial of degree $m$ with common coefficient denominator $A$ use integer samples on scale $AD^m$. Start with $m+1$ consecutive exact values and take forward differences through order $m$. The last difference is constant. Adding each higher difference to the preceding one in ascending order advances the entire column by one grid step. Thus after rescaling to $S$ and flooring, angular values have one-sided error below one unit. Ball square samples have absolute error below two units.

For mesh denominator $m'$ the integer $\mathrm{dd}$ bounds $S\sup|f''|/(m')^2$ in a cell. Use 4 as a global second derivative bound for $J$. For an angular entry take the maximum absolute second difference at its two endpoints plus $\lfloor S B_4/D^4\rfloor+12$. Include one exterior node at either end. For
$Z_{ij}=\sum_l a_lP_{l,d}$, use
$$
 B_4=\sum_{l\ge4}|a_l|P_{l-4,d+8}(c_*)
 \prod_{k=0}^3\frac{(l-k)(l+d-2+k)}{d-1+2k}.
$$
Here $c_*=1.05$. This covers the two extra knots as well as the nominal range. Indeed differentiating the normalized Gegenbauer polynomial gives $l(l+d-2)/(d-1)$ times $P_{l-1,d+2}$. Each normalized polynomial has modulus at most one on $[-1,1]$ by the addition formula. It has nonnegative Taylor coefficients at one by repeated differentiation, and parity gives the negative side. Thus the displayed expression bounds the fourth derivative on the enlarged interval. The second difference at a node costs at most $1/12$ of the scaled fourth derivative bound and the chord between nodes at most $1/8$. Twelve units cover floors and value errors.

Pad interpolated values by $\lfloor \mathrm{dd}/8\rfloor+4$ units. Derivative bounds are the stored secant plus or minus $(\mathrm{dd}+5)m'$ on scale $S$, by the mean value theorem. Include both partial edge cells of a crossing query using their interior knots and the larger pad, plus every full cell between them. For negative rectangular arguments extend $J$ by $J(\max(0,y))$ and include zero in the slope hull. On triangles this agrees with the required term.

##### Joint polynomial enclosure

At fixed cosine the unwindowed polynomial is $\sum_{i,j} Z_{ij}(z)u^i v^j$ in the normalized radii. Symmetry permits ordering the origins by swapping both variables together with their gradients. Choose a nearest origin to the midpoint of each radial interval. To translate one coordinate to origin $o$, sweep down from the highest power to degree $k+1$, adding the current coefficient times $o$ to its predecessor, for $k=0,\ldots,p-2$. The first sweep gives the remainder and the coefficients of the quotient by $X-o$. Iteration gives all shifted coefficients. Each interval operation is outward. When the variable is $4(X-o)$, divide each quotient entry by four after its use in a sweep. This scales the final bivariate coefficients by $4^{-i-j}$.

###### Dimensions four through seven

Use origins $-3/4,-1/2,-1/4,0,1/4,1/2,11/16,7/8$ and unscaled differences. Translate every fourth cosine knot, starting from the integer floors plus one unit on the upper side. The new mesh is $4/D$. Translate also symmetric intervals bounding the fourth derivatives with allowances $\lfloor S B_4(4/D)^4\rfloor+1$ for each original component. This works because translation is linear and independent of the cosine. In each cell take the larger absolute endpoint second difference of the translated samples and add the translated fourth derivative bound. The same $1/12+1/8<1$ estimate gives a valid $\mathrm{dd}$. Widen the endpoint hull by $\lfloor\mathrm{dd}/8\rfloor+1$ for values and the endpoint difference by $\mathrm{dd}$ before multiplication by $D/4$ for derivatives. The two outermost cells supply extra samples and are excluded from queries.

Group 16 consecutive cells by hull and use a binary tree of hulls. Include the groups touched at either boundary, extracting odd left and even right boundaries before ascending. Scalar and multiplier ranges use the same tree rule. Odd last children may be retained or duplicated. Evaluate the shifted matrices by nested Horner. For $R\mapsto uR+c$ the partial updates as $R+uR'$ using the old $R$. Contract the derivative matrix for the cosine partial and apply the chain rule. Point tests use the original polynomial and fine cosine table. In one fine cell all components share the same interpolation weights. The sign of the knot difference orders the two results, so evaluate at both argument endpoints and add the common cell pad. A crossing uses the full query.

###### Dimension three

Here $p=12$ and the angular degree is 30. Use 33 origins $o_i=i/16$ for $-16\le i\le16$. For a cosine node $z_0=k/1024$ put
$$
 a=4(u-o_i),\qquad b=4(v-o_j),\qquad c=16(z-z_0).
$$
The integers $k$ are the union of the step-16 grid from $-1024$ to $1024$, step-4 grids on $896\le |k|\le1032$, and all integers with $992\le |k|\le1032$. The exact Legendre recurrence in ⟨boxes.py⟩ expands $P_{\ell,3}(z_0+c/16)$ in powers of $c$. Floor each coefficient on scale $U=2^{46}$. In ⟨cover.cpp⟩, start each symmetric $A_\ell/R_0$ entry with its floor on scale $S$ and one unit above. Apply the scaled radial translations before forming each angular coefficient.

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

##### Acceptance rules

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

#### Dimensions 43 through 54

#### Data, transforms and tails

The next sections describe only the scalar specialization in dimensions 43 through 54. The notation $m_b$ below denotes the multiplier $\mu$ for spherical scale $b$. Each cert file contains two lists. The first, in order, is
$$
 (d,A_s s,100h,100C,10^{12}u,100q,100\alpha,100\tau,100\theta,0,0,n,m).
$$
Use $A_s=100$ and $A_f=10^{32}$ through dimension 49, then $A_s=10^6$ and $A_f=10^{80}$ from dimension 50. The second list contains $A_f f_j$ for $0\le j\le n$ and $A_f C^2p_j$ for $0\le j\le m$. Define
$$
 g(t)=(1-((t-h)/q)^2)_+^2,\quad l=h-q,\quad b_*=h+q .
$$
In ⟨fixed_high.py⟩ let $\beta=d/2-1$ and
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

#### Accurate samples with integer arithmetic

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

#### All radii and marks

Use $G=12800$, $T=10^{30}$ and $S=10^8$. All rows have $q=.35$, $\alpha=.92$, $\tau=.70$. Here $B$ is the kernel $\mathcal B$ of the marked proof and $v=\alpha^d$. Write $m_b$ for its $\mu$ at the selected spherical scale. Use $b=.80$ for $t<1$ and one thereafter. In each half-open cell interpolate the two integers linearly, multiplying by $p_0 A_Z/S$ to recover $m_b$. Other multipliers are zero. Beyond $2b_*+.1$ all vanish. Scale and window boundaries align with the grid.

Write $Y=w/u$. The radial inequality without the multiplier has the form
$$
 a_t+\ell_tY+j_t\frac{(Y-1)^2}{Y(1-\kappa w)},\quad
 a_t=H(t)+2Cp_0(1-\theta)g(t),\quad
 \ell_t=2Cp_0\theta g(t)-P(1)g(t)^2,\quad j_t=uE B(t).
$$
**Scale convention.** In (5), $(w-u)^2/w=u(Y-1)^2/Y$. The code uses the charge in the normalized variable as explained below.

In particular au floors **$uE/[v(1+2\tau)+\tau^2]$** on scale $T$. The integer k in base approximates $T(vK(\alpha t)+\tau K(t))$. The mark-dependent center is paid from $E=H(0)-(2\theta+\theta^2/u)C^2p_0$ before this multiplication by $u$. This uses the same $E$ as (5).

##### Chord allowances

For grid spacing $\delta=1/G$, the interpolation loss for a twice differentiable function with second derivative bounded by $A$ is $A\delta^2/8$. The same applies piecewise with continuous first derivative. We use this result for separate coefficients before multiplication by unbounded or variable mark factors.

For H use centered finite differences. The order-$j$ centered difference divided by $\delta^j$ is the average of the $j$-th derivative shifted by a sum of $j$ uniforms on $[-\delta/2,\delta/2]$, by repeated integration. Its error at the center is at most $j\delta^2\sup|H^{(j+2)}|/24$ by the variance of the shift. For orders 6, 4, 2 in succession add the bound on the next derivative of order two higher, all in scaled units $\delta^j H^{(j)}$. This pays both the difference loss $j/24$ and the chord loss $1/8$ for that derivative between adjacent nodes, since $j/24+1/8<1$. Start with $10^{10}\delta^8$. For order four use the largest sixth estimate within two nodes and for order two the largest fourth estimate within one. These ranges cover the respective shifts for a node. Taking both endpoints covers each intervening cell. Finally subtract one eighth of the maximum second estimate within one node at each endpoint for the chord of $H$. Seven extra samples on both ends suffice. Pads 200, 100, 200 on scale $T$ cover flooring and sample errors in the three differences, whose absolute coefficient sums are 64, 16 and 4.

The two window functions $g,g^2$ have $|g'|\le2/q$ and absolute second derivatives at most $8/q^2$. In the scaled coordinate $x=(t-h)/q$ the second derivatives inside are $12x^2-4$ and $8(1-x^2)^2(7x^2-1)$. The first derivatives are continuous at the cutoffs. The code subtracts separate constant and linear chord allowances near the support. Window and scalar flooring costs at most a few units per term since both linear prefactors and $P(1)$ are at most one. The pads of 10000 and 100 also cover the final division floors. Thus a and l in base are lower ordinates for the first two coefficients.

For the half-radius test $J(b^2 t^2/4)$ the second derivative is bounded by $2\pi^2/(4(d+2))<1$ using the second moment of the sum of two independent ball coordinates. At each endpoint take the least of the neighboring samples with $\delta^2/8$ and ten units removed. The result at either endpoint is a lower bound throughout the cell, since both samples enter the minimum. Clipping to zero uses positivity. This allows the multiplier to vary linearly without a derivative penalty from its slope.

For $j_t$, the tapered transform divided by its origin is a convex combination of two ball characteristic functions. Its underlying coordinate second moment in angular frequency units is at most $\pi^2/(d+2)$. Write $A$ for the integer loss in the code divided by $T$, strictly above $10uE\kappa/(d+2)$. Then $|j''|\le 2A$ by the second moment of the difference of two independent frequency samples, and $\sqrt j$ is Lipschitz with constant $\sqrt A$ by Cauchy–Schwarz. Subtract $A\delta^2/2$ and $10^7$ fixed-point units, with the division rounded down in the loss. The latter reserve covers all flooring and sampling errors since the denominator exceeds $10^{-4}$, the normalized k error is below $4/T$, its magnitude below four, and the prefactor below $2\cdot10^4$. Drop results at most $16A\delta^2$ to zero and omit the charge beyond the table at radius seven for dimensions 43 and 44 or eight for dimensions 45 through 54. If one end survives then its true square root exceeds $4\sqrt A\delta$, so the other end has true square root above $3\sqrt A\delta$, giving room for the reserve there too. Two zero ends are valid by positivity.

##### Two quadratic tests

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

#### All triangles

⟨boxes_high.py⟩ feeds tables to the scalar path of ⟨cover.cpp⟩, which sorts sides $x\le y\le z$. If at most one window is nonzero, (4) follows from nonnegative midpoint terms. Otherwise $l<y<b_*$, $x<b_*$, $z\le x+y<2b_*$, and either $x>l$ or $z<b_*$. Cover this region with half-open boxes on the radial grid, starting with widths $k=1024$ grid steps. Use ordered indices, retaining ties, and reject by inactivity or $z_{\min}>x_{\max}+y_{\max}$. Every undecided box yields all eight children before the same filtering. No test splits a grid cell. This covers both kinds of collinear boundary, positive sides tending to zero, exact support cutoffs and scale switches.

##### Direct box test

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
from the floored square sample before negation. The ceiling pays the chord loss by the second-derivative bound above. The **$1+1=2$** additional units pay separately for the absolute square-sampling error and the integer floor in the conversion to $B_0$. The latter is conservative on the lower side. The code in ⟨boxes_high.py⟩ rounds the curvature allowance upward independently of these two units.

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

Both ⟨boxes_high.py⟩ and ⟨Paper B replay.py⟩ require the abscissa $-32767999999999/32768000000000$, displacement $1/32768000000000$, the separate curvature, sampling and rounding allowances, $P_3$, the exact scaled auxiliary bound $B_1P_3/D^5$ and the retained increment. The table construction checks the increment actually added. Convert every angular upper ordinate from scale $B_1$ to $10^8$ by a ceiling division, including for negative values.

Keep the signed padded ordinates through interpolation. For a whole range take the largest ordinate at any covered grid node including both rounded outer nodes, using a binary tree of hulls. This bounds the piecewise linear interpolant. Cap the upper bound by zero for $-J$ and by the rounded global bound for $Z$. An angular term with either window identically inactive can be omitted before cosine division. Use the upper window product for a positive angular upper bound and the lower one for a negative bound. The resulting lower sum at scale $10^8$ proves (4) when nonnegative.

##### Second test in the central cube

For $k\le32$ the checker can also close boxes by a multilinear estimate. ⟨cube.py⟩ uses $[\ell,r]=[h-.09,h+.17]$. Every triple there forms a triangle. Indeed $r^2<2\ell^2$ is checked, so every angle is acute and the cosine increases in either adjacent length. On this cube the scale is one, and the multiplier is continuous and linear in each cell by the matching endpoint assertion.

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

##### Native checks and replay

The scalar path in ⟨cover.cpp⟩ validates lengths, scale codes, matching interior multiplier knots, the stream end and table ranges. With $G=12800$, write $b=G(h+q)$. The last possible top-level box ends no later than $1024\lceil2b/1024\rceil$. Its indices and the maximum squared-median lookup are checked from the header before traversal.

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

Both paths count each tested node after geometric rejection. Every unproved width-one box increments the native unresolved counter. The executable prints all levels and the counters and fails on a nonzero unresolved count. The driver in ⟨native.py⟩ reads both totals from that output. The upstream driver ⟨Paper B replay.py⟩ compiles once with `-DNDEBUG` and fatal signed-overflow checks, then runs each row sequentially. It verifies level order, child count bounds, sums, final unresolved counts, strict endpoint arithmetic, ⟨expected.txt⟩ and all 182 lines in ⟨levels.txt⟩. The Paper F replay checks the level records and totals separately.

**Checks on the spatial input.** The native tests in Paper B (⟨mutation.py⟩ and ⟨mutation.log⟩) cover 8,281 interval products and 8,281 quotients, negative fractional products, invalid meshes and range errors. For each of dimensions 50 through 54 a synthetic scalar table has unit multipliers, with a zonal value of one quarter at a window maximum. Setting both copies of the multiplier to zero at each of the two knots `mid` and `mid+1` preserves continuity but breaks the inequality. In each row the native control reports zero open boxes and the damaged table reports ten. These interventions test the spatial verifier. Paper F uses their cleared results and independently reruns the ten angular and kernel guard changes per dimension using the actual coefficients, in addition to its own changes to the coverage records. Only the interventions run by Paper F count toward the 160 in §9.

### C3. Ordinary LP measures for the 17 v3.9 rows

Use the Fourier phase $-2\pi i x\cdot\xi$ and half-ball volume $V$ of C1. The ordinary Cohn–Elkies value $\Delta_{\rm LP,d}$ is the infimum of $VF(0)/\widehat F(0)$ over radial admissible tests with $F\le0$ at distances at least one, $\widehat F\ge0$ everywhere and both origins positive. These are independent tests from those for the marked upper bound.

If $\mu$ is positive with unit mass at zero, remaining support at radii at least one and $\widehat\mu\ge(D/V)\delta_0$, then
$$
 (D/V)\widehat F(0)\le\int\widehat F\,d\widehat\mu=\int F\,d\mu\le F(0).
$$
Thus $D\le\Delta_{\rm LP,d}$. For Schwartz functions the pairing follows immediately from evenness. For continuous admissible pairs with both decays $O((1+|x|)^{-d-\delta})$, $\delta>0$, convolve with a narrow Gaussian and multiply by a broad Gaussian. Fourier transformation interchanges the two operations. The convolution moment bound preserves an integrable polynomial majorant uniformly, so dominated convergence gives the pairing for the measures below. Their densities are bounded and the additional atoms and shells have finite total mass.

#### Shell hypotheses and endpoints in dimensions 3 through 7

Write $\sigma_x$ for probability on the sphere of radius $x$, $t=2\pi|\xi|$, and $r$ for spatial radius. Put $O_m(z)={}_0F_1(m/2;-z^2/4)$, the characteristic function of one coordinate of a uniform unit-sphere point in dimension $m$. Then $\widehat\sigma_x(\xi)=O_d(xt)$.

In this section $w$ is an angular frequency. For **every** spatial shell $(x,a)$ and frequency shell $(w,b)$ require
$$
 a,b\ge0,\qquad x\ge1,\qquad x\le R,\qquad 0<w\le40.
$$
Both scripts check strictly positive masses. Dimension three requires $8<w\le40$, and dimensions 4 through 7 require $6\le w\le35$. The upper bound on spatial support and the frequency endpoints enter the error estimates as well as the sign proof.

| $d$ | $R$ | $D$ | Spatial shells | Frequency shells | Data |
|---:|---:|---:|---:|---:|---|
| 3 | 3.6 | 0.77974663800 | 21 | 37 | ⟨dual3.txt⟩ |
| 4 | 3.1 | 0.64770484400 | 15 | 19 | ⟨dual4.txt⟩ |
| 5 | 3.1 | 0.52497990000 | 14 | 14 | ⟨dual5.txt⟩ |
| 6 | 3.1 | 0.41767333300 | 18 | 18 | ⟨dual6.txt⟩ |
| 7 | 3.1 | 0.32745541500 | 20 | 14 | ⟨dual7.txt⟩ |

The data in dimensions 3 through 7 retain the earlier shell lists and masses. The endpoints are encoded in the verification scripts and matched to ⟨endpoints.py⟩ by integer identities. The stored shell lists and compact sign checks suffice to evaluate the measures without any optimization software.

#### Compact verification principle

With $n+1$ equally spaced values at spacing $h$ and a derivative bound $M$ of order $n+1$, the interpolation error is at most $Mh^{n+1}/(n+1)$. In gap $j$ on the unit-spaced grid, the absolute product of distances to the nodes is at most $(j+1)!(n-j)!\le n!$. In Bernstein coordinates on $[0,1]$ the Lagrange numerator for node $i$ is the product over $j\ne i$ of $(n-j)z-j(1-z)$. Divide by $(-1)^{n-i}i!(n-i)!$ and divide each product coefficient of index $k$ by $\binom nk$. These give the script matrices up to positive row scaling. Bound propagated sample error by absolute row sums. Require every ordinate greater than the sum of both errors. Otherwise bisect. Spacing guards fail closed.

#### Dimension three

⟨dual3.py⟩ accepts either no argument or the single literal `3`. It prints the dimension before the checks.

⟨dual3.py⟩ reads four lists of $x,w,a,b$ with denominators $10^8,10^8,10^{12},10^{12}$. Its endpoint integer has denominator $10^{12}$ and must equal ten times the common-scale lower integer. Using $O_3(z)=\sin(z)/z$ with its continuous value at zero, take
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

#### Dimensions four through seven

⟨dual.py⟩ reads two lists of pairs $(x,a)$ and $(w,b)$ in units $10^{-11}$. Its endpoint integers use that same denominator. Put $U=(2R)^d$. The measure **before multiplication by $D$** is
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

#### Dimensions 43 through 54

Write $\sigma_x$ for probability on the sphere of radius $x$ and $O_m$ for the characteristic function of one uniform unit-sphere coordinate in dimension $m$, with phase $z$. Thus $\widehat\sigma_x(\xi)=O_d(xt)$ for $t=2\pi|\xi|$, and $O_m(z)={}_0F_1(m/2;-z^2/4)$.

##### The two signs

Use the following parameters. $C$ here is the mass of the origin before division, independent of the profile normalization in the marked test. These constants are checked directly against the listed files.

| Dimension | File | $R$ | $C$ | Spatial shells | Frequencies |
|---:|---|---:|---:|---:|---:|
| 43 | ⟨dual43.txt⟩ | $57/20$ | $368065.775$ | 93 | 118 |
| 44 | ⟨dual44.txt⟩ | $57/20$ | $525825.947$ | 93 | 120 |
| 45 | ⟨dual45.txt⟩ | $57/20$ | $751829.175$ | 121 | 139 |
| 46 | ⟨dual46.txt⟩ | $3$ | $1075829.861$ | 136 | 164 |
| 47 | ⟨dual47.txt⟩ | $3$ | $1540652.380$ | 137 | 162 |
| 48 | ⟨dual48.txt⟩ | $3$ | $2207960.403$ | 140 | 155 |
| 49 | ⟨dual49.txt⟩ | $13/4$ | $3166597.446$ | 146 | 186 |
| 50 | ⟨dual50.txt⟩ | $13/4$ | $4544643.394$ | 146 | 181 |
| 51 | ⟨dual51.txt⟩ | $13/4$ | $6526834.945$ | 154 | 193 |
| 52 | ⟨dual52.txt⟩ | $13/4$ | $9379777.585$ | 157 | 196 |
| 53 | ⟨dual53.txt⟩ | $13/4$ | $13488419.476$ | 159 | 200 |
| 54 | ⟨dual54.txt⟩ | $13/4$ | $19408863.693$ | 161 | 203 |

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

##### Two unbounded intervals

For $m=d,d+2$ let $p=(m-1)/2$, $Y=z^p O_m(z)$ and $q=1-p(p-1)/z^2$. The radial equation gives $Y''=-qY$, hence $(Y^2+Y'^2/q)'=-q'Y'^2/q^2\le0$ for $z\ge32$, where $q>0$. ⟨dual_high.py⟩ computes an upper integer $c_m$ for the square root of this energy at 32. The expression inside the factor $32^{m-1}$ is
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

##### Compact intervals and exact samples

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

### C4. Scalar profiles

For the three remaining families fix scalar profiles and take $0<u\le1$. Use the notation of C1, with $v=\omega=\alpha^d$ in the taper, $a=a_*$, $B=\mathcal B$, and $D,T$ denoting the ordered pair and triple integrals. Use (C4.3) and (C4.4) throughout C4–C7 for the following scalar versions. The midpoint scales are equal in all directions. Their sums are (2) in C1.

#### Dual conditions

Take $C>0$, $0\le\theta\le1$, a compactly supported bounded nonnegative Borel window $g$, and nonnegative bounded compactly supported Borel multipliers $m_b$ for finitely many $0<b\le1$. Let $P=\sum_j p_jP_{j,d}$ for the zonal spherical polynomials normalized at one, with $p_j\ge0$. Define
$$
 L(w)=1+\theta(w/u-1),\quad
 R_p=C^2p_0,\quad M=H(0)-2\theta R_p,\quad
 E=M-\theta^2R_p/u.
$$
Require $E>0$. For positive triangle sides $r,s,t$, including collinear triangles, define
$y_t=(r^2+s^2)/2-t^2/4$, $z_t=(r^2+s^2-t^2)/(2rs)$.
They are squared median length and cosine at the root opposite $t$. Require
$$
 \sum_{\rm cyc}\left[\sum_b m_b(t)J(b^2y_t)-g(r)g(s)P(z_t)\right]\ge0. \tag{C4.3}
$$
For all $t\ge0$ and $0<w\le1$ require
$$
 H(t)+2Cp_0 L(w)g(t)-(w/u)P(1)g(t)^2
 -\sum_b m_b(t)[b^{-d}/u-2(w/u)J(b^2t^2/4)]
 + E B(t)\frac{(w-u)^2}{w(1-\kappa w)}\ge0. \tag{C4.4}
$$
At $\theta=0$ multiplying by $u$ recovers the constant-center mechanism with the local saving. The new freedom in $L$ offsets the linear dependence on the neighbor mark in the diagonal correction.

#### Integration and cancellation

At a root $x$ set $S_x=\sum_{y\ne x}w_yg(|y-x|)$. The spherical harmonic addition theorem makes $P-p_0$ positive semidefinite on directions. Thus the full neighbor double sum dominates $p_0 S_x^2$. Expand $p_0(S_x-uC L(w_x))^2\ge0$, remove terms with equal neighbors, and reverse the linear pair term to move its root mark to the other endpoint. This proves
$$
 T[g(r)g(s)P(z_t)]
 \ge D[2uCp_0 L(w)g-wP(1)g^2]-u^2 R_p\mathbb E^*L(w_0)^2 .
$$
By (C4.3) and permutation symmetry the left side is at most
$$
 T[\sum_b m_b(t)J(b^2 y_t)]
 =D[\sum_b m_b(t)(b^{-d}-2wJ(b^2t^2/4))].
$$
For this noncompact triple test use Tonelli first. With the opposite pair fixed, (2) at its midpoint bounds the sum over the third site by $b^{-d}$. The remaining weighted integral over compact pair distances is finite. The two exclusions contribute the sum of the endpoint marks times $J(b^2t^2/4)$, giving the factor two only after pair reversal.

Integrating (C4.4) and using both inequalities gives
$D[H]\ge-uR_p\mathbb E^*L(w_0)^2-EQ_u$.
Every positive mark has been included. Since $w_0\le1$,
$$
 uR_p\mathbb E^*L(w_0)^2
 =uR_p+2\theta R_p(a-u)+(\theta^2R_p/u)\mathbb E^*(w_0-u)^2
 \le uR_p+2\theta R_p(a-u)+(M-E)Q_u .
$$
Consequently (1) implies
$$
 VF(0)\ge aH(0)-uR_p-2\theta R_p(a-u)-M Q_u
 =u(H(0)-R_p)+M(u-u^2/W).
$$
The $a$ coefficient vanishes identically. Write $s_0=u(H(0)-R_p)-VF(0)$. The checker verifies $uM+s_0>0$ and $uH(0)+s_0>0$. We obtain
$$
 \boxed{W_d\le u^2 M/(uM+s_0).}
$$
Strict upper endpoints are rounded outward beyond this inclusive uniform bound. The proof uses neither attainment nor an equality case and requires no prior comparison between $W$ and $u$.

### C5. The six Paper B rows at dimensions 10, 12, 14, 16, 18 and 20

#### Data, transforms and tails

Each marked certificate contains two lists. The first, in order, is
$$
 (d,100s,100h,100C,10^6u,100q,100\alpha,100\tau,100\theta,0,\text{profile},n,m).
$$
The second contains $10^{25}f_j$ for $0\le j\le n$ and $10^{25}C^2p_j$ for $0\le j\le m$. Define
$$
 g(t)=(1-((t-h)/q)^2)_+^2,\quad l=h-q,\quad b_*=h+q .
$$
In `fixed` let $\beta=d/2-1$ and
$$
 U(x)=\sum_j f_jL_j^\beta(2x),\qquad
 V_*(z)=s^{-d}\sum_j(-1)^jf_jL_j^\beta(2z).
$$
Use $F(r)=e^{-x}U(x)$ at $x=\pi s^2 r^2$ and $H(r)=e^{-z}V_*(z)$ at $z=\pi r^2/s^2$. This Fourier identity follows by transforming the generating function
$(1-t)^{-d/2}\exp[-x(1+t)/(1-t)]$ of the Gaussian times the Laguerre polynomials. Transformation replaces $t$ by $-t$, inverts $s$, and introduces $s^{-d}$. The coefficient of degree $k$ in $L_j^\beta(2x)$ is $(-2)^k\binom{j+\beta}{j-k}/k!$. In the code $H$ is the list for $V_*$.

Machin's identity $16\arctan(1/5)-4\arctan(1/239)$ with 90 terms each has error below $10^{-120}$ by alternating remainders. For the half-ball volume use $(\pi/4)^{d/2}/(d/2)!$ in even dimensions and $\pi^{\lfloor d/2\rfloor}\lfloor d/2\rfloor!/d!$ in odd dimensions. Its derivative in $\pi$ on $[3,22/7]$ is less than ten for these dimensions. With this upper volume enclosure, the code verifies positive origins, nonnegative $p_j$, positive charge and $s_0>0$. Its margin is a lower estimate for $s_0$. The reported $U_d$ strictly exceeds the resulting rational upper estimate by rounding the latter down in units of $10^{-11}$ and adding one unit.

To prove $-U\ge0$ and $V_*\ge0$ on the required tails, round the starting arguments $\pi s^2$ and $\pi b_*^2/s^2$ down to denominator $10^{16}$ using the lower bound for $\pi$. For each resulting start $x_0$ transform $x=x_0+32t/(1-t)$ and multiply by $(1-t)^n$. The Bernstein ordinates are the translated coefficients times $32^i/\binom ni$. Clear denominators and bisect by de Casteljau, scaling both children by $2^n$. Acceptance requires every ordinate nonnegative. Thus the checks cover $F$ from one and $H$ from $b_*$ through both unbounded tails.

For triangles use $Z=P/p_0$ and normalized multipliers $m_b/p_0$. The angular polynomial conversion starts with $1,z$ and uses
$(j+d-2)P_{j+1,d}=(2j+d-2)zP_{j,d}-jP_{j-1,d}$.
The addition theorem gives $|Z|\le P(1)/p_0$. Differentiating the normalized Gegenbauer polynomials twice gives the corresponding normalized degree $j-2$ polynomial in dimension $d+4$, times $j(j-1)(j+d-2)(j+d-1)/(d^2-1)$. The weighted sum rounded up gives P2, a global bound for $|Z''|$.

#### Accurate samples with integer arithmetic

After the initial exact tests, $\pi$ is truncated to 100 places. Let $Q=10^{95}$. Horner evaluation uses arguments of magnitude at most one, costing at most two $Q^{-1}$ units of error per coefficient including flooring. For $K(\sqrt y)$ expand in $y/64$ with ratios $-64\pi^2/[2i(2i+d)]$. At $y=64$ the term of index 80 is checked below $10^{-52}$ in magnitude and the subsequent terms decrease. Perturbing $\pi$ changes the exact characteristic function by less than $2\cdot10^{-99}$ for the table. The angular polynomial uses its exact rational coefficients.

The argument $z$ in $H$ is below 64, with error below $2/Q$ including flooring. Approximate $\exp(-z/128)$ through degree 74 and square seven times. The initial Taylor error is at most $1/75!$. Each squaring amplifies error by at most three plus one unit for flooring. The absolute polynomial coefficient sum scaled at 64 is below $10^{48}$, bounding its derivative there and throughout the interval by $55\cdot10^{48}/64$. These estimates give error below $10^{-40}$ for the direct $H$ evaluation.

For fast tables, interpolate on blocks of 16 equally spaced samples at stride $\lfloor G/400\rfloor$ on grid $1/G$, using exact integer Lagrange weights with common denominator $15!$ times stride to the fifteenth power. The absolute row sum after division is checked below $10^6$. The interpolation error is at most $\sup |f^{(16)}|/(16\cdot400^{16})$ by the product estimate in C3. This applies both to radial and squared-radius tables. In the radial variable derivatives of $K$ through order 16 are bounded by $4^{16}$ by the characteristic function. In the squared variable each differentiation shifts the ball dimension up by two and multiplies by $-\pi^2/[2(d+2)]$ with the current dimension. Thus each such derivative has magnitude at most one. In particular $|J''|\le4$ and $|J^{(4)}|\le16$ in that variable.

To control $H$ use Laguerre orthogonality
$$
 \|F\|_2^2=(2s^2)^{-d/2}\sum f_j^2 L_j^\beta(0).
$$
The checked norm is below 100 and $v_d<6$. Since $|F|=2F_+-F$ and $F_+$ is supported inside the unit ball, for even $k$ the absolute coordinate moment gives
$$
 \sup |H^{(k)}|\le |H^{(k)}(0)|+2(2\pi)^k\sqrt{v_d}\|F\|_2 .
$$
Use the coefficient of $r^k$ times $k!$ at zero. One spare unit covers truncation of $\pi$ by the scaled coefficient sum above. This proves bounds $10^8,10^{19}$ for orders 6 and 16 respectively. Combining the interpolation and direct errors gives absolute error below $10^{-22}$ for each returned sample.

#### All radii and marks

`radial` uses $G=6400$, $T=10^{21}$ and $S=10^8$. Select one scale in each half-open cell beginning at $i/G$.

All six rows use $0.80$ below one and $1$ thereafter. The code stores two integers per cell. Interpolate them linearly and multiply by $p_0/S$ to obtain $m_b$. Other multipliers are zero. Beyond the table end $2b_*+.1$ all are zero. Every scale switch and window boundary aligns with the grid.

Write $Y=w/u$. The radial inequality without the multiplier has the form
$$
 a_t+\ell_tY+j_t\frac{(Y-1)^2}{Y(1-\kappa w)},\quad
 a_t=H(t)+2Cp_0(1-\theta)g(t),\quad
 \ell_t=2Cp_0\theta g(t)-P(1)g(t)^2,\quad j_t=uE B(t).
$$
*Scale convention.* In (C4.4), $(w-u)^2/w=u(Y-1)^2/Y$. The code uses the charge in the normalized variable as explained below.

In particular `au` rounds down *$uE/[v(1+2\tau)+\tau^2]$* on scale $T$. The integer $k$ in `base` approximates $T(vK(\alpha t)+\tau K(t))$. The mark-dependent center is paid from $E=H(0)-(2\theta+\theta^2/u)C^2p_0$ before this multiplication by $u$. This uses the same $E$ as (C4.4).

##### Chord allowances

For grid spacing $\delta=1/G$, the interpolation loss for a twice differentiable function with second derivative bounded by $A$ is $A\delta^2/8$. The same applies piecewise with continuous first derivative. We use this result for separate coefficients before multiplication by unbounded or variable mark factors.

For $H$ use centered finite differences. The order-$j$ centered difference divided by $\delta^j$ is the average of the $j$-th derivative shifted by a sum of $j$ uniforms on $[-\delta/2,\delta/2]$, by repeated integration. Its error at the center is at most $j\delta^2\sup|H^{(j+2)}|/24$ by the variance of the shift. Thus the absolute fourth difference plus $10^8\delta^6$ bounds $\delta^4|H^{(4)}|$ using neighboring maxima, including the extra chord loss $10^8\delta^6/8$ between centers. Applying the same reasoning to the second difference uses at most $1/12+1/8$ times the local fourth derivative bound in these scaled units. More explicitly, for each cell take both endpoint second differences and the fourth differences within one grid step of either endpoint. This covers all shifts of the second differences and the cell itself. The functions `fourth` and `second` use at least these maxima when `base` takes the neighboring maximum. Pads of 100 and 200 on scale $T$ exceed the sample and flooring errors even after the absolute difference sums of 16 and 4. The table extends four steps on either side.

The two window functions $g,g^2$ have $|g'|\le2/q$ and absolute second derivatives at most $8/q^2$. In the scaled coordinate $x=(t-h)/q$ the second derivatives inside are $12x^2-4$ and $8(1-x^2)^2(7x^2-1)$. The first derivatives are continuous at the cutoffs. The code subtracts separate constant and linear chord allowances near the support. Window and scalar flooring costs at most a few units per term since both linear prefactors and $P(1)$ are at most one. The constant and linear window curvature budgets are respectively
$$
 \frac8{q^2}\,2Cp_0(1-\theta),\qquad
 \frac8{q^2}\bigl(2Cp_0\theta+P(1)\bigr).
$$
Rounding the stored window down by one unit can lose at most $2P(1)$ units in its square term, since the window lies in $[0,1]$. In the present data $2P(1)<0.025$ by direct summation. The extra unit in the upper rounding of $P(1)$ costs at most one further unit. These estimates apply to the coefficient of $Y$ before multiplying by $Y$. The pads of $10000$ and $100$ cover this loss and the final floors. Thus `a` and `l` in `base` are lower ordinates for the first two coefficients.

For the half-radius test $J(b^2 t^2/4)$ the second derivative is bounded by $2\pi^2/(4(d+2))<1$ using the second moment of the sum of two independent ball coordinates. At each endpoint take the least of the neighboring samples with $\delta^2/8$ and ten units removed. The result at either endpoint is a lower bound throughout the cell, since both samples enter the minimum. Clipping to zero uses positivity. This allows the multiplier to vary linearly without a derivative penalty from its slope.

For $j_t$, the tapered transform divided by its origin is a convex combination of two ball characteristic functions. Its underlying coordinate second moment in angular frequency units is at most $\pi^2/(d+2)$. Write $j=uEB$. By differentiating the square and applying Cauchy--Schwarz we get
$$
 |j''|\le 4\pi^2 uE\kappa/(d+2)\le8,
 \qquad \operatorname{Lip}(\sqrt j)\le\pi\sqrt{uE\kappa/(d+2)}<2.
$$
The last bounds use the explicit certificate test $40uE\kappa\le8(d+2)$ for these six dimensions.
Subtract $8\delta^2/8$ and $10^7$ units from the computed coefficient. The latter covers flooring and sample error since the denominator exceeds $10^{-4}$, the normalized $k$ error is below $4/T$, its magnitude is below four, and the prefactor is below $2\cdot10^4$. Drop any result at most $64\delta^2$ to zero. If both ends drop, positivity suffices. If one survives, the true square root there exceeds $8\delta$ and thus at the other end exceeds $6\delta$, so a dropped zero there still fits the reserve.

##### Two quadratic tests

Replace $1/(1-\kappa w)$ by its lower bound one on $0<Y\le1$ and by $1/(1-\kappa u)$ rounded down for $1\le Y\le1/u$. For an integer multiplier ordinate $m$ the script rounds $p_0 b^{-d}/(uS)$ up and $2p_0 J(b^2t^2/4)/S$ down using the cell bound. After incorporating these into the first two coefficients, write the resulting integers as $c,r$ and the lower cost coefficient as $j$. Multiplication by $Y$ requires
$$
 (r+j)Y^2+(c-2j)Y+j\ge0 .
$$
Test both endpoints of each interval and the discriminant whenever the quadratic is convex with vertex strictly inside. Zero is included in the polynomial test and $w=1$ is included in the second interval. Bisection only returns a tested value. Chord interpolation of the padded ordinates proves the entire cell for each fixed mark, including both one-sided limiting tests at switches. If the padded zero test fails, the node must lie strictly past $b_*$. The code sets the multiplier identically zero on each affected cell, where $g=0$ and the $H$ tail proves (C4.4) directly. This also proves the unbounded radial remainder.

#### All triangles

`boxes` sorts sides $x\le y\le z$. If at most one window is nonzero, (C4.3) follows from nonnegative midpoint terms. Otherwise $l<y<b_*$, $x<b_*$, $z\le x+y<2b_*$, and either $x>l$ or $z<b_*$. Cover this region with half-open boxes on the radial grid, starting with widths $k=512$ grid steps. Use ordered indices, retaining ties, and reject by inactivity or $z_{\min}>x_{\max}+y_{\max}$. Every undecided box yields all eight children before the same filtering. No test splits a grid cell. This covers both kinds of collinear boundary, positive sides tending to zero, exact support cutoffs and scale switches.

##### Direct box test

Take the least normalized multiplier over all spanned cells, using both endpoint limits and repeated adjacent block minima. The endpoint scales give their extremes since consecutive switches are more than a box width apart. Window minima are at endpoints and maxima are at the peak or an endpoint. Store floors at $L=10^8$ and add one for upper values, except on identically inactive boxes where zero is exact.

For each opposite side, interval-evaluate the median square from adjacent and opposite squares with the correct signs. Clip below at zero, round outward on mesh $1/N$, $N=4000$, scale by the extremes of $b^2$ and round outward again. The table covers $[0,42]$ and indices are checked. The cosine uses sign-sensitive interval division and clipping to $[-1,1]$ on mesh $1/D$, $D=32000$. Intersect with bounds from
$$
 1+z_t=\frac{(r+s)^2-t^2}{2rs},\qquad
 1-z_t=\frac{t^2-(r-s)^2}{2rs}.
$$
Both numerators are nonnegative on real triangles, so a positive lower numerator may be divided by the largest denominator. When a side has lower endpoint zero its whole window is zero, so the denominator guard for terms involving that direction is immaterial.

Store $-J$ and $Z$ upper ordinates at scales $10^{10}$ and $10^8$. Include chord allowances from $4/(8N^2)$ and $\mathrm{P2}/(8D^2)$ respectively, with two units to absorb flooring and sample errors. Keep the signed padded ordinates through interpolation. For a whole range, use its two endpoints and the first interior maximum after collapsing constant runs. A plateau starting earlier is covered by the left endpoint. A second maximum triggers a safe global cap, zero for $-J$ or the upper bound `pcap` for $Z$. The end sentinel can only weaken this estimate. These rules upper-bound the piecewise linear interpolant and hence the true function. Use the upper window product for a positive angular upper bound and the lower one for a negative bound. The resulting lower sum at scale $10^8$ proves (C4.3) when nonnegative.

##### Second test in the central cube

For grid widths $k\le32$ the checker can also close boxes by a multilinear estimate. The central cube is $[h-.17,h+.17]^3$. Every triple there forms a triangle. Indeed $r^2<2\ell^2$ is checked, so every angle is acute and the cosine increases in either adjacent length. On this cube the scale is one, and the multiplier is continuous and linear in each cell by the matching endpoint assertion.

Here and below derivative bounds are in length units. For the normalized multiplier $m_1/p_0$ let $M_0,M_1,M_2$ bound values, first differences times $G$, and second differences times $G^2$ in absolute value. For $J$ on $[\ell^2-r^2/4,r^2-\ell^2/4]$ the script computes bounds $J_0,J_1,J_2$ on values and the first two derivatives. Use the squared-variable mesh $1/N$ with five extra steps at either end. Second differences have the centered-difference loss $16/(12N^2)$ for estimating $J''$ at nodes and an additional $16/(8N^2)$ between nodes. The code allows $16/N^2$ after padding by eight units for differences of samples floored at $10^{15}$. A first difference gives a derivative at some intervening point, so add $J_2/N$ to the padded bound and then $J_1/N$ for values. The extra table steps allow the derivative estimates to be used on every cell meeting the target interval, with their neighboring samples.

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
by the window and cosine derivative bounds. Summing over the three rotations gives `curv`, an integer upper bound for $3(B_m+B_p)$.

To see why these bounds suffice even across knots, fix two coordinates. If the pure second derivative within cells and the scaled centered second differences at interior nodes are bounded above by $B$, subtract $Bx^2/2$. The resulting function is concave within each cell and its node values form a concave sequence. Hence it dominates the chord between the outer nodes. Restoring the quadratic costs at most $B(k/G)^2/8$. Iterate along the three axes using nonnegative interpolation weights. It therefore suffices for all eight vertex lower sums to exceed $\mathrm{curv}\,k^2/(8G^2)$. Vertex evaluation rounds up linear interpolation of the padded $-J,Z$ ordinates at the exact median square and cosine, with nonnegative clipping on $J$ afterwards. This test is independent of where the minimum lies inside the cube.

##### Integer ranges and acceptance

All scalar setup and polynomial checks use arbitrary precision. Box indices are below 50001 and widened from 32 to 64 bits before geometric arithmetic. Squared expressions with grid multipliers are below $10^{15}$. The vertex interpolation checks the difference and denominator before multiplying, bounding the product by $8\cdot10^{18}$. Window products are at most $(10^8+1)^2$. The normalized integer multiplier is at most $3\cdot10^{17}$, and its second differences fit signed 64 bits. The function `down` splits the first factor into quotient and remainder before multiplication. For the midpoint term the split base is $5\cdot10^8$, giving intermediate products at most $6\cdot10^{18}$ and $5\cdot10^{18}$. For the angular term it is $10^7$, with angular ordinate magnitude below $10^{13}$ and rounded window product below $2\cdot10^8$. Each partial division is floored, also for negative inputs. The final sum has magnitude below $10^{18}$. All bounds fit signed 64-bit arithmetic.

The four integers on an internal subdivision line are dimension, width in grid steps, boxes tested and boxes still open. Any nonempty last level raises an error. PASS requires zero open boxes, the exact origin comparison, a positive gap to the LP lower endpoint, and improvement over each applicable single-scale endpoint.

#### Dimensions ten through twenty, even

`shells` uses exactly the outer-ball measure and the $I,S,G$ formulas of C3 with $D=1/C_d$, $R=5/2$, $U=5^d$. The lower arrays consist of the two arrays $(x,a),(w,b)$ with common denominator $10^{17}$ through dimension 16 and $10^{40}$ thereafter. The last spatial mass adjustment for the latter group is already included. The checker only uses their rational values. The endpoint $L_d$ is $\lfloor 10^{11}/C_d\rfloor/10^{11}$, with the exact $C_d$ in `endpoints`.

The exact costs are in the embedded cost dictionary. For $m=d,d+2$ the same energy check at 16 proves the envelope with numerator from array `cs` indexed by $m-9$, where $p=(m-1)/2$. In particular the denominator $256-p(p-1)$ is positive. The code checks positive masses, $1\le x\le R$, $10\le w\le65$. Thus $wR\ge25$ and $G(r)\ge 1-\sum b\,\mathfrak b_d/(wR)^{(d-1)/2}>0$ throughout its required region $r\ge R$. Only that region enters the measure. For $S$ take $T=67$ through dimension 16 and 75 for dimensions 18 and 20. The code checks the same lower bound as in C3 for dimensions four and six at $T$, with $T>w$ and all envelope arguments above 16. Explicitly, with $B_m$ denoting the envelope, $s=B_d(TR)$ and $g=B_{d+2}(TR)$, it checks
$$
 C_d-\sum a B_d(xT)-U\left[g+\sum b
 \frac{T^2g B_d(wR)+w^2s B_{d+2}(wR)}{T^2-w^2}\right]>0.
$$
The internal tail margins are lower truncations in thousandths. Envelope rounding by the integer square root can only enlarge the quantities subtracted.

Use the degree-15 interpolation proof above on $[0,T]$. For the sixteenth derivative, the integral expression for $I$ introduces the factor
$d\int_0^1 r^{d+15}|O_d(wRr)|\,dr$ after removing $R^{16}$ and the spherical moment. Split at $16/(wR)$. The part below this point costs at most $(16/(wR))^{d+16}$, using $|O_d|\le1$. The rest is at most $d B_d(wR)/(d+16-(d-1)/2)<2B_d(wR)$. This gives precisely Ms. The formula remains smooth through every resonance by the integral representation. The quotient is used only at nonresonant nodes.

The fixed-point evaluation now uses $Q=2^{216}$, $N=90+\lfloor7z/5\rfloor$ and $P=2^{244+\lfloor3z/2\rfloor}$. The same estimates give series tail at most $e^{-180}$ and total error below $3/Q$. For clarity, the square-argument error uses $\partial_{z^2}O_m(z)=-O_{m+2}(z)/(2m)$. The local Horner errors are propagated through successive factors $z^2/[k(m+k-2)]$ for even $k$, with the sum of their propagation factors bounded by $e^z$. The small padding $10^{-30}$ in the energy test dominates these errors in both fixed-point versions, since $|O_m|\le1$, $m\ge4$, $p\le 11$ and $256-p(p-1)>140$.

The quotient amplification is below $10^9$ at all evaluation nodes. Including product errors and integer truncation gives error below $10^{10}/Q$ for each $I$. The corresponding absolute coefficient sum, bounded by $\sum a+U(1+\sum b)$, is below $10^{34}$. Even after the interpolation row norm factor $10^6$ and final integer truncation the total is below $10^{-9}$. Every compact acceptance uses the derivative loss *plus* this allowance.

The lower-bound argument pairs a feasible Fourier measure with an arbitrary admissible test. It is independent of the marked coefficients, any optimizer, and any existence claim for LP extremizers.

### C6. The three T102 rows at dimensions 22, 26 and 28

#### Data, transforms and tails

Each upper array contains two lists. The first, in order, is
$$
 (d,100s,100h,100C,10^6u,100q,100\alpha,100\tau,100\theta,0,\text{profile},n,m).
$$
The second list contains $10^{32}f_j$ for $0\le j\le n$ and $10^{32}C^2p_j$ for $0\le j\le m$. Define
$$
 g(t)=(1-((t-h)/q)^2)_+^2,\quad l=h-q,\quad b_*=h+q .
$$
In fixed let $\beta=d/2-1$ and
$$
 U(x)=\sum_j f_jL_j^\beta(2x),\qquad
 V_*(z)=s^{-d}\sum_j(-1)^jf_jL_j^\beta(2z).
$$
Use $F(r)=e^{-x}U(x)$ at $x=\pi s^2 r^2$ and $H(r)=e^{-z}V_*(z)$ at $z=\pi r^2/s^2$. This Fourier identity follows by transforming the generating function
$(1-t)^{-d/2}\exp[-x(1+t)/(1-t)]$ of the Gaussian times the Laguerre polynomials. Transformation replaces $t$ by $-t$, inverts $s$, and introduces $s^{-d}$. The coefficient of degree $k$ in $L_j^\beta(2x)$ is $(-2)^k\binom{j+\beta}{j-k}/k!$. In the code H is the list for $V_*$.

Machin's identity $16\arctan(1/5)-4\arctan(1/239)$ with 90 terms each has error below $10^{-120}$ by alternating remainders. For the half-ball volume use $(\pi/4)^{d/2}/(d/2)!$ in even dimensions and $\pi^{\lfloor d/2\rfloor}\lfloor d/2\rfloor!/d!$ in odd dimensions. Its derivative in $\pi$ on $[3,22/7]$ is less than ten for these dimensions. With this upper volume enclosure, the code verifies positive origins, nonnegative $p_j$, positive charge and both denominator conditions. Its margin is a lower estimate for $s_0$. The reported $U_d$ strictly exceeds the resulting rational upper estimate by rounding the latter down in units of $10^{-11}$ and adding one unit.

To prove $-U\ge0$ and $V_*\ge0$ on the required tails, round the starting arguments $\pi s^2$ and $\pi b_*^2/s^2$ down to denominator $10^{16}$ using the lower pi enclosure. For each resulting start $x_0$ transform $x=x_0+32t/(1-t)$ and multiply by $(1-t)^n$. The Bernstein ordinates are the translated coefficients times $32^i/\binom ni$. Clear denominators and bisect by de Casteljau, scaling both children by $2^n$. Acceptance requires every ordinate nonnegative. Thus the checks cover $F$ from one and $H$ from $b_*$ through both unbounded tails.

For triangles use $Z=P/p_0$ and normalized multipliers $m_b/p_0$. The angular polynomial conversion starts with $1,z$ and uses
$(j+d-2)P_{j+1,d}=(2j+d-2)zP_{j,d}-jP_{j-1,d}$.
The addition theorem gives $|Z|\le P(1)/p_0$. Differentiating the normalized Gegenbauer polynomials twice gives the corresponding normalized degree $j-2$ polynomial in dimension $d+4$, times $j(j-1)(j+d-2)(j+d-1)/(d^2-1)$. The weighted sum rounded up gives P2, a global bound for $|Z''|$.

#### Accurate samples with integer arithmetic

After the initial exact tests, pi is truncated to 100 places. Let $Q=10^{110}$. Horner evaluation uses arguments of magnitude at most one, costing at most two $Q^{-1}$ units of error per coefficient including flooring. For $K(\sqrt y)$ expand in $y/64$ with ratios $-64\pi^2/[2i(2i+d)]$. At $y=64$ the term of index 80 is checked below $10^{-52}$ in magnitude and the subsequent terms decrease. Perturbing pi changes the exact characteristic function by less than $2\cdot10^{-99}$ for the table. The angular polynomial uses its exact rational coefficients before fixed-point flooring.

The argument in H is at most 68 after truncation, with error below $10^{-97}$ including the pi approximation. Approximate $\exp(-z/128)$ through degree 74 and square seven times. The initial Taylor error is at most $1/75!$. Each squaring amplifies error by at most three plus one unit for flooring. The absolute polynomial coefficient sum scaled at 68 is below $10^{58}$, bounding its derivative there and throughout the interval by $87\cdot10^{58}/68$. These estimates give error below $10^{-36}$ for the direct H evaluation.

For fast tables, interpolate on blocks of 16 equally spaced samples at stride $\lfloor G/400\rfloor$ on grid $1/G$, using exact integer Lagrange weights with common denominator $15!$ times stride to the fifteenth power. The absolute row sum after division is checked below $10^6$. The interpolation error is at most $\sup |f^{(16)}|/(16\cdot400^{16})$ by the product estimate in C3. This applies both to radial and squared-radius tables. In the radial variable derivatives of $K$ through order 16 are bounded by $4^{16}$ by the characteristic function. In the squared variable each differentiation shifts the ball dimension up by two and multiplies by $-\pi^2/[2(d+2)]$ with the current dimension. Thus each such derivative has magnitude at most one. In particular $|J''|\le4$ and $|J^{(4)}|\le16$ in that variable.

To control H use Laguerre orthogonality
$$
 \|F\|_2^2=(2s^2)^{-d/2}\sum f_j^2 L_j^\beta(0).
$$
The checked product $\sqrt{v_d}\|F\|_2$ is below 300. Since $|F|=2F_+-F$ and $F_+$ is supported inside the unit ball, for even $k$ the absolute coordinate moment gives
$$
 \sup |H^{(k)}|\le |H^{(k)}(0)|+2(2\pi)^k\sqrt{v_d}\|F\|_2 .
$$
Use the coefficient of $r^k$ times $k!$ at zero. One spare unit covers pi truncation by the scaled coefficient sum above. This proves bounds $10^8,10^{19}$ for orders 6 and 16 respectively. Combining the interpolation and direct errors gives absolute error below $10^{-22}$ for each returned sample.

#### All radii and marks

The radial routine uses $G=6400$, $T=10^{21}$ and $S=10^8$. The scales are .80 below one and one thereafter. The code stores two integers per cell. Interpolate them linearly and multiply by $p_0/S$ to obtain $m_b$. Other multipliers are zero. Beyond the table end $2b_*+.1$ all are zero. Every scale switch and window boundary aligns with the grid.

Write $Y=w/u$. The radial inequality without the multiplier has the form
$$
 a_t+\ell_tY+j_t\frac{(Y-1)^2}{Y(1-\kappa w)},\quad
 a_t=H(t)+2Cp_0(1-\theta)g(t),\quad
 \ell_t=2Cp_0\theta g(t)-P(1)g(t)^2,\quad j_t=uE B(t).
$$
**Scale convention.** In (C4.4), $(w-u)^2/w=u(Y-1)^2/Y$. The code uses the charge in the normalized variable as explained below.

In particular au floors **$uE/[v(1+2\tau)+\tau^2]$** on scale $T$. The integer k in base approximates $T(vK(\alpha t)+\tau K(t))$. The mark-dependent center is paid from $E=H(0)-(2\theta+\theta^2/u)C^2p_0$ before this multiplication by $u$. This uses the same $E$ as (C4.4).

##### Chord allowances

For grid spacing $\delta=1/G$, the interpolation loss for a twice differentiable function with second derivative bounded by $A$ is $A\delta^2/8$. The same applies piecewise with continuous first derivative. We use this result for separate coefficients before multiplication by unbounded or variable mark factors.

For H use centered finite differences. The order-$j$ centered difference divided by $\delta^j$ is the average of the $j$-th derivative shifted by a sum of $j$ uniforms on $[-\delta/2,\delta/2]$, by repeated integration. Its error at the center is at most $j\delta^2\sup|H^{(j+2)}|/24$ by the variance of the shift. Thus the absolute fourth difference plus $10^8\delta^6$ bounds $\delta^4|H^{(4)}|$ using neighboring maxima, including the extra chord loss $10^8\delta^6/8$ between centers. Applying the same reasoning to the second difference uses at most $1/12+1/8$ times the local fourth derivative bound in these scaled units. More explicitly, for each cell take both endpoint second differences and the fourth differences within one grid step of either endpoint. This covers all shifts of the second differences and the cell itself. The functions fourth and second use at least these maxima when base takes the neighboring maximum. Pads of 100 and 200 on scale $T$ exceed the sample and flooring errors even after the absolute difference sums of 16 and 4. The table extends four steps on either side.

The two window functions $g,g^2$ have $|g'|\le2/q$ and absolute second derivatives at most $8/q^2$. In the scaled coordinate $x=(t-h)/q$ the second derivatives inside are $12x^2-4$ and $8(1-x^2)^2(7x^2-1)$. The first derivatives are continuous at the cutoffs. The code subtracts separate constant and linear chord allowances near the support. Window and scalar flooring costs at most a few units per term since both linear prefactors and $P(1)$ are at most one. The pads of 10000 and 100 also cover the final division floors. Thus a and l in base are lower ordinates for the first two coefficients.

For the half-radius test $J(b^2 t^2/4)$ the second derivative is bounded by $2\pi^2/(4(d+2))<1$ using the second moment of the sum of two independent ball coordinates. At each endpoint take the least of the neighboring samples with $\delta^2/8$ and ten units removed. The result at either endpoint is a lower bound throughout the cell, since both samples enter the minimum. Clipping to zero uses positivity. This allows the multiplier to vary linearly without a derivative penalty from its slope.

For $j_t$, the tapered transform divided by its origin is a convex combination of two ball characteristic functions. Its underlying coordinate second moment in angular frequency units is at most $\pi^2/(d+2)$. Write $A$ for the integer loss in the code divided by $T$, strictly above $10uE\kappa/(d+2)$. Then $|j''|\le 2A$ by the second moment of the difference of two independent frequency samples, and $\sqrt j$ is Lipschitz with constant $\sqrt A$ by Cauchy–Schwarz. Subtract $A\delta^2/2$ and $10^7$ fixed-point units, with the division rounded down in the loss. The latter reserve covers all flooring and sampling errors since the denominator exceeds $10^{-4}$, the normalized k error is below $4/T$, its magnitude below four, and the prefactor below $2\cdot10^4$. Drop results at most $16A\delta^2$ to zero and omit the charge beyond the table at radius seven. If one end survives then its true square root exceeds $4\sqrt A\delta$, so the other end has true square root above $3\sqrt A\delta$, giving room for the reserve there too. Two zero ends are valid by positivity.

##### Two quadratic tests

Replace $1/(1-\kappa w)$ by its lower bound one on $0<Y\le1$ and by $1/(1-\kappa u)$ rounded down for $1\le Y\le1/u$. For an integer multiplier ordinate $m$ the script rounds $p_0 b^{-d}/(uS)$ up and $2p_0 J(b^2t^2/4)/S$ down using the cell bound. After incorporating these into the first two coefficients, write the resulting integers as $c,r$ and the lower cost coefficient as $j$. Multiplication by $Y$ requires
$$
 (r+j)Y^2+(c-2j)Y+j\ge0 .
$$
Test both endpoints of each interval and the discriminant whenever the quadratic is convex with vertex strictly inside. Zero is included in the polynomial test and $w=1$ is included in the second interval. Bisection only returns a tested value. Chord interpolation of the padded ordinates proves the entire cell for each fixed mark, including both one-sided limiting tests at switches. If the padded zero test fails, the node must lie strictly past $b_*$. The code sets the multiplier identically zero on each affected cell, where $g=0$ and the H tail proves (C4.4) directly. This also proves the unbounded radial remainder.

#### All triangles

boxes sorts sides $x\le y\le z$. If at most one window is nonzero, (C4.3) follows from nonnegative midpoint terms. Otherwise $l<y<b_*$, $x<b_*$, $z\le x+y<2b_*$, and either $x>l$ or $z<b_*$. Cover this region with half-open boxes on the radial grid, starting with widths $k=512$ grid steps. Use ordered indices, retaining ties, and reject by inactivity or $z_{\min}>x_{\max}+y_{\max}$. Every undecided box yields all eight children before the same filtering. No test splits a grid cell. This covers both kinds of collinear boundary, positive sides tending to zero, exact support cutoffs and scale switches.

##### Direct box test

Take the least normalized multiplier over all spanned cells, using both endpoint limits and repeated adjacent block minima. The endpoint scales give their extremes since consecutive switches are more than a box width apart. Window minima are at endpoints and maxima are at the peak or an endpoint. Store floors at $L=10^8$ and add one for upper values, except on identically inactive boxes where zero is exact.

For each opposite side, interval-evaluate the median square from adjacent and opposite squares with the correct signs. Clip below at zero, round outward on mesh $1/N$, $N=4000$, scale by the extremes of $b^2$ and round outward again. The table covers $[0,60]$ and indices are checked. The cosine uses sign-sensitive interval division and clipping to $[-1,1]$ on mesh $1/D$, $D=32000$. Intersect with bounds from
$$
 1+z_t=\frac{(r+s)^2-t^2}{2rs},\qquad
 1-z_t=\frac{t^2-(r-s)^2}{2rs}.
$$
Both numerators are nonnegative on real triangles, so a positive lower numerator may be divided by the largest denominator. When a side has lower endpoint zero its whole window is zero, so the denominator guard for terms involving that direction is immaterial.

Store $-J$ and $Z$ upper ordinates at scales $10^{10}$ and $10^8$. Include chord allowances from $4/(8N^2)$ and a local angular loss respectively, with two units to absorb flooring and sample errors. For the latter use a bound on $|Z^{(4)}|$ obtained by applying the second-derivative formula twice, denoted P4. In units $10^8$, take the absolute centered second difference of the floored ordinates plus $\lfloor10^8\mathrm{P4}/D^4\rfloor+10$. This bounds $10^8|Z''|/D^2$ at the node with extra room for the chord error of the second derivative between nodes, since $1/12+1/8<1$. At exterior endpoints use the global P2 bound instead. Use the maximum over the node and both neighbors divided by eight for the loss. Keep the signed padded ordinates through interpolation. For a whole range, use its two endpoints and the first interior maximum after collapsing constant runs. A plateau starting earlier is covered by the left endpoint. A second maximum triggers a safe global cap, zero for $-J$ or the upper bound pcap for $Z$. The end sentinel can only weaken this estimate. These rules upper-bound the piecewise linear interpolant and hence the true function. Use the upper window product for a positive angular upper bound and the lower one for a negative bound. The resulting lower sum at scale $10^8$ proves (C4.3) when nonnegative.

##### Second test in the central cube

For grid widths $k\le32$ the checker can also close boxes by a multilinear estimate. Center the cube at $h+.04$ in each coordinate with radius $.09$ in dimensions 22 and 26, and $.13$ in dimension 28. Every triple there forms a triangle. Indeed $r^2<2\ell^2$ is checked, so every angle is acute and the cosine increases in either adjacent length. On this cube the scale is one, and the multiplier is continuous and linear in each cell by the matching endpoint assertion.

Here and below derivative bounds are in length units. For the normalized multiplier $m_1/p_0$ let $M_0,M_1,M_2$ bound values, first differences times $G$, and second differences times $G^2$ in absolute value. For $J$ on $[\ell^2-r^2/4,r^2-\ell^2/4]$ the script computes bounds $J_0,J_1,J_2$ on values and the first two derivatives. Use the squared-variable mesh $1/N$ with five extra steps at either end. Second differences have the centered-difference loss $16/(12N^2)$ for estimating $J''$ at nodes and an additional $16/(8N^2)$ between nodes. The code allows $16/N^2$ after padding by eight units for differences of samples floored at $10^{15}$. A first difference gives a derivative at some intervening point, so add $J_2/N$ to the padded bound and then $J_1/N$ for values. The extra table steps allow the derivative estimates to be used on every cell meeting the target interval, with their neighboring samples.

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

##### Integer ranges and acceptance

All scalar setup and polynomial checks use arbitrary precision. Box indices are below 65001 and widened from 32 to 64 bits before geometric arithmetic. Squared expressions with grid multipliers are below $10^{16}$. The vertex interpolation checks the difference and denominator before multiplying, bounding the product by $8\cdot10^{18}$. Window products are at most $(10^8+1)^2$. The normalized integer multiplier is at most $3\cdot10^{17}$, and its second differences fit signed 64 bits. The function down splits the first factor into quotient and remainder before multiplication. For the midpoint term the split base is $5\cdot10^8$, giving intermediate products at most $6\cdot10^{18}$ and $5\cdot10^{18}$. For the angular term it is $10^6$, with angular ordinate magnitude below $10^{14}$ and rounded window product below $2\cdot10^8$. Each partial division is floored, also for negative inputs. The final sum has magnitude below $10^{18}$. All bounds fit signed 64-bit arithmetic.

#### Dimensions 22, 26 and 28

shells uses exactly the outer-ball measure and the $I,S,G$ formulas of C3 with $D=1/C_d$, $R=5/2$, $U=5^d$. The two arrays $(x,a),(w,b)$ in each lower array have denominator $10^{40}$. The last spatial mass adjustment is already included. The endpoint is $L_d=\lfloor 10^{11}/C_d\rfloor/10^{11}$. The relevant costs in order are 268.397, 1009.078 and 1979.260.

For $m=d,d+2$ the same energy check at 16 proves the envelope with numerator from array `cs` indexed by $m-9$, where $p=(m-1)/2$. In particular the denominator $256-p(p-1)$ is positive. The code checks positive masses, $1\le x\le R$, $10\le w\le75$. Thus $wR\ge25$ and $G(r)\ge 1-\sum b\,\mathfrak b_d/(wR)^{(d-1)/2}>0$ throughout its required region $r\ge R$. Only that region enters the measure. For $S$ take $T=4801/64$, with $T>w$ and all envelope arguments above 16. Explicitly, with $B_m$ denoting the envelope, $s=B_d(TR)$ and $g=B_{d+2}(TR)$, it checks
$$
 C_d-\sum a B_d(xT)-U\left[g+\sum b
 \frac{T^2g B_d(wR)+w^2s B_{d+2}(wR)}{T^2-w^2}\right]>0.
$$
The internal tail margins are lower truncations in thousandths. Envelope rounding by the integer square root can only enlarge the quantities subtracted.

Use the degree-15 interpolation proof above on $[0,T]$. For the sixteenth derivative, the integral expression for $I$ introduces the factor
$d\int_0^1 r^{d+15}|O_d(wRr)|\,dr$ after removing $R^{16}$ and the spherical moment. Split at $16/(wR)$. The part below this point costs at most $(16/(wR))^{d+16}$, using $|O_d|\le1$. The rest is at most $d B_d(wR)/(d+16-(d-1)/2)<2B_d(wR)$. This gives precisely Ms. The formula remains smooth through every resonance by the integral representation. The quotient is used only at nonresonant nodes.

The fixed-point evaluation now uses $Q=2^{256}$, $N=105+\lfloor7z/5\rfloor$ and $P=2^{284+\lfloor3z/2\rfloor}$. The same estimates give series tail at most $e^{-210}$ and total error below $3/Q$. For clarity, the square-argument error uses $\partial_{z^2}O_m(z)=-O_{m+2}(z)/(2m)$. The local Horner errors are propagated through successive factors $z^2/[k(m+k-2)]$ for even $k$, with the sum of their propagation factors bounded by $e^z$. The small padding $10^{-30}$ in the energy test dominates these errors in both fixed-point versions, since $|O_m|\le1$, $m\ge4$, $p\le 29/2$ and $256-p(p-1)>60$.

The quotient amplification is below $10^9$ at all evaluation nodes. Including product errors and integer truncation gives error below $10^{10}/Q$ for each $I$. The corresponding absolute coefficient sum, bounded by $\sum a+U(1+\sum b)$, is below $10^{41}$. Even after the interpolation row norm factor $10^6$ and final integer truncation the total is below $10^{-9}$. Every compact acceptance uses the derivative loss **plus** this allowance.

The lower-bound argument pairs a feasible Fourier measure with an arbitrary admissible test. It is independent of the marked coefficients, any optimizer, and any existence claim for LP extremizers.

### C7. The seven T112 rows at dimensions 30, 32, 34, 36, 38, 40 and 42

#### Data, transforms and tails

Each upper array contains two lists. The first, in order, is
$$
 (d,100s,100h,100C,10^{12}u,100q,100\alpha,100\tau,100\theta,0,0,n,m).
$$
The second list contains $10^{32}f_j$ for $0\le j\le n$ and $10^{32}C^2p_j$ for $0\le j\le m$. Define
$$
 g(t)=(1-((t-h)/q)^2)_+^2,\quad l=h-q,\quad b_*=h+q .
$$
In fixed let $\beta=d/2-1$ and
$$
 U(x)=\sum_j f_jL_j^\beta(2x),\qquad
 V_*(z)=s^{-d}\sum_j(-1)^jf_jL_j^\beta(2z).
$$
Use $F(r)=e^{-x}U(x)$ at $x=\pi s^2 r^2$ and $H(r)=e^{-z}V_*(z)$ at $z=\pi r^2/s^2$. This Fourier identity follows by transforming the generating function
$(1-t)^{-d/2}\exp[-x(1+t)/(1-t)]$ of the Gaussian times the Laguerre polynomials. Transformation replaces $t$ by $-t$, inverts $s$, and introduces $s^{-d}$. The coefficient of degree $k$ in $L_j^\beta(2x)$ is $(-2)^k\binom{j+\beta}{j-k}/k!$. In the code H is the list for $V_*$.

Machin's identity $16\arctan(1/5)-4\arctan(1/239)$ with 130 terms each has error below $10^{-170}$ by alternating remainders. For the half-ball volume use $(\pi/4)^{d/2}/(d/2)!$ in even dimensions and $\pi^{\lfloor d/2\rfloor}\lfloor d/2\rfloor!/d!$ in odd dimensions. Its derivative in $\pi$ on $[3,22/7]$ is less than ten for these dimensions. With this upper volume enclosure, the code verifies positive origins, nonnegative $p_j$, positive charge and both denominator conditions. Its margin is a lower estimate for $s_0$. The reported $U_d$ strictly exceeds the resulting rational upper estimate by rounding the latter down in units of $10^{-13}$ and adding one unit.

To prove $-U\ge0$ and $V_*\ge0$ on the required tails, round the starting arguments $\pi s^2$ and $\pi b_*^2/s^2$ down to denominator $10^{16}$ using the lower pi enclosure. For each resulting start $x_0$ transform $x=x_0+32t/(1-t)$ and multiply by $(1-t)^n$. The Bernstein ordinates are the translated coefficients times $32^i/\binom ni$. Clear denominators and bisect by de Casteljau, scaling both children by $2^n$. Acceptance requires every ordinate nonnegative. Thus the checks cover $F$ from one and $H$ from $b_*$ through both unbounded tails.

For triangles divide both $P$ and all $m_b$ by $p_0 A_Z$, where
$A_Z=1+\lfloor(1+\lfloor10^8 P(1)/p_0\rfloor)/(2\cdot10^{12})\rfloor$.
The angular polynomial conversion starts with $1,z$ and uses
$(j+d-2)P_{j+1,d}=(2j+d-2)zP_{j,d}-jP_{j-1,d}$.
The addition theorem gives $|Z|\le P(1)/(p_0 A_Z)$ for $Z=P/(p_0 A_Z)$. Differentiating the normalized Gegenbauer polynomials twice gives the corresponding normalized degree $j-2$ polynomial in dimension $d+4$, times $j(j-1)(j+d-2)(j+d-1)/(d^2-1)$. The weighted sum divided by $p_0 A_Z$ and rounded up gives P2, a global bound for $|Z''|$.

#### Accurate samples with integer arithmetic

After the origin tests truncate the Machin approximation to 160 places. Use $Q=10^{184}$. For argument magnitude at most one, Horner evaluation with coefficient and product floors costs at most two units of $1/Q$ per coefficient. For $K(\sqrt y)$ use the series in $y/128$ with successive coefficient ratios $-128\pi^2/[2i(2i+d)]$. At $y=128$ the term of index 120 is checked below $10^{-52}$ and subsequent terms decrease. The pi perturbation costs less than $3\cdot10^{-159}$ by the characteristic function. The angular coefficients are rational before flooring.

For $H$, the scaled coefficient sum at 96 is below $10^{116}$. The last block extends at most $23/320$ beyond a requested node. For the seven selected T112 upper arrays,
$$
 \frac{22}{7}\left(\frac{2h+.81+23/320}{s}\right)^2\le
 \frac{5164047779}{56899584}<91.
$$
Here $.81$ includes $2q$, the $.1$ table extension and more than $7/G$ for the extra differences. The true and rounded arguments lie in $[0,96]$ and differ by less than $10^{-158}$, including the argument floor. The derivative in that argument of the exponential times polynomial is at most $(1+179/96)10^{116}$. Approximate $\exp(-z/128)$ through degree 117 and square seven times. The initial Taylor error is at most $1/118!$, and each squaring amplifies the previous error by at most three and adds $1/Q$. These estimates give direct error below $10^{-40}$.

Interpolate degree 23 on blocks with stride $\lfloor G/320\rfloor$ for grid density $G$ (use $N$ in the squared variable). Lagrange weights have common denominator $23!$ times stride to power 23. Their absolute row sums after division are checked below $10^8$. The product of distances from a point in gap $i$ to nodes $0,\ldots,23$ is at most $(i+1)!(23-i)!\le23!$. Hence the interpolation remainder is at most $\sup|f^{(24)}|/(24\cdot320^{24})$. The radial characteristic function has 24th derivative bounded by $4^{24}$. Each differentiation in the squared variable instead shifts the ball dimension up by two and multiplies by $-\pi^2/[2(d+2)]$ with the current dimension. This gives $|J''|\le\pi^4/(d+2)^2$ and $|J^{(4)}|\le16$ there.

To control H use Laguerre orthogonality
$$
 \|F\|_2^2=(2s^2)^{-d/2}\sum f_j^2 L_j^\beta(0).
$$
The checked product $\sqrt{v_d}\|F\|_2$ is below 300. Since $|F|=2F_+-F$ and $F_+$ is supported inside the unit ball, for even $k$ the absolute coordinate moment gives
$$
 \sup |H^{(k)}|\le |H^{(k)}(0)|+2(2\pi)^k\sqrt{v_d}\|F\|_2 .
$$
Use the coefficient of $r^k$ times $k!$ at zero. One spare unit covers pi truncation by the scaled coefficient sum above. The script verifies bounds $10^8,10^{10},10^{19},10^{26}$ for orders $6,8,16,24$ respectively. In particular the additive unit suffices in the origin derivative comparison by the scaled coefficient bound, $s\ge1$, and $k\le24$. Combining the losses gives sample error below $10^{-31}$.

#### All radii and marks

Use $G=6400$ in dimensions 30 through 38 and $12800$ in 40 and 42, $T=10^{30}$ and $S=10^8$. All rows have $q=.35$, $\alpha=.92$, $\tau=.70$. Use $b=.80$ for $t<1$ and one thereafter. In each half-open cell interpolate the two integers linearly, multiplying by $p_0 A_Z/S$ to recover $m_b$. Other multipliers are zero. Beyond $2b_*+.1$ all vanish. Scale and window boundaries align with the grid.

Write $Y=w/u$. The radial inequality without the multiplier has the form
$$
 a_t+\ell_tY+j_t\frac{(Y-1)^2}{Y(1-\kappa w)},\quad
 a_t=H(t)+2Cp_0(1-\theta)g(t),\quad
 \ell_t=2Cp_0\theta g(t)-P(1)g(t)^2,\quad j_t=uE B(t).
$$
**Scale convention.** In (C4.4), $(w-u)^2/w=u(Y-1)^2/Y$. The code uses the charge in the normalized variable as explained below.

In particular au floors **$uE/[v(1+2\tau)+\tau^2]$** on scale $T$. The integer k in base approximates $T(vK(\alpha t)+\tau K(t))$. The mark-dependent center is paid from $E=H(0)-(2\theta+\theta^2/u)C^2p_0$ before this multiplication by $u$. This uses the same $E$ as (C4.4).

##### Chord allowances

For grid spacing $\delta=1/G$, the interpolation loss for a twice differentiable function with second derivative bounded by $A$ is $A\delta^2/8$. The same applies piecewise with continuous first derivative. We use this result for separate coefficients before multiplication by unbounded or variable mark factors.

For H use centered finite differences. The order-$j$ centered difference divided by $\delta^j$ is the average of the $j$-th derivative shifted by a sum of $j$ uniforms on $[-\delta/2,\delta/2]$, by repeated integration. Its error at the center is at most $j\delta^2\sup|H^{(j+2)}|/24$ by the variance of the shift. For orders 6, 4, 2 in succession add the bound on the next derivative of order two higher, all in scaled units $\delta^j H^{(j)}$. This pays both the difference loss $j/24$ and the chord loss $1/8$ for that derivative between adjacent nodes, since $j/24+1/8<1$. Start with $10^{10}\delta^8$. For order four use the largest sixth estimate within two nodes and for order two the largest fourth estimate within one. These ranges cover the respective shifts for a node. Taking both endpoints covers each intervening cell. Finally subtract one eighth of the maximum second estimate within one node at each endpoint for the chord of $H$. Seven extra samples on both ends suffice. Pads 200, 100, 200 on scale $T$ cover flooring and sample errors in the three differences, whose absolute coefficient sums are 64, 16 and 4.

The two window functions $g,g^2$ have $|g'|\le2/q$ and absolute second derivatives at most $8/q^2$. In the scaled coordinate $x=(t-h)/q$ the second derivatives inside are $12x^2-4$ and $8(1-x^2)^2(7x^2-1)$. The first derivatives are continuous at the cutoffs. The code subtracts separate constant and linear chord allowances near the support. Window and scalar flooring costs at most a few units per term since both linear prefactors and $P(1)$ are at most one. The pads of 10000 and 100 also cover the final division floors. Thus a and l in base are lower ordinates for the first two coefficients.

For the half-radius test $J(b^2 t^2/4)$ the second derivative is bounded by $2\pi^2/(4(d+2))<1$ using the second moment of the sum of two independent ball coordinates. At each endpoint take the least of the neighboring samples with $\delta^2/8$ and ten units removed. The result at either endpoint is a lower bound throughout the cell, since both samples enter the minimum. Clipping to zero uses positivity. This allows the multiplier to vary linearly without a derivative penalty from its slope.

For $j_t$, the tapered transform divided by its origin is a convex combination of two ball characteristic functions. Its underlying coordinate second moment in angular frequency units is at most $\pi^2/(d+2)$. Write $A$ for the integer loss in the code divided by $T$, strictly above $10uE\kappa/(d+2)$. Then $|j''|\le 2A$ by the second moment of the difference of two independent frequency samples, and $\sqrt j$ is Lipschitz with constant $\sqrt A$ by Cauchy–Schwarz. Subtract $A\delta^2/2$ and $10^7$ fixed-point units, with the division rounded down in the loss. The latter reserve covers all flooring and sampling errors since the denominator exceeds $10^{-4}$, the normalized k error is below $4/T$, its magnitude below four, and the prefactor below $2\cdot10^4$. Drop results at most $16A\delta^2$ to zero and omit the charge beyond the table at radius seven. If one end survives then its true square root exceeds $4\sqrt A\delta$, so the other end has true square root above $3\sqrt A\delta$, giving room for the reserve there too. Two zero ends are valid by positivity.

##### Two quadratic tests

Replace $1/(1-\kappa w)$ by its lower bound one on $0<Y\le1$ and by $1/(1-\kappa u)$ rounded down for $1\le Y\le1/u$. For an integer multiplier ordinate $m$ the script rounds $p_0 A_Z b^{-d}/(uS)$ up and $2p_0 A_Z J(b^2t^2/4)/S$ down using the cell bound. After incorporating these into the first two coefficients, write the resulting integers as $c,r$ and the lower cost coefficient as $j$. Multiplication by $Y$ requires
$$
 (r+j)Y^2+(c-2j)Y+j\ge0 .
$$
Test both endpoints of each interval and the discriminant whenever the quadratic is convex with vertex strictly inside. Zero is included in the polynomial test and $w=1$ is included in the second interval. In particular the integer coefficients use
$$
 D=1+\lfloor T p_0 A_Z b^{-d}/(uS)\rfloor,\qquad
 E_{\rm cell}=\lfloor 2T p_0 A_Z J_{\rm low}/S\rfloor,
$$
where $J_{\rm low}$ is the minimum over the relevant neighboring entries after dividing by $T$. Then $c=a-Dm$ and $r=\ell+E_{\rm cell}m$. The tests at $Y=1$ do not depend on the charge coefficient. The rounded constant penalty $D$ exceeds the linear credit $E$ in node (local code names), so $Y=1$ gives the necessary bound $m\le(a+\ell)/(D-E)$. The search caps $m$ at $3\cdot10^{17}$. Bisection only returns a tested value. Chord interpolation of the padded ordinates proves the entire cell for each fixed mark, including both one-sided limiting tests at switches. If the padded zero test fails, the node must lie strictly past $b_*$. The code sets the multiplier identically zero on each affected cell, where $g=0$ and the H tail proves (C4.4) directly. This also proves the unbounded radial remainder.

#### All triangles

boxes sorts sides $x\le y\le z$. If at most one window is nonzero, (C4.3) follows from nonnegative midpoint terms. Otherwise $l<y<b_*$, $x<b_*$, $z\le x+y<2b_*$, and either $x>l$ or $z<b_*$. Cover this region with half-open boxes on the radial grid, starting with widths $k=512$ grid steps below dimension 40 and 1024 otherwise. Use ordered indices, retaining ties, and reject by inactivity or $z_{\min}>x_{\max}+y_{\max}$. Every undecided box yields all eight children before the same filtering. No test splits a grid cell. This covers both kinds of collinear boundary, positive sides tending to zero, exact support cutoffs and scale switches.

##### Direct box test

Take the least normalized multiplier over all spanned cells, using both endpoint limits and repeated adjacent block minima. There is just one switch, so the extreme scales occur in the first or last cell. Window minima are at endpoints and maxima are at the peak or an endpoint. Store floors at $L=10^8$ and add one for upper values, except on identically inactive boxes where zero is exact.

For each opposite side, interval-evaluate the median square from adjacent and opposite squares with the correct signs. Clip below at zero, round outward on mesh $1/N$, $N=4000$, scale by the extremes of $b^2$ and round outward again. The table covers $[0,124]$ and indices are checked. The cosine uses sign-sensitive interval division and clipping to $[-1,1]$ on mesh $1/D$, $D=32000$. Intersect with bounds from
$$
 1+z_t=\frac{(r+s)^2-t^2}{2rs},\qquad
 1-z_t=\frac{t^2-(r-s)^2}{2rs}.
$$
Both numerators are nonnegative on real triangles, so a positive lower numerator may be divided by the largest denominator. When a side has lower endpoint zero its whole window is zero, so the denominator guard for terms involving that direction is immaterial.

Store $-J$ and $Z$ upper ordinates at scales $10^{10}$ and $10^8$. Include chord allowances from $100/(8N^2(d+2)^2)$ and a local angular loss respectively, with two units to absorb flooring and sample errors. For the latter use a bound on $|Z^{(4)}|$ obtained by applying the second-derivative formula twice, denoted P4. In units $10^8$, take the absolute centered second difference of the floored ordinates plus $\lfloor10^8\mathrm{P4}/D^4\rfloor+10$. This bounds $10^8|Z''|/D^2$ at the node with extra room for the chord error of the second derivative between nodes, since $1/12+1/8<1$. At the right endpoint use the global P2 bound. At the left endpoint take the adjacent estimate and add $\lfloor10^8\mathrm{P3}/D^3\rfloor+2$, using the mean value theorem. Here P3 is the upward bound obtained from three normalized Gegenbauer differentiations, each contributing $j(j+d-2)/(d-1)$ before lowering degree by one and raising dimension by two. Use the maximum over the node and both neighbors divided by eight for the loss. Keep the signed padded ordinates through interpolation. For a whole range, use its two endpoints and the first interior maximum after collapsing constant runs. A plateau starting earlier is covered by the left endpoint. A second maximum triggers a safe global cap, zero for $-J$ or the upper bound pcap for $Z$. The end sentinel can only weaken this estimate. These rules upper-bound the piecewise linear interpolant and hence the true function. Use the upper window product for a positive angular upper bound and the lower one for a negative bound. The resulting lower sum at scale $10^8$ proves (C4.3) when nonnegative.

##### Second test in the central cube

For $k\le32$ the checker can also close boxes by a multilinear estimate. cube uses $[\ell,r]=[h-.09,h+.17]$. Every triple there forms a triangle. Indeed $r^2<2\ell^2$ is checked, so every angle is acute and the cosine increases in either adjacent length. On this cube the scale is one, and the multiplier is continuous and linear in each cell by the matching endpoint assertion.

Here and below derivative bounds are in length units. For the normalized multiplier $m_1/(p_0 A_Z)$ let $M_0,M_1,M_2$ bound values, first differences times $G$, and second differences times $G^2$ in absolute value. For $J$ on $[\ell^2-r^2/4,r^2-\ell^2/4]$ the script computes bounds $J_0,J_1,J_2$ on values and the first two derivatives. Use the squared-variable mesh $1/N$ with five extra steps at either end. Second differences have the centered-difference loss $16/(12N^2)$ for estimating $J''$ at nodes and an additional $16/(8N^2)$ between nodes. The code allows $16/N^2$ after padding by eight units for differences of samples floored at $10^{15}$. A first difference gives a derivative at some intervening point, so add $J_2/N$ to the padded bound and then $J_1/N$ for values. The extra table steps allow the derivative estimates to be used on every cell meeting the target interval, with their neighboring samples.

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

##### Integer ranges and acceptance

All scalar setup and polynomial checks use arbitrary precision. Box indices are below 180000 and widened from 32 to 64 bits before geometric arithmetic. Squared expressions with grid multipliers are below $10^{16}$. The vertex interpolation checks the difference and denominator before multiplying, bounding the product by $8\cdot10^{18}$. Window products are at most $(10^8+1)^2$. The normalized integer multiplier is at most $3\cdot10^{17}$, and its second differences fit signed 64 bits. The function down splits the first factor into quotient and remainder before multiplication. For the midpoint term the split base is $5\cdot10^8$, giving intermediate products at most $6\cdot10^{18}$ and $5\cdot10^{18}$. For the angular term it is $10^6$, with angular ordinate magnitude below $10^{14}$ and rounded window product below $2\cdot10^8$. Each partial division is floored, also for negative inputs. The final sum has magnitude below $10^{18}$ since three midpoint contributions cost at most $9\cdot10^{17}$ and the other three cost at most $6\cdot10^{14}$ plus rounding. All bounds fit signed 64-bit arithmetic.

#### The two signs

Use $R=5/2$ through dimension 40 and $R=129/50$ at dimension 42. For each lower array take $C$ from the exact cost dictionary of the 112 endpoint kernel. Divide both entries in every pair in both arrays by $10^{60}$ in dimensions through 38 and by $10^{70}$ thereafter. They give $(x,a)$ and $(w,b)$ respectively. Put $U=(2R)^d$. Check $1\le x\le R$, $16\le w<T=128$, and all masses positive. Before division by $C$ the measure is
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
Subtract the radial differential equations in divergence form, integrate and use $O_m'(z)=-zO_{m+2}(z)/m$. The integral defines the continuation at resonance. Thus $G\ge0$ on $[R,\infty)$ and $S\ge0$ on $[0,\infty)$ give $D=1/C$. Only the exterior values of $G$ enter the spatial measure.

#### Two unbounded intervals

For $m=d,d+2$ let $p=(m-1)/2$, $Y=z^p O_m(z)$ and $q=1-p(p-1)/z^2$. The radial equation gives $Y''=-qY$, hence $(Y^2+Y'^2/q)'=-q'Y'^2/q^2\le0$ for $z\ge32$, where $q>0$. shells computes an upper integer $\mathfrak b_m$ for the square root of this energy at 32. The expression inside the factor $32^{m-1}$ is
$$
 O_m(32)^2+\frac{(pO_m(32)-1024O_{m+2}(32)/m)^2}{1024-p(p-1)}.
$$
The added $10^{-100}$ exceeds evaluation errors by the estimates below. Taking one plus the integer square root of the floored energy rounds upward. Thus $B_m(z)=\mathfrak b_m/z^p$ bounds $|O_m(z)|$. The code further rounds $z^p$ down in units $10^{-10}$ using an integer square root.

Put $L=25/8$, $s=B_d(TR)$, $g=B_{d+2}(TR)$. Check
$$
 1-\sum bB_d(wL)>0,\qquad
 C-\sum aB_d(xT)-U\left[g+\sum b\frac{T^2g B_d(wR)+w^2s B_{d+2}(wR)}{T^2-w^2}\right]>0.
$$
This suffices for $r\ge L$ and $t\ge T$ because the envelopes and the factors $t^2/(t^2-w^2), w^2/(t^2-w^2)$ are decreasing there. The internal tail line records the two margins in the order spectral, spatial, truncated to thousandths.

#### Compact intervals and exact samples

Use $n=23$ and bisect $[R,L]$ and $[0,T]$ independently.

Use $n+1$ equally spaced values at spacing $h$ and a derivative bound $M$ of order $n+1$. The interpolation error is at most $Mh^{n+1}/(n+1)$ since the product of distances in gap $j$ of the normalized grid is bounded by $(j+1)!(n-j)!\le n!$. In Bernstein coordinates on $[0,1]$ the Lagrange numerator for node $i$ is the product over $j\ne i$ of $(n-j)x-j(1-x)$. Divide by $(-1)^{n-i}i!(n-i)!$ and divide each product coefficient of index $k$ by $\binom nk$. These are exactly the script matrices up to positive row scales. The absolute row norms control propagation of value errors. Accept only if every ordinate exceeds both losses combined. Otherwise bisect.

For order 24 the sphere moment $M=\prod_{j=0}^{11}(2j+1)/(d+2j)$ bounds the absolute derivative of $O_d$. For $G$ use $M\sum b w^{24}$. For $S$ use
$$
 M\left[\sum a x^{24}+UR^{24}\left(1+\sum b\left((32/(wR))^{d+24}+2B_d(wR)\right)\right)\right].
$$
Indeed, after differentiating the integral for $I$, split $d\int_0^1 r^{d+23}|O_d(wRr)|\,dr$ at $32/(wR)$. Use one for the first part and the envelope on the rest, with $d/(d+24-(d-1)/2)<2$.

The sample algorithm works in the coefficient norm $\sum |a_i|$. At scale $P=10^{530}$ form $O_m(z\sqrt X)$ through power 950 for $0\le z\le400$. Successive coefficients use the exact rational ratio $-z^2/[2i(m+2i-2)]$ and one floor. The absolute coefficient sum is at most $e^{400}<10^{174}$ by comparison with $(2i)!$. Each floor contributes at most $e^{400}/P$ to the norm, by the same bound on subsequent products. The omitted terms total at most $2\exp(400e-1902)$ by the factorial bound and ratio below $.05$. Thus total error is below $10^{-351}$. Even in the norm weighted by $i+1$ it is below $10^{-347}$, since the omitted terms decrease geometrically. These bounds also justify energy evaluation at $X=1$ since all sphere functions have modulus at most one there and $1024-p(p-1)>500$.

For $X=t^2/T^2$, $e_0=w^2/T^2<1$ form
$$
 N(X)=X O_{d+2}(TR\sqrt X)O_d(wR)-e_0 O_d(TR\sqrt X)O_{d+2}(wR).
$$
Since $N(e_0)=0$, apply the linear operation $f\mapsto(f(X)-f(e_0))/(X-e_0)$ to this series. It sends $X^j$ to a polynomial of norm at most $j$ including when the evaluation point equals $e_0$. Hence the quotient is $I$ everywhere. The weighted product errors are below $10^{-170}$, using $|O_m(wR)|\le1$ and weighted series norm at most $(1+400)e^{400}$. Backward synthetic division implements this operation ignoring the constant term. In each step at most three more units of $1/P$ are lost and propagation multiplies by at most one, costing less than $10^7/P$ in norm.

For the spatial series take $X=r^2/L^2$ and $z=wL$. In either series the total absolute mass factor is below $10^{76}$ by assertion. Fewer than 300 pairs are used. Accumulation floors cost less than $10^6/P$ in norm. Finally reduce to scale $Q=10^{112}$ and apply Horner at exact $0\le X\le1$, with reduction and product floors costing at most $2000/Q$. Thus sample errors are below $10^{-90}$. The checked absolute row norm below $10^{12}$ makes $10^{-15}$ more than sufficient for the additive loss alongside the derivative remainder. Every accepted leaf passes the strict Bernstein comparison.

## Appendix D. Effective comparison in large dimensions

This appendix gives the effective separation and conditional-support proofs from Paper A v8. Symbols and numbering are local. In particular $n=D$ is a real dimension, $m=n/2$ is a half-dimension, $\eta$ is the target separation rate and the contour uses $k=\pi/2$. The local normalization $c_n$ below differs from the exponent coefficient of §4. In the script, `effective_v8` contains the parameters `ROWS`, the conditional polynomials `PROFILES` and the signed Airy coefficients. D1 groups Parts I–III. D2 is Part IV, D3 is Part V, D4 is Part VI and D5 is Part VII.

**Theorem.** For each row of Table D in §5 and each integer $n=D\ge N$,
$$
 W_n\le e^{-\eta n}\Delta_{\mathrm{LP},n}.
$$
In particular one may take $\eta=1.09024\cdot10^{-11}$ from $116547866105175$
or $\eta=8.8560847\cdot10^{-12}$ from $6116157312582$.
Use $m=n/2,\ k=\pi/2,\ r_0=\sqrt n/\pi,\ c_n=r_0 v_n^{1/n}/2$,
where $v_n$ is unit ball volume.

Here $W_n$ is the supremum of $v_n(R/2)^n/\rho$ over stationary locally finite positive atomic random measures with positive finite mass intensity and positive finite distinct-site intensity $\rho$, with finite second mass moment on every bounded set. The radius $R$ is the radius of the largest centered open spectral gap of the fluctuations after subtracting the mean. A zero gap contributes zero. An infinite gap would imply zero variance on every Schwartz test, hence by a countable dense family equality almost surely with the mean Lebesgue measure, impossible for such an atomic process.

Let $I_n$ be the infimum of $f(0)$ for real Schwartz tests with $\widehat f(0)=1,\widehat f\ge0,f(x)\le0$ for $|x|\ge1$, using character $e^{-2\pi i x\cdot\xi}$. Then $\Delta_{\mathrm{LP},n}=2^{-n}v_n I_n$. Rotation averaging suffices. Fourier inversion gives $|f|\le f(0)$ so $v_n I_n\ge1$, and autocorrelations of smooth probability densities approaching the uniform half-ball density in $L^2$ give $v_n I_n\le2^n$.

The proof uses two positivity properties. A spectral gap lets us test a positive measure $T=\delta_0+\mu$ whose positive Fourier transform $\Gamma$ has a large atom. Autocorrelation supplies a second estimate on Gaussian integrals, used on four sides of two cuts. The contour test has a positive initial Fourier interval. A dilation integral controls the rest of its Fourier transform. We use an independent lower bound for the LP infimum to pay for the physical atom on bounded dimension intervals.

The price on the long cuts now includes a cubic term. A new rectangular Mellin estimate permits three translated Airy constraints, and we integrate the signed parts of a kernel before taking a supremum. These changes enter the same comparison. The final part gives a separate finite-alphabet result. All numerical claims refer to exact data in replay.py. Formula numbers are local to each part.

### D1. Mellin bound, packets and local transfer

#### I. A lower bound for the LP infimum

For $n\ge4950000000000$, set $L=m^{1/3}>13500$ and $G=2.70$. We prove
$$
 I_n/r_0^n=\Delta_{\rm LP,n}/c_n^n\ge \exp(G L). \tag{1a}
$$
Write $\epsilon=G/(2L^2),\ r=e^\epsilon r_0$ and use $0<\delta<.015$.
Take a radial test and set $h(x)=f(f(0)^{-1/n}x)$, normalize $g=\widehat h-h$ to have integral of absolute value one. It is nonzero since otherwise h would be nonnegative, compactly supported and entire. It is radial with $g(0)=0,\widehat g=-g$, so negative mass 1/2 lies inside radius $f(0)^{1/n}$.
Here normalization of $\widehat h-h$ means division by its $L^1$ norm. In particular its integral is zero by $\widehat h(0)=h(0)=f(0)$. For $Z(w)=\int (|x|/r)^{nw}g(x)dx$ we have
$$
 Z(w)=-(\pi r^2)^{-m(2w+1)}
 \frac{\Gamma(m(1+w))}{\Gamma(-mw)}Z(-1-w).
$$
Indeed pair with $G_t=e^{-\pi t|x|^2}$, use the Fourier identity and integrate against $t^{-mw-1}dt$ in $-1<\Re w<0$, where the gamma integrals converge absolutely. The Mellin transform is bounded and analytic across this closed strip by $g=O(|x|^2)$ at zero. On the right its modulus is at most one. On the left $w=-1+iy$, set $m=l+\alpha_0$ with $l=\lfloor m\rfloor,\ \alpha_0=0$ or $1/2$. Write $h_m(y)$ for the logarithm of the modulus of the prefactor in this identity. Since $\pi r_0^2=2m/\pi$, the gamma recurrence gives
$$
 h_m(y)=m(\log(2/\pi)+2\epsilon)
 -\sum_{j=0}^{l-1}\log|(j+\alpha_0)/m+iy|
 -{\bf1}_{\alpha_0=1/2}\tfrac12\log(|y|\tanh(\pi m |y|)).
$$
The last term uses $|\Gamma(it)/\Gamma(1/2+it)|^2=1/(|t|\tanh(\pi |t|))$ by Euler reflection. To recall the identity, multiply the two gamma integrals at $z,1-z$ for $0<\Re z<1$, substitute the ratio and integrate the common scale to obtain $\int_0^\infty t^{z-1}/(1+t)dt$. A keyhole around the positive ray with argument in $(0,2\pi)$ gives $(1-e^{2\pi i z})$ times that integral equal to $2\pi i e^{i\pi(z-1)}$ by the residue at $-1$, as the small and large circular integrals vanish. This gives $\pi/\sin(\pi z)$, continued by the gamma recurrence. This bound for $\log|Z|$ may diverge at zero.

The left Poisson contribution at $-\delta+is$ is convolution with $\delta p_\delta$, where
$$
 p_\delta(y)=\sin(\pi\delta)/(2\delta(\cosh(\pi y)+\cos(\pi\delta))).
$$
This follows by mapping with $e^{-i\pi w}$. Let $H\ge0$ exceed the global log supremum and let $L_c>0$ be a temporary cutoff. Compare $\max(\log|Z|,-L_c)$ with the bounded harmonic extension of zero on the right and $\max(-L_c,\min(H,h_m))$ on the left. This handles both the singularity at zero and negative divergence at infinity. On the two remote horizontal ends of an exhausting rectangle add $\epsilon'\cos(\Re w+1/2)\cosh(\Im w)$ to the majorant throughout the rectangle. It is positive harmonic and exceeds $H+L_c$ at both ends for large rectangles. Exhaust first, remove $\epsilon'$, then let $L_c$ tend to infinity by integrability against the exponentially decaying kernel and enlarge the capped function back to $h_m$. Thus $\log|Z|\le\delta(p_\delta*h_m)(s)$.

Write $p_0=(\pi/4)\operatorname{sech}^2(\pi y/2)$. The ratio $p_\delta/p_0\le1/(1-(\pi\delta)^2/4)$ gives density and first absolute moment below one, using $p_0\le\pi e^{-\pi|y|}$. Set $F(y)=\int_0^1 \log|x+iy|dx$, a local notation for this section. The error in replacing the sum including the extra half-log by $m F(y)$, in the direction of an upper bound on $h_m$, is at most
$$
 \tfrac12\log(1+y^{-2})+\tfrac12\log(1+1/|y|).
$$
Indeed the left Riemann sum from $\alpha_0/m$ to 1 costs at most the endpoint difference. The omitted initial integral times m is bounded above by $\alpha_0\log|\alpha_0/m+iy|$. Combine these and use $\coth t\le1+1/t$. The expectation under any shift costs at most $\log2+3<4$ by bounding the sum by $\log2$ plus $3/2$ times $(-\log|y|)_+$, of integral 2.

Here is the sharper convolution estimate. With angular frequency t the transform of $p_\delta$ is $\sinh(\delta t)/(\delta\sinh t)$. Integrate $e^{ity}p_\delta(y)$ in a rectangle of height $2i$. The two residues at $i(1\pm\delta)$ give the numerator $2e^{-t}\sinh(\delta t)/\delta$ before division by $1-e^{-2t}$. Limits give normalization and the transform at $\delta=0$.
For $J(x)=\int p_0(y)\log|x+iy|dy$, the Laplace integral of cosine yields $J'(x)=\int_0^\infty e^{-xt}t/\sinh t\,dt$ for positive x. Subtract at $x+2$ and use $J(x)=\log x+o(1)$ to get $J(x+2)-J(x)=2/(x+1)$. Iteration and integration give
$$
 (p_0*F)(0)=\lim_{l\to\infty}\left(\log(2l)-2\log\frac{(2l)!!}{(2l-1)!!}\right)=\log(2/\pi)
$$
by Wallis' formula. For instance, consecutive integrals of powers of cosine on $[0,\pi/2]$ have ratio tending to one by monotonicity and the two-step recurrence. Their even and odd product expressions give $((2l)!!/(2l-1)!!)^2/l\to\pi$. The same derivative calculation with shifts, integrated back from infinity, gives
$$
 (p_\delta*F)(s)-(p_0*F)(0)=
 \int_0^\infty\frac{2}{t(e^t+1)}
 \left(1-\frac{\sinh(\delta t)}{\delta t}\cos(st)\right)dt .
$$
The subtraction makes the integrals absolutely convergent, including at zero. At zero shift the debit is at most
$$
 \frac{\delta^2}3\left(\sum_{j=1}^{121}(-1)^{j-1}/j^2+\tfrac12((1-.015)^{-2}+(1+.015)^{-2})-1\right)<.2744\delta^2 .
$$
Indeed $\sinh u/u-1\le u^2\cosh(u)/6$. Integrate the 121-term upper geometric sum for $1/(e^t+1)$ against $t$, and bound the increase from $\cosh(\delta t)$ by $e^{-t}(\cosh(.015t)-1)$ times t. The positive shift contribution uses $\sinh(\delta t)/(\delta t)\ge1$. Since $1-\cos u\ge u^2/2-u^4/24$, the lower bound on $|s|\le.08$ is
$$
 s^2\left(\sum_{j=1}^{160}(-1)^{j-1}/j^2-s^2/2\right)>.819s^2
$$
for nonzero s, using $\int t^3e^{-t}dt=6$ over the positive ray. The convolution increases with absolute shift because F increases in absolute argument and the density is symmetric decreasing (superpose intervals). Thus, with $B_m=m\delta$,
$$
 \log|Z(-\delta+is)|\le B_m[2\epsilon+.2744\delta^2+4/m-.819\min(s^2,.0064)].
$$
Also $\log|Z|\le B_m(6-\log(1+|s|))$. In fact $\log(2/\pi)+2\epsilon<0$, and the left majorant is at most $-m\log|y|+2\log(1+1/|y|)$. Indeed $F(y)\ge\log|y|$ and the two errors together cost at most $\tfrac32\log(1+1/|y|)\le2\log(1+1/|y|)$, using $1+y^{-2}\le(1+1/|y|)^2$. Use $1+|s|\le(1+|s-y|)(1+|y|)$. The first absolute moment contributes at most one and the expectation of $\log(1+1/|y|)$ is at most $2+\log2$, so even $1+(1+2/m)(2+\log2)<3.694<6$ suffices.

##### A rectangular contour and three shifted constraints

Suppose $f(0)^{1/n}\le r$. In the coordinate $v=n\log(|x|/r)$ let $b(v)\,dv$
be the signed radial measure of g. Its two parts each have mass 1/2, since radiality preserves variation and $\int g=0$.
Write
$$
 B(u)=L b(-Lu),\qquad Z_L(w)=Z(-w/L)=\int_{\mathbb R}e^{w u}B(u)\,du .
$$
The two signs of B each carry mass $1/2$, and $B(u)\ge0$ for $u\le0$. Set
$$
 C=G+.20=2.9,\quad b_3=.274155677808,\quad g_3=3b_3,
 \quad e_2=.0011,\quad \beta=e_2/g_3,
$$
$$
 P(w)=(C+e_2^2/g_3)w+b_3 w^3-e_2w^2,\qquad A(w)=e^{-P(w)}Z_L(w).
$$

Use $R=68, Y=98$, and $w=x+iy$ with $0\le x\le R,\ |y|\le Y$.
For $\delta=x/L$ and $s=y/L$ retain the mixed fourth-order term in the convolution above. With
$k_2=\pi^2/12,\ E_j=\sum_{i\ge1}(-1)^{i-1}/i^j$,
$$
 \log|Z_L(w)|\le x\bigg(G+4/L+k_2(x^2/3-y^2)+
 \frac{.11x^4+.48y^4-.92x^2y^2}{L^2}\bigg).
$$
Indeed $E_2=k_2$ by evaluating the Fourier series of $x^2$ on $[-\pi,\pi]$ at zero (two integrations by parts give the coefficients and absolute convergence). At zero shift the terms beyond the quadratic in $\sinh t/t$ cost at most $t^4 e^{|t|}/120$, giving the coefficient $2\cdot6/(120(1-.006)^4)<.11$.
In the shift gain multiply $1-\cos(st)$ by the lower bound $1+\delta^2t^2/6$ for the hyperbolic factor, then use the quartic lower bound for the cosine difference. Integrating gives a lower bound
$$
 k_2s^2+E_4\delta^2s^2-\left(E_4/2+5E_6\delta^2/3\right)s^4 .
$$
Here $E_4>.92$, the parenthesis is less than .48 by alternating sums and $E_6<1$.
This proves the claim, including the imaginary axis by continuity.

Since $|g_3-k_2|<10^{-11}$, we have
$$
 \log|A(w)|\le
 - .199 x+e_2(x^2-y^2)+\frac{x}{13500^2}(.11x^4+.48y^4-.92x^2y^2)_+=:B_*(x,y).
$$
On the entire axis $|A(iy)|\le e^{-e_2 y^2}$.
Bound the sum of the three off-axis side integrals of the modulus and the two omitted axis tails, divided by $2\pi$, by
$$
 S=\frac{2\int_0^R e^{B_*(x,Y)}dx+2\int_0^Y e^{B_*(R,y)}dy+e^{-e_2 Y^2}/(e_2Y)}{2\pi}<.005.
$$
Use 1024 equal intervals for each integral and the tangent bound on the Gaussian tails.
For every $d\ge0$, the same estimate applies to $e^{-dw}A(w)$ by absolute values, proving
$\left|\int e^{-idt}A(it)dt/(2\pi)\right|\le S$.
In particular $|\int A(iy)dy/(2\pi)|\le S$ by Cauchy's theorem. The same calculation with Cauchy's formula, taking the upward axis orientation, gives on $w=1+iy,\ |y|\le10$
$$
 \left|A(w)-\int_{\mathbb R}\frac{A(it)}{w-it}\frac{dt}{2\pi}\right|\le S/67.
$$
All distances in the error terms are at least 67.

**Inversion.** On that line $|e^{P(1+iy)}|\le e^{3.2-.819y^2}$, with integral in $dy/(2\pi)$ below 8. For $Z_L$ the earlier bound with $x=1$ gives the same majorant through $.08L$, a constant $e^{3.2-.819(.08)^2L^2}$ up to $Le^{10}$, and $e^{6L^2}(1+|y|/L)^{-L^2}$ thereafter. The last two integrals cost at most $(Le^{13.2-.819(.08)^2L^2}+Le^{10-4L^2})/\pi$, decreasing from $L=13500$. The earlier proof of the power bound applies since $\log(2/\pi)+G/L^2<0$. Inverse transformation on the line is therefore valid. We can replace A there by the displayed Cauchy integral over the full axis. Off the short segment that integral is bounded by $\sqrt{\pi/e_2}/(2\pi)<9$, so both omitted tails after the substitution together cost less than $10^{-27}e^{-u}$. The total error in B for $u\ge0$ is less than $.0006e^{-u}$.

Define the real entire function on the real line
$$
 a(v)=\int_{\Re w=h} e^{(C-v)w+b_3 w^3}\frac{dw}{2\pi i},\qquad h>0,
$$
with upward orientation. Gaussian decay makes this independent of h. Differentiation and integration by parts give $g_3 a''(v)=(v-C)a(v)$. Use $1/(w-it)=\int_0^\infty e^{-(w-it)s}ds$ in the substitution and insert the formula for $Z_L(it)$. All interchanges follow from the two Gaussian weights, the factor $e^{-s}$ and $\int|B|=1$. The w integral is $e^{\beta(C-u-s)+b_3\beta^3} a(u+s)$ by setting $w=w'+\beta$. The t integral against the input at v gives $e^{\beta(v+s-C)-b_3\beta^3}a(v+s)$ by the same shift after reversing the imaginary coordinate. Thus with
$$
 K(u,v)=\int_0^\infty a(u+s)a(v+s)ds
 =g_3\frac{a(u)a'(v)-a'(u)a(v)}{u-v},
$$
we have
$$
 \left|B(u)-\int e^{\beta(v-u)}K(u,v)B(v)dv\right|<.0006e^{-u},\qquad
 \left|\int e^{\beta v}a(v-d)B(v)dv\right|<.0051\quad(d=0,3/4,3/2).
$$
For the second bound use the integral of $e^{-dw}A(w)$ and the t formula at $s=-d$, since $.005 e^{\beta(C+1.5)+b_3\beta^3}<.0051$. The quotient follows by the differential equation, with diagonal $g_3a'(u)^2-(u-C)a(u)^2$. Exponential decay on the positive ray for a and its derivatives follows by taking $h=1$.

##### Negative mass

Use the quadruples $(\theta,\chi_0,\chi_1,\chi_2)$ in AIR_COEFF divided by a million at $u=i/16,\ 0\le i\le144$, interpolated linearly. All $\theta\ge0$. Define
$$
 H(u,v)=K(u,v)-\theta(u)K(0,v)+\sum_{l=0}^2\chi_l(u)a(v-3l/4),\qquad
 M_\pm(v)=\int_0^9 e^{\beta(v-u)} H(u,v)_\pm\,du .
$$
Use $H_- = \max(-H,0)$. Since $B(0)\ge0$, subtracting
$e^{-\beta u}\theta(u) B(0)$ from B can only increase the negative part. Apply both estimates above and integrate in u before estimating the integral against each sign of B. The negative part of B is supported in $v\ge0$. More explicitly the negative part of the integral with kernel $e^{\beta(v-u)}H(u,v)$ is at most the integral with kernel $e^{\beta(v-u)}$ against $H_+(u,v)B_-(v)+H_-(u,v)B_+(v)$. Tonelli applies to each of these terms. Thus
$$
 \int_0^\infty B(u)_-du\le
 \tfrac12\left(\sup_{v\ge0}M_+(v)+\sup_{v\in\mathbb R}M_-(v)\right)
 +.0006(1+T)+.0051Q+.001 ,
$$
where $T=\int_0^9\theta,\ Q$ integrates the linear interpolation of the sum of absolute coefficients $\sum_l|\chi_l|$ on the refined mesh of width 1/32. The last term bounds the tail by direct inversion, since $8e^{-9}<.001$.

* To initialize a at C, deform to the rays $t(1\pm i\sqrt3)$ with $t\ge0$, the lower ray incoming. For instance on horizontal joins at height y, $h\le x\le |y|/\sqrt3$ implies $x^3-3xy^2\le-2hy^2$. The initial value and derivative are $\sqrt3/\pi$ and $-2\sqrt3/\pi$ times the moments of orders zero and one of $e^{-8b_3t^3}$ on this ray parameter. Integrate its degree-300 exponential expansion up to 3.1 exactly as rational terms. Taylor's remainder and the tails using tangent slope 60 together cost below $10^{-29}$ for each moment. In powers of $x=v-C$, use $c_2=0,\ c_i=c_{i-3}/(g_3 i(i-1))$. Sum through degree 361 for both the value and the derivative. Beyond the last terms both ratios in steps of three are below $1/2$ by $|x^3/g_3|<2500$, so one additional $10^{-34}$ covers each tail.

* Use the preceding series on nodes of spacing $1/64$ from $-8$ to 9. To extend to $-23$, propagate point data left by one step using the differential equation. At coordinate $v$, write $x=v-C$, and use coefficients of $a(v-t/64)$ at zero. The first two are the left endpoint of the interval for a and minus the left endpoint for $a'$ divided by 64. For $i\ge2$ take
$$
 c_i=\frac{x c_{i-2}-c_{i-3}/64}{g_3\,64^2 i(i-1)},\qquad c_{-1}=0 .
$$
The last three through 29 are below $10^{-47}$ in modulus. Every subsequent block of three decreases in max norm by a factor at most .01, by the tested recursion bound. The tails at one for the value and the derivative in v are below $10^{-46}$ and $10^{-42}$. Restart each step at the lower endpoints. For the initial point the two errors are below $10^{-14}$, and the new errors per restart are at most $10^{-35}$. For a solution y of the homogeneous equation the quantity $y^2+g_3(y')^2/(C-v)$ increases with v on the left, by differentiation. Apply the triangle inequality in this norm to the propagated error plus each restart, then use $\sqrt{(C+23)/g_3}<6$ for the derivative. Thus padding both entries by $10^{-12}$ suffices.
* On the full mesh $|a|<.58, |a'|<1.8$. Taylor from the nearer endpoint using $|a''|\le32\sup|a|$ gives $|a|<.60, |a''|<20$ throughout. For $v\ge4$ use also $|a(v)|<.42e^{C-v}$ from the integral at one. These bounds give $\int_0^\infty|a|<2.55,\ \int_0^\infty|a''|<9$ by splitting at 4. The increasing energy just used gives $|a|<.27$ on $v\le-21$. It follows from the integral formula that $|K_{uu}|<6$ everywhere needed and $|K_{vv}|<52$ on $0\le u\le9,\ -21\le v\le9$.
* On this rectangle take $u=i/32,v=j/64$. At fixed v sum the signed parts of H by trapezoids in u, and maximize these sums over the appropriate v nodes. The unweighted upper bounds are .00018 and .84587 respectively before interpolation errors. For linear interpolation the error is at most the second derivative bound times the squared step divided by eight. Interpolate first in u at fixed v, then in v for the two adjacent u nodes. The two signed parts are convex and 1-Lipschitz, so each integral requires at most the additional allowance
$$
 E=\frac{9\cdot6}{8\cdot32^2}+\frac{52(9+T)+20Q}{8\cdot64^2}<.02626 .
$$
* For $v\le-21$ set $D_j=|a^{(j)}(u)-\theta a^{(j)}(0)|+u|a^{(j)}(u)|/21$. In the quotient for K replace $1/(u-v)$ by $1/(-v)$ at cost at most $u/v^2$. Apply Cauchy–Schwarz with the energy bound and use decrease of $(C-v)/v^2$ as $-v$ increases. This bounds $|H|$ at each u node by
$$
 .27\left(\sum |\chi_l|+\sqrt{(g_3 D_1/21)^2+g_3(21+C)D_0^2/21^2}\right).
$$
Its trapezoid sum is below .85472. For $v\ge9$, use the line at one to bound $e^{\beta v}|a(v+s)|$ by $.001 e^{-s}$ for $s\ge0$, and $e^{\beta v}|a(v-3l/4)|$ by .0045. The resulting trapezoid sum for $e^{\beta v}|H|$ is below .01890. For these exterior bounds only the u interpolation error is needed. On the right, the same second derivative bound 6 holds even with $e^{\beta v}$ by the exponential estimate.
* Since $e^{9\beta}<1.013$, we can use $1.013(.01890+E)$ and $1.013(.85472+E)$ in the two suprema. With $T<2.357, Q<2.684$ the negative mass is below .486, a contradiction. Taking the infimum proves (1a).

#### II. Gaussian trees and the packet bound

Throughout, $n=D,\ m=n/2,\ G_t(x)=e^{-\pi t|x|^2}$ for $\Re t>0$, and the Fourier character is $e^{-2\pi i x\cdot\xi}$. Write $E_t(\mu,\nu)=\iint G_t(x-y)d\mu(x)d\nu(y)$, suppressing the second argument when it is the first. The measures in this section are finite and positive unless stated otherwise. The argument includes the two-site recursion as a special case.

##### An arbitrary number of sites

Let $M=\sup_{\operatorname{supp}\sigma}G_1*\sigma,\ N=\|\sigma\|$. Fix a tree on $b\ge2$ vertices and nonnegative weights $w_i$ summing to one. Set
$$
 T(X)=\sum_{ij\ {\rm edge}} |X_i-X_j|^2,\quad
 Z(X)=\sum w_iX_i,\quad V(X)=\sum w_i|X_i-Z(X)|^2 .
$$
Put $r_0=f\in(0,1],\ r_i=f/(2^i-(2^i-1)f)$ and
$$
 a_j(f)=\sum_{i=1}^j 2^{-i} r_i+2^{-j}r_j.
$$
Then, including the limit $j=\infty$,
$$
 \int e^{-\pi(T(X)+a_j(f)V(X))}G_f(Y-Z(X))\,d\sigma^b(X)d\sigma(Y)
 \le f^{-m}M^b N. \tag{1}
$$
No bound on the potential off the support is needed. The cases $b=3,4$ use two copies of a three- or four-vertex tree. The edge energies need not have equal vertex degrees. The same proof works with any common internal quadratic $T$ for which pinning **each** possible root leaves a row integral at most $M^{b-1}$. This includes averages of tree energies by convexity.

Push the internal weight times $\sigma^b$ to $Z$, obtaining $\omega$. Let $r=f/(2-f)$. Fourier Cauchy–Schwarz using $2/f=1+1/r$ bounds the left side by
$$
 f^{-m}\sqrt{E_1(\sigma)\, r^m E_r(\omega)}.
$$
One needs $E_r(\omega)\le r^{-m}M^{2b-1}N$. In its two copies $X,X'$, for depth one select an independent root from each with law $w$. The mean squared distance between roots is $|Z-Z'|^2+V+V'$. By convexity of the exponential, bound the integral by the average with the root distances, dropping the variance payments they replace. Integrating leaves towards the two selected roots costs $M^{2b-2}$. Finish with $E_r(\sigma)\le r^{-m} E_1(\sigma)\le r^{-m}MN$ by comparing Fourier multipliers.

For the inductive step choose just one of the trees uniformly and select a root in it with law $w$. Join that root to the other barycenter with precision $r$. Keep $a_j(r)V$ on the **unselected** tree and keep both internal tree energies. The mean new exponent has variance coefficient $(r+a_j(r))/2=a_{j+1}(f)$ on each tree. Convexity now costs $M^{b-1}$ for the selected tree and $r^{-m}M^b N$ for the remaining problem by induction. This proves (1). The original square including the free Fourier pair uses $2b+2$ sites. The symbolic argument covers any tree and any weights.

In this step there is no saving from asymmetric root laws that are unbiased only in the mean. More precisely, use only comparisons selecting one tree and one of its vertices, charging the opposite tree its full coefficient, and require domination of the mean quadratic form. The leading coefficient on $|Z-Z'|^2$ is already tight, so the cross terms with the independent translations must vanish. On any side chosen with positive probability the conditional root law must be $w$, since equality of the two barycenter maps holds for every tuple. If the two selection probabilities are $q,1-q$, the required coefficients are $qr+(1-q)a_j(r)$ and $(1-q)r+qa_j(r)$. Their maximum is at least their average whenever $V$ is nontrivial. In particular, replacing a pair by many coincident copies at its two ends with total weights $1/2,1/2$ cannot reduce this variance coefficient using this rule.

For two sites with equal weights denote the integral with exponent $c|X_1-X_2|^2+f|Y-Z|^2$ by $\mathcal D(f,c)$. We have proved
$$
 \mathcal D(f,c)\le f^{-m}M^2N,\quad c\ge c_j(f)=1+a_j(f)/4,\qquad h_j(f)=c_j(f)-f/4.
$$
Monotone convergence or bounded convergence gives the infinite version. Each step improves the coefficient for $f<1$, since $r_{j+1}<r_j$. Below $h=h_{24}$ unless explicitly changed.

##### Displacement at the actual reciprocal radius

Put $\ell=1/(\sqrt{1+d^2}+d),\ a_0=1/\sqrt{1+d^2},\ z_0=a_0(1+id),\ A_0=|z_0-i|^2=2a_0\ell$.
For the parameters used below we prove
$$
 (r A_0)^{m/2} e^{-mL}|E_{rz_0}(\nu)|\le E_1(\nu). \tag{2}
$$
Take $d\ge2.4,\ .99779\le r\le1.00221,\ r\ell\le.2$. Define
$$
 f_0=r\ell,\quad F_0=\ell/r,\quad h_0=h(f_0),\quad T=1+1/(4h_0),\quad
 z=2h_0/r+rT/2-d.
$$
Here $z$ denotes a real deficit only in the packet argument. At unit radius $2h_0+T/2$ is increasing in d with derivative less than one since $-1/4<h'<0$ by the series. At $z\le0$ set $x=p=\chi=0,\ R_p=j_p=r,\ w_p=D'=d/r,\ f=f_0,\ H=h_0,\ t=T,\ \alpha_p=0,\ \beta_p=D'-t,\ \Lambda=1$. We only use this with $r\le1.00221$, so $D'>t$. The cost is zero.

At positive deficit take $(a_p,b_p,c_p,t_0)=(.0037,.0442,.249,1.258)$ and set
$$
 x=a_pz,\ R_p=r-b_pz,\ \chi=c_p z,\ w_p=d/r-x,\ j_p=d/w_p,
\quad p=\frac{t_0w_p}{w_p-t_0}(R_p-j_p)^2,
$$
$$
 f=f_0-j_prx-p,\quad H=\frac{h(f)}{1+h(f)\chi^2},\quad
 t=1-\chi+1/(4H),\quad D'=2H/R_p^2+t/2,
$$
$$
 \alpha_p=D'-(dj_p+p)/R_p^2,\quad\beta_p=D'-t,\quad
 \Lambda=(1-(\alpha_p/\beta_p)^2)^{-1}.
$$
Use this branch when $0<f,F_0+x<1,\ R_p>0,\ w_p>t_0\ge t>0,\ \beta_p>|\alpha_p|$. The cost on either branch is
$$
 L=\tfrac14\log\frac{\ell^2(1+h(f)\chi^2)\Lambda}{(F_0+x)f}.
$$
The cases needed for the lips are checked below and in the contour proof. To check the reciprocal-radius identity directly, use $j_p-r=j_prx/d$. Then
$$
 (F_0+x)f=\ell^2-r(1+\ell/d)j_p x^2-(F_0+x)p.
$$
 The zero branch with $.99779\le r\le1.00221$ uses only $h_0>.94$ and $d\ge2.4$ for the strict inequalities $D^\prime>t,\ t>0$.

Partition $\nu$ by $2^i\le G_1*\nu<2^{i+1}$, getting restrictions $\nu_i$ with masses $N_i$ and row bounds $M_i=2^{i+1}$ by continuity. The zero measure is immediate. For $\sigma=\nu_i,\ u=y_1-y_2,\ r_y=(y_1+y_2)/2$ put
$$
 F_j(\xi)=G_{(F_0+x)/2}(\xi)\int e^{2\pi i v\cdot\xi}d\nu_j(v),\qquad
 H_i(\xi)=\int G_{(f+p)/2}(u)G_{w_p/2}(\xi-j_pu)e^{2\pi i r_y\cdot\xi}d\sigma^2 .
$$
The identities $F_0+x+w_p=1/(ra_0),\ f+p+w_pj_p^2=r/a_0,\ w_pj_p=d$ give
$\langle H_i,F_j\rangle=(2ra_0)^m\int |G_{rz_0}*\sigma|^2d\nu_j$.
Indeed the linear term in the completion is $\pi(du+2i(r_y-v))\cdot\xi$, giving the two conjugate Gaussian factors up to interchange of the two sites. Also $\|F_j\|^2\le(F_0+x)^{-m}M_jN_j$ by Fourier inversion.

At fixed frequency divide the real factors of $H_i$ by $G_{f/2}(u)G_{D'/2}(A)$, $A=\xi-R_pu$.
The quotient is
$\exp(\pi(\alpha_p|A|^2+2B_p A\cdot\xi+C_p|\xi|^2)/2)$
with $B_p=(p-d(R_p-j_p))/R_p^2$, $C_p=-(p+w_p(R_p-j_p)^2)/R_p^2$. Its squared coefficient norm in the kernel $e^{\pi\beta_p A\cdot A'}$ is
$\Lambda^m\exp(\pi(C_p+B_p^2/(\beta_p-\alpha_p))|\xi|^2)\le\Lambda^m$.
For a multi-index $a$ the orthonormal feature coordinates of this kernel are $(\pi\beta_p)^{|a|/2}A^a/\sqrt{a!}$. For the quotient, integrate the modulus squared at complex arguments scaled by $1/\sqrt{\pi\beta_p}$ against the standard complex normal of density $e^{-|z|^2}/\pi$ per coordinate. Angular orthogonality gives the coefficient norm and completing the square gives the formula. The sign follows from $(w_p-t)p\ge w_pt(R_p-j_p)^2$. Cauchy–Schwarz now gives the positive kernel majorant with coefficient $\Lambda^m$. Restored absolute series are dominated using precision $t/2$ on both A variables.

Integrate in frequency and discard the phase. In detail, for the second copy write $u'$ and $r_y'$, and set $p_1=y_1-y'_1,q_1=y_2-y'_2$. The two kernel variables $A=\xi-R_pu,\ A'=\xi-R_pu'$ give
$$
 -D'(|A|^2+|A'|^2)/2+\beta_p A\cdot A'
 =-t|\xi-R_p(u+u')/2|^2-(2D'-t)R_p^2|u-u'|^2/4.
$$
The Fourier phase uses $r_y-r_y'=(p_1+q_1)/2$ and $u-u'=p_1-q_1$. Thus the inner factor becomes bounded by
$$
 \Lambda^m t^{-m}G_{1/(4t)}(p_1+q_1)G_H(p_1-q_1)
$$
since $(2D'-t)R_p^2/4\ge H$. For the product of the two displayed Gaussians the inverse precision matrix equals the average inverse precision of $G_1(p_1)G_{h(f)}(q_1-(1-\chi)p_1)$ and its swap, as seen from the sum and difference eigenvalues $2t,1/(2H)$. Their determinants of precision are $h(f)$ versus $H/t$ on the left. Fourier convexity against the squared transform of the same weighted pair measure therefore permits the average of the two triangles at cost $(\Lambda h(f)/H)^m$.
For fixed $y_1,y'_1$ Fourier Cauchy–Schwarz removes the translation in the second Gaussian at cost $\sqrt{B(y_1)B(y'_1)}$, where
$$
 B(y)=\int G_{f/2}(y-x)G_{f/2}(y-z)G_{h(f)}(x-z)d\sigma(x)d\sigma(z).
$$
Use $2\sqrt{B(y_1)B(y'_1)}\le B(y_1)+B(y'_1)$ and integrate the remaining $G_1$ row. The result is $M_i\int B\,d\sigma=M_i\mathcal D(f,c_{24}(f))$. Apply (1). Taking the squared modulus of the mixed energy, using Cauchy–Schwarz against $\nu_j$ and then in frequency, gives (2) on the mixed pair at radius r, using $(2ra_0)^{-m/2}(\Lambda(1+h(f)\chi^2)/((F_0+x)f))^{m/4}=(rA_0)^{-m/2}e^{mL}$, with right side $M_i^{3/4}N_i^{1/4}M_j^{1/4}N_j^{3/4}$. For $i\le j$ this equals $2^{-(j-i)/2}(M_iN_i)^{1/4}(M_jN_j)^{3/4}$. Sum by Hölder at fixed difference and use $\sum M_iN_i\le2E_1$. Including the opposite order by symmetry costs at most $4\sum_{j\ge0}2^{-j/2}$ times $E_1$. The absolute constant disappears by applying this to $\nu^{\otimes l}$ in dimension $ln$, taking the l-th root and letting l tend to infinity, since the energies and all factors on the left of (2) multiply exactly.

###### Dividing out the double zero

For the active branch let $p_2=p/z^2=t_0w_p(b_p+ra_p/w_p)^2/(w_p-t_0),\ g_1=j_pr a_p+zp_2$ and
$$
 n_h=g_1\frac{h(f)-h_0}{f_0-f}-Hh(f)c_p^2z,\qquad
 A_p=r-g_1+(2-r^2/(8Hh_0))n_h-(r^2c_p+b_pt(R_p+r))/2 .
$$
The divided difference of each iterate uses a product of $2/((2-r_i(f))(2-r_i(f_0)))$ starting at $i=0$. Direct subtraction gives $n_h=(H-h_0)/z,\ A_p=\alpha_p R_p^2/z$. Set
$$
 F=(A_p/(2H-tR_p^2/2))^2,\quad C=(r(1+\ell/d)j_p a_p^2+(F_0+x)p_2)/\ell^2.
$$
Then $(F_0+x)f/\ell^2=1-Cz^2$. For $4L/z^2$ use the upper bound
$h(f)c_p^2+F/(1-Fz^2)+C/(1-Cz^2)$ and lower bound
$h(f)c_p^2/(1+h(f)\chi^2)+F+C$. These follow from the first-order bounds on $\log(1+s)$ and $-\log(1-s)$. All the inputs remain defined through zero. The replay checks the hypotheses and the divided upper bound on the radial cells specified in the contour proof. 

#### III. Local mass and the transfer

From now on assume $n\ge4.95\cdot10^{12}$. Let $\sigma=\delta_0+\sigma_+$ be positive tempered with positive transform and $\sigma_+$ supported outside the open unit ball. Take radial admissible f with $f(0)\le2I_n$. The Newton kernel $\mathcal N(x)=|x|^{2-n}/(n(n-2)v_n)$ is the integral over positive time of $(4\pi t)^{-m}e^{-|x|^2/(4t)}$, by substitution. Thus $U=\mathcal N*f$ has integrable transform $\widehat f/(4\pi^2|\xi|^2)$. By the harmonic mean value property the spherical average of $\mathcal N(x-r\theta)$ is $\mathcal N(\max(|x|,r))$, interchanging radii by symmetry. Continuity at equality follows by bounding the near cap integral by a constant times angular radius. Hence $U\ge\mathcal N$ outside the unit ball by $\int f=1$ and the sign of the outer part.

Write $F_t=\int\widehat f(\xi)e^{-4\pi^2t|\xi|^2}d\xi$, $a_t=F_t/\int_t^\infty F_s ds$.
The Schwartz function $e^{-|x|^2/(4t)}(f-a_t U)$ has nonnegative transform. Indeed at zero it vanishes in frequency. At any other frequency, after removing a positive factor, the radial integral acquires the spherical mean of $e^{8\pi^2t|\eta|r'\theta_1}$. This increases with radius by symmetry. Subtract its value at $\sqrt{a_t}/(2\pi)$ to match the sign of $1-a_t/(4\pi^2r'^2)$. Pairing with $\sigma$ and using $U(0)\ge0$ gives
$$
 \sigma_+(\overline B_r)\le f(0)e^{r^2/(4t)}/(a_t\mathcal N(r)),\qquad r\ge1 .
$$
Set $a=r^2/(4t)$, $H(a)=\int f(x)e^{-a|x|^2/r^2}dx$,
$D_r(a)=(m-1)\int_0^1u^{m-2}H(au)du$.
For $a>0$, the product $f(x)e^{-a|x|^2/r^2}$ has strictly positive Fourier transform by Gaussian convolution. Its integral is H. Dividing by H gives an admissible LP test, so $H\le f(0)/I_n\le2$. At zero $H(0)=1$. Substituting into the heat integral gives $\int_t^\infty F_s ds=(4\pi)^{-m}t^{1-m}D_r(a)/(m-1)$, so $ta_t=m-1+aD_r'/D_r$.

For the preliminary interpolation bound we construct a compact frequency competitor. Set $p_*=1024,\ R=1.001 n/(4\pi)$, $u(\xi)=(1-|\xi|^2/R^2)_+^{p_*}$. In its open support, writing $s=1-|\xi|^2/R^2$,
$$
 \frac{-R^2\Delta u}{u}=\frac{2p_*(n+2p_*-2)}s-\frac{4p_*(p_*-1)}{s^2}
 \le \frac{p_*(n+2p_*-2)^2}{4(p_*-1)}<.9999(2\pi R)^2 .
$$
The inequality $(1+\Delta/(4\pi^2))u\ge .0001u$ holds globally by continuity. Convolve with a smooth radial nonnegative probability bump supported on the ball of radius $.001n/(4\pi)$, obtaining U here just for this paragraph. Then $(1-|x|^2)|\check U(x)|^2$ is an LP competitor after normalization, since its transform is $((1+\Delta/(4\pi^2))U)*U\ge .0001 U*U$. At frequency zero this supplies $.0001\|U\|_2^2$, and its physical value at zero is $(\int U)^2$. Cauchy–Schwarz on the support and the gamma lower bound proved below imply
$$
 v_n f(0)\le2v_n I_n\le20000 v_n^2(1.002 n/(4\pi))^n
 \le20000(1.002 e/2)^n<e^{.309n}.
$$

Interpolate $e^{-as}$ in a at the $j+1$ extrema of the degree-j Chebyshev polynomial mapped to $[1.24,1.60]$, $j=\lceil.0132n\rceil$, evaluating at zero. The remainder is nonnegative for $s\ge0$ by the derivative formula and at most $1.42^{j+1}/(j+1)!$ for $s\le1$. The product of the node distances from zero is at most $1.42^{j+1}$ by the arithmetic mean bound and the symmetry of the nodes. With $s=u|x|^2/r^2$ split at $|x|=1$. The outer error integrated against f is nonpositive. Inside, $r\ge1$ gives $s\le1$. Only the upper bound $<1/2$ for the total integrated remainder is needed and established, using the preceding bound and $l!\ge(l/e)^l$ from integrating the logarithm. The log of the positive error majorant is bounded by $.309n+.0132n\log(1.42e/(.0132n))$.

The Lagrange weights at zero alternate in sign by their product formula. Hence their absolute sum equals the modulus of the mapped Chebyshev polynomial there. The recurrence for $\cos(j\theta)$ gives $(L^j+L^{-j})/2$ for this modulus with
$L=(\sqrt{1.60}+\sqrt{1.24})/(\sqrt{1.60}-\sqrt{1.24})$.
Since $D_r(0)=1$, some node has value at least $1/(2L^j)$.

We claim that somewhere on $[.57,1.60]$,
$$
 ta_t\ \ge\ ne^a/(4a\cdot1.56).
$$
Otherwise the derivative of $\log D_r$ with respect to $\log a$ is less than
$-n(.499999-e^a/(4a\cdot1.56))$.
On each interval $[x,y]=[i/1000,(i+1)/1000]$ from .57 to 1.60 the parentheses are positive by endpoint tests since $e^a/a$ has only an interior minimum. Up to 1.24 the sum of their lower bounds times $.001/y$ exceeds .0365, while $(\log4+j\log L)/n<.0364$. Integrating, using $D_r(.57)\le2$, would make every node smaller than $1/(2L^j)$. This proves the claim and gives
$\sigma_+(\overline B_r)\le1.56 n v_n I_n r^n$
by the infimum.

Scale a process of positive gap to gap $2v_n^{-1/n}$ and mass intensity one. Its objective is $1/\rho$ with $\rho$ the rescaled site intensity. Translation invariance writes the expected product in coordinates $(x,y-x)$ as $dx\,d\gamma_0(y-x)$. Cauchy–Schwarz on bounded cube translates gives a uniform bound on unit cubes by the second mass moment. Interchanging sites gives evenness. The mass at zero is the expected sum of squared site weights per volume, at least $1/\rho$ by Cauchy–Schwarz. Pairing the product with a Schwartz function and its conjugate and subtracting the squared mean identifies the centered spectrum as $\widehat\gamma_0-\delta_0$. This is positive by variance, testing smooth nonnegative functions via squares after adding a small constant under the square root and using a cutoff. Thus, with $D_a x=ax$,
$$
 T=(D_{c_n})_*\widehat\gamma_0=\delta_0+\mu,\qquad
 \Gamma=\widehat T=c_n^{-n}(D_{1/c_n})_*\gamma_0,\qquad
 1/\rho\le c_n^n\Gamma(\{0\}).
$$
The support of $\mu$ starts at $r_0$. For the Gaussian bound use the Newton inequality directly, keeping the radial weight. In gap-one units put $x=|\cdot|/r_0\ge1,\ B=\pi t r_0^2$ for the desired Gaussian with precision t, and $r^2=\max(1,m/B)$. The heat time in the Newton proof is now denoted by $t'$. Before restricting to a ball, the same pairing gives
$$
 \int (x/r)^{2-n}\exp(-a((x/r)^2-1))\,d\mu
 \le v_n f(0)r^n\,\frac{n(n-2)e^a}{4a\,t'a_{t'}}\le 1.56n v_n f(0)r^n .
$$
For $B\le m$, put $z=(x/r)^2$. The Gaussian divided by this weight is
$z^{m-1}\exp(-mz+a(z-1))\le1.00001e^{-m}$.
Indeed the maximum occurs at $(m-1)/(m-a)$ and its log above $-m$ is at most $(a-1)^2/(m-a)<.000001$ by $\log z\le z-1$. For $B>m$ take $r=1$, apply the preceding result at $B=m$, and note that the extra $\exp(-(B-m)x^2)$ pays for $(B/m)^m$. These bounds are uniform in the interpolated a, so take the infimum in f. Also
$$
 \Gamma(m+1)\ge m^m e^{-m}\sqrt m\int_{-4}^4e^{-.5001u^2}du>2.506\sqrt m\,m^me^{-m}.
$$
Substitute $m+u\sqrt m$ in the gamma integral and use $\log(1+v)\ge v-v^2/(2(1-|v|))$. For the truncated Gaussian the replay uses $\sqrt{\pi/.5001}-e^{-16(.5001)}/(4\cdot.5001)$, bounding both tails by the tangent to the quadratic. Since $v_n=\pi^m/\Gamma(m+1)$ and $I_n/r_0^n=\Delta_{\mathrm{LP},n}/c_n^n$, the resulting bound and the Gaussian transform identity are
$$
 t^m\Theta_\mu(t)\le M_n=.881\sqrt n\,\Delta_{\mathrm{LP},n}/c_n^n,\qquad
 \Theta_T(z)=z^{-m}\Theta_\Gamma(1/z),\quad \Theta_\nu(z)=\int G_z\,d\nu .
$$
In this application $\sigma$ is the pushforward of T under scaling by $1/r_0$. Apply (2) of Part II to dilated restrictions of the process to cubes. Take expectation and divide by volume. The overlap fractions are bounded by one and converge to one, with a Gaussian majorant against $\gamma_0$ by translation boundedness. This gives the energy comparison on $\Gamma$ at every real scale. With $\rho_z=|z|,\ r=1/\rho_z,\ z=\rho_z\bar z_0$ or its conjugate, use scale $1/\lambda'$, $\lambda'\ge1$, and the packet cost at r to obtain
$$
 |\Theta_\mu(\lambda' z)|
 \le1+(\lambda'\rho_z)^{-m}(r A_0e^{-2L})^{-m/2}\Theta_\Gamma(1/\lambda')
 \le (2+M_n)(\rho_z A_0 e^{-2L})^{-m/2}.
$$
Indeed $\Theta_\Gamma(1/\lambda')=(\lambda')^m\Theta_T(\lambda')$, and $\rho_z A_0 e^{-2L}\le1$ on the lips. All limits here are at fixed n.

### D2. Part IV. The deformed strip

Set $\kappa=k/2$. We use the measures and Gaussian normalizations of Part III. In the following arguments local letters may have different meanings from Parts I and II. In particular $H_0,z$ now denote strip functions.

#### Base identities

In $-2\le\Im w\le0$ put $w^*=-w-2i$, with star on a function denoting composition. Define
$$
 z(w)=\tanh(\kappa w)(2/w-i),\quad
 H_0'=wz'/(2\tanh(\kappa w))=k(1-iw/2)/\sinh(kw)-1/w,\quad H_0(0)=\log k .
$$
Cancel removable singularities at 0 and $-2i$. On top $\Re z=2\tanh(\kappa s)/s$. Differentiation on this edge gives $\Re H_0(s)=\log\Re z(s)$. The identity $\tanh(\kappa w^*)=-\coth(\kappa w)$ gives $z^*=1/z$. Thus $\Re z>0$ by the minimum principle and $\Re z\sim2/|\Re w|$ uniformly at the ends. Differentiating and evaluating at $-i$ gives $H_0^*=H_0-\log z$ with the principal logarithm. In particular $\Re H_0(s-2i)=-\log(1+s^2/4)/2$. Both functions respect reflection $f(-\bar w)=\overline{f(w)}$.

On the right at $w=s-i$ put $u_s=e^{-ks},\ x=x(s)=\operatorname{sech}(ks)$. There $z=\overline{z_0(d(s))}$ with
$$
 \ell=(1-su_s)/(s+u_s),\quad d=(1/\ell-\ell)/2,\qquad
 d'=(1+d^2)(2/(1+s^2)-kx)>0 \quad(s\ge5.25).
$$
This follows by substitution, and $(1+s^2)x$ is decreasing there. The budget $B=\log|z+i|-\Re H_0$ on this ray satisfies
$$
 B=k\int_s^\infty \frac{t e^{-kt}}{1+e^{-2kt}}dt+\log(1-su_s)-\tfrac12\log(1+u_s^2).
$$
Indeed $\partial_s\Re H_0=ksu_s/(1+u_s^2)-s/(1+s^2)$ and $\Re H_0+\log|s-i|\to\log2$ by the derivative formula. The logarithmic series and the bounds $1-u_s^2\le(1+u_t^2)^{-1}\le1$ for $t\ge s$ give
$$
 0\le1-kB/u_s\le (ks+1)u_s^2+(ku_s/2)(s^2/(1-su_s)+1).
$$
On the **left** use $\log|z-i|$ throughout, by conjugation.

##### The physical map and its charge

For $t>0$ introduce
$$
 M_t(u)=\frac{it\sinh(ku)}{1+\sqrt{1+t^2\sinh^2(ku)}},\quad
 \Psi_t=2M_t/(kt),\qquad S_t=(2/\pi)\arcsin(it\sinh(ku)).
$$
For $u=s-i(1+\delta)$, $|\delta|<1$, the real part of $ia\sinh(ku)$ is $a\cosh(ks)\cos(k\delta)>0$, even in s on both cuts. Apply the principal root, with cuts at depth 1 where $x\le t$, and continuation from zero. The square of $M_t$ equals the ratio of one minus the root to one plus it, hence $|M_t|\le1$. Its real part is nonnegative in the strip, by mapping the right half-plane cut from 1 to infinity into the right half-disk (the inverse map is $2M/(1+M^2)$). On the edges it is purely imaginary. On either lip $\Re S_t=1$ for $x\le t$, and it is zero on the edges. This follows also from $S_t=(4/\pi)\arctan M_t$.

##### Paying for height and horizontal movement

Write $\mathcal C(S,y)=\Re H_0(S-iy)-\log|z(S-iy)+i|$. It is even about $y=1$ by reflection and reciprocity. Its second y derivative has modulus below .0006 on the used segment. Here are details. For $q_1=e^{-kw}$ use $z+i=2(1-(1-iw)q_1)/(w(1+q_1))$. Expand both logarithms and integrate $H_0'+1/w$ horizontally from infinity. The linear term is $\Re(iq_1/k)$. On the .4 disks around the segment the remaining real part is bounded by $.58 S^2 e^{-2kS}$, with S now the real coordinate on the disk. Indeed $S\ge4.85,\ |1-iw|\le\sqrt{S^2+1}\le1.09 S,\ |1-iw/2|\le1+S/2$ there. The log tails from degree two and the integrated tail from degree three divided by $S^2 e^{-2kS}$ are at most
$$
 \tfrac12\left(\frac{1+S^{-2}}{1-1.09S u_S}+\frac{1}{S^2(1-u_S)}\right)
 +\frac{u_S((S+2)/3+1/(9k))}{S^2(1-u_S^2)}<.58 .
$$
Bound the second derivative by four times the supremum of this remainder divided by $.4^2$, using the second Fourier coefficient on the circle. Add $k u_S$ at the center for the linear term.

Since $|z+i|^2=(\rho-1)^2+\rho A_0$, the excess beyond $\mathcal C$ from radial normalization is $\frac12\log(1+2(\cosh(\log r)-1)/A_0)$.
For $W=S-i(1+v),\ S\ge5.25,\ |v|\le.031$ put $z(W)=\rho\bar z_0(d),\ r=1/\rho,\ \theta=\arg z(W)+\pi/2$. Factorization gives
$$
 \theta=\arctan((1+v)/S)+\arctan((1-v)/S)-\arctan(\cos(kv)/\sinh(kS)).
$$
At $v=0$ the derivative of the angle vanishes and that of $\log r$ is $2/(1+S^2)-kx(S)$. The modulus of the second derivative of $\log z$ is at most
$2/S^2+k^2\cosh(kS)/\sinh^2(kS)<2.2/(1+S^2)$ by differentiation and monotonicity of both corresponding bounds.
Our aim is a holomorphic charge Z satisfying on the lips
$$
 0\le\Re Z\le-\Re H_0(W)+\tfrac12\log(\rho A_0)-L(d,r).\tag{3}
$$
Here L is the packet cost. We require additional room for a signed linear term.
#### Opening the two lips independently

Use
$$
 s_1=5.26814,\quad A=x(s_1),\quad L_*=5.25,\quad s_0=5.32082269,\quad M=M_A(u).
$$
The cuts in the parameter strip have $x\le A$ at depth one. With the following signed integers divided by a million as $d_1,\ldots,d_{63}$, take
$$
 W=u-i\sum_{j\ {\rm odd}}d_j M^j+
        \coth(ku)\sum_{j\ {\rm even}}d_j M^j .
$$
~~~
2495 10940 2123 10682 1481 6517 796 3032 236 258 -100 -1046
-209 -1227 -159 -634 -48 50 42 480 70 472 45 198
-1 -126 -35 -282 -40 -229 -21 -44 4 130 19 183
16 115 4 -21 -10 -108 -13 -121 -10 -36 1 42
7 103 9 62 3 13 -1 -72 -6 -54 -2 -48
-1 70 7
~~~
The even powers move the two lips in opposite vertical directions. The odd powers shift their common depth. In particular we will need the packet at radii on **both** sides of one.

The sums of $|d_j|,j|d_j|,j^2|d_j|$ are below $.046,.315,5.5$, respectively. In addition to $|M|\le1$, we have $|M\coth(ku)|\le1$. Indeed for $Q=\sqrt{1+A^2\sinh^2(ku)}$ the squared modulus of its numerator $iA\cosh(ku)$ is $|Q^2-(1-A^2)|\le |1+Q|^2$. Thus $|W-u|\le.046$, including removability at both edge centers. The displacement is real on both edges. Reflect there and apply Cauchy on disks of radius .1 near either edge to bound its derivative by .46. This maps the interior into the strip and parametrizes each edge increasingly onto itself. Near $|\Re w|\le5$ invert on $|u-w|=.006$ by Rouché. Indeed both $|M|$ and $|M\coth(ku)|$ are bounded there by $r=.67/(1+\sqrt{1-.67^2})$ since $A\cosh(5.006k)<.67$ and the principal root has real part at least $\sqrt{1-.67^2}$. The replay checks $\sum|d_j|r^j<.006$. This argument works for all imaginary parts there, in particular on the central extension disks. The simple inverse varies analytically by uniqueness. We use only these local inverses and the two edge parametrizations.

On the two right lips write $M=e^{i\varphi},\ c=\cos\varphi=x/A,\ l=\sin\varphi$, with $-\pi/2<\varphi<\pi/2$. Define
$$
 h=\sum_{\rm odd} d_j\sin(j\varphi)+\sum_{\rm even}d_j\cos(j\varphi),
 \qquad
 v=\sum_{\rm odd}d_j\cos(j\varphi)-\sum_{\rm even}d_j\sin(j\varphi).
$$
In the exact expressions $\tilde h,\tilde v$ the even sums acquire a factor $\sqrt{1-A^2 c^2}$. Thus $W=S-i(1+\tilde v),\ S=s+\tilde h$, with each tilde correction at most $6\cdot10^{-9} c^2$. The bounds on the first and second derivatives of h and v are .315 and 5.5. Moreover $|v|\le.315 c$ by $|\sin(jx)|\le j|\sin x|$ applied at distance from the nearer endpoint. At every midpoint and for both signs, the replay checks $h-.315\Delta/2-6\cdot10^{-9}>-.013$, $|h|+.315\Delta/2<.030$ and $|v|+.315\Delta/2+6\cdot10^{-9}<.031$, where $\Delta=\pi/8192$ is the cell width. Thus even after the tilde corrections,
$$
 S\ge S_{\min}=s_1-.013=5.25514>5.255>L_*,\qquad |\tilde v|<.031 .
$$

##### Prices including the change of radius

Use
$$
 P(c)=\sum_{i=0}^{80}\binom{.757}{i}(c-1)^i,\qquad
 z_b=\left[.50398\left(s_0-s_1-h-\sum_{i=1}^8\frac{l^{2i}}{2ik}\right)
 -.074v^2-.09275v+.0023\sqrt{v^2+.002^2}+.0000074\right]_+ .
$$
In powers of $1-c$ all nonconstant terms are negative, including the omitted ones. Taking a limit at zero, we get $c^{.757}\le P(c)\le1$. Define the variable coefficient
$$
 Q_v=.01743-.00495\left(h+.013+\frac{1-c}{k}\right)
$$
and use
$$
 F(\varphi)=c\left[.9999998-kh+.48(kh)^2-.00577P(c)(1.004-1.757kh)\right]
 -\frac{2k}{A}\left(Q_v v^2+(.11991-.04z_b)z_b^2\right). \tag{4}
$$
We verify that $AF/(2k)$ is an admissible nonnegative left side of (3).

First, the estimate of $1-kB/u_S$ holds with the same formula down to $L_*$. Its upper bound divided by $x(S)^{.757}$ decreases since $2/L_*<.243k$. At $L_*$ multiply the error by $(A/x(L_*))^{.757}\le e^{-.757(.99999)k(s_1-L_*)}$ to get less than .00577. For $X=x(S)/x(s)$ the error in $\log X+kh$ is below $3\cdot10^{-7}k|h|+2k(6\cdot10^{-9})$, by the tanh bound. Taylor expansion gives
$$
 X\ge .9999999-kh+.48(kh)^2,\qquad
 X^{1.757}\le 1.004-1.757kh .
$$
For the former, writing $\epsilon_X=3\cdot10^{-7}k(.030)+2k(6\cdot10^{-9})$, use $\epsilon_X e^{k(.030)+\epsilon_X}<10^{-7}$ for the change from the logarithmic error and $k(.030)e^{k(.030)}/6<.02$ in the cubic remainder. For the latter use a second-order remainder bounded by $(1.757k(.030))^2e^{1.757k(.030)}/2$ plus $10^{-6}$. This pays for the first bracket in (4) out of $2kB(S)$ with $10^{-7}x(s)$ to spare.

At either sign of the displacement, the angle formula above gives $d\ge d(S)$. In fact the sum of the first two arctangents has second derivative at most $-4S(1-.031)/(S^2+(1+.031)^2)^2$ and the remaining term contributes at most $k^2/\sinh(kS)$ by differentiation. The comparison at $L_*$ persists by $k>3/L_*$. The angle is even, and the second derivative bound $2.2/(1+S^2)$ on $\log z$ gives $\sqrt{A_0}\ge 2(.998)/\sqrt{1+S^2}$ also here. For the radius use the exact identity
$$
 \log r=\operatorname{atanh}\frac{2\tilde v}{1+S^2+\tilde v^2}
 -\operatorname{atanh}(x(S)\sin(k\tilde v)).
$$
This follows from the two linear factors of z and the modulus of the hyperbolic tangent. It has sign $\tilde v$ since $k(1+S^2)x(S)<.03$. Both arguments have absolute value below .0022. The first term costs at most $2.00002|\tilde v|/(1+S^2)$. Through $S=5.4$ subtract at least $x(5.4)k(1-(.031k)^2/6)|\tilde v|$, allowing 1.984 in place of 2.00002. In particular $.99779<r<1.00221$.

For $\mathcal C$ use the same .4 disks as above, now starting at real coordinate 4.85. The two remainder tests there give .58 and a second derivative bound .0005. Thus the total debit per $\tilde v^2$ for the height and radial normalization is below
$$
 c_{\rm act}(S)=.0005/2+\frac{1.001 b^2}{8(.998)^2(1+S^2)}<.01757 ,
$$
using $b=1.984$ up to 5.4 and $2.001$ thereafter. We keep this two-branch comparison as a separate check. To use the smaller price in (4) we now refine the estimate at the actual location. Define
$$
 e=.031,\qquad C_2(S)=ke^{-kS}+\frac{4(.58)}{.4^2}(S-.4)^2e^{-2k(S-.4)},
$$
$$
 b_*(S)=2.00002-k(1+S^2)(1-(ke)^2/6)x(S),\quad
 c_*(S)=\tfrac12 C_2(S)+\frac{1.000001 b_*(S)^2}{8(.9985)^2(1+S^2)} .
$$
The same Cauchy calculation gives $C_2$ without rounding to .0005. The bound $\sqrt{A_0}\ge 2(.9985)/\sqrt{1+S^2}$ follows from
$\sqrt{1+S^2}(1/\sinh(kS)+1.1e^2/(1+S^2))/2<.0015$
at 5.25 and monotonicity. The atanh comparison gives $b_*$ by subtracting the sine lower bound pointwise. Finally $\cosh t-1\le1.000001t^2/2$ through $|t|=.0022$ by the positive series. This proves the debit bound $c_*(S)\tilde v^2$.

The exact rational guard fixes $S_{\min}=262757/50000=5.26814-.013$ before using intervals. The logarithmic derivative of x gives $(1-c)/k\le-\log c/k\le s-s_1$, so
$$
 0<Q_v<.01757,\qquad
 Q_v\ge .01743-.00495\min\{6-S_{\min},S-S_{\min}+6\cdot10^{-9}\}.
$$
For the first entry in the minimum use $.030+.013+1/k<6-S_{\min}$. On 1024 equal cells from $S_{\min}$ to 6, the replay takes the upper S for the second entry and for $b_*$, and the lower S for $C_2$ and the denominator in $c_*$. Indeed $(1+S^2)x(S)$ decreases. Beyond 6 use the first entry, the last cell's bound for $C_2$, 2.001 for $b_*$ and 37 below $1+S^2$. The resulting margin $\delta_c=Q_v-c_*(S)$ is greater than $6.3\cdot10^{-5}$ throughout. We spend only $3.89\cdot10^{-5}$ on the slit estimate.

The reserve $.9999999-.9999998=10^{-7}$ separately covers the change of squares at the upper price .01757. Indeed $|\tilde v-v|\le6\cdot10^{-9}c^2$, $x(s)=Ac$, and
$$
 \frac{2k}{A}\,.01757\,(2\cdot.031+6\cdot10^{-9})\,6\cdot10^{-9}<10^{-7}.
$$
Since $c^2\le c$, this gives $2k(.01757)|\tilde v^2-v^2|\le10^{-7}x(s)$. The unused amount in the exponent per m is therefore at least $\delta_c\tilde v^2$.

It remains to pay the packet at the actual angle. Its signed deficit decreases with d by the derivative formula for h in the packet proof. For clarity the derivative with respect to r of the signed deficit at fixed d is
$$
 -2h_0/r^2+T/2+\ell h'(r\ell)(2/r-r/(8h_0^2)).
$$
On 512 equal cells of $[L_*,5.34]$ the unit-radius deficit decreases at speed in $(.5036,.50398)$ and the negative r derivative lies in $(1.35,1.38)$ throughout the indicated radius interval. For $S\ge5.25$ we have $d\ge d(5.25)>2.53$ and $r\ell<.2$. Beyond 5.34 the deficit stays negative by the endpoint test and monotonicity. The endpoint check allows the full change $2.2(.00221)$ using the absolute r derivative bound from $h\le1,\ |h^\prime|\le1/4$. Thus in the active case $d=d(s')$ with $S\le s'<5.34$. For each S cell split the radius interval into four equal cells. On these rectangles we get
$$
 .09045< -r'\partial_r z_p(d(S),r')\,\frac{\log r}{\tilde v}<.09505
$$
for intermediate $r'$ and nonzero $\tilde v$. Here the derivative is taken along the segment in log radius. For the quotient in this product use
$$
 \frac{2}{1+S^2+e^2}-1.001 k x(S)
 <\frac{\log r}{\tilde v}<
 \frac{2.00002}{1+S^2}-k(1-(ke)^2/6)x(S),
$$
by the two atanh terms above and $1\le\operatorname{atanh}(t)/t<1.001$ for $|t|\le.0022$, with the continuous value at zero. There is also a gain from the true angle. On $[L_*,5.34]$ the negative angular second derivative is at least
$$
 d_2=\frac{4(5.34)(1-e)}{((5.34)^2+(1+e)^2)^2}-\frac{k^2}{\sinh(kL_*)}.
$$
This follows from the earlier derivative inequality and the decrease of the first term with its real coordinate. Since $d=\cot\theta$, we get $d-d(S)\ge(1+2.53^2)d_2\tilde v^2/2>.078\tilde v^2$ for nonzero displacement. The negative d derivative of the signed packet deficit at fixed radius exceeds $1-2(1.003)(.25)(.2)/\sqrt{1+2.53^2}>.96$. This supplies the debit reduction $.074\tilde v^2$. In bounding the linear radial change one can first vary the radius at $d(S)$ and then change d at fixed r. The interval on the linear coefficient explains the smoothed absolute value term, since $.0023\sqrt{v^2+.002^2}\ge .0023|v|$. In the unit-radius estimate use $s-s_1\ge-\log c/k$, expanding $-\log c$ in $l^2$. To cover $S>s_0$ the extra allowance $.00038(5.34-s_0)+10^{-8}<.0000074$ includes the tilde errors, using the conservative sum of .5041, .0961 and $.074(2e+6\cdot10^{-9})$ times $6\cdot10^{-9}$. The deficit is negative at $s_0$ at unit radius. These facts give $z_p(d,r)_+\le z_b$.

The bracket in $z_b$ is negative for $|l|\ge.5$ already from the first two terms of the log sum. On $|l|\le.5$ its first and second derivatives in $\varphi$ cost at most .39 and 4.1. Use the corresponding derivatives of the full log divided by k, bounded by $1/(k\sqrt3)$ and $4/(3k)$ by termwise differentiation on this interval, and bound the second derivative of the smoothed absolute value with respect to v by 500 before multiplying by .0023. The first two derivatives of the entire v-dependent term with respect to v have bounds .102 and 1.7, including the quadratic. Indeed each term of the log series has nonnegative second derivative there, since $(2i-1)\cos^2\varphi-\sin^2\varphi\ge0$. The replay proves $z_b<.014$ with the first derivative bound. For each cell at $s'$, intersect the signed deficit interval obtained by the r derivative with $[0,.014]$. The divided formulas with the lip coefficients of Part II then prove all feasibility tests. More precisely, on each active rectangle the script adds $.04z$ to the divided upper bound, where z here denotes the actual nonnegative packet deficit. The maximum is below .11991. Therefore
$$
 L\le z^2(.11991-.04z)\le z_b^2(.11991-.04z_b).
$$
The polynomial is increasing on $[0,.014]$. Its first two derivatives there are nonnegative and bounded above by the derivatives of $.11991z^2$. Thus the bounds below on angular derivatives can use the latter polynomial in the product rule, even in a cell containing a switch.

For $c\ge.05$ the combined price subtracted after the bracket in (4) is at most $.19c$, using midpoint bounds and the first derivative estimates on every cell meeting this range. For $c<.05$ the packet is inactive and $|v|\le.315c$ gives at most $.55c$. The bracket itself lies between .946 and 1.022. Thus (4) strengthens (3) to
$$
 0\le\frac{AF}{2k}\le -\Re H_0(W)+\tfrac12\log(\rho A_0)-L(d,r)-\delta_c\tilde v^2 .
$$
Reflection gives the same result on the left with $z-i$ and $S=|\Re W|$.

##### Realizing the two prices

Put $E=(F(\varphi)+F(-\varphi))/2$, $O=(F(\varphi)-F(-\varphi))/(2\sqrt{1-A^2 c^2})$. Take the odd cosine coefficients $a_j$ of E and even sine coefficients $b_j$ of $-O$, in both cases on $[0,\pi/2]$ with factor $4/\pi$. Set
$$
 Z(u)=\frac{A}{2k}\left(\sum_{j\ {\rm odd}} a_j M^j+
                  i\coth(ku)\sum_{j\ {\rm even}} b_j M^j\right). \tag{5}
$$

The products at the edge centers have removable singularities. Extend E evenly across zero and oddly across $\pi/2$, and O oddly across both endpoints. Both vanish at $\pi/2$ and O vanishes at zero. These periodic functions have continuous piecewise Lipschitz traces and piecewise bounded second derivatives with finitely many subdivisions, by (4) and the positive part squared. Two integrations by parts give absolute convergence (derivative jumps are allowed). For completeness the Fourier coefficients recover these continuous traces since the arithmetic means of the partial sums convolve with the nonnegative kernels $(\sin(Nx/2)/\sin(x/2))^2/N$ of mean one, whose mass outside any neighborhood of zero tends to zero. The specified parity gives exactly the indicated modes. Consequently Z is holomorphic off the cuts with bounded traces and has zero real part on both edges. On the right $\coth(ku)=\sqrt{1-A^2c^2}$ at the lips, so $\Re Z=AF/(2k)$. On the left use reflection.

The first coefficient gives
$$
 R=A^2a_1/4=\frac{A^2}{\pi}\int_0^{\pi/2} c E\,d\varphi .
$$
Use 4096 midpoint cells on this half interval, of width $\Delta=\pi/8192$, evaluating both signs. The first half-step cosine follows by 13 halvings of $\pi/2$, the positive sine by square root. Complex multiplication advances one step and evaluates the modes. All cells use closed intervals.

Here are the quadrature error details. The first and second derivative bounds for $P(c)$ in the c variable are 4 and 60 from the absolute sums of the differentiated coefficients in powers of $c-1$, using $|c-1|\le1$. Thus as a function of the angle the bounds are 4 and 64. For the bracket in (4) these estimates give first and second derivative bounds .6 and 11, respectively, by the product rule with $|kh|<.048,\ |kh'|<.50,\ |kh''|<8.65$. Multiplication by $c^2$ leaves the second derivative below 30. For $c$ times the subtracted price the replay tests a bound 500 for the terms with the coefficient held fixed, using
$2d_1^2+2d_0d_2+4d_0d_1+d_0^2$ per square, with $d=(.014,.39,4.1)$ or $(.031,.315,5.5)$ for the function and its first two derivatives. The first and second derivative bounds for $Q_v$ are .005 and .031, so its additional product terms cost less than 2 using
$(2k/A)(.031 e^2+2(.005)(2e(.315)+e^2))$.
At switches the squared positive part is continuously differentiable with the same Lipschitz bound for the derivative. Thus the error in the integral for R is at most $550\Delta^2\pi/48$ before multiplication by $A^2/\pi$.

For $c\ge.05$, $|F-c|<.245c$, and for $c<.05$ use $.61c$. These imply $|a_j|,|b_j|<.27$ apart from $a_1$, by Cauchy–Schwarz between c and the trigonometric mode on the half interval (each squared norm is $\pi/4$), adding the small-interval excess by $\arcsin(.05)<.051$. The divisor in O exceeds .99999. For $b_2$ integrate $-O\sin(2\varphi)$ directly on the same cells. A first derivative bound 16 suffices. Indeed the first derivative of F is at most
$$
 1.022+.6+\frac{4k}{A}(.01757(.031)(.315)+.11991(.014)(.39))+.05<13.
$$
The denominator of O after taking the half-difference costs a factor below 1.00001 and its reciprocal derivative is below .000001. Differentiating the sine adds at most $2(1.022)/.99999$. The error after normalization is at most $32\Delta/2$.
Define
$$
 \mu_c=Ak d_1/2,\quad \omega_c=A^2k d_2/4,\quad
 h_c=A^3 b_2/8,\quad \nu_c=(R-h_c)/(1+\mu_c-\omega_c).
$$
These identities use $M=iAku/2+O(u^3)$, $\coth(ku)=1/(ku)+O(u)$. Thus $W'(0)=1+\mu_c-\omega_c,\ W'(-2i)=1-\mu_c-\omega_c$, and $Z'(0)=i(R-h_c)$. In the reflected coordinate the Z derivative is $i(R+h_c)$. The replay checks $.9<a_1<1,\ |b_2|<.02$ and gives
$$
 \nu_c>6.03868341\cdot10^{-8}>\tau=6.03868\cdot10^{-8}.
$$
For the rest of this proof set $b_c=A$ and use only (4)–(5) and the degree-63 displacement.

#### Two edge derivatives and a short cut

For the j and pole parameter $w_P$ in the chosen band in ROWS of replay.py (independent of the packet radius), let
$$
 \lambda=\sqrt{\tau},\quad b=\pi^2/48,\quad q^2=e^{j\tau},\quad
 \gamma=.50112+1.6(j-.99972),\qquad U(W(u))=Z(u)/\nu_c-\gamma S_{b_c}(u).
$$
Here $w_P=P/\tau$ is independent of $1-j$. In particular $j>1$ is permitted on a finite band, as justified in the Fourier estimates below. At the two edge centers $U(0)=U^*(0)=0$. Expansion of the formulas gives
$$
 U'(0)=i(1-\gamma A_+),\quad (U^*)'(0)=i(K_- -\gamma A_-),\quad
 A_\pm=b_c/(1\pm\mu_c-\omega_c),\quad K_-=(R+h_c)/((1-\mu_c-\omega_c)\nu_c)\in[.99984,1.00016].
$$
On the cuts $\Re S_{b_c}=1$. Since $\nu_c>\tau>0$ and $\Re Z=AF/(2k)\ge0$, we have $(\tau/\nu_c)\Re Z\le\Re Z$, preserving the full quadratic margin in the strengthened (3). The real part of U vanishes on both edges.

On $|\Re w|\le5,4$ and on $|w|\le1$, respectively, $|U|$ is below 1900, 760 and 3. For a unit disk about a point of the imaginary axis it is below 4. To check this use $z_s=\cosh(k(d+.006))$ for half-width d, replaced by $\sinh(1.006k)$ on the unit disk about zero. Put
$r_M=A z_s/(1+\sqrt{1-(A z_s)^2})$
and $r_C$ given by changing only the numerator to $A\cosh(k(d+.006))$.
These bound $|M|,|\coth(ku)M|$. Since $0<a_1<1$ use
$$
 \frac{A r_M}{2k\nu_c}\left(1+.27\frac{r_M^2+r_C}{1-r_M^2}\right)
 +\frac{.71 A z_s}{k\sqrt{1-(A z_s)^2}} .
$$
The second term follows from the absolute arcsine series. U is odd near zero and its cubic has modulus below .414. More explicitly, put $u_0=Ak/2,\ r_3=k^2/6+u_0^2$. The cubic of M is bounded by $u_0 r_3$, and that of W by $.0025u_0 r_3+.046[u_0^2(2r_3+k^2/3+u_0^2)/k+u_0^3]<.000002$. In the cubic of Z before division by $\nu_c$, only the first four powers of M contribute, giving the bound
$$
 \frac{A u_0}{2k}
 \left(a_1r_3+.27\left(u_0^2+\frac{u_0}k(2r_3+k^2/3+u_0^2)\right)\right).
$$
For $S_A$ use $Ak^2/6$. Composition with the inverse divides the cubic term by $(1+\mu_c-\omega_c)^3$ and the extra term from its linear part costs below $2(.000002)$. The code uses $\gamma<.71$. In the center formulas the argument A of the code function `central` denotes $A_+$.

Set
$$
 P=\tau w_P,\quad p=\sqrt P/2,\quad a=2+4p,\quad C_r=4pP/\tau,
 \quad \alpha=.00000041,\quad v=.9996\sqrt{j/b},\quad V=v\lambda,
$$
$$
 Q_r=U-iB_0w-\alpha w^2+C_r((a-iw)^{-1}-a^{-1}).
$$
Here the subscript r denotes the regular part. The pole gives an exact horizontal drop $P s^2/((4p)^2+s^2)$ on the lower edge in the scaled phase. This is used for the tail. The real parameter $B_0$ will be chosen by a scalar matching equation.
Write $\beta=1-B_0-\gamma A_+ +C_r/a^2,\ J_r=2B_0-4\alpha-2C_r/(a(a-2))$.
Define ${\cal A}=H_0-q^2z/k+\tau Q_r,\ \Phi(t)=({\cal A}(\lambda t)-{\cal A}(0))/\lambda^3$.
Under $t=v(\xi+\xi^{-1})$ write the Laurent series as $F_0+N(\xi)+N(1/\xi)$ with $N(\xi)=\sum_{l\ge1}F_l\xi^{-l}$.
Use the exterior inverse on the complement of the segment (the root with $|\xi|>1$), taking lower boundary values, with $\xi(0)=-i$, and put
$$
 D(\xi)=\frac{1-i\xi}{1+i\xi},\qquad C_*(z)=\sum_{j'=2}^{10}c_{j'}z^{j'},
$$
$$
 (c_2,\ldots,c_{10})=(.5204,-.1229,-.485,-.229,.0416,.0181,-.067,-.0426,-.0002),
$$
$$
 G(t)=N(-i)-N(\xi(t))+\lambda C_*(D(\xi(t))),\quad
 g(w)=\lambda G(w/\lambda),\qquad Q=Q_r+g.
$$
This redistributes the real error between the exterior and the replacement arc while keeping the value and first derivative unchanged at $-i$. We also use an amplitude
$$
 A_F(w)=\frac{(1-D(\xi)^2)^2}{1+.999D(\xi)^2},\qquad w=V(\xi+1/\xi).
$$
It equals 1 at zero. The rational correction and amplitude are regular in the closed lower half of the lift, where $|D|\le1,\ |C_*(D)|<1.6,\ |(C_*\circ D)'|<14,\ |A_F|\le4000$ by absolute coefficients and the formula for the modulus. The cancellation identity is
$$
 \Phi+G=F_0+N(-i)+N(1/\xi)+\lambda C_*(D(\xi)).
 \tag{6}
$$
It provides analytic continuation over the swept region, even where the original negative Laurent series is unusable. The positive part converges for $|\xi|\le1$ by analyticity on an annulus about the unit circle.

For clarity the precise coefficient checks are as follows. Put $b=\pi^2/48,\ U_0=(q^2-1)/\tau,\ \delta=\beta+U_0/2$.
Retain
$$
 i\delta t-ibt^3/6+\lambda[(bU_0-\alpha-C_r/a^3)t^2-b^2t^4/2].
$$
These Taylor coefficients follow from $z/k=(1-iw/2)\tanh(\kappa w)/(\kappa w)$. The fifth and sixth coefficients of $H_0-z/k$ are $.32ib^2,13b^3/15$. On the unit disk the series majorants give $|z|<4,\ |kw/(2\tanh(\kappa w))|<1.6,\ |Q_r|<5$. For these bounds use $3\sinh(\kappa)/(2-\cosh\kappa)$ for z and $k\cosh(\kappa)/(2(k-\sinh\kappa))$ for the second function, by majorizing the nonconstant terms of the denominators. For $Q_r$ use the unit U bound and the pole distance. The Cauchy product for the derivative of $H_0-z/k$ bounds degree $l\ge7$ after integration by $40(l-6)$. Indeed $H_0'-z'/k=(kw/(2\tanh(\kappa w))-1)z'/k$. Cauchy bounds the coefficients of the first factor from degree two on by 1.6, with odd ones zero. A derivative coefficient of $z'$ at degree j costs at most $4(j+1)$. Division by l bounds each product by $6.4/k$, and even $(6.4/k)l\le40(l-6)$ for $l\ge7$. For $Y=2V$ the absolute Laurent error is bounded by
$$
 E(Y)=\lambda^{-3}\left(.32b^2Y^5+.008Y^6+\frac{40Y^7}{(1-Y)^2}
 +\tau Y^3\left(.6+(5+4U_0/k)Y/(1-Y)\right)\right).
$$
Here .6 bounds the perturbation cubic and deleting the explicit cubic and fifth terms gives the even bound $E_e$. Each substitution costs at most $(2V)^l$ in absolute sum. For positive modes alone at $|\xi|\le R'$ with $R'\ge1$ use $E(R'Y)/2$ by symmetry. In particular the outer remainder must be enlarged.

The retained negative series is $iM/\xi+F_2/\xi^2-iN_3/\xi^3+F_4/\xi^4$, where in the estimates only
$$
 N_3=bv^3/6,\quad M=\delta v-3N_3,\quad F_4=-\lambda b^2v^4/2,\quad
 F_2=4F_4+\lambda(bU_0-\alpha-C_r/a^3)v^2,\quad F_0^{(0)}=2F_2-2F_4.
$$
Write $D_L=-M-N_3-F_2+F_4$.
The matching equation $N'(-i)/(2vi)-\beta=0$ differs from
$(U_0/2-\beta)/2+(2F_2-4F_4)/(2v)$ by at most $2E_e/v$. Indeed odd powers above degree one have cancelling derivative at this point in each half of the series, and $Y\partial_Y$ costs less than eight on the majorant. Use the bracket below. Continuity gives $Q(0)=Q'(0)=0$.
Explicitly the bracket for $B_0$ is
$$
 1-\gamma A_+ +C_r/a^2-U_0/2-(2F_2-4F_4)/v\ \pm\ 5E_e/v .
$$
The retained equation has slope 1/2, giving strict signs. The replay encloses the entire bracket in $0<B_0<.5$ for every band. The absolute negative coefficient sum plus $1.6\lambda$ is below 1.76. The replay checks $-F_2-F_4+E(Y)<.002,\ D_L+E(Y)<0,\ v>2,\ U_0<1.125,\ V<.00058,\ E(Y)<8\cdot10^{-6}$ and $E_e<8\cdot10^{-8}$.

For the exterior with $\Im\xi\le0$ we need **$|G|<2.3$** despite the increased range of j. Let $\xi=r'e^{-i\theta}$, $0\le\theta\le\pi$, $t_1=\sin\theta/r'$, and write $N_o=iM/\xi-iN_3/\xi^3$. Its real part satisfies
$$
 \Re N_o=(-M+3N_3/(r')^2)t_1-4N_3 t_1^3\le -4N_3 t_1^3,
$$
since $M>3N_3$. Also
$$
 |N_o|^2=(M/r'-N_3/(r')^3)^2+4MN_3 t_1^2/(r')^2
 \le(M-N_3)^2+4MN_3t_1^2.
$$
Here the first difference is positive decreasing. Write $D_o=M+N_3$, so $N_o(-i)=-D_o$. In the squared modulus of the odd difference, the two variable terms are at most
$4MN_3 t_1^2-8N_3D_o t_1^3\le4N_3 M^3/(27D_o^2)$, by maximizing at $M/(3D_o)$. The replay checks $D_o<1.76,\ M-N_3<.9,\ M<1.34,\ N_3<.45$. Both evaluations together of the other modes cost below .004. Consequently
$$
 |G|\le\sqrt{1.76^2+.9^2+4(.45)(1.34)/27}+.004+1.6\lambda<2.01<2.3.
$$
On the continued disk $|t|\le3$ we have $|G|<8$ by $|1/\xi|<2$ and $E(2Y)$.
The replay includes the correction when testing the strict margins in both norm bounds. On the continued disk the chosen inverse stays in the lower half-plane since $|t|<2v$. The exterior bound is needed in the lower half-plane only. For derivative bounds on the full exterior circle, continue in $1/\xi$ with care. The point $\xi=i$, a pole of the rational correction, lies on $|\xi|=1$ and maps to $w=0$ on the slit $[-2V,2V]$. The circle $|w|=Y=2V$ meets that slit only at the branch points $\pm2V$. We take $|w|=2Y=4V$ so the whole circle is in the analytic exterior and the rational term has a uniform bound. Indeed $4V\le V(|\xi|+1/|\xi|)$ gives $|1/\xi|\le 2-\sqrt3$ on the exterior branch. Then $|D|\le(1+|1/\xi|)/(1-|1/\xi|)\le\sqrt3$. On this circle $G(t)-N(-i)-\lambda C_*(-1)=-N(\xi)+\lambda(C_*(D(\xi))-C_*(-1))$ has modulus below 3, since the Laurent sum costs at most 1.76 and $\lambda(1.6)(3^5+1)<.1$. Here $C_*(-1)$ denotes the coefficient polynomial evaluated at the **coordinate** $D=-1$, its value at infinity in the lift. The subtracted function continues analytically across infinity and vanishes there. Cauchy by exterior integration on that circle gives for $|w|>2Y$
$$
 |g^{(l)}(w)|\le 3l!\lambda(2Y)/(|w|-2Y)^{l+1},\qquad l=1,2.
$$
For the first derivative this is below .000002 at modulus at least two. The second derivative is bounded by .000013 at modulus at least one. For $|w^*|\ge1.96$ we have
$$
 |g'(w^*)|\le\frac{3\lambda(2Y)}{(1.96-2Y)^2}
 <\frac{6\lambda(2Y)}{(1.96-2Y)^3}<.00000056 .
$$
The second fraction also bounds $|g''(w^*)|$. The lift takes reflection $w\mapsto-\bar w$ to $\xi\mapsto-\bar\xi$. Hence $g(-\bar w)=\overline{g(w)}$ by the reflected Laurent coefficients and the real coefficients of $C_*$. The real part is even along each horizontal line, so $\partial_s\Re g^*(s-i(2-y))|_{s=0}=0$, and likewise with $y$ in place of $2-y$. Integrating the second derivative from zero gives the extra factor $|s|$ in the real first derivative estimate. This permits the stated $\alpha$.

On the opposite edge $w=-s-2i$ set $r_*=Y/(4-Y)$. Then $|1/\xi|\le V(1+|1/\xi|^2)/2\le r_*$, first using the coarser $|1/\xi|\le V$. Thus
$$
 \Re G\le O=D_L+1.6\lambda+E(Y)(1+r_*)/2+MV(1+r_*^2)/2+
 (-F_2+N_3r_*-F_4r_*^2)r_*^2 .
$$
By evenness of the real part on this line and exact division of the pole,
$$
 Q^*(0)=-J,\quad J_r-\lambda O\le J<2,\qquad
 (Q^*)'(0)=-iK,\quad
 K\tau=p+\tau(4\alpha-1-B_0+\gamma A_+ +[-.000165,.000165])\in(.65p,p),
$$
$$
 \tau\Re Q^*(s)\le-J\tau-Ps^2/((4p)^2+s^2)-(\alpha-.00000028)\tau s^2 .
 \tag{7}
$$
The jet notation means inclusion in the stated interval. The error includes $1-K_-+\gamma(A_--A_+)$ and the derivative of g. Indeed $|1-K_-|<.00016,\ \gamma(A_--A_+)<.000001$ and $|g'(-2i)|<.000002$. The sign of the pole derivative is evaluated at the **lower** edge. In particular $0<J<2$ by $0<J_r-4\lambda<J_r+4\lambda<2$.

#### The new short contour

Replace the interval $[-2V,2V]$, the lower unit semicircle in the lift, by the two end arcs down to height $-\epsilon=-.000324$ and the chord joining them. Throughout the swept region $\xi=x-iy,\ \epsilon\le y\le\rho'=|\xi|\le1$, so $|w|\le V(1+1/\epsilon)<1.81$, $\Im w=Vy((\rho')^{-2}-1)$. For $\rho'\le.15$ the check $\epsilon(1-.15^2)>V(1+.15^2)^2/2$ gives $\Im w\ge |w|^2/2$. There $\Re(z/k)\ge1$. To see this use the expansion
$$
 z/k=(1-u/2)\sum_{l\ge0}\frac{8}{\pi^2(2l+1)^2}\frac{1}{1-u^2/(4(2l+1)^2)},\qquad u=iw.
$$
For a direct derivation integrate $\tan(\pi z/4)/(z^2-u^2)$ around the squares with sides at real and imaginary parts $\pm4N$. The tangent is bounded on these sides and the integral tends to zero. The residues at $\pm u$ sum to $\tan(\pi u/4)/u$, while the pair at $\pm 2(2l+1)$ gives $-8/(\pi(4(2l+1)^2-u^2))$. Divide by $\pi/4$ and take removable limits. The coefficients sum to one at zero. With $Y_0=-\Re u,\ d_0=|u|^2,\ a=4(2l+1)^2$, the numerator of the real part of the individual fraction including $1-u/2$, minus one over the common squared modulus, is
$$
 Y_0/2+(2Y_0^2-d_0-Y_0d_0/2)/a-d_0^2/a^2 .
$$
This increases for $Y_0\ge d_0/2$ and is nonnegative at $d_0/2$ since $a\ge4$.

For $.15\le\rho'\le1$ we have $|w|<r=.00396$. Positive series majorization of $\tanh(\kappa w)/(\kappa w)-1$ gives
$$
 |z/k-(1-iw/2)|\le H |w|^2,\qquad H=.2061
 \ \ge\ \frac{(\cosh u_0-\sinh(u_0)/u_0)(1+r/2)}{r^2(2-\cosh u_0)},\qquad u_0=\kappa r .
$$
This proves $\Re z>0$ on the rest of the swept region. The composition in (6), including the differential, is holomorphic on that region. For example for any further dilation $e^h,\ h\ge0$, split the physical Gaussian into the frozen exponent at squared radius $r_0^2$ and dilation q, and the Gaussian with exponent $-\pi q^2 z(e^{2h}|x|^2-r_0^2)$. Compact positivity gives local domination.

Set $Y_q=q^2\Re(z/k)$. For $Y_q\ge1$ use the Gaussian bound at precision k and the gap $\pi k r_0^2=m$. Otherwise use the actual real precision. After multiplying by $q^n$, the exponent per m, besides $M_n e^{-nh}|A_F|$, is at most
$$
 1+j\tau-q^2+\lambda^3\Re(\Phi+G)+{\bf1}_{Y_q<1}(Y_q-1-\log Y_q).
 \tag{8}
$$
For the frozen case $e^{-mY_q(e^{2h}-1)}\le e^{-nh}$.

##### Local rates in the lift

Use $J_g=2000$ equal cells $[l,h']$ of $[0,1]$ with midpoint t, numbered from zero. Write $C(\xi)=C_*(D(\xi))$ for the full rational correction, including the change by D. On the lower half-plane $|C'|\le14,\ |C''|\le108$ by $2\sum i|c_i|$ and $4\sum i^2|c_i|$, since $|D'|\le2,\ |D''|\le4$. On the real axis
$C'(t)= -2i\sum j' c_{j'}D(t)^{j'}/(1+t^2)$.
For $C^r(t)=\Re C(1/t)$, extended at zero, the real series uses the same real powers with factors $(-1)^{j'}$, by $D(1/t)=-\overline{D(t)}$. Its second derivative has the same bound.

On the wings the cell contains $1/|\xi|$. Put $\delta_g=1/(2J_g)$ and
$$
 T_r=C^r(t)+|(C^r)'(t)|\delta_g+54\delta_g^2,\qquad
 L_e=-D_L-E(Y)-E_e+F_2(h')^2+F_4(h')^4-\lambda T_r .
$$
The odd modes are purely imaginary on the real axis, so $\Re G\le-L_e$. The evaluation at $-i$ and the exterior series together cost at most $E(Y)$ by the half-sum bounds. The additional $E_e$ is a harmless cushion. The wing estimate uses G alone after the Gaussian cancellation, whereas the chord uses the continued sum $\Phi+G$, which retains the constant $F_0^{(0)}$.

On the chord the cell contains $\rho'=|\xi|$, writing $\xi=x-iy$ on the right. Use $y=\epsilon$, adjoining the circular ends to the last cell with $0\le y\le\epsilon$. Take $u_2=l^2-\epsilon^2\le x^2$. For $i=0$, $u_2<0$ and $\rho'-x\le d_i=\epsilon$. For $i\ge1$, $u_2>0$ and $\rho'-x\le d_i=\epsilon^2/(l+\sqrt{u_2})$. Complex Taylor expansion therefore gives
$$
 \Re C(\xi)\le T_c(y)=\Re C(t)+|\Re C'(t)|(\delta_g+d_i)+
 y\Im C'(t)+54((\delta_g+d_i)^2+\epsilon^2).
$$
The real odd part of the retained positive modes is $(M-3N_3x^2)y+N_3y^3$, and the even part is at most
$F_2u_2+F_4u_2^2-(F_2+6F_4)\epsilon^2$, since the polynomial is decreasing down to $-\epsilon^2$. For $l\ge.15$ use
$$
 Y_b=q^2[1+Vy((h')^{-2}-1)/2-H V^2(2+(h')^2+(h')^{-2})]>.99999.
$$
Indeed the coefficient of the inverse square is positive on the chord since $V\epsilon/2>HV^2$. On the circular ends substitute $\rho'=1$ directly. This is a lower bound on $Y_q$. Use the debit $D_q=(1-Y_b)_+^2/(2\cdot.99999\lambda^3)$ from the logarithmic series, setting it to zero when $l<.15$ by the inner region proof. The split uses integer comparison. Take
$$
 H_c=\max_y\{(M-3N_3u_2)y+F_2u_2+F_4u_2^2+\lambda T_c(y)+D_q\},
\quad
 L_c=-D_L-F_0^{(0)}-H_c-N_3\epsilon^3+(F_2+6F_4)\epsilon^2-E(Y)-E_e+j^2\lambda/2 .
$$
Only the last cell uses two values of y, namely zero and $\epsilon$, by convexity there. This uses $1+j\tau-e^{j\tau}\le-j^2\tau^2/2$. The rate per dimension on each cell is the lower interval endpoint of $\lambda^3 L_e/2$ or $\lambda^3 L_c/2$, denoted $r_i$ with a combined index. Write $R_u=\min_i r_i$.

##### Weighted lengths

The amplitude in the D coordinate satisfies
$$
 |A_F\,dw|=4V\left|\frac{1+D^2}{1+.999D^2}\right|\,|dD|
 \le \frac{8V}{1.999}|dD|.
$$
This follows from $w=4iVD/(1-D^2)$ and the maximum on the unit circle, or by squaring. For the two wings together, $|dD|$ in one cell integrates to at most $w_i=4/(J_g(1+l^2))$ by changing to inverse radius. For the two half chords together use
$$
 w_i=4\frac{\sqrt{(h')^2-\epsilon^2}-\sqrt{(l^2-\epsilon^2)_+}}{1+l^2}.
$$
Indeed $|D'|=2/(1+(\rho')^2+2y)$. On the end arcs $\rho'=1$, so $|D'|\le1$ and their combined contribution is at most $2\arcsin\epsilon\le\pi\epsilon$. Add $2\pi\epsilon$ (covering the actual arc bound $\pi\epsilon$) to the last chord weight. In the equivalent original coordinate the exact modulus of the change from $1-x^2$ to $1-(x-i\epsilon)^2$ is $\epsilon\sqrt{4x^2+\epsilon^2}<2\epsilon$ since $x^2\le1-\epsilon^2$. The D coordinate avoids a separate absolute error for that numerator.

Let $g_i$ be zero if $r_i=R_u$, and otherwise the largest power of two at most $r_i-R_u$. Both rates are on the same dyadic grid. The replay groups equal gains, retaining the bound
$$
 \mathcal L(n)=\frac{8}{1.999}\sum_i w_i e^{-ng_i}\le\mathcal L(0)<25.17 .
 \tag{9}
$$
In particular both the least rate and the improvement away from its cells enter the comparison.

#### The physical estimate

Define the real radial Schwartz function
$$
 F(x)=\int_{\mathbb R-2i} A_F(w)e^{m(H_0(w)+\tau Q(w))}G_{z(w)}(x)\,dw.
$$
Reflection gives reality. On the lower edge the reciprocal of $\Re z$ grows at most linearly, and (7) absorbs all polynomial seminorms. Use the rates
$$
 R_a=\tau(J_r-j-\lambda O)/2,\quad
 R_s=\tau(B_0+\gamma-j-3.1\lambda-2\alpha)/2.
$$
For the atom integrate on the lower edge. Since $\Re H_0=-\log(1+s^2/4)/2$, the cost besides the amplitude is at most $2\pi e^{-nR_a}$ for $m\ge2$.

For $\mu$ move to the upper edge and all lips in the parameter strip with differential $W'(u)du$, then use the lifted replacement. In the open strip all compositions are holomorphic, and on compact sets Gaussian bounds justify the integrals. Finite tips have bounded traces with at most inverse square root singularities in the differential. At remote ends W differs from the identity by a bounded amount, the two series in (5) are bounded by absolute convergence, the arcsine grows at most linearly, and $W'$ is bounded by the explicit formula. The term $-\alpha\tau w^2$ makes remote joins vanish. Return to physical w on each edge.

For the packet transfer with $q^2e^{2h}\ge1$, write $W=\pm S-i(1+\tilde v)$, $S=|\Re W|$. Keep the signed term
$\Re(-iB_0W)=-B_0-B_0\tilde v$, since $\tilde v$ can be negative. The strengthened (3) from (4) and $(\tau/\nu_c)\Re Z\le\Re Z$ give
$$
 \Re H_0(W)-\tfrac12\log(\rho A_0)+L(d,r)+(\tau/\nu_c)\Re Z
 \le -\delta_c\tilde v^2 .
$$
As a regression check on the original comparison, the derivative of $.01757-c_{\rm act}(S)$ on each branch is $1.001 b^2 S/(4(.998)^2(1+S^2)^2)>0$. At $5.4$ the change from $b=1.984$ to $2.001$ lowers this margin. The replay checks
$$
 c_{\rm act}(S_{\min})<.017530245,\qquad
 c_{\rm act}(5.4)<c_{\rm act}(5.4^+)<.016928073 .
$$
The rounded coordinate $5.255$ alone would give only $3.886695\ldots\cdot10^{-5}$. For the variable coefficient actually used here, the independent 1024-cell check and the exterior ray above give $\delta_c>6.3\cdot10^{-5}>3.89\cdot10^{-5}$ on all four lips. For every real $\tilde v$, completing the square with $0<B_0<.5$ gives
$$
 \frac{\delta_c}{\tau}\tilde v^2+B_0\tilde v
 \ge -\frac{B_0^2\tau}{4\delta_c}
 \ge -\frac{.25\tau}{4(3.89\cdot10^{-5})}
 >-.40\lambda>-.8\lambda .
$$
Also $\Re g(W)\le\lambda |G|<2.3\lambda$ on this exterior branch. The pole term has nonpositive real part since $\Re(1/(a-iW))\le1/(2S)<1/a$. Using $(1+\tilde v)^2<2$, $\Re S_{b_c}=1$ and $q^n=e^{mj\tau}$, the exponent per m besides the factor $2+M_n$ is strictly below
$$
 \tau\big[j-\gamma-B_0+2\alpha+(2.3+.8)\lambda\big]-\alpha\tau S^2
 =-2R_s-\alpha\tau S^2 .
$$

Along each parameter ray M traces a quarter circle. The displacement has total variation at most $.315\pi/2+.046A^2$ by the mode sums and the variation $1-\sqrt{1-A^2}$ of the coth factor in modulus. For $n\ge4.95\cdot10^{12}$ we have $m\alpha\tau>.059$ and $|S|\ge|s|-.046>0$. The weighted length of one ray before the amplitude is therefore at most $\sqrt{\pi/.059}+.315\pi/2+.046A^2<8$. The conjugate packet uses $z-i$ on both left lips.

On the upper real wings the Gaussian bound cancels $\Re H_0$, retaining $e^{-nh}$. On the central path use (8). The lower-edge amplitude is bounded by $3(1.35\cdot10^{-6})$ by the modulus calculation in the Fourier estimates below. Combining four lips with amplitude at most 4000, the lower atom and (9), uniformly in $h\ge0$ we obtain
$$
 |q^n\!\int F(qe^h x)\,dT(x)|
 \le .000026 e^{-nR_a}+128000(2+M_n)e^{-nR_s}
       +\mathcal L(n) V M_n e^{-nR_u-nh}. \tag{10}
$$

#### A bound for the price in (4) at any degree

Here is a separate restriction on improving the infinite band by varying the two lips. Keep the price (4), with the displayed formulas for $Q_v,z_b,P$, and take **any finite degree** in the displacement. Allow its starting parameter $s_1=s$ anywhere in $[5.25,5.34]$, replacing A by $A_s=x(s)$. Require
$$
 0<\tau\le\nu_c,\quad 0\le z_b\le.014,\quad \sum|d_j|\le.046,\quad |h|\le.030,\quad |v|\le.031,\quad |b_2|\le.02 .
$$
In (4), $v$ is the signed lip displacement. For the rate bound, keep the short contour estimates, including the last wing cell, $b=\pi^2/48,\ V/\lambda>2,\ 0<j\le U_0<1.125,\ \gamma\ge0,\ M+N_3<1.76,\ M>3N_3>0,\ F_2,F_4<0,\ -F_2-F_4<.002$, and the unbounded-band condition $R_a\ge\eta>0$. In this class the rate is **less than $1.09631\cdot10^{-11}$**. If also $\gamma\ge.5$, as in the actual data, it is **less than $1.09594\cdot10^{-11}$**. We bound the result obtainable by these tests whenever they apply. No assertion of sharpness or of a universal upper bound is made.

##### Eliminating the coefficients of the displacement

Write $\mathcal I f=(2/\pi)\int_{-\pi/2}^{\pi/2} f(\varphi)d\varphi$. Thus $a_1=\mathcal I(cF)$. Let $H_j,V_j$ be the functions multiplying $d_j$ in h and v. Each family separately is orthonormal for this integral, and $\mathcal I h=0$. Also
$$
 \mathcal I(c^2 h^2)-\mathcal I(c^2 v^2)=-d_1^2/2 .
$$
Indeed take the real part of $(h-iv)^2$. The odd modes in $h-iv$ are $-i d_j e^{ij\varphi}$, the even ones $d_j e^{ij\varphi}$. Mixed products give odd functions in the real part. Of the remaining cosines only the mode of frequency two contributes against $c^2$. This step handles arbitrarily high modes in the positive quadratic term in (4).

Use local notation
$$
 f_s=2k/A_s,\quad a=.50398,\quad b'=.09275,\quad p'=.11935,\quad g=.00577,\quad
 Z_s=a\left(s_0-s-\sum_{i=1}^8\frac{l^{2i}}{2ik}\right)+.0000074.
$$
The coefficient of the packet square is at least $.11991-.04(.014)=.11935$ by hypothesis. We have $P(c)\ge c+.243c(1-c)$, since the sum of the absolute coefficients of $(1-c)^j$ for $j\ge2$ is at most .243 and $(1-c)^j\le(1-c)^2$. Also $1.004-1.757kh\ge m_*:=1.004-1.757k(.030)>0$, and $.48k^2<.0002 f_s$ even at 5.25. The preceding quadratic identity pays the positive quadratic in h by reducing the coefficient of $v^2$. Specifically
$$
 Q_v-.0002 c\ \ge\ q(c)=.01721715-.00316(1-c)-.0002c>0 .
$$
Also $z_b\ge Z_s-a h-b'v$, since $.0023>.074(.031)$. Consequently
$$
 a_1\le 1-\frac{8g}{3\pi}-S_*+\mathcal I\left[
 Lh-f_s c(q(c)v^2+p'z_b^2)\right],\qquad
 L=-kc^2(1-1.757g c).
$$
The saving is
$$
 S_*=.0000002+g\left(.004\frac8{3\pi}+.243m_*\left(\frac8{3\pi}-\frac34\right)\right).
$$
This uses $\mathcal I c^2=1,\ \mathcal I c^3=8/(3\pi),\ \mathcal I c^4=3/4$.

##### A uniform upper bound by a trigonometric polynomial

Take $s_*=5.26814,\ f_*=f_{s_*}$, $r=A_s/A_{s_*}$. For a nonnegative choice t depending only on the angle use
$z_b^2\ge 2rt(Z_s-a h-b'v)-r^2t^2$.
For the following 32 signed integers divided by a million, denote the entries by $y_j$.
~~~
-4602 1994108 -11746 2203327 -13747 1440227 -10079 690955
-2906 124186 4182 -177667 8094 -233961 7739 -137314
4329 -2054 415 85738 -1691 94925 -1153 45698
1150 -16437 3403 -51826 4090 -46627 2885 -14002
~~~
Put $P_h=.712508+\sum y_jH_j,\ P_v=\sum y_jV_j$. By orthogonality $\mathcal I(P_h h)=\mathcal I(P_v v)$ for every displacement in the stated class. Define
$$
 L_h=|L-P_h+2f_*p'a c t|,\qquad L_v=|P_v+2f_*p'b' c t|.
$$
For a cell of angular half-step $\epsilon_\varphi$ with midpoint $\varphi_0$, let $E_*=\epsilon_\varphi^2\sum j^2|y_j|/2$.
Define the following larger functions, using the actual value for each explicit c.
$$
 \begin{aligned}
 \overline L_h&=|L(\varphi_0)-P_h(\varphi_0)+2f_*p'a c t|+(4+|P_h'(\varphi_0)|)\epsilon_\varphi+E_*,\\
 \overline L_v&=|P_v(\varphi_0)+2f_*p'b' c t|+|P_v'(\varphi_0)|\epsilon_\varphi+E_* .
 \end{aligned}
$$
Here $L(\varphi_0)$ uses the midpoint cosine. The derivative bounds below show that these dominate $L_h,L_v$ everywhere on the cell. On each cell choose either $(C_0,C_1)=(.031\overline L_v,0)$ or, if c stays positive, $(0,\overline L_v^2/(4 f_*c q(c)))$. The first uses $|v|\le.031$, the second completes the square. Both give
$$
 L_v|v|-f_s c q(c)v^2\le C_0+r C_1.
$$
This leaves no unknown shape in the bound
$$
 a_1\le B_*+(r-1)B_r+(s-s_*)B_s ,
$$
$$
 \begin{aligned}
 B_*&=1-\frac{8g}{3\pi}-S_*+\mathcal I[f_* p' c(t^2-2t Z_{s_*})+.030\overline L_h+C_0+C_1],\\
 B_r&=\mathcal I[f_*p' c t^2+C_1],\qquad
 B_s=\mathcal I[2f_*p'a c t].
 \end{aligned}
$$

For the numerical check reuse the 4,096 cells on each half. On a cell with midpoint $|l|<.49$ take t equal to the upper endpoint of the midpoint interval for $z_b$ of the **specific** degree-63 profile at $s_*$. Take zero elsewhere. These numbers merely specify nonnegative constants in the square inequality. They need no approximation property for the unknown coefficients. Extend c by the angular half-step on each side. Bound the change in $Z_{s_*}$ where t is positive by .19 times the half-step, since $|l|<.5$ there and $a/(k\sqrt3)<.19$. The derivative of L costs at most 4. For each trial polynomial evaluate the first derivative at the midpoint by the trigonometric recurrence and bound its change in the linear approximation by $E_*$, using the second derivative bound $\sum j^2|y_j|$. For the midpoint derivatives on the negative half take absolute values after differentiation in the unsigned angle. Use the smaller upper endpoint for $C_0+C_1$ where both choices are available, retaining that same choice in $B_r$. In particular $B_r$ is defined using the inflated functions throughout, so its lower endpoint is valid when $r-1<0$. Each cell contributes its interval times $1/4096$. This gives
$$
 B_*<.93305,\quad .05802<B_r<.05806,\quad 2.976<B_s<2.979 .
$$
Use the unrounded enclosures on 9000 equal cells in s. The derivative formulas at the edge and the coefficient bounds give
$$
 \tau\le\nu_c\le
 \frac{A_s^2\big(B_*+(r-1)B_r+(s-s_*)B_s\big)/4+.02 A_s^3/8}
 {1-.046 k(A_s/2+A_s^2/4)}
 <6.057\cdot10^{-8}.
$$

##### Passing the bound to the unbounded band

Return to the short-cut notation, with $v=V/\lambda$ and $b=\pi^2/48$. In the specified comparisons we have $O\ge D_L>-1.762$ by $M+N_3<1.76,\ F_2,F_4<0,\ -F_2-F_4<.002$ and the nonnegative terms added to $D_L$ in O. The unbounded band must pass $R_a\ge\eta>0$ (strictly verified for our data). Use $g_0=0$ in general, or $g_0=.5$ when $\gamma\ge.5$. The coefficient bounds and $A_s<.00054$ imply
$$
 A_+\ge A_{\min}=\frac{x(5.34)}{1+.046k(.00054/2+.00054^2/4)}.
$$
From $R_a>0$ and $0<j\le U_0<1.125$,
$$
 \delta=\beta+U_0/2 < 1+.881\lambda+10^{-7}-g_0 A_{\min}=d_{\max}.
$$
To see the substitution, expand $\beta+J_r/2=1-\gamma A_+-2\alpha+C_r/a^2-C_r/(a(a-2))\le1-g_0A_{\min}$. Then $\delta=(\beta+J_r/2)+(j-J_r)/2+(U_0-j)/2$ and $(j-J_r)/2<-\lambda O/2<.881\lambda$. Use $C_r/a^2\le C_r/(a(a-2))$ and $(U_0-j)/2\le(1.125)^2\tau e^{1.125\tau}/4<10^{-7}$.
There is an additional saving in the last wing cell, whose upper endpoint is 1. Specifically
$$
 F_2\le\lambda b v^2(U_0-2b v^2)<-.42\lambda
$$
by $4b(8b-1.125)>.42$. Indeed $v>2$ gives $v^2(2bv^2-U_0)>4(8b-1.125)$ and $\alpha+C_r/a^3>0$. Its cell test therefore gives
$$
 \frac{2R_u}{\lambda^3}\le -D_L+F_2+F_4+1.6\lambda
 =M+N_3+2F_2+1.6\lambda
 \le\delta v-bv^3/3+.76\lambda .
$$
Here the correction of modulus at most 1.6 is evaluated on the real lift and the use of an upper estimate on the cell can only reduce the certified rate. The identity $M+N_3=\delta v-bv^3/3$ and $1.6-2(.42)=.76$ give the last line. After replacing $\delta$ by $d_{\max}$ the cubic has derivative $d_{\max}-bv^2$. Its maximum on $v\ge0$ occurs at $v=\sqrt{d_{\max}/b}$, giving
$$
 R_u\le\frac{\lambda^3}{2}\left(\frac{2d_{\max}^{3/2}}{3\sqrt b}
 +.76\lambda\right)
 <\begin{cases}
 1.09631\cdot10^{-11}&g_0=0,\\
 1.09594\cdot10^{-11}&g_0=.5 .
 \end{cases}
$$
These computations substitute the unrounded upper bound on $\tau$ for $0<\tau\le\nu_c$. The comparison on that band requires $R_u\ge\eta$. They apply to all the stated degrees and do not use the finite-band Mellin gain.

### D3. Part V. Uniform horizontal bounds

Use the same p, P, K and Q as in Part IV, in particular $P=4p^2,\ 10^{-7}<p<.000012$. With $X=|\xi|^2/r_0^2$, Gaussian transformation followed by $w\mapsto-w-2i$ gives
$$
 \widehat F(\xi)=\int_{\mathbb R}A_F^*(s)e^{m\phi_X(s)}ds,\qquad
 \phi_X(w)=H_0(w)-Xz(w)/k+\tau Q^*(w),\qquad
 \psi_X(y)=\phi_X(-iy).
$$
Indeed $H_0^*=H_0-\log z$ cancels the Fourier factor. No crossing of a cut is needed. Write $X_0=1+2K\tau<1.000024$. In this section $0\le X\le X_0,\ 0\le y\le2,\ w=s-iy$. Let $D(s,y)=\psi_X(y)-\Re\phi_X(w)$ be the horizontal drop, $c=\psi_X''(y)/2$, $d=4p+y$, $c_p=16p^3/d^3$. The pole contributes exactly $c_p s^2/(1+(s/d)^2)$ to D.

##### Elementary series checks

First take just $H_0-Xz/k$, with drop $D_b$, and write $h=\partial_sD_b$. To specify the numerical estimates reproducibly, in variable $u=iw$ put
$$
 I(u)=ku/\sin(ku),\qquad T(u)=\tan(ku/2)/(ku/2).
$$
On the top half use
$$
 H_0'\text{ (in u)}=((1-u/2)I(u)-1)/u,\quad z/k=(1-u/2)T(u).
$$
On the bottom half take $u=2-iw$. Reflection gives instead
$$
 H_0'\text{ (in u)}=-I(u)/2+1/(2-u),\quad z/k=1/(k^2(1-u/2)T(u)).
$$
For both expansions form coefficients $f_j$ of the base phase to degree 80 by ordinary series division and integration. The constant can be omitted. For $j\ge1$, $|f_j|\le100/(1.5)^j$. Indeed on radius 1.5 use $|\sin(x+it)|^2=\sin^2 x+\sinh^2 t\ge\sin^2\sqrt{x^2+t^2}$ (differentiate in $x^2$ at fixed radius), and the analogous cosine inequality. Thus the sine denominators at frequencies k and k/2 have modulus above .7 and .9, the cosine at k/2 above .38, numerators at k/2 below 6 and $|1-u/2|\ge1/4$. For example $|I|<5/.7$, $|(1-u/2)T|<1.75\cdot6/(.38\cdot1.17)$, and the reciprocal expression is below $4\cdot1.18\cdot6/(.9 k^2)$. Use Cauchy on the derivative of H and divide by j. Beyond degree 80 the absolute third Taylor coefficient sum at radius 1.01 is below $10^{-6}$ by the geometric ratio $(1.01/1.5)82/79$, also sufficient for the second. At radius .11 even the fourth derivative tail is below $10^{-60}$ by the same geometric comparison.

The replay tests 1 and both endpoints $X=0,1.000024$ and interpolates by affinity. For $.04\le y\le2$, on cells of width .01 in the corresponding real u coordinate the base half curvature $\sum_{j\ge2}\binom j2 f_j u^{j-2}$ lies between .0038 and .202. The absolute cubic remainder coefficient through $|s|=.001$ is below 1.001, by $\sum_{j\ge3}\binom j3 |f_j|(u+.001)^{j-3}$ (the logged maximum is below .993 before the tail, so one suffices). For $y\le.04$ the analogous third and fourth sums are below .081. In this region the base half curvature is below .3, also by the quadratic at zero and the third sum.

For $0\le s\le.1,y\le.04$ the base derivative satisfies
$$
 h/s\ge .18y+.08s^2-.824p. \tag{2}
$$
For the coefficient test at the upper X endpoint, the terms through degree four are $2f_2+6f_3 y+f_4(12y^2-4s^2)$. Odd degrees from five cost at most $.0102y$, by taking two s derivatives and one y derivative on radius .11 and using vanishing at y zero. Even degrees from six cost at most $.0029(y^2+s^2)$ by two s derivatives. The tested coefficients leave the claimed y and square terms. At X zero the result before the constant debit is bounded below by .1. Interpolate **only the higher coefficients** on $[1,1.000024]$ using the same bounds at 1. For the quadratic term restrict to $1\le X\le X_0=1+2K\tau$. Only there do we need $2f_2=2b(1-X)\ge-4bp$. Below 1 interpolate the full estimate from 1 and zero.

##### The rest of the rectangle

The harmonic derivative h obeys
$$
 h\ge 1.6\Im(1/(w^2+16))-.00001s\qquad(s\ge0).
$$
On top, writing $u_s=\tanh(\kappa s)/(\kappa s)$, we have $(1/u_s-X)(-u_s')$ with $0\le-u_s'\le2bs$ by integrating $\operatorname{sech}^2$. On the bottom $A_b=\Re z=2s\coth(\kappa s)/(s^2+4)\le2/\pi$ by $x\coth x\le1+x^2/3$, which follows by comparing hyperbolic series. Also $A_b'\ge-2sA_b/(s^2+4)$ since $s\coth(\kappa s)$ increases. Thus h is at least $(1-8X/\pi^2)s/(s^2+4)>.18s/(s^2+4)$ for positive s. This covers the comparison term there. Both sides vanish at zero and on a distant right side $h=1/s+O(1/s^2)$ uniformly. Apply the minimum principle.

For $s\ge.1$ one even has $h\ge\Im(1/(w^2+16))$. The upper edge derivative is nonnegative there by $X_0 u_{.1}<1$. On the new left boundary use (2) up to $y=.04$, then the previous comparison, since
$$
 \Im(1/(w^2+16))=2sy/((s^2+(4+y)^2)(s^2+(4-y)^2)).
$$
The same minimum principle applies. Throughout $s\le4$ the denominator product is at most 1664.

Restore $\tau U^*$. Unit-radius Cauchy with the 1900 bound gives $|U'''|\le11400$. Its real part vanishes on top, so the cost is at most $5700\tau y s^2$, also incrementally by integrating the derivative estimate $11400\tau y s$. For $y\le.04$ the $\tau g^*$ cost is at most $.00000056\tau s^2/2$, absorbed by the quadratic term. For $.04\le y\le1$ it is at most $.000013\tau s^2/2<10^{-12}s^2$ for nonzero s. For $y\ge1$ it is at most $7\lambda^3$ since twice the exterior bound is $2(2.3)\lambda^3<7\lambda^3$, and for $|s|\le\lambda$ at most $4\lambda s^2$. Indeed circles of radius two in the scaled variable about such points have any upper portion inside the continued radius-three disk, and lower portions on the exterior branch. Cauchy with bound 8 suffices. These estimates give
$$
 \begin{array}{ll}
 D\ge s^2(.088y-.412p+.019s^2+c_p/(1+(s/d)^2)),&y\le.04,\ |s|\le.1,\\
 D>10^{-6},&y\le.04,\ .1\le|s|\le4,\\
 D>1.5\cdot10^{-11},&y\ge.04,\ .001\le|s|\le4 .
 \end{array} \tag{3}
$$
The small-y constant uses $2b+.00000028\tau/10^{-7}<.412$. The bound on the third line uses $.04\le y\le2$ and the restricted X range above. For the second line, $w=s-iy$ gives $w^*=-s-i(2-y)$, so $|w^*|\ge1.96$. With $Y=2V$, the exterior circle estimate gives
$$
 |g'(w^*)|\le\frac{3\lambda(2Y)}{(1.96-2Y)^2}
 <\frac{6\lambda(2Y)}{(1.96-2Y)^3}<.00000056 ,
 \qquad |g''(w^*)|\le\frac{6\lambda(2Y)}{(1.96-2Y)^3}.
$$
By evenness $\partial_s\Re g^*(s-i(2-y))|_{s=0}=0$ and $\partial_s\Re g^*(s-iy)|_{s=0}=0$. On the latter line integrate the second derivative bound from zero to get $|\partial_s\Re g^*(s-iy)|\le.00000056|s|$. Hence beyond .1 the derivative of the drop is bounded below by $(2/1664-11400\tau)ys-.00000056\tau s$, including the $\tau g^*$ derivative debit. The first term is nonnegative. The last costs at most $.00000028\tau\cdot16$, absorbed in the surplus at .1. For the third use $((1.6/1664-5700\tau)y-.00000501)s^2$, subtracting $7\lambda^3$ only for $y\ge1$. Reflection supplies negative s.

#### Quantified saddle and endpoint limits

The following estimates detail the small interval left by (3). All curvatures c are below one. In fact the base contributes at most .3, the pole at most .25, the g term at most $4\lambda$ or the smaller exterior debit, and the regular perturbation besides the pole and g costs less than .001 by unit Cauchy.

For $y\le.04$, let $c_-=c_p+.087y-.412p\le c$. The replay covers $[0,p/10]$ and successive cells with right endpoint 1.02 times their left endpoint through .04. It verifies
$$
 c_->6\cdot10^{-6},\quad c_p\le1.02c_-,\quad
 m c_-\min(d,.001)^2>60,\quad
 m c_-^3>49(.09+c_p/d)^2. \tag{4}
$$
On $|s|\le l=\min(d,.001)$, after the quadratic approximation the real error is at most
$(.09+c_p/(d^2+s^2))s^4$, and after the linear term the imaginary error is at most $(.09+c_p/d)|s|^3$. This follows from the base sums, real symmetry on the axis, exact division for the pole and Cauchy on radius .5 for the rest (even $1900\tau\cdot16/(1-.002)<.002$, with g on the exterior). Thus $D\ge.4cs^2$ there since $.09\cdot10^{-6}/c<.015$ and the pole costs at most $.51c$ per square.

Still assuming $y\le.04$, for $l\le |s|\le.1$ and $y\ge6p$ the regular part of the first line of (3) supplies at least $.019y s^2$. For $|s|\ge d$ the pole pays at least $c_pd^2/2$, and the regular part pays at least $(.087y-.412p)d^2\ge0$. Thus the full drop is at least $.5c_-d^2$, giving exponent above $\log(10^8\sqrt m)$ by the extra test on the minimum of $mc_-d^2$ over the same cells. For $.001\le|s|<d$, use $y\ge.001-4p$ to get drop above $1.5\cdot10^{-11}$. For $y<6p$ and $d\le |s|\le4d$, we have $d\le10p$. The pole pays at least $c_pd^2/2=8p^3/d\ge.8p^2$ versus a debit at most $16(.412)p d^2\le1600(.412)p^3$, leaving more than $.3p^2$ since $p<.000012$. Beyond $4d$, divide by $p^2$, use $y/p\in[L,H]$ for $[0,1],[1,3],[3,6]$, and complete the quadratic in $s^2/p$. The result is at least
$$
 \frac{256}{17(4+H)}-\frac{(.412-.088L)^2}{4(.019)}>.3.
$$
For $y\ge.04$ the axis half curvature is at least $.0038-4\lambda>.00278$ (the base cell check has over .00005 additional margin at the minimum, the regular U cost on the axis is below $4\tau$ by unit circles using the unit disk estimate for U centered on the imaginary axis). For $|s|\le l=\lambda/2$ the complex remainder is below $4|s|^3$. The base costs one, the g term at most $8/(2^3(1-1/4))$ by radius $2\lambda$, the pole at most $16p^3/.04^4$ by exact division, and the regular perturbation at most $1900\tau/(1-.001)$. Hence $D\ge.4cs^2$, $mc^3>256\cdot4^2$, and $mc l^2>100$. Through .001 the drop is at least $.001s^2$ by the base half curvature above .00385 after the regular perturbation (including the series tail), cubic cost at most .001 per square, the pole sign and the cost $7\lambda s^2$ or less for g. This last bound uses $7\lambda^3$ only when $|s|\ge\lambda$.

Now $\psi_X''>0$. The endpoint derivatives are $(X-X_0)/2$ and $2X/\pi^2$, from the two jets and the strip identities. Thus the minimum $y_X\in[0,2]$ is stationary and unique. Shift the section $[-4,4]$ down by $iy_X$. At $X=0$ take interior limits by bounded convergence, using the continued central branch and bounded traces at its tips. There are no long cuts in this rectangle. The joins have $\Re H_0\le-\log2+2\sqrt5 k/\sinh(4k)<-.66$, by vertical integration of $H_0'+1/w$. The perturbation has modulus below .001 by the 760 bound and $C_r/(a-2)=P/\tau<1$. The omitted tails have $\Re H_0\le\log(2/|s|)$ and nonpositive perturbation. Since $\psi_X(y_X)\ge\psi_{X_0}(0)=\log k-J\tau-X_0>-.55$, these discarded pieces cost at most $20e^{-.1m}$ relative to the stationary exponential before the amplitude bound, integrating the power tail.

##### The effect of the amplitude

Write $a_X=A_F(-i(2-y_X))$, $a_b=A_F(-2i)$. For $w=s-ih,\ 0\le h\le2$ on the exterior side write $\xi=\rho'e^{-i\theta},\ t=\rho'-1/\rho'\ge0$. Then $h/V=t\sin\theta$. Put $A_1=(1-D^2)^2$, where $D=(1-i\xi)/(1+i\xi)$ in this calculation. Directly
$$
 |A_1(w)|=\left(\frac4{\sqrt{4+t^2}+2\sin\theta}\right)^2,\quad
 A_1(-ih)=\left(\frac4{\sqrt{4+(h/V)^2}+2}\right)^2.
$$
Therefore $|A_1(s-ih)|\le4A_1(-ih)$. At $h=2$ even the factor one suffices, since $\sqrt{4+t^2}+2h/(Vt)$ increases from $t=h/V$ for $h/V\ge3$. On the axis $D\in[-1,0]$ with magnitude increasing in h. Thus $a_X\ge a_b>5\cdot10^{-7}$ and $a_b<1.35\cdot10^{-6}$, using $.00054<V<.00058$. Division by $1+.999D^2$ costs at most 2000 in relative bounds. The global bound is $|A_F|\le4000$, the relative bound 8000. At $h=2$ the denominator has modulus above .995 by the next calculation, so the lower-edge relative bound is 3.

The logarithmic derivative is
$$
 \frac{2D+.999D(1-D^2)/(1+.999D^2)}{V(\xi-\xi^{-1})}.
$$
For $h\ge1.96$ or $|s|\le .14V$, $|\Im D|\le .07$. Indeed $|\Im D|=2|\Re\xi|/|1+i\xi|^2$, so one uses $2/\rho'\le2V/h$ in the first case and $|\cos\theta|\le.07$ in the second. Thus the denominator of the rational term has modulus above .995. The other denominator has modulus $|\sqrt{w^2-4V^2}|$, at least $h$ or $\sqrt{3.98}V$ respectively. The derivative is bounded by 2.1 or $2.04/V$, including limits at the center.

Use $u=\sqrt{mc}\,s$ at the saddle. The local interval contains $|u|\le6$. There the log amplitude changes by at most $.275|u|/6$, using $c>6\cdot10^{-6}$ when $y_X\le.04$ and $c>.00278$ otherwise. In the latter case $6/\sqrt{mc}<.14V$. In particular the amplitude ratio has modulus below 1.32. Write $y=y_X$ and define
$$
 E=m(\phi_X(s-iy)-\psi_X(y))+u^2,\qquad
 \Delta\log A=\log\!\left(A_F^*(s-iy)/a_X\right)
$$
with the logarithm continued from zero at $s=0$.

For $y\le.04$, the pole has denominator $d+is$. After subtracting its Taylor polynomial through degree two, its contribution to $E$ is
$$
 \frac{m c_p s^4}{d^2+s^2}+i\frac{m c_p d s^3}{d^2+s^2}.
$$
Its real quartic term is nonnegative and helps the lower bound. Only the regular part can lower the real exponent. By (4), $c\ge c_-$ and $|s|\le.001$, so
$$
 \Re E\ge-.09m|s|^4\ge-.001\,|u|^3/7,\qquad
 |\Im E|\le m(.09+c_p/d)|s|^3\le |u|^3/7 .
$$
For $y\ge.04$ the full complex error satisfies
$|E|\le4|u|^3/\sqrt{mc^3}\le |u|^3/7$.

For this estimate let $b=.275|u|/6+|u|^3/7$, and use $a=.275|u|/6+.001|u|^3/7$ for $y\le.04$ and $a=b$ otherwise. Then $\Re(\Delta\log A+E)\ge-a$ and $|\Im(\Delta\log A+E)|\le b$. At $|u|=1$ both $a,b<.19$, and at $|u|=1.8$ we have $b<1<\pi/2$. These bounds increase with $|u|$, so throughout $|u|\le1.8$ the cosine estimate gives
$$
 \Re\!\left(e^{\Delta\log A+E}\right)\ge e^{-a}(1-b^2/2)>0 .
$$

Normalize the integral by $a_X e^{m\psi_X(y_X)}/\sqrt{mc}$. Write $L(t)=e^{-.4t^2}/(.4t)$ for the two-sided Gaussian tail bound. Keep positivity on $|u|\le1.8$ and integrate $1-u^2$ on $[-1,1]$. The remainder within the local interval costs at most $1.32 L(1.8)+8000L(6)$. All more distant pieces together cost below .001 in these units. Indeed (3), the $.3p^2$ bound (the replay checks $mp^2>188$ and the logarithmic comparison directly) and the $.5c_-d^2$ bound each give exponent exceeding $\log(10^8\sqrt m)$, as does $.001m(\lambda/2)^2$, which starts above 36. Use length at most $8\sqrt m$ and amplitude ratio at most 8000. For joins and omitted tails use $20e^{-.1m}$ before the amplitude and $.1m>\log(10^{16}\sqrt m)$. Consequently
$$
 \begin{split}
 &(4/3)e^{-.19}(1-.19^2/2)-1.32L(1.8)-8000L(6)-.01>.1,\\
 &\widehat F(r_0\sqrt X)\ge .1\,a_b m^{-1/2} e^{m\psi_X(y_X)}
 \qquad(0\le X\le X_0).
 \end{split}\tag{5}
$$
Here $c<1$ was used.

At zero $a_X=1,\ \psi_0(2)=0$. The base c is $1/8$ by the bottom formula. The full c lies in $(.12,.126)$ since the deviation is below $4\lambda+.00001<.001$ by the axis estimates, including $16p^3/(2+4p)^3$ for the pole. For $|u|\le5$ the cubic cost is below .009 and for $|u|\le3$ below .0017 by $4|u|^3/\sqrt{mc^3}$. On the central branch $|s|<.018V$, $\rho'=1$ and $|D|=|s|/(2V+\sqrt{4V^2-s^2})<.008$. Thus $|\log A_F|<.0002$ by the logarithmic series. Retain positivity through five and the Gaussian integral through three, bounding the two tails there by $e^{-9}/3$. This gives
$$
 \sqrt m\,\widehat F(0)\ge
 \frac{(\sqrt\pi-e^{-9}/3)e^{-.0019}(1-.0019^2/2)-1.32L(5)-8000L(6)-.001}{\sqrt{.126}}>4.97.
 \tag{6}
$$

#### The window and absolute tail

Let $g_0(x)=\log x-x+1$,
$U_F(X)=(2eX/\pi)^m\widehat F(r_0\sqrt X)$ and $L_0=g_0(X_0)-J\tau$.
For $X=X_0-h,\ .32p\le h\le.4p$, we have $X>1$. On $0\le y\le2p$, (4) gives $\psi_X''>.14$ since $c_p\ge16/216$. The initial slope is $-h/2$, so it becomes positive by $2p$ and minimizing the tangent quadratic gives $\psi_X(y_X)\ge\psi_X(0)-h^2/(8\cdot.14)$. Since $K\tau>.65p$ implies $1-1/X_0>1.29p$ and $g_0^{\prime\prime}(X)=-1/X^2\ge-1$ on this interval,
$$
 \log(2eX/\pi)+\psi_X(y_X)
 \ge L_0+1.29ph-h^2/2-h^2/(8\cdot.14)>L_0+.18p^2.
$$
Take $w_0=.18$ in general. On bands where the interval check gives $K\tau>.95p$, take $w_0=.36$. Indeed $1-1/X_0=2K\tau/(1+2K\tau)>1.89p$ there since $K\tau<p<.000012$, and
$$
 .32\cdot1.89-.4^2/2-.4^2/(8\cdot.14)>.36.
$$
In either case the window integral against $dX/\sqrt X$ is at least $.001a_b p e^{m(L_0+w_0p^2)}/\sqrt m$ by (5).

For $X\ge X_0$ the real line estimate, with amplitude at most $3a_b$, for $U_F$ uses exponent per m bounded by
$$
 g_0(Xu_s)-J\tau- P s^2/((4p)^2+s^2).
$$
For $|s|\le8p$, the tangent at $X_0$ bounds the excess of the first term over $g_0(X_0)$ by $(X_0-1)(1-u_s)\le2pb s^2$. The pole pays this with coefficient at least $1/20$. Beyond $8p$ its cost is at least $.8P>2p^2\ge-g_0(X_0)$. Thus this expression is at most $L_0$. For integrability use only $m-1$ copies of this estimate and retain the leftover negative quadratic $-m(\alpha-.00000028)\tau s^2$ from the lower edge. The last copy contributes at most $\exp(g_0(Xu_s))$ after dropping its pole and J. The X integral of this factor over the whole positive axis against $dX/\sqrt X$ equals $e\Gamma(3/2)/\sqrt{u_s}$. We have $1/u_s\le1+\kappa|s|$ by $e^{2x}\ge1+2x$, and $m(\alpha-.00000028)\tau>.015$. Integrate in s using $1/\sqrt{u_s}\le1+\kappa|s|$. Since $e^{-L_0}<2$ and $2e\Gamma(3/2)(\sqrt{\pi/.015}+\kappa/.015)<400$, this gives absolute tail below $1600a_b e^{mL_0}$. The replay checks
$$
 w_0 m p^2>\log(1600\sqrt m/(.001p)).
$$
It follows by $t=r_0\sqrt X$ that $\int_0^r t^n\widehat F(t)dt\ge0$ for every r. Below the end of the positive interval use (5) directly, and above it retain the full window.

#### Final comparison

Average $q^n\int F(qe^h x)dT(x)$ against $e^{-h}dh$ on the positive half-line. Fourier scaling gives the multiplier
$\int_0^1 u^n\widehat F(u\xi/q)du$ against $\Gamma$. It is nonnegative by the preceding integral and has value $\widehat F(0)/(n+1)$ at zero. With absolute values the multiplier is $O_{n,F,q}((1+|\xi|)^{-n-1})$ by Schwartz decay, integrable by the unit cube bound and the $O_n((1+l)^{n-1})$ cubes meeting a shell of radius l and width one. This justifies Fubini at each fixed n.

Use (1a), (6), $1/\rho\le c_n^n\Gamma(\{0\})$, and (10) of Part IV. The upper term retains the integral of $e^{-(n+1)h}$, cancelling the denominator at zero. Thus
$$
 \frac{W_n}{\Delta_{\rm LP,n}}\le
 \frac{.881\,V n}{4.97\sqrt2}\,\mathcal L(n)e^{-nR_u}
 +.000004 n^{3/2}e^{-nR_a-2.70m^{1/3}}
 +17000n^2 e^{-nR_s}. \tag{7}
$$
For the last two coefficients use $.000026$ and $128000(2+.881\sqrt n)<115000\sqrt n$, respectively, before multiplying by $(n+1)\sqrt m/4.97$. We have used $I_n/r_0^n\ge1$ in the slit term.

##### Closed bands of dimensions

For each parameter pair in the ordered list ROWS in replay.py the replay checks the supplied integer N by testing
$$
 (R_u-\eta)N>\log\frac{.881\, V N\mathcal L(N)}{.9999\cdot4.97\sqrt2},
 \qquad (R_s-\eta)N>\log(10^9 N^2).
$$
It also checks $(R_u-\eta)N>1,\ (R_s-\eta)N>2$. Therefore the inequalities persist for all larger n by the monotonicity of $\mathcal L$ and the derivatives of the log terms. These tests certify sufficient cutoffs. We make no minimality claim.

All bands have $n\ge4.95\cdot10^{12}$. Thus the atom term in (7) uses the coefficient $G=2.70$ of (1a). The first band runs to infinity. Each subsequent band runs to the previous N, denoted H, inclusive. On the first band $R_a\ge\eta$ suffices and the replay checks $R_a>\eta$, and on every band it checks
$$
 \mathcal M(n)=G(n/2)^{1/3}-(\eta-R_a)n-\tfrac32\log n>0
$$
at N and at H when finite. It checks $G^3 n/2>((\eta-R_a)n+\tfrac32\log n)^3$ by outward intervals, starting from the same exact rational `GAIN` used to form the Airy center $G+.20=2.9$. Cubing preserves the inequality even for negative right sides. On the infinite band $\mathcal M$ increases since $G(n/2)^{1/3}>9$. On a finite band the minimum is at an endpoint since
$n^2\mathcal M''(n)=3/2-(2/9)G(n/2)^{1/3}<0$.
Consequently even negative atom rates are permitted on suitable finite bands.

The three terms in (7) use at most $.9999+.000004+.000017<1$ of the target. For fixed parameters the local saddle comparisons and the window test improve with m, using decrease of $\log(Cm^b)/m$ once the logarithm exceeds b. The Newton error improves after division of its log by n.  The common lower restriction is $n\ge4.95\cdot10^{12}$, so (1a) applies. Each row of ROWS contains the target, $10^{11}j$, $10^9w_P$ and N in that order. The verifier checks strict decrease of N, nonincrease of targets, the shared endpoints including the junction with the unbounded band, and the telescoping sum of endpoint differences. Thus each target holds from its last N through every larger integer.

### D4. Part VI. Conditional transport

For the three sites X,Z,V alone use the energy $Q_3=|X-Z|^2+|V-(X+Z)/2|^2$.
We first prove
$$
 \int e^{-\pi Q_3}d\sigma^3\le C^mM^2N,\qquad C<1.194876. \tag{3}
$$
Fix V as origin. Write $q=.92551654,t=.07448346,b=.952465346476,s=1-q/4$ locally.
Remove weights $G_{q/2}(X)G_{q/2}(Z)$ into the measure. The kernel left is
$G_s(X-Z)G_t((X+Z)/2)$.
In Fourier coordinates with opposite signs on the two variables, divide by the geometric mean of the multipliers of $G_b$ at $\xi,\eta$. The result is
$$
 (b/(st))^m G_A(\xi-\eta)G_B(\xi+\eta),\qquad
 A=1/t-1/(4b),\quad B=(1/s-1/b)/4 .
$$
Both A and B are positive. Against the positive function $G_{2\sqrt{AB}}$ the integral operator multiplies this function by
$(b/(st(\sqrt A+\sqrt B)^2))^m$, by completing the square. This is its exact norm by the weighted Schur test (apply twice-product AM–GM with ratios of this function, then use the eigenfunction for equality). This controls every mode, including signed inputs. Integrating against the weighted measure is valid since its bounded transform times the square root of the multiplier is in $L^2$.
Restoring the weights and integrating in V now gives (1) at $f=q$, by Part II, since $b>h_{24}(q)$. Hence
$$
 C=\frac{b}{qst(\sqrt A+\sqrt B)^2}.
$$
The example with equal masses at two points with $G_1(X-Z)=1/4$ still gives $(1+1/4+2(1/4)^{5/4})/(1+1/4)^2>1$ for the isolated factor. One cannot simply set C equal to one.

For clarity take a joint law on a finite alphabet of sites in Euclidean space, with marginals $p_i$. Write $\mathrm{TC}=\sum_i H(p_i)-H(\text{joint})$ using Shannon entropy in nats. Put $C_{ij}=\min_\gamma\{D_{\rm KL}(\gamma\Vert p_i\otimes p_j)+\pi\mathbb E_\gamma|x-y|^2\}$ over couplings, $h_i=\min_j C_{ji}$, including self couplings. Write $C(p)$ for the self cost and $I$ for mutual information. These local letters are unrelated to the precision function or the numerical constant of (3).
 On the triple alone define $h'_i$ with the minimum over that triple. Then
$$
 \sum h'_i-\max h'_i-\mathrm{TC}_3-\pi\mathbb E Q_3\le m\log C.
$$
Indeed for rational laws take length k marginal type classes with mass $e^{k h'_i}$ uniform on each. For any fixed word of type $p_i$ and prescribed joint type $\gamma$, the number of completions is the product of the multinomial coefficients for positions with each fixed letter. Dividing by the class size for $p_j$ gives $\exp(-kD_{\rm KL}(\gamma\Vert p_i\otimes p_j)+O(\log k))$ by factorial bounds. There are at most polynomially many types. This gives row exponent at most $h'_j-C_{ij}\le0$, total mass exponent $\max h'_i$, and keeping the given triple type on the left of (3) gives exponent $\sum h'_i-\mathrm{TC}_3-\pi\mathbb E Q_3$. Polynomial factors vanish after logs divided by k along denominator multiples. Use continuity on finite alphabets. The objective of each coupling problem is continuous in entropy form. Subsequential limits are feasible, and any fixed coupling can be approximated by coupling each coordinate to its perturbed marginal with mismatch probability tending to zero. The sum minus maximum is coordinatewise nondecreasing, so restoring Y costs at most $h_Y$ in addition. Total correlation increases by $I(Y;X,Z,V)$.

Set $S=(X,Z),\ M_0=(X+Z)/2$. Conditional self coupling gives
$h_Y\le I(Y;S)+\mathbb E C(p_{Y|S})$, by adjoining S to one of the copies. At each conditioning value we use the following estimate
$$
 C(p)-\pi a\mathbb E|Y-M_0|^2\le\log R_a,
 \quad R_a=\sup_{z\ge0,z\ne0}(z^T G_{a/2}(\cdot-M_0))^2/E_1(z).
$$
Indeed the self optimum has entries $u_iG_1(y_i-y_j)u_j$ by entropy minimization. On the positive marginal support, mixing with the independent coupling rules out zeros by the infinite negative derivative. Lagrange multipliers and symmetry give the factors. Hence $E_1(u)=1$, $C(p)=2\sum p_i\log(u_i/p_i)$, and Jensen against p proves the formula. The preceding conditional inequality uses two conditionally coupled copies, bounding their information by the information after adjoining the conditioning variable to the second copy. If the conditional support has size at most $K^m$, Hölder with $p_0=.21371696,\theta=a/(2p_0)\le1$ gives
$$
 R_a\le[K^{1-\theta}(p_0(2-p_0))^{-\theta}]^m.
$$
Indeed $(\sum z)^2\le K^m E_1(z)$ by the diagonal and $(\sum zG_{p_0})^2\le[p_0(2-p_0)]^{-m}E_1(z)$ by Fourier Cauchy–Schwarz. Interpolate the two sums. For $K=6.31749292896$ the logarithm of $a C K^{1-\theta}(p_0(2-p_0))^{-\theta}$ is increasing through $0<a\le.2$ and negative at .2. The log slack exceeds $3\cdot10^{-13}$ using the displayed exact formula for C in (3). Since $c/4\ge1$, this proves the transport inequality below for **conditional Y support at most $6.31749292896^{D/2}$**, including 4003 in dimension nine, with V unrestricted. The support hypothesis means each law of Y given a positive-probability value of the pair $X,Z$ satisfies the stated count. In full, the conclusion for $a=\ell,\ b=1,\ c=1/a-1,\ 2.4\le d\le2.586$ is
$$
 \sum_i h_i-\max_i h_i-{\rm TC}
 -\pi\mathbb E\left(\tfrac c4|X-Z|^2+a|Y-M_0|^2+|V-M_0|^2\right)
 \le -m\log a .
$$
The support restriction enters only through the self cost of Y. This argument leaves the unrestricted case open.

##### Finite conditional supports

For dimensions 2 through 10 respectively the sufficient counts are **9, 26, 76, 208, 570, 1531, 4086, 10820, 28439**. Take degree $l=5$ in dimensions two and three, and $l=7$ in dimensions four through ten. The coefficients used here are rational inputs. The argument needs only their verified properties. To detail the verification, rescale coordinates by $\sqrt\pi$ and translate the conditional center to zero. For each row of PROFILES in the replay, skip the dimension and starting count, then take $b,t,p_0,\ldots,p_l,h_0,\ldots,h_l,j$, adding $-.000015$ to $p_1$ only in dimensions 2 and 3, and adding $+.000003$ to j in those two dimensions and $+.0000002$ in the others. With factorial denominators form polynomials P and H from the p and h lists. For $s=|x|^2$ the replay establishes
$$
 F=e^{-bs}P(bs)\le e^{-s},\qquad
 \Lambda=e^{-ts}H(ts)\ge(5a)^{m/2}e^{-as/2}-j .
$$
For the transform with character $e^{2ix\cdot\xi}$, F transforms to $(\pi/b)^m e^{-y}T(y)$, $y=|\xi|^2/b$, with $T=\sum p_iL_i^{m-1}$ and $L_i^{m-1}(y)=\sum_{j=0}^i\binom{m+i-1}{i-j}(-y)^j/j!$, by expanding the Gaussian of precision $b(1-z)$ in z. Define U analogously. The test proves $T>10^{-6}$. Thus on nonnegative vectors the original energy dominates the F energy plus $(1-p_0)\|z\|_2^2$. Fourier Cauchy–Schwarz, ordinary Cauchy–Schwarz for the j term and their two-dimensional combination yield for support size J
$$
 (5a)^mR_a\le
 \frac{2(b^2/(t^2A))^m}{\Gamma(m)}
 \int_0^\infty r^{D-1}e^{-r^2}\frac{U(br^2/(tA))^2}{T(r^2/A)}dr
 +\frac{Jj^2}{1-p_0}< (5/C)^m,\qquad A=2b/t-1.
$$
This is the required $a^mR_a C^m<1$.

The tests of F, the envelope for $\Lambda$, and T use recursive midpoint intervals and first derivative bounds through polynomial argument 45, squared radius 100 and transform argument 100 respectively. In the envelope the maximizing a is $m/s$ clipped to $[.186,.2]$, with .2 at zero. Both switches have matching derivatives. The shifted coefficients for P beyond 45 are negative and those for T beyond 100 positive. For $s\ge100$, the replay checks
$$
 e^{-.093\cdot100}+e^{-100t}\sum_{i=0}^l |h_i|(100t)^i/i!<j .
$$
Each term decreases since $100t>l$. The interval covers the full range by $\ell(2.586)>.186,\ell(2.4)=.2$.

For the norm integral use the midpoint times cell length, adding the interval second derivative times the cubed half-width divided by three. On $[12,\infty)$ multiply $10^6$ times the squared sum of absolute coefficients of $U(by/(tA))$ in y by $r^{D-1+4l}e^{-r^2}$. Its logarithmic derivative is bounded above by $(D-1+4l)/12-24<0$, giving an elementary tail integral. Increase J by the floor of the lower endpoint of the remaining allowance divided by $j^2/(1-p_0)$, and recheck the strict inequality at the enlarged J. All these counts are sufficient. None is asserted maximal.

### D5. Part VII. Numerical verification

All parameters are rationals or explicitly enclosed constants. Within `effective_v8` the local class I stores integer endpoints in units of $2^{-192}$. All endpoint products, quotients and powers round outwards, with zero included when needed for even powers. Square roots use integer square root. Machin's identity for $\pi$ follows by the tangent addition formulas with the angles in the first quadrant. The alternating arctangent sums through degree 89 have error at most one grid step at the two arguments. For exponentials, scale by powers of two to magnitude at most 1/8, sum through degree 32 with one grid step on each side, then square. The remainder bound is $2/(8^{33}33!)$. For logs reduce by powers of two to $[1,2)$, then take twice the odd series of atanh through degree 127 at $(x-1)/(x+1)$. The series tail before doubling is at most $2(.333334)^{129}/129$. The verifier reads its own Python syntax tree, disallows floating point and complex literals, and executes a version with checked divisions and powers. True division of two integers and negative integer powers of integer bases are rejected. Rational decimal strings are parsed with Fraction. Code that uses a floating point quotient could thus fail even on an exploratory branch. The numerical tests require no external inputs, libraries or random choices. All displayed rate floors in the receipt are lower endpoint floors in units of $10^{-20}$.

The script checks the exact starting coordinate, the enclosures used in the proof and all 38 junctions. It validates strict positive slack for the infinite atom term, and checks the two finite atom endpoints even when the atom rate is negative. The 41 adversarial checks for this appendix include changed signs, rates, data and endpoints. Each altered input must trigger an assertion in the indicated test. Digit changes in two coefficient tables are checked against SHA-256 digests, and count changes are tested against the recomputed integer bounds. The verifier checks numerical inequalities in this argument. The analytic steps above supply the reduction from the theorem to those inequalities.
