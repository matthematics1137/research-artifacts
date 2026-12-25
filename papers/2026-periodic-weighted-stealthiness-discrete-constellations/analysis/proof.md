# Proof guide for Paper C v8

The [paper](paperC_v8.md) gives all definitions, constructions, analytic reductions and finite tests. Every cutoff excludes its boundary. Every lower bound allows arbitrary positive masses at distinct real sites unless an additional hypothesis is explicit.

## Vardy in dimension twenty

The [residual projection calculation](paperC_v8.md#equality-from-projections-at-both-ends-of-the-exceptional-edges) uses the lattice action, the base, five Bessel rows, the seeds and 66 added points. Expand seven squared matrix norms and 126 squared column norms. Only triangles contribute products of three overlaps. The actions checked by [vardy.py](vardy.py) allow the signed coefficients to be combined in 124 groups. The exact expansion in [frame.py](frame.py) uses [these arrays](frame.json) and gives
\[
 N-40\ge
 \frac{23454854762115683781361920154-3763397232580297970204}
 {1000000001\cdot10^{18}}>23.
\]
The discriminant group supplies 64 equal sites. The proof works over the full interval $7/2<R^2\le4$.

## Two different gaps at squared cutoff two

The [twelve-dimensional proof](paperC_v8.md#twelve-dimensions-and-a-seventh-degree-polynomial) uses the ordinary rank-three Newton checks, the 1142 marginal exclusions in [seven.py](seven.py) and the computations of [twelve.py](twelve.py). The two stars exclude the last equal nine-row case. On seven distinct tenth roots the five mixed moments force $p_i^2|D'(z_i)|^2$ to agree with a first harmonic. The mass cap $1/6$ then yields a contradiction by $821/5000$. [Two dimension-eleven obstructions](paperC_v8.md#two-obstructions-in-dimension-eleven) cover the doubled coefficient in the first block and sparse couplings of the second.

The [four-site theorem](paperC_v8.md#a-strict-gap-in-dimension-eleven-and-rigidity-at-four-sites) gives a separate strict gap, including dimension eleven. The dual is $A_9^*$ with orthogonal lines of cost $11/10$. At four rows the projected phase has moments $m_1=m_2=m_8=m_9=0$. Its quartic and the recurrence for its third moment force the support and all four masses up to rotation and ordering. The equal minimum is five. The [shorter-line family](paperC_v8.md#a-family-with-equal-and-weighted-minima-eight) has both minima eight. A cyclic rule handles the whole parameter range, while the converse applies the seven-row interpolation and a three-row sign class. [eleven.py](eleven.py) checks both families.

## Park in dimension twelve

The [degree-51 test](paperC_v8.md#raising-the-two-degrees-to-fifty-one) uses two radial kernels. Translation by $2\mathbf1$ multiplies the second coefficient at integer squared length $m$ by $(-1)^m$. Both transforms are positive on the whole half-line. The combined coefficients are negative at integers $m\ge16$. Thus the diagonal times $\sum p_i^2$ is bounded above by the constant Fourier coefficient. [parity.py](parity.py) applies [the exact transform](radial.py) to [the new coefficients](higher.json). The 279 integer tests, 175 Bernstein leaves and four tail expansions give $N\ge65657$. The spline computations are independent checks of earlier bounds.

## Nine dimensions

The [distance argument](paperC_v8.md#separating-the-three-single-lifts-by-distance) starts from the principal direction, the triple tests and the zero tensor in §4. For the three remaining single lifts, a close pair has relative sign prescribed by a product of at most three sign coordinates. The corresponding true projected product has zero mean. For separated targets, each of the other strings requires four flips from a matching site. At an outside site one flip is compulsory and at most one target can then be within one further flip. The estimates yield margins $43387/10000000$ and $3859/20000000$. The [rational checks](distance.py) extend [the layer estimates](cell.py). The [C++20 enumeration](strings.cpp) independently counts 40704 close triples and 960 distant triples in the oriented cell. The matched array has $t_2=1$.

The report keys `frame`, `twelve`, `eleven`, `higher`, `distance`, `strings` and `v8` in [claims.json](claims.json) contain the checked conclusions. See [reproduction](summary.md#reproduction) for the clean control and adversarial runs.
