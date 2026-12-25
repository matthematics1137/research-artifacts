# Paper C v8 | Positive periodic sampling with strict Fourier cutoffs

## Results and conventions

Let $\Lambda$ be a full lattice in its real span. On $\mathbb R^D/\Lambda$ take $N$ distinct sites $x$ with positive masses $p_x$ summing to one. Write
\[
 \chi_v(x)=\exp(2\pi i v\cdot x),\qquad
 \widehat\mu(v)=\sum_x p_x\chi_v(x).
\]
Throughout, “at $R^2$” means $\widehat\mu(v)=0$ for every $v\in\Lambda^*$ with **$0<|v|^2<R^2$**. The boundary is always free. Denote the minima over all such rules and over equal masses by $N_w$ and $N_u$, respectively. All claims allow arbitrary real sites unless a grid is expressly specified.

| Period | Squared cutoff | Result |
|---|---|---|
| Vardy section in dimension 20 | $4$ | $N_w=N_u=64$ throughout $7/2<R^2\le4$ |
| Three generators coupled to $A_9^*$ | $2$ | $N_w=8$, $N_u=10$ in every $D\ge12$ |
| $A_9^*$ with $D-9$ lines of cost $11/10$ in the dual | $2$ | $N_w=4$, $N_u=5$ for every $D\ge9$, including 11 |
| $A_9^*$ with two shorter lines in Theorem 2b | $2$ | $N_w=N_u=8$ throughout the stated parameter range |
| $4\mathbb Z^{12}$ | $1$ | $65657\le N_w\le N_u\le98304$ |
| $2D_9$ | $1$ | $44\le N_w\le N_u\le48$. Both minima are 48 on the union of any two translates of the integer grid, and also when $t_2\ge1967/2000$ as defined in §4. The unrestricted diagonal cap is strictly below $14509/625000$. |

For independent samples $x,y$, the mean of $\chi_v(x-y)$ is $|\widehat\mu(v)|^2$. The diagonal has mass $\sigma=\sum_x p_x^2\ge1/N$. Use the conjugate-first inner product in $L^2(\mu)$. A frequency clique is a set whose pairwise differences at distinct indices have positive squared norm strictly below the cutoff. Its characters are orthonormal, so $N$ is at least its size. More generally any $b$ orthonormal unit-modulus functions give $p_x\le1/b$ by Bessel applied to a normalized site indicator.

The sections below give analytic proofs with finite steps specified in the accompanying code. The comparisons use the T119, T133, T145, T157, T170 and T186 versions of these fixed periods. Searches helped select finite arrays and inequalities. The proofs and all reported bounds rely only on the exact checks below.

## 1. The exact threshold for the Vardy section

**Theorem 1.** For the section $L$ below, $N_w\ge64$ whenever $R^2>7/2$, with strict interior cancellation. Throughout $7/2<R^2\le4$ we have $N_w=N_u=64$. At the boundary value $R^2=7/2$ a rule with 16 equal sites exists.

### Lattice and finite action

Use integer numerators scaled by $1/\sqrt8$. The binary code $C$ consists of sums of the twelve shifts by 0 through 11 of the polynomial with exponents $0,1,5,6,7,9,11$, extended by parity in coordinate 24. In the files, bit $i$ of an integer word corresponds to coordinate $i+1$ of the paper, with bit zero least significant. A shift by $s$ adds $s$ to each of the seven exponents before adjoining bit 23, without wraparound. The word of index $j$ is the binary sum of the shifted basis words for the set bits of $j$. For a zero-based permutation array $p$ a row $v$ is sent to the row whose entry $i$ is $v_{p[i]}$, on all 24 coordinates before restriction. The checked weight counts at $0,8,12,16,24$ are $1,759,2576,759,1$. Intersections are even by the weight identity for binary addition. The Leech model consists of
\[
 p\mathbf1+2c+4z,\qquad p\in\{0,1\},\quad c\in C,\quad \sum z_i\equiv p\pmod2.
\]
Even intersections and the all-ones codeword give closure under addition, including the carry when both parities are odd. These are cosets of $4D_{24}$ forming a subgroup modulo it. Expansion gives squared numerator norm divisible by 16. The index before scaling is $2^{49}/2^{13}=2^{36}$, so this even lattice is unimodular. Nonzero squared numerator norms are at least 32 by the code minimum in the even case with nonzero codeword, the even sum in the other even case, and divisibility by 16 in the odd case.

Let $K$ and $L$ be its intersections with the first four and remaining twenty coordinate spaces. Then $K=4D_4/\sqrt8$. Both sections are primitive. Projection onto either factor gives its dual, because integral functionals on primitive sublattices extend to integral functionals on the full lattice and unimodularity represents these by lattice vectors. Thus the class of the other projection gives an isomorphism $K^*/K\to L^*/L$ by taking a lift, with opposite pairings modulo integers. In particular the order is 64 and the covolume of $L$ is eight. Indeed $K$ is a scaled $D_4$ of covolume $2(4/\sqrt8)^4=8$, and the order of either discriminant group is the square of the covolume. The code calculation separately counts 256 words with zero in the first four positions, giving $2\cdot4^{20}/(256\cdot8^{10})=8$ for $L$. Membership of a twenty-entry numerator in the projection requires common parity and the bits after floor division by two modulo two to be the tail of a codeword. This suffices since the missing head can absorb a multiple of four to fix the sum.

The verifier `vardy.py` uses `orbits.json`. Write $B,F,J$ for the arrays `base`, `extra` and `alternate`. The cost of a vector is its squared integer numerator norm. The actions are stored or computed at twice their actual scale.

* Use the coordinate permutations in the data and sign changes on codewords.
* For each weight-eight word containing the head of four coordinates, take its remaining four coordinates as a block. From twice the identity subtract the all-ones matrix on each such block and on the head block. Then negate the four head rows.

For every action used the verifier checks orthogonality after division by two, invariance of the splitting, and membership of the images of the generators
\[
 4(e_i-e_{24}),\quad 8e_{24},\quad 2c_j,\quad \mathbf1-4e_{24},
\]
where $i<24$ and $c_j$ run through the binary basis. The first two types generate $4D_{24}$. Even code intersections put all the carries from adding the doubled basis words in this subgroup. These generators suffice. Orthogonality upgrades inclusion to equality by covolume. The group $\mathcal G$ they induce on the projection is finite, since an isometry preserving a lattice has only finitely many choices of image for each basis vector.

The first six entries of `roots` have tags $(3,6,0,2,7,8)$ in order, with costs $(32,48,36,36,32,48)$. Each entry of `words` begins with the tag of its seed. Act on the right on row vectors in the order listed, using the codeword sign change for a nonnegative index, the block action for $-1$ and permutation $j$ for $-2-j$. Data indices start at zero. Let
\[
 \theta=(a,b,c,d,h,\ell)
\]
be the six averages of $|\widehat\mu(gv)|^2$ for these seeds, where $g$ is uniform in $\mathcal G$ and the factor $1/\sqrt8$ on the frequencies is understood. Applying one of the words does not change the average. No orbit disjointness or sampling assumption is needed.

### Checked counts

The condition $R^2>7/2$ makes every positive cost at most 28 sufficient for cancellation. $B$ and $J$ are cliques with sizes 40 and 24. $F$ has 24 distinct entries. Both extensions are disjoint from $B$. The verifier checks the distances and looks up the actual vectors of all exceptions in the word table. Each auxiliary row lists the number of frequencies in the six classes, whereas the last four rows count ordered differences of cost greater than 28.

| Set or differences | $a$ | $b$ | $c$ | $d$ | $h$ | $\ell$ |
|---|---:|---:|---:|---:|---:|---:|
| Auxiliary clique 1 | 1 | 2 | 13 | 1 | 0 | 0 |
| Auxiliary clique 2 | 0 | 0 | 15 | 3 | 1 | 3 |
| Auxiliary clique 3 | 3 | 0 | 16 | 4 | 1 | 0 |
| $F-B$ | 24 | 24 | 96 | 24 | 0 | 0 |
| $J-B$ | 0 | 0 | 144 | 24 | 24 | 24 |
| $F-F$ | 0 | 0 | 64 | 0 | 0 | 0 |
| $J-J$ | 0 | 0 | 0 | 0 | 0 | 0 |

In the $F-F$ row only 16 different first indices occur. Denote the auxiliary rows by $A_i$. Bessel against the constant after the same group action on a whole clique gives $A_i\theta^\top\le1$ after averaging.

### The earlier residual rank bounds

Use site rows weighted by $\sqrt{p_x}$ in every character matrix, so that its ordinary Gram matrix gives the $L^2(\mu)$ inner products. For each $g$ let $Q_g$ project off the $gB$ columns. Write $X_{g,T}$ for the character matrix of $gT$, $T=F,J$, and $s_T=\mathbb E_g\operatorname{tr}(X_{g,T}^* Q_g X_{g,T})$. Projection onto the orthonormal $B$ columns gives exactly
\[
 s_F=24-24a-24b-96c-24d,\qquad
 s_J=24-24h-24\ell-144c-24d.
\]
The second extension replaces both of the first two averages in this trace. The two traces therefore admit the joint bound
\[
 \tfrac45 s_F+\tfrac15 s_J\ \ge\ \tfrac{48}5+\tfrac{472}5c+\tfrac{16}5d.
\]
Indeed take the three Bessel inequalities with weights $2/5,1/15,2/15$, then multiply by 24 and subtract the blended cross counts. The coefficients on $a,b,h,\ell$ cancel exactly.

Suppose $N\le49$. For each $g$, $\operatorname{rank} Q_g\le9$, so $s_J\le9$ by orthonormality. For $X=X_{g,F}$ write $H=X^*X-I$, and let $P$ be the orthogonal projection onto the range of $X^*Q_gX$. Then
\[
 \operatorname{tr}(X^*Q_g X)\le\operatorname{tr}(PX^*X)
 \le 9+\operatorname{tr}(P H).
\]
The matrix $H$ is supported on the 16 active indices in both directions and has trace zero. The corresponding principal submatrix $P_0$ is a positive contraction. Thus $\|P_0-I/2\|_F^2\le16/4$. Subtracting this half identity before applying Cauchy and using $\mathbb E_g\|H\|_F^2=64c$ gives
\[
 \tfrac45 s_F+\tfrac15s_J\le 9+\sqrt{(4096/25)c}.
\]
At $c=0$ the bounds conflict. At $c>0$ they would require $(3/5+(472/5)c)^2\le (4096/25)c$. The left side is at least $(5664/25)c$, a contradiction. This is the T133 bound $N\ge50$.

For comparison the old three rows in the first four coordinates were $(3,0,11,1),(3,0,0,24),(1,2,13,1)$. With multipliers $1/8,1/24,1/2$ they give $s_F\ge8+93c+15d$. At residual rank at most seven one can enlarge the range projection to rank seven, then center it by $7I/24$. Its squared centered norm is $7(1-7/24)$, giving an upper bound $7+\sqrt{7(1-7/24)64c}$. This separately replays the T119 exclusion.

### A 48-column extension and a cubic trace

Write $T$ for the array `third`. Enlarge the list of averages to
$\theta'=(a,b,c,d,h,\ell,u,v)$, appending the two cost-40 seeds in `roots` with tags 9 and 10. The same verified finite action is used for all eight averages. The file contains 1707 words. Repeated orbit averages need no independence assumption. Direct tests show that the 48 entries of $T$ are distinct dual frequencies outside $B$. The first five rows below come from `liftcliques`. The last three count ordered differences costing more than 28.

| Source | $a$ | $b$ | $c$ | $d$ | $h$ | $\ell$ | $u$ | $v$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| $D_1$ | 0 | 0 | 15 | 3 | 1 | 3 | 3 | 7 |
| $D_2$ | 3 | 0 | 15 | 3 | 1 | 0 | 3 | 7 |
| $D_3$ | 3 | 0 | 0 | 24 | 1 | 0 | 0 | 0 |
| $D_4$ | 3 | 0 | 16 | 4 | 1 | 0 | 6 | 0 |
| $D_5$ | 1 | 0 | 24 | 0 | 1 | 0 | 0 | 0 |
| $J-B$ | 0 | 0 | 144 | 24 | 24 | 24 | 0 | 0 |
| $T-B$ | 72 | 0 | 336 | 48 | 24 | 0 | 48 | 96 |
| $T-T$ | 0 | 0 | 240 | 144 | 0 | 0 | 72 | 0 |

Put $\alpha=17/20$ and $s=\alpha s_T+(1-\alpha)s_J$ with the same residual projections as above. Average the squared overlaps with $B$ to obtain $s_T=48-(T-B)\cdot\theta'$ and $s_J=24-(J-B)\cdot\theta'$, using the table rows. Add the nonpositive quantities $\lambda_i(D_i\cdot\theta'-1)$ to $s$ with multipliers
\[
 (\lambda_1,\ldots,\lambda_5)=(6/5,21/2,4/5,8,18/5).
\]
Each is valid by Bessel. This gives
\[
 s\ge 203/10 + (3a+827c+419d+h+423u+3v)/10. \tag{V1}
\]

To bound the same trace from above, let $r=N-40$ and $X=X_{g,T}$. Write $H=X^*X-I$. All eigenvalues of $H$ are at least $-1$. The graph on $T$ joining distinct entries at cost above 28 contains the support of $H$ and has exactly twelve triangles. The verifier enumerates every unordered triple, checks all three edges and identifies all six directed edge labels per triangle as $c$. Consequently
\[
 \mathbb E_g\operatorname{tr}H=0,\qquad
 \mathbb E_g\operatorname{tr}H^2=240c+144d+72u,\qquad
 \mathbb E_g\operatorname{tr}H^3\le72c .
\]
Indeed a nonzero term in the third trace follows an oriented triangle with a chosen starting vertex. Its real part is at most the mean of the three squared edge moduli, by arithmetic-geometric mean and the bound one on each modulus. Counting all six walks per triangle gives the last estimate even if there are additional forced zeros.

The polynomial
\[
 p(t)=\tfrac29(t+1)(t+1/4)^2
      =1/72+t/8+t^2/3+2t^3/9
\]
is nonnegative on $[-1,\infty)$ and so is
$p(t)+13/36-t=\tfrac29(t+3)(t-3/4)^2$.
For the projection $P$ onto the range of $X^*Q_g X$ this yields
\[
 \operatorname{tr}(X^*Q_gX)
 \le\operatorname{tr}(PX^*X)
 \le (1+13/36)r+\operatorname{tr}p(H).
\]
The first inequality follows by compressing $X^*(I-Q_g)X\succeq0$. For the second use $H\preceq p(H)+(13/36)I$, $\operatorname{rank}P\le r$ and $\operatorname{tr}(Pp(H))\le\operatorname{tr}p(H)$. No commutation with $P$ is required. Since the $J$ columns are orthonormal, $s_J\le r$. Averaging gives
\[
 s\le(1+\alpha\,13/36)r+\alpha(2/3+96c+48d+24u). \tag{V2}
\]
Subtracting the variable part of (V2) from that of (V1) leaves the nonnegative coefficients $(3,0,11,11,1,0,219,3)/10$. Thus
\[
 r\ge\frac{203/10-\alpha\,2/3}{1+\alpha\,13/36}
   =\frac{14208}{941}>15 .
\]
At $r=15$ the constant terms already conflict by $31/240$. Hence $N\ge56$ for arbitrary positive masses.

### A weighted fourth extension

Take the 54 rows $f_i$ of `fourth` in `extension.json`. The list $y_i$ consists of the first 54 entries of `x` divided by ten in row order. These positive numbers weight **columns**, leaving all site masses free. The last entry divided by ten is $d_*=11/5$. Put
\[
 Z=\frac{1}{(d_*-1)(3d_*-1)}=\frac{25}{168},
 \qquad A=d_*-Zd_*(d_*-1)^2=\frac{121}{70}.
\]
The checker uses the same generators of $\mathcal G$, eight seeds and word convention. It verifies all 1226 additional words on the actual exceptional differences, allowing words already used in the third calculation. The new rows are distinct, in the dual and disjoint from $B$.

For each group element, multiply the character columns of the fourth extension by $\sqrt{y_i}$ to form $X$. Set $G=X^*X$ and $r=N-40$. The trace of $X^*Q_gX$ is bounded above by $\operatorname{tr}(PG)$ with the range projection used in (V2). Since
\[
 A-t+Zt(t-1)^2=Z(t-d_*)^2(t+2d_*-2)\ge0 \qquad(t\ge0),
\]
the upper bound is at most $Ar+Z\operatorname{tr}G(G-I)^2$.

The exceptional graph has 24 triangles. All their directed edges belong to class $c$. To save a factor two on each cubic contribution, take a triangle $i<j<k$ and translate its vertices to $r_0=f_i-f_j,0,v=f_k-f_j$. The array `actions` gives four actions per triangle in lexicographic triple order. In each pair of lists apply the first word, then the inverse of the second word, with no seed tag in either list. The verifier checks that the four actions send $r_0$ to the same root of tag zero and $v$ to four distinct vectors forming a clique. The order reversal for an inverse includes transposing each orthogonal matrix.

Apply an additional uniform group element to these four copies. In character coordinates let $a$ be the overlap on the common edge and $b_j,c_j$ the overlaps from its ends to the four remaining columns. Both $\sum|b_j|^2$ and $\sum|c_j|^2$ are at most one by Bessel. Each squared overlap has expectation $c$. A common frequency translation preserves the overlaps and each copy has the original group average. Thus the mean absolute triangle product satisfies
\[
 \tfrac14\mathbb E_g |a|\sum_{j=1}^4 |b_jc_j|
 \le \tfrac14\sqrt{\mathbb E_g|a|^2\ \mathbb E_g\sum_j|b_j|^2}
 =c/2 .
\]

The average trace inequality takes the form
\[
 Ar\ge C-(L+P+T)\cdot\theta',\qquad
 C=\sum_i [y_i-Z y_i(y_i-1)^2]=116141/1680.
\]
Here $L$ counts cross exceptions to $B$ with weight $y_i$. Each ordered exceptional pair within the extension contributes $Z y_i y_j(3y_i-2)$ to $P$ in its class. This is the expansion of the terms with two distinct indices in $Z\operatorname{tr}(G^3-2G^2+G)$. Each unordered triangle contributes $3Zy_i y_j y_k$ to $T$ in class $c$ by the six orientations and the preceding bound. The rows computed by `extension.py` are

| Row | $a$ | $b$ | $c$ | $d$ | $h$ | $\ell$ | $u$ | $v$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| $L$ | $237/2$ | 0 | $2181/5$ | $498/5$ | $391/10$ | 0 | $312/5$ | $748/5$ |
| $P$ | 0 | 0 | $3699/28$ | $19377/280$ | 0 | 0 | $2769/80$ | 0 |
| $T$ | 0 | 0 | $1005/56$ | 0 | 0 | 0 | 0 | 0 |

Use the five $D$ rows, then the three $A_i$ rows, then the three older rows in their displayed order, padding by zeros. Their multipliers are
\[
 (0,2138,117,549,8,0,0,1101,0,46,0)/100 .
\]
Subtracting $L+P+T$ from the resulting weighted row gives
$(11/100,0,513/1400,639/1400,3/100,0,27/400,3/50)$.
All eight averages are nonnegative. Therefore $Ar\ge C-\sum\lambda_i$, giving
\[
 r\ge22559/1320>17,\qquad C-\sum\lambda_i-17A=187/1200 .
\]
This proves $N\ge58$ at every cutoff above $7/2$.


### The fifth extension and the residual quadratic form

The fifth extension uses a separate square for each base column. Its cross terms cancel most of the triangle contribution **after** averaging over $\mathcal G$. We give the calculation with real coefficients of either sign.

Let $S_i$ be the 66 frequencies in `points` of `fifth.json`. For a common $g\in\mathcal G$ write $X_i$ and $B_k'$ for the unit character columns at $gS_i$ and $gB_k$. Set
\[
 P_i=X_iX_i^*,\qquad Q=I-\sum_k B_k'B_k'^*,\qquad Y=\sum_i y_iP_i .
\]
From $0\le\|Q(I-Y)\|_F^2$ and $Q^2=Q$,
\[
 r=N-40\ \ge\ 2\operatorname{tr}(QY)-\operatorname{tr}(Y^2)
                    +\sum_k\|YB_k'\|^2 . \tag{V3}
\]

Call a pair exceptional if its cost exceeds 28. The 66 points are distinct and disjoint from the base. There are 924 ordered exceptional pairs within $S$ and 782 from $S$ to $B$. Form all triangles $(i,j,k)$ with $i<j$ and all three pairs of $S_i,S_j,B_k$ exceptional. Let $U$ consist of the incident pairs $(i,k),(j,k)$ from these triangles. The counts are 1194 and 613 respectively.

For each $k$ the list `aux` gives a clique $C_k$ of frequencies. Each member has difference of cost in $[1,28]$ from every $S_i$ with $(i,k)\in U$. Write $\Pi_k$ for the projection onto the characters of $gC_k$. Subtract from the right side of (V3) the sum over $k$ of
\[
 \left\|\sum_{i:(i,k)\in U} d_{ik}P_i B_k'
             -t_k(I-\Pi_k)B_k'\right\|^2.
\]
In this square $P_i\Pi_k=0$ for the displayed indices. Thus the new linear cross term uses exactly $|\langle X_i,B_k'\rangle|^2$.

Use $H_{ij}$ for the average squared overlap of $X_i,X_j$ at distinct indices and $M_{ik}$ for that of $X_i,B_k'$. These are zero on short pairs and entries of $\theta'$ on exceptional pairs. Set
\[
 s_i=1-\sum_k M_{ik},\qquad L_k=\mathbb E_g\|\Pi_k B_k'\|^2,\qquad
 \tau_{ijk}=\mathbb E_g\Re\langle P_i B_k',P_j B_k'\rangle .
\]
Here $L_k$ sums the entries of $\theta'$ assigned to $C_k-B_k$. The real part in $\tau$ is the real part of the cyclic product of three overlaps. Its absolute value is at most one and it vanishes if any of the three edges is short. Expanding the squares and averaging gives
\[
\begin{aligned}
 r\ge{}&\sum_i(2y_i-y_i^2)s_i-\sum_{i\ne j}y_i y_j H_{ij}
          -\sum_k t_k^2(1-L_k)\\
       &+\sum_{(i,k)\in U}(2t_k d_{ik}-d_{ik}^2)M_{ik}
          +2\sum_{\rm triangles}(y_i y_j-d_{ik}d_{jk})\tau_{ijk} . \tag{V4}
\end{aligned}
\]
In particular the $y_i^2M_{ik}$ from $\|YB_k'\|^2$ are included even on exceptional pairs outside $U$.

A common frequency translation preserves all three overlaps, a vertex permutation at most conjugates their product, and a common group action preserves the average. The file groups the triangles into 39 lists, each with a common $\tau$. This requires only the following explicit checks in `fifth.py`.

* Rebuild the 2100-vector word table from the same eight seeds and check all vectors used. Traverse triangles by increasing $k$, then lexicographically by $(i,j)$. Each `maps` entry gives a list number, a permutation of $(B_k,S_i,S_j)$ and a path. Write the permuted triple as $(a,u,v)$. Translate $v$ to zero. Apply the inverse of the word for $u-v$, taking this edge to its seed. Keep the resulting image of $a-v$.
* The first triangle of a list fixes the seed and a representative image. For every subsequent member verify the same seed and follow the specified path from that representative to its image. The path indexes `stabilizers` by seed **position**, starting at zero. Each step is a word followed by the inverse of another word, as for the fourth extension. Each step fixes the seed, checked directly. There is no need to prove that different lists represent different orbits.

All entries of `coeff` use denominator $10^4$, in order $y_i,t_k,d_{ik}$, with $U$ sorted by $(i,k)$. The first four sums of (V4) give $c-\ell'\cdot\theta'$. Put $e=2\sum_G|\sum_{(i,j,k)\in G}(y_i y_j-d_{ik}d_{jk})|$ for the 39 lists $G$. Direct expansion gives
\[
\begin{aligned}
 10^8 c&=4444408613,\qquad 10^8 e=3699360,\\
 10^8\ell'&=(7074993617,151480346,35039153068,10932711894,\\
 &\hspace{34mm}2333107456,0,9997746736,8525996380).
\end{aligned}
\]
To the eleven Bessel rows used for the fourth extension append the row $(1,2,13,1,0,0,3,7)$ from the 27 points of `clique`. Give $D_2,D_3,D_4$ and this last row multipliers $11.43,1.34,10.58,0.76$, respectively, and all others zero. These are exact decimals. The weighted sum minus $\ell'$ in units of $10^{-8}$ is
\[
 (6006383,519654,21846932,20288106,1892544,0,7253264,7003620).
\]
By Bessel and nonnegativity of $\theta'$,
\[
 r\ge c-e-24.11=\frac{2029709253}{100000000}>20.
\]
Integrality gives $N\ge61$. This uses only the stated short differences, so it holds throughout $R^2>7/2$.


### Equality from projections at both ends of the exceptional edges

We now prove the full lower bound in Theorem 1. This proof uses the clique $B$, the first five Bessel rows $D_i$, and the lattice action above. It can be read independently of the intervening lower bounds. There are two useful roles for a frequency. Its character supplies a rank-one projection, and it can also be the column to which several such projections are applied. We use **all** frequencies in the enlarged set in both roles.

Take the ordered list $Z$ obtained by concatenating $B$, the 66 points of the fifth extension and the 46 rows of `points` in `frame.json`. Number the resulting 152 frequencies from zero. Write $I$ for the first 40 indices and $J'$ for the other 112. The file adds four seeds in `extra`, following the eight old seeds in their given order. They have costs $40,44,44,48$. In this argument all twelve seeds are numbered by their positions, starting at zero. Let $m$ denote the vector of their group-averaged squared Fourier moduli. Thus $0\le m_i\le1$ and $m$ starts with $\theta'$.

Fix a common uniform group element $g$. Write $X_i$ for the unit column of $gZ_i$, $P_i=X_iX_i^*$ for its projection and $Q=1-\sum_{i\in I}P_i$ for the residual projection. Here and below $1$ in an operator expression means the identity. For distinct $i,j$ put
\[
 H_{ij}=\mathbb E_g\operatorname{tr}(P_iP_j).
\]
The unordered pairs of cost above 28 form a graph with 3049 edges. Elsewhere $H$ vanishes off the diagonal. On the edges it is an entry of $m$. For a triangle of the graph put
\[
 T_{ijk}=\mathbb E_g\Re\operatorname{tr}(P_iP_jP_k).
\]
It is symmetric in its indices and its modulus is at most one. The corresponding expression for a distinct triple missing an edge is zero. Of the 7906 triangles, 5033 meet $I$, necessarily in a single vertex.

Here is the inequality we use. For real $y_i$ on $J'$ define
\[
\begin{aligned}
 A(y)={}&\sum_{i\in J'}(2y_i-y_i^2)\left(1-\sum_{k\in I}H_{ik}\right)
   -2\sum_{i<j\,\in J'}y_i y_j H_{ij}\\
   &+2\sum_{\substack{k\in I,\ i<j\,\in J'\\\{i,j,k\}\text{ a triangle}}}
       y_i y_j T_{ijk}.
\end{aligned}
\]
Then $N-40\ge A(y)$ by expanding (V3) with $Y=\sum_{i\in J'}y_iP_i$. Indeed the nonnegative remainder before averaging is $\operatorname{tr}((1-Y)Q(1-Y))$. The diagonal terms of $\sum_{k\in I}\|YX_k\|^2$ supply the positive $y_i^2 H_{ik}$ terms in $A$.

For **any** index $i$ let $E_i$ denote its neighbors in the graph. For real $d_j$ on $E_i$ and $t\in\mathbb R$ define
\[
\begin{aligned}
 B_i(d,t)&=\mathbb E_g\left\|tX_i+\sum_{j\in E_i}d_jP_jX_i\right\|^2\\
 &=t^2+\sum_{j\in E_i}d_j(d_j+2t)H_{ij}
       +2\sum_{\substack{j<k\,\in E_i\\\{j,k\}\text{ an edge}}}d_jd_kT_{ijk}.
\end{aligned} \tag{V5}
\]
This follows from $P_j^2=P_j$ and cyclic invariance of trace. In particular $B_i\ge0$ even when $i$ is in the extension. Using those additional choices introduces the other 2873 triangles, for which it is important to collect the coefficients before taking absolute values.

The following instructions specify every finite step in `frame.py`.

1. Test dual membership and distinctness of all vertices, and membership and cost for every seed. List the distinct **directed** edge differences in increasing lexicographic order. There are 6098. Pair them successively with `words`. Each initial entry indexes a seed. Apply the remaining operations to it, as in the lattice description, and check equality with the difference. The two directions have the same seed index.
2. List the triangles in increasing lexicographic order on $i<j<k$. For each, `maps` gives a group number, a permutation of the three positions and a path. Write the permuted vertices as $(a,u,v)$. Use the inverse of the word for $u-v$ on $a-v$, giving a second vector next to a known seed. Row `images` for this group gives that same seed index and a vector. Carry that vector along the path and check equality with the second vector. A path uses the list in `stabilizers` at the seed index. Its steps apply a word and then the inverse of a second word. Check directly that every step fixes the seed. These are equalities of integer vectors with the factors of two in the action removed by exact division.
3. Each of the 124 groups thus has a single value $T_G$. In fact permutation preserves the real part of the cyclic product, the common translation preserves all overlaps, and right or left multiplication by a fixed group element preserves uniform measure. This argument needs no classification of the full orbits.

Let $s=10^9$. Row $(a,y)$ of `tests` contributes $a A(y/s)$, with the entries in $J'$ order. Subtract $b B_i(d/s,t/s)$ for each row $(i,b,(d,t))$ of `squares`, using increasing neighbor order and $t$ last. There are seven tests and 126 squares at 63 different indices. All their multipliers are positive. Finally add
\[
 \sum_{i=1}^5 \lambda_i(D_i\cdot\theta'-1),\qquad
 \lambda=(0,13955183948,1757747524,13170424062,0).
\]
These entries are `rows`. By Bessel this can only decrease the result. Multiply the entire expression by $s^2$. If $M$ is the sum of the seven test multipliers, the inequality proved so far is
\[
 Ms^2(N-40)\ \ge\ C+\sum_i l_i m_i+\sum_G b_G T_G . \tag{V6}
\]
The integer expansion gives
\[
\begin{aligned}
 M&=1000000001,\\
 C&=23454854762115683781361920154,\\
 \sum_G |b_G|&=2477187814917757797914,\\
 \sum_i\max(0,-l_i)+\sum_G |b_G|&=3763397232580297970204.
\end{aligned}
\]
For example each test contributes $\sum_i a y_i(2s-y_i)$ to $C$, each subtracted square contributes $-bt^2$, and each Bessel row contributes $-\lambda_i s^2$. The twelve $l_i$ are reported in `claims.json` under `frame.linear`. Taking the indicated worst losses in (V6) gives
\[
 N-40\ge \frac{67013859996338432003039857}{2857142860000000000000000}>23 .
\]
Since $N$ is integral, it is at least 64. No condition on positive costs above 28 has entered this calculation.


### Cutoff and uniform upper construction

Sampling all 64 elements of $L^*/L$ uniformly kills frequencies outside $L$ by character orthogonality. Every nonzero frequency in $L$ costs at least 32, giving the upper bound at four.

For completeness the 16-site comparison at $7/2$ uses normal numerators with common parity, modulo $4D_4$. Take the rows of
\[
 \begin{pmatrix}0&0&2&2\\0&0&2&0\\1&-1&1&1\\4&2&2&0\end{pmatrix}
\]
with coefficients $(t,h)$ where $h=0,1$ and $t$ runs over $(0,i,j)$ for $i,j\in\{0,1\}$ and $(1,i,j)$ for $i,j\in\{0,3\}$. Transfer to the twenty-dimensional torus by the class isomorphism. The script checks distinctness and cancellation on all classes by pairing opposite eighth-root exponents with the gluing minus sign. Four residues modulo four and the sum modulo eight classify the normal classes. Searching absolute coordinates at most four gives all 64 classes with counts $1,24,12,24,3$ at minimum costs $0,4,8,12,16$, and an omitted vector would cost at least 25. Only the trivial class and twelve cost-four classes survive. For a nonzero complementary vector of cost below 28 a shortest normal lift must cost above four by the Leech minimum. The all-ones numerator with a single complementary entry replaced by $-3$ survives on the boundary. At fixed period the scale-invariant comparison is proportional to $(R^2)^{10}/N$. Since $60<16(8/7)^{10}<61$, improvement for $7/2<R^2\le4$ would require at most 60 sites. Theorem 1 therefore rules out any improvement over the boundary rule throughout this range, for either mass convention.

## 2. A gap of two starting in dimension 12

**Theorem 2.** In every dimension $D\ge12$ there is a period at squared cutoff 2 with $N_w=8$ and $N_u=10$. We give the earlier examples first. The [twelve-dimensional construction](#twelve-dimensions-and-a-seventh-degree-polynomial) proves the stated dimension range.

Let $P_g$ denote orthogonal projection onto $g^\perp$. Define the period $C_g(\lambda)$ by its dual
\[
 C_g(\lambda)^*=\sqrt\lambda\,P_g\mathbb Z^{m},\qquad g\in\mathbb Z^m,\quad g_m=1 .
\]
At strict squared cutoff 2, on either of the following periods and for each $d\ge1$, we have $N_w=8$ and $N_u=10$.
\[
 A_9\oplus C_{(2,1,1,1,1,1,1,1,1)}(27/25)\oplus\mathbb Z^d,
 \qquad A_9\oplus A_9\oplus\mathbb Z^d.
\]
Here $A_9$ is the sum-zero lattice in ten integral coordinates. It is $C_{\mathbf1}(1)$ with ten generators. The respective dimensions are $17+d$ and $18+d$.

### Interior frequencies

In one block let $u_i=\sqrt\lambda P_g e_i$. The only integral relations are integer multiples of $\sum g_i u_i=0$ because $g_m=1$. The first $m-1$ vectors are a basis for the projected lattice. Thus arbitrary unit phases $z_i$ with $\prod z_i^{g_i}=1$ specify a torus point, and every torus point gives such phases. Both relation sums are ten.

For a unique integer lift $v$ with last coordinate zero, the cost is
\[
 \lambda\left(\sum v_i^2-\frac{(\sum g_i v_i)^2}{\sum g_i^2}\right).
\]
For a cost below two, Cauchy against $e_i-g_i e_m$ implies $v_i^2<2(1+g_i^2)/\lambda$. Hence exhaustive enumeration has only the values $-1,0,1$ for ordinary coordinates and at most $-3$ through $3$ for the doubled coordinate. The check in `gap.py` uses the exact strict bound on each coordinate.

| Relation | Cost | Exponents $\sum v_i$ modulo ten, up to sign | Number including both signs |
|---|---|---|---:|
| $\mathbf1$ | $9/10$ | 1 | 20 |
| $\mathbf1$ | $16/10$ | 2 | 90 |
| $(2,1^8)$ | $18/25$ | 1 | 2 |
| $(2,1^8)$ | $99/100$ | 1 | 16 |
| $(2,1^8)$ | $27/20$ | 2 | 16 |
| $(2,1^8)$ | $9/5$ | 2 or 3 | 112 |

In particular all single generators have cost below one and all sums of two distinct generators in a block have cost below two. Between factors we require all signed pairs of singletons involving a block. Two axis terms would already cost two. The enumeration joins the two cost lists with an axis exponent $0,\pm1$, including zero in each list and removing the origin. With all columns equal inside each block there are 24 distinct exponent triples for the $(2,1^8)$ period and 22 for the original one. The extra signed exponent three matters for the construction.

### Two positive rules

Use $\zeta=e^{\pi i/5}$ and an independent uniform sign $\epsilon$. For the weighted rule take $z$ among $1,-1,\zeta^2,\zeta^8$ with raw masses $1,\sqrt5,2,2$. Assign $z,\epsilon z,\epsilon$ to the first block, second block and every axis, respectively, using a common value on all generators of a block. For the equal rule take $z$ uniform on the five fifth roots and assign $z,z^2,\epsilon$ instead. The product relations hold since the exponents sum to ten. All raw masses are strictly positive and are normalized by their sum across the rows. The first block and any axis recover the two parameters, so these rules have eight and ten distinct sites.

With $c=\cos(2\pi/5)=(\sqrt5-1)/4$ the first two raw moments are $1-\sqrt5+4c=0$ and $1+\sqrt5+4(2c^2-1)=0$. The extra third power in the second block has a mean-zero sign. For completeness the verifier forms every required character sum directly and reduces it modulo $\Phi_{10}$, using $\sqrt5=1+2(\zeta^2+\zeta^8)>0$.

### A seven-dimensional replacement

We can keep the ordinary first block and replace the second block by a lattice with a different metric. For this earlier example let $D=17+m$, $m\ge0$. Take the period whose **dual** is the orthogonal direct sum of $A_9^*$, the following rank-seven lattice, one line with generator of squared length $9/10$, and $m$ lines with generators of squared length $11/10$.

The new factor has a special generator $v$ and seven generators $w_j$ with sole primitive relation $3v+\sum w_j=0$. For an integral lift $(a,t_1,\ldots,t_7)$ let $T=\sum t_i$ and prescribe squared norm
\[
 d(a-3T/7)^2+(s+c)\left(\sum t_i^2-T^2/7\right),\qquad
 d=49/100,\quad s=109/100,\quad c=(s-9d/7)/6=23/300 .
\]
This positive semidefinite form has exactly the indicated kernel. Setting $t_7=0$ gives a positive definite form on seven free coordinates and represents every class uniquely. The phases of the generators satisfy the multiplicative relation with these same exponents. The generator costs are $d$ and $s$, and $\langle v,w_j\rangle=-3d/7$.

Below cost two each $|t_i-t_7|^2$ is less than $4/(s+c)<4$ by Cauchy on centered coordinates. Then $|a-3T/7|<3$ and $|T|\le6$, hence $|a|\le5$. The check over these ranges gives the following complete list, grouped by the absolute residue of $a+T$ modulo ten.

| Cost | Residue up to sign | Count |
|---|---:|---:|
| $49/100$ | 1 | 2 |
| $109/100$ | 1 | 14 |
| $29/25$ | 2 | 14 |
| $503/300$ | 3 | 42 |
| $49/25$ | 2 | 2 |

Assign the same phases as in the two earlier constructions, using the common sign for every line. There are 24 exponent triples with the first line. No two different lines can occur together, and any test involving a longer line already occurs with the first. Thus the same eight and ten sites work.

Only the line of cost $9/10$ is needed for the lower bounds. All signed singleton pairs between the three factors are interior since $109/100+9/10<2$. Write $y$ for the special column. Now $4d<2$ forces $\mathbb Ey^2=0$ outright, giving an orthonormal pair $y,\bar y$. Also $d+s-6d/7<2$ gives $\mathbb E(y\,\chi_{w_j})=0$ for every $j$. At rank two this forces every column of the new block to be proportional to $y$, hence $y^{10}$ is constant. These are exactly the two properties of the second factor used below. We need no orthogonality among the seven ordinary columns of that factor.

### Dimension and low rank

For any block define its rank as the complex dimension of the span of its columns and conjugates. On this span the symmetric bilinear form $\mathbb E uv$ is nondegenerate by conjugation closure. In the two original block types the columns with different generator indices are mutually bilinear-orthogonal. Those with nonzero self-product are independent. Thus at rank below the number of generators there is a column $z$ with $\mathbb Ez^2=0$. Then $z,\bar z$ are Hermitian orthonormal. The special column supplies this pair directly in the seven-dimensional replacement. Thus each block has rank at least two. Both spans, the constants and the span of the chosen axis (the shorter line for the new period) and its conjugate are mutually perpendicular by the vanishing singletons and mixed pairs. Let their dimensions be $r_1,r_2,1,r_0$ respectively.

If $N\le9$, then $r_1,r_2\le N-4$, so both blocks have such pairs. Using a single axis column gives six orthonormal unit-modulus functions and consequently every mass is at most $1/6$. At rank two, all columns in the block are proportional to $z$ by bilinear orthogonality to it, using the special column as $z$ in the replacement. The product condition gives $z^{10}$ constant in every block type, so a rotation puts $z$ on the tenth roots. With equal weights the counts of $z^2$ on the five fifth roots are all equal, since their sum is zero and $\Phi_5$ is irreducible (shift by one and use Eisenstein at five). This rules out rank two at equal sizes six through nine.

If both ranks are at least three we need $N\ge8$. At eight both ranks must equal three. At nine equal weights force $r_0=2$, since a one-dimensional axis span gives a sign after rotation and a balanced sign requires even size. Again both ranks must equal three. In both cases we may use the **first**, ordinary $A_9$ block alone for the next exclusion.

### Equal weights in the ordinary rank-three block

In the first block the space bilinear-orthogonal to $z$ has radical $\mathbb Cz$ and nondegenerate quotient of dimension one. All ten columns are in that space, hence at most one can project nontrivially to the quotient. After phases and reordering, nine are proportional to $z$ and the last to $z^{-9}$. Thus the sums $s_j=\sum_{l=1}^N z_l^j$ vanish at $j=1,2,8,9$. A rotation makes the monic root polynomial have constant term one. Its coefficients in descending order are conjugate symmetric by unit modulus, and start with $1,0,0$ by Newton's identities.

At eight rows the coefficients are $(1,0,0,a,b,\bar a,0,0,1)$ with real $b$. The last two equations give $8|a|^2+4b^2=8$ and $a^3=3b\bar a$. If $a\ne0$, its argument is a multiple of $\pi/4$. Rotation by an eighth root makes $a$ real since the coefficient transforms by the third power. Now $b=a^2/3$. At nine rows the list is $(1,0,0,a,b,\bar b,\bar a,0,0,1)$. The equations become $b^2=-2a\bar b$ and $a^3=3(|a|^2+|b|^2-1)$. Thus $a\ne0$ and rotation by a ninth root makes it real. For $b\ne0$ the ratio $b/(-2a)$ is a cube root of unity. A further rotation by a cube root makes $b=-2a$ while preserving $a$.

In these real cases consider the four columns $z,\bar z,z^9,\bar z^9$. Their unnormalized Hermitian Gram determinant is
\[
 (N^2-s_{10}^2)^2-N^2s_{18}^2,
\]
by $s_2=s_8=0$ and reality. The remaining coefficient equations are tabulated below. In every row the determinant is coprime to the indicated polynomial. The local script `gap.py` computes all power sums through 18 by Newton recurrence modulo that polynomial over the rationals and checks the gcd.

| $N$ | $(a,b)$ | polynomial in $x$ |
|---|---|---|
|8|$(0,x)$|$x^2-2$|
|8|$(x,x^2/3)$|$x^4+18x^2-18$|
|9|$(x,0)$|$x^3-3x^2+3$|
|9|$(x,-2x)$|$x^3-15x^2+3$|

Rank three is therefore impossible. This proves the equal minimum.

### Seven rows with arbitrary masses

Below six the dimension bound suffices. At six the orthonormal six-tuple forces equal masses, already excluded. At seven at least one block has rank two. Write $z$ for its phase rotated onto the tenth roots. If the chosen axis and its conjugate span a line, that axis is a sign after rotation. Its two signs have mass $1/2$ each, hence split the rows three and four. On the three-row side all masses are $1/6$. The conditional mean of $z$ on each sign vanishes by the mixed equations. Three unit complex numbers summing to zero form a rotated equilateral triangle, impossible among tenth roots. Thus the axis uses two dimensions. Counting it and the constant leaves only four dimensions, forcing both blocks to have rank two.

Now $z$ and the second phase $y$ can both be rotated onto tenth roots. The means of $z,z^2,y,y^2,zy,z/y$ vanish. Here is the full finite exclusion in `seven.py` and `seven.json`. Put $\zeta=e^{\pi i/5}$, $C(i)=4\Re\zeta^i$ and $S(i)=2\Im\zeta^i/\sin(\pi/5)$. Their values have integer coefficients in $1,\sqrt5$, read directly from the regular pentagon or the angle addition recurrence. Use
\[
 u(i)=(C(i),C(2i),S(i),S(2i)).
\]
Each certificate row is an integer linear functional on the tested columns. Its seven scores $\rho_i$ satisfy $\sum_{i\ne j}\rho_i>0$ for each $j$. Since $\sum_j(1-6p_j)=1$ with every summand nonnegative, averaging those inequalities with weights $1-6p_j$ gives $6\sum p_i \rho_i>0$, contradicting the required zero mean.

Enumerate nondecreasing seven-tuples modulo ten, retaining the lexicographically least sorted translate. Such a tuple starts at zero, and it suffices to try shifts placing an entry at zero. The first 1142 functionals exclude every such tuple of $u$-values except the two index lists
\[
 (0,0,2,4,4,7,7),\qquad (0,1,2,4,5,7,8).
\]
Take all unordered pairs with repetition of these two lists. Keep the first list sorted and permute the second in every distinct way, sorting within ties of the first. For coupled indices $i,j$ use the twelve entries
\[
 (u(i),u(j),C(i+j),S(i+j),C(i-j),S(i-j)).
\]
The remaining 5790 functionals exclude all couplings. Enumeration is lexicographic in each loop. Rotation, exchanging blocks and reordering rows preserve the conditions used here. This proves the weighted lower bound with no integrality assumption on masses.

### A five-dimensional factor with two phase assignments

The new period has dual lattice given by the orthogonal sum of $A_9^*$, the rank-five block below, a line of generator cost $9/10$ and $D-15$ lines of generator cost $11/10$. The cutoff is still two. Use six generators $v_1,v_2,w_1,\ldots,w_4$. Their Gram matrix is
\[
 G=I-\mathbf1\mathbf1^\top/6+aa^\top/24,
 \qquad a=(-2,-2,1,1,1,1)^\top .
\]
The matrix $8G$ is stored in `six.json`. The form dominates the projection off the constants and has precisely the constant kernel. Hence the sum of all six generators is zero, the first five generate freely, and a choice of phases represents a torus point exactly when the product of the six phases is one.

For a lift $x\in\mathbb Z^6$ set $x_6=0$ by this relation. Cauchy gives $x_i^2=(x_i-x_6)^2\le2x^\top Gx$, so the interior enumeration uses just $-1,0,1$ in the first five slots. Let $k=a^\top x$ modulo ten and $e=\sum x_i$ modulo two. The full nonzero list, grouped up to change of sign, is

| Cost | $k$ up to sign | $e$ | Count |
|---|---:|---:|---:|
| $7/8$ | 1 | 1 | 8 |
| $1$ | 2 | 1 | 4 |
| $11/8$ | 1 | 0 | 16 |
| $3/2$ | 0 | 1 | 12 |
| $3/2$ | 2 | 0 | 12 |
| $15/8$ | 3 | 1 | 8 |

Use $z$ and $\epsilon$ as in the earlier eight-site rule. For the equal rule take $z$ uniform on the fifth roots and $\epsilon$ again an independent uniform sign. **For both rules** put $z$ on the ten first-block generators, $\epsilon z^{-2}$ on $v_1,v_2$, $\epsilon z$ on each $w_j$, and $\epsilon$ on every line. The products in each block are one. The first block and the short line distinguish all parameter pairs.

For an interior character write $i$ for the first-block exponent modulo ten and $j$ for the signed line exponent. At most one line can occur, with $j=\pm1$, or set $j=0$ if none occurs. The value is $z^{i+k}\epsilon^{e+j}$. The script `six.py` enumerates the 25 triples $(i,k,(e+j)\bmod 2)$ for the shorter line and checks inclusion for every longer line. Whenever $e+j$ is even the exponent $i+k$ is $\pm1$ or $\pm2$ modulo ten. This proves all cancellations and the script also checks them by reduction modulo $\Phi_{10}$.

For the lower bounds use only the shorter line. Its span with its conjugate, the two block spans and the constant are mutually orthogonal, because the singleton costs are $9/10$ in the first block and at most one in the second, and all relevant mixed pairs are interior. As above let the three nonconstant dimensions be $r_0,r_1,r_2$ in the order line, first block, second block. The four $w_j$ columns are mutually bilinear-orthogonal at distinct indices, and each is bilinear-orthogonal to both $v$ columns. Indeed their pair sums have costs $3/2$ and $11/8$ respectively. Also every sum of three distinct $w_j$ costs $15/8$.

At $r_2<4$ at least one $w_j$ column $y$ has $\mathbb Ey^2=0$, giving the orthonormal pair $y,\bar y$. Thus $r_2\ge2$. At $r_2=2$ all six columns are proportional to $y$, by orthogonality to $y$ in the bilinear form. Now $y^6$ is constant and $\mathbb Ey^3=0$ by the triple equations. After rotation all six sixth roots have mass $1/6$ each, since powers one through five have zero mean, using conjugation. This conclusion holds for arbitrary positive masses.

Consequently $N\ge6$. For equal masses at sizes six through nine the first block cannot have rank two by the fifth-root argument. The second cannot have rank two at seven, eight or nine by the six classes. Dimension therefore excludes six and seven. At eight and nine both ranks must equal three, since at nine the line needs two dimensions. The four Newton cases above for the unchanged first block exclude these sizes. Thus $N_u=10$.

For arbitrary masses and $N\le7$, the rank of each block is at most three. We have the same six orthonormal unit-modulus functions and cap $1/6$ as before. Six rows would force equal masses. On seven rows at least one rank is two. If $r_2\ne2$, the first rank must be two and the line has rank one. The three-row side of the sign split then requires an equilateral triple of tenth roots as above.

If $r_2=2$, the six equal classes of $y$ have five single rows of mass $1/6$ and one class split into two rows. In $L^2(\mu)$ the six-dimensional span of the orthonormal functions contains the five single-row indicators, by equality in Bessel. It also contains the constant. These six functions (five indicators and the constant) span exactly the space of functions agreeing on the split pair. In particular the first block's isotropic column agrees there. At first rank two or three all ten first-block columns agree there as well, by the proportionality and inverse ninth power description already proved. The second block has rank two, so its columns also agree on the pair. The line and its conjugate agree there because the line column belongs to the six-tuple. All the mutually orthogonal spaces thus fit into six dimensions. This forces both block ranks to equal two. Merging the split pair now gives the first block on six equal rows, contradicting the fifth-root counts. This closes seven rows and proves $N_w=8$.

### A tilted dual in dimension thirteen

Keep the ten generators $u_i$ of $A_9^*$ and add four independent generators $w_1,w_2,w_3,b$. Their cross inner products will let us use one more phase, the character at $a=-w_1-w_2-w_3$, without increasing the dimension. Specifically let
\[
 s=(1,1,1,1,1,-1,-1,-1,-1,-1)^\top,\qquad
 h=(-193,-193,-193,707)^\top/6060.
\]
Use the following dual Gram matrix, with $J$ the all-ones matrix of size ten.
\[
 Q=\begin{pmatrix}I-J/10&sh^\top\\hs^\top&G\end{pmatrix},\qquad
 G=\frac1{6060}\begin{pmatrix}
 6270&-2551&-2551&-304\\
 -2551&6270&-2551&-304\\
 -2551&-2551&6270&-304\\
 -304&-304&-304&5242
 \end{pmatrix}.
\]
The matrix $K=G-10hh^\top$ is positive definite by its four leading minors. Completing the square gives the single relation $\sum u_i=0$, so omitting one of the $u_i$ leaves a lattice basis. Take the period dual to this lattice. For $D>13$ append $D-13$ mutually orthogonal generators of cost $3/2$, perpendicular to the displayed system.

**All interior modes.** Write the lift as $(x,t)\in\mathbb Z^{10}\times\mathbb Z^4$, first ignoring the appended generators, and set $P=I-J/10$. Its cost is
$\|Px+s(h^\top t)\|^2+t^\top Kt$.
Since $\max_i(K^{-1})_{ii}<9/2$, cost below two implies $|t_i|<3$. Completing the square the other way bounds the cost below by
$(1-10h^\top G^{-1}h)\|Px\|^2$,
where $h^\top G^{-1}h=460357391/17711586240<1/30$. Thus $(x_i-x_j)^2\le2\|Px\|^2<6$. Make the unique choice $\min x_i=0$. We need only $\{0,1,2\}^{10}$, sorted within each half of five positions and counted with the two multinomial multiplicities.

Use the two laws of $(z,\epsilon)$ in the previous subsection. Assign $z$ to the ten $u_i$ and $\epsilon z,\epsilon z,\epsilon z^{-2},\epsilon z$ to the last four generators. This gives $\epsilon$ at $a$ and we put $\epsilon$ on each appended generator as well. The relation holds and $z,\epsilon$ can both be recovered. For the 13-dimensional system write the phase as $z^k\epsilon^j$, with
\[
 k=\sum x_i+t_1+t_2-2t_3+t_4\pmod {10},\qquad j=\sum t_i\pmod2 .
\]
The 96 nonzero short representatives give 428 modes, distributed as follows.

| $k$ | $0$ | $1$ | $2$ | $3$ | $7$ | $8$ | $9$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| $j=0$ | 0 | 17 | 49 | 0 | 0 | 49 | 17 |
| $j=1$ | 66 | 43 | 51 | 21 | 21 | 51 | 43 |

The minimum cost is $292/505>1/2$, so an appended generator occurs only as a signed singleton. Every listed mean vanishes by the sign or by the first two $z$ moments. The script `tilted.py` checks the enumeration and the two sets of sums in the tenth cyclotomic field. This supplies rules of sizes eight and ten.

**Lower bounds.** Use the first block, the block of four and the single phase at $a$, of respective ranks $r_1,r_2,r_0$ including conjugates. All singletons, all signed pairs between groups and all sums of distinct generators within either block are interior, by substitution in $Q$. In addition, for $i<j$ in the first half take $e=-1$ and for $i<j$ in the last half take $e=1$. We have
\[
 |u_i+u_j+e b|^2=12110/6060,\qquad
 |u_i+u_j+e a|^2=10884/6060 . \tag{G}
\]
Each is strictly below two. These tests are checked for all pairs, including both signs across groups.

The constant and the three spans are mutually perpendicular. Each block has rank at least two by the bilinear argument above. When $r_2=2$ all four columns are proportional to a unit phase $y$ with $\mathbb E y^2=0$. The phase at $a$ is proportional to $y^{-3}$. The singletons and the difference $a-w_1$ then give vanishing moments of $y$ at powers one through four. If also $r_0=1$, then $y^6$ is constant and after rotation the six sixth roots have equal mass by conjugation and Fourier inversion.

For equal masses with $N\le9$ the first rank is at least three by the fifth-root argument. This excludes six rows and seven rows would require $r_2=2,r_0=1$, contrary to the six equal classes. At eight or nine the rank-three Newton calculation excludes $r_1=3$. At eight this leaves only $r_1=4,r_2=2,r_0=1$, again impossible by divisibility. At nine the sign case is impossible by parity, leaving $r_1=4,r_2=2,r_0=2$.

In this last case the first four power sums of the nine $y$ values vanish. Newton's identities force the first four nonleading coefficients of their monic polynomial to vanish. Conjugate reciprocity forces the next four to vanish, so after rotation these are exactly the nine distinct ninth roots. The constant and powers $\pm1,\pm3$ of $y$ leave only modes $\{2,-2,4,-4\}$ for each first-block column. In the Fourier expansion of its squared modulus, the difference $2-(-2)$ occurs only once modulo nine among these modes, as does $4-(-4)$. Since the modulus is one, each opposite pair has at most one nonzero coefficient. If two coefficients remain their two differences are distinct modulo nine, so the same argument leaves just one. Thus the columns are monomials up to phases.

Opposite modes cannot occur in different columns by bilinear orthogonality. Write $x=\pm2$, $v=\pm4$, with $n$ columns of mode $v$ and the others of mode $x$. The product relation requires $(10-n)x+nv=0\bmod9$. Checking $0\le n\le10$ gives $n=8$ with matching signs. Each half has at least three columns of mode $v$. For $v=4$ take two in the last half and for $v=-4$ take two in the first. The first equation of (G) requires a nonzero constant times $y^{\pm9}$ to have zero mean, a contradiction. This proves $N_u=10$.

For arbitrary masses on at most seven sites both block ranks are at most three. The bilinear argument gives an isotropic column in each block because each has more generators than its rank. With their conjugates, the constant and the phase at $a$ this gives six orthonormal functions of unit modulus. Hence six sites would have equal weights, already impossible. At seven, if $r_0=1$ and $r_1=2$ the three-row sign class would require an equilateral triple of tenth roots. If $r_0=1,r_1=3$, then $r_2=2$ and $y$ has the six equal classes. The five saturated indicators and the constant again force agreement on the split pair, exactly as in the preceding subsection. All first-block columns agree there by the rank-three description, and all other chosen columns agree there as well. This would put seven independent functions in a space of dimension six.

Finally if $r_0=2$ both block ranks must be two. Write $z$ for the first-block phase, with $z^{10}$ constant. By (G) in both halves, $z^2$ is orthogonal to $y,\bar y$ and to both phases at $\pm a$. It is also orthogonal to $1,z$ by the first two moments. These six dimensions have orthogonal complement spanned by $\bar z$ in the seven-dimensional space. Thus $z^3$ is constant, incompatible with $z^{10}$ constant and $\mathbb E z=0$. This proves $N_w=8$ in all the asserted dimensions.


### Twelve dimensions and a seventh-degree polynomial

Here we use a smaller second block. The axis will replace the mixed tests involving the fourth generator. In the equal case two stars of mixed pairs suffice. In the weighted case the remaining obstruction is a short interpolation problem on the circle.

**The lattice.** Use ten $u_i$ as before, now indexed $0,\ldots,9$, and just three more generators $w_1,w_2,w_3$. Put
\[
 s=(1,0,0,0,0,0,0,0,0,-1)^\top,\qquad h=(0,0,4)^\top/60,
 \quad G=\frac1{60}
 \begin{pmatrix}64&-31&-23\\-31&64&-23\\-23&-23&56\end{pmatrix}.
\]
The dual Gram matrix has blocks $P=I-J/10$, $sh^\top$, $hs^\top$, $G$ as in the preceding example. Use the axis $a=-w_1-w_2-w_3$. For dimension $D>12$ append $D-12$ mutually orthogonal generators perpendicular to this system, each of cost $3/2$.

Here $K=G-2hh^\top$ has positive leading principal minors. The form on an integral lift $(x,t)$ is $\|Px+s h^\top t\|^2+t^\top Kt$. Thus the only relation is generated by $\sum u_i=0$ and omitting $u_9$ gives a basis. The maximum diagonal of $K^{-1}$ is $4950/1931<9/2$, so $|t_i|<3$ for an interior mode. In the other direction completing the square gives a lower bound $(1-2h^\top G^{-1}h)\|Px\|^2$, where $h^\top G^{-1}h=22/1975$. Thus $(x_i-x_j)^2\le2\|Px\|^2<6$. Choose $\min x_i=0$ and sort the middle eight coordinates, with their multinomial multiplicities. This covers all possibilities.

As in the rank-thirteen construction, use $z$ on every $u_i$ and $\epsilon z,\epsilon z,\epsilon z^{-2}$ on the three $w_i$. Then $a$ and each appended generator have phase $\epsilon$. The two laws give distinct sites since $z$ and $\epsilon$ are recovered. For the twelve-dimensional lattice the phase is $z^k\epsilon^j$ with $k=\sum x_i+t_1+t_2-2t_3\bmod 10$ and $j=\sum t_i\bmod 2$. The exact enumeration in `twelve.py` gives 86 nonzero short representatives, with these counts after expanding the middle eight positions.

| $k$ | 0 | 1 | 2 | 3 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|
| $j=0$ | 0 | 14 | 47 | 0 | 0 | 47 | 14 |
| $j=1$ | 42 | 32 | 37 | 10 | 10 | 37 | 32 |

All 322 equations follow from the sign or the first two moments. The least cost is $1/2$, so a signed appended generator may occur only by itself, by strictness. This proves the upper bounds.

**Mixed equations.** The three groups are the ten generators, the three generators, and $a$. All singletons, signed pairs between different groups, and sums at distinct indices within each block have positive cost below two, checked by the Gram matrix. In addition,
\[
 |u_0+u_j+a|^2=|u_9+u_j-a|^2=118/60\qquad(1\le j\le8). \tag{G2}
\]
Call the three ranks $r_1,r_2,r_0$ as before. Disregard any appended columns in the converse. The constant and the three conjugation-closed spaces are mutually perpendicular. Both block ranks are at least two by bilinear orthogonality. At $r_2=2$ the three phases are proportional to a single phase $y$ with $\mathbb E y^2=0$, since three exceeds two. The phase at $a$ is proportional to $y^{-3}$. As before the first four powers of $y$ have mean zero. If also $r_0=1$, this gives six equally weighted classes of $y$.

**Equal masses.** For $N\le9$ the rank sum forces $N\ge6$, and $r_1=2$ would require divisibility by five. At seven rows $r_1\ge3$ forces $(r_2,r_0)=(2,1)$, impossible by the six classes. At eight and nine rows the Newton calculation above excludes $r_1=3$. At eight this again forces the six classes. At nine we have $r_0=2$ by parity, hence $(r_1,r_2)=(4,2)$. The nine values of $y$ are the ninth roots after rotation. The same squared-modulus calculation in modes $\{\pm2,\pm4\}$ shows that the ten first-block columns are monomials, eight of mode $v$ and two of mode $x$, with $(x,v)=(2,4)$ or $(-2,-4)$.

For the positive choice the star at 9 in (G2) spans nine indices. Among these there is at least one occurrence of each mode, so some edge has endpoints of different modes. Its sum with the exponent of the negative axis is $2+4+3=9$. This would force a nonzero constant to have mean zero. The negative choice uses the star at zero and gives $-9$. The verifier also checks all 45 choices of the two positions for each sign. This proves $N_u=10$.

**Arbitrary masses.** Suppose $N\le7$. If $r_1=3$ then $N=7$, $r_2=2$, $r_0=1$. As in the five-dimensional factor, the orthonormal six-tuple forces the five saturated single rows and the constant to span its space. The first-block isotropic phase is constant on the split pair and therefore so are all first-block phases, by their rank-three description. The six classes of $y$ give the same conclusion for the other groups. The resulting space has dimension at most six, contradicting $1+3+2+1=7$.

Thus $r_1=2$ and the first phases are proportional to a tenth-root valued $z$. Write $A$ for the phase at $a$. By the signed pairs and (G2),
\[
 \mathbb E z=\mathbb E z^2=0,\qquad
 \mathbb E A z^k=0\quad(-2\le k\le2). \tag{G3}
\]
If $r_0=1$, rotate $A$ to a balanced sign. On each side $z$ has both first moments zero, so $1,z,\bar z$ require at least three rows. At three they force equal conditional masses by Bessel, requiring an equilateral triangle of tenth roots. Hence each side needs four. This avoids any need for an isotropic second-block column when $r_2=3$.

If $r_0=2$ then $N=7$ and $r_2=2$. Now $1,z,\bar z,y,\bar y,A$ are orthonormal, so all masses are at most $1/6$. The 1142 marginal exclusions in `seven.py` apply. On the first surviving list $(0,0,2,4,4,7,7)$ there are four distinct roots. After grouping rows with the same root, the last five equations in (G3) contain an invertible Vandermonde system on these four values. The mass times $A$ at the singleton index 2 would be zero.

For the second list $I=(0,1,2,4,5,7,8)$ put $z_i=\zeta^i$ and $D(t)=\prod_{i\in I}(t-z_i)$. After multiplication of the coefficients by $z_i^{-2}$ the last five equations in (G3) have powers zero through four. Their nullspace has dimension two and consists of the vectors
\[
 \frac{\alpha+\beta z_i}{D'(z_i)}\qquad(i\in I).
\]
Indeed interpolation of each monomial of degree at most five at the seven roots gives zero as its coefficient of degree six. Thus $B_i=p_i^2|D'(z_i)|^2=|\alpha+\beta z_i|^2$ is a constant plus a first harmonic. With $c_*=\cos(\pi/5)$ and using the antipodes at 0 and 5,
\[
 (B_0+B_2)/2=c_*B_1+(1-c_*)(B_0+B_5)/2 . \tag{G4}
\]

Reflect the masses about index 1 and average with the original masses. Let $a,b,c,d$ be the masses per root at distances $1,0,3,4$ respectively from that index. Normalization and the real parts of the two centered moments give
\[
 a=1/2-(1+\sqrt5/2)c,\qquad b=(1+\sqrt5)c-\sqrt5/5,
 \qquad d=\sqrt5/10-c/2 .
\]
The three-by-three system for $a,b,d$ is nonsingular. Thus $a=(p_0+p_2)/2>.14$ and $p_1=b<.10$ since $c\le1/6$. At $0,1,2,5$ the squares $|D'|^2$ in order are
\[
 50-10\sqrt5,\quad (15+5\sqrt5)/2,\quad 50-10\sqrt5,\quad 30+10\sqrt5 .
\]
They follow by multiplying $2-2\cos((i-j)\pi/5)$ over the other roots. With $2.236<\sqrt5<2.237$, the left side of (G4) exceeds $27(.14)^2$ by convexity, whereas the right side is below $14(.10)^2+(28+53)/(2\cdot36\cdot5)$ since $c_*>4/5$. The difference of these bounds is $821/5000>0$. This excludes seven rows and proves Theorem 2.


### Two obstructions in dimension eleven

We give two limitations of the preceding construction. Neither rules out a different period or a different choice of phases. In both arguments use the weighted law from §2. The raw third moment of $z$ is $1-\sqrt5+4\cos(6\pi/5)=-2\sqrt5$. In particular a nonzero frequency with phase $1$ or $z^{\pm3}$ must have cost at least two.

**Compressing the first block.** Try to replace the ten generators by nine with $2v+\sum_{i=1}^8 b_i=0$, all with phase $z$, while keeping all 28 ordinary sums $b_i+b_j$ below cost two. No choice of metric works. Indeed every $v+b_i+b_j$ has phase $z^3$, and hence is nonzero and costs at least two. Yet
\[
 \sum_{i<j} (|v+b_i+b_j|^2-|b_i+b_j|^2)
 =28|v|^2+14\left\langle v,\sum b_i\right\rangle=0 .
\]
This is why the $(2,1^8)$ block in the earlier examples plays a different role.

**Compressing the second block.** Keep the ten $u_k$ with Gram matrix $P$ and three distinct $w_i$ with the prescribed phases $\epsilon z,\epsilon z,\epsilon z^{-2}$. Require all signed pairs between blocks to have cost below two. Write $h_i$ for the orthogonal projection of $w_i$ on the first span, $q_i=|w_i|^2$, $L=11/10$ and $x_i=L-q_i$. Thus $x_i>0$ and $|\langle u_k,h_i\rangle|<x_i/2$ for every $k$. Suppose
\[
 |h_i|^2\le x_i^2/2 .
\]
This covers the case of at most two nonzero inner products $\langle u_k,h_i\rangle$ for each $i$, as in the twelve-dimensional construction. Indeed $|h_i|^2=\sum_k\langle u_k,h_i\rangle^2$ because the $u_k$ form a Parseval frame on their span.

We claim the projected Gram matrix on the orthogonal complement has rank three. For two different indices put $x=x_i,y=x_j,s=x+y,p=xy$. The difference $w_i-w_j$ is nonzero and has phase $1$ or $z^{\pm3}$. Thus $|w_i-w_j|^2\ge2$ and $q_i+q_j\ge1$, giving $s\le 2L-1$. In particular
\[
 |h_i+h_j|^2\le s^2/2\le(2L-1)^2/2<9/10 .
\]
Consequently none of the ten sums $w_i+w_j+u_k$ is zero. Each has phase $1$ or $z^3$. Averaging their costs gives $|w_i+w_j|^2\ge L$. Adding the sum and difference bounds yields $s\le 2L-(2+L)/2=13/20$.

Let $R$ be the Gram matrix of the three $w_i-h_i$. Then
\[
 R_{ii}\ge L-x-x^2/2>0,\qquad 2|R_{ij}|\le L-s+p .
\]
For the second inequality use $2|\langle w_i,w_j\rangle|\le q_i+q_j-L$ and the bound on the projections. We have
\[
\begin{aligned}
 &(L-x-x^2/2)(L-y-y^2/2)-(L-s+p)^2\\
 &\qquad =11s/10-31s^2/20+5sp/2-p/10-3p^2/4
 \ge (61/800)s>0 .
\end{aligned}
\]
Here $p\le s^2/4$ makes $5sp/2-3p^2/4$ nonnegative. Use the same bound on $p$ in $-p/10$ and then $s\le13/20$. After normalizing the diagonal of $R$ to one, every off-diagonal entry has modulus less than $1/2$. Strict diagonal dominance gives positive definiteness. Thus the total dimension is at least $9+3=12$. The function `compression` in `twelve.py` checks the moment, multiplicities, polynomial identity and margin.

### A strict gap in dimension eleven and rigidity at four sites

**Theorem 2a.** At squared cutoff 2 take the dual to be
\[
 A_9^*\oplus\sqrt{11/10}\,\mathbb Z^{D-9},\qquad D\ge9.
\]
Then $N_w=4$ and $N_u=5$. Up to translation and reordering, every optimal weighted rule projects on the first block to the same four-site rule. In particular the strict inequality holds in dimension eleven, with short frequencies spanning that dimension.

The only short nonzero modes of the first block are the generators and the sums of two different generators, with their negatives. Their costs are $9/10$ and $8/5$. A signed generator of a line occurs alone, since $11/10+9/10=2$. Thus there are $110+2(D-9)$ equations counting both signs. Use the four values of $z$ with the earlier raw masses, assigning the same $z$ to every generator, including the lines. This meets the product relation and both moments. For equal masses use all five fifth roots in the same way.

For the converse the bilinear argument gives at least three rows. At three the block has rank two, giving a phase on rotated tenth roots with zero first and second moments. The orthonormal triple $1,z,\bar z$ forces equal masses and hence an equilateral triple, which is impossible.

Consider four rows with arbitrary masses. The first rank is two or three. By the rank-three description, after absorbing column constants, there are nine copies of $z$ and one of $z^{-9}$. The same description applies in rank two since $z^{10}$ is then constant. Write $m_j=\mathbb E z^j$. We have
\[
 m_1=m_2=m_8=m_9=0. \tag{G5}
\]
There must be four different $z$ values. With at most three, orthonormality would again give an equilateral triple, on which $z^9$ is constant.

Rotate the four roots to make their monic polynomial have constant term $-1$. Put $a=m_3$ and $b=\bar a$. Conjugate reciprocity and the means of the polynomial divided by $z^2$ and $z$ give
\[
 p(v)=v^4+bv^3-av-1.
\]
Indeed the middle coefficient is zero and the linear coefficient is $-m_3$. Thus $m_j=-b m_{j-1}+a m_{j-3}+m_{j-4}$. With $r=ab$ we obtain
\[
 m_8=(r-1)(3r-b^4-1),\qquad m_9+b m_8=a^3-b(1-r)^2. \tag{G6}
\]
Consequently $a\ne0$ and $a^4=r(1-r)^2>0$. Taking absolute values gives $r=(1-r)^2$, with $0<r<1$. Hence $|a|=c=(\sqrt5-1)/2$. Multiplication of all four roots by a fourth root of unity preserves the constant term and multiplies $a$ by its cube. Choose $a=-c$. The polynomial is now
\[
 (v^2-1)(v^2-cv+1),
\]
so its roots are precisely $1,-1,\zeta^2,\zeta^8$. The four consecutive moments of indices $-1,0,1,2$ determine the masses uniquely by the Vandermonde determinant. The displayed four-site rule already gives them. The column constants have product one after this last normalization, since $z^{10}=1$. They can therefore be removed by a translation on the block. This proves the rigidity assertion and excludes equal weights at four by the unequal masses. No uniqueness is needed on the appended lines. Here $c=2\cos(2\pi/5)$, twice the cosine used earlier in the raw moment computation. The script `eleven.py` checks the mode list, the recurrence, the factorization and the cyclotomic sums.

### A family with equal and weighted minima eight

The following complementary result concerns the stronger eight-versus-ten question. It excludes a whole range of two perpendicular extra generators as a way of producing this gap.

**Theorem 2b.** Keep $A_9^*$ and append two perpendicular generators orthogonal to it of costs $b,c$ with
\[
 11/40\le b<2/5,\qquad 11/10-b\le c<11/10 .
\]
In dimension eleven at squared cutoff 2 both minima are eight.

Write $W,A$ for the phases on these two generators. A mode has a first part of type zero, one signed generator, or a signed sum of two distinct generators. Write $l,t$ for the coefficients on the two lines. Since $9b\ge2$ and $4c\ge2$, we have $|l|\le2$, $|t|\le1$. With one first generator, $4b+9/10\ge2$ and $b+c+9/10\ge2$ leave at most a single signed line generator. With two first generators the only possibility besides zero on the lines is $l=\pm1,t=0$. It is interior because $8/5+b<2$. With zero first part we may include the full rectangle except the origin. This includes all four corner tests even when $4b+c\ge2$ and they are unnecessary. The resulting three counts are $14,100,270$.

For a weighted rule set all first phases to $z$ and take $W=\epsilon z$, $A=\epsilon$. When $l+t$ is odd the sign cancels. Otherwise the remaining power of $z$ is one of $\pm1,\pm2$. For an equal rule take $y$ uniform on the eighth roots. Put $y^5$ on four first generators, $y^{-2}$ on the other six, and use $W=y$, $A=y^4$. The relation holds since $4\cdot5-6\cdot2=8$. Each of the listed modes has nonzero exponent modulo eight. For the last type the pair sums before an overall sign are $10,3,-4$, none of which vanishes after addition of $0,1,-1$ modulo eight. For the singletons the exponents $5,-2$ avoid $0,\pm1,4$ modulo eight. In the rectangle $l+4t$ is a multiple of eight only at the origin. Both assignments give eight distinct sites.

For the lower bound the constant, the first span, the span of $W,\bar W$ and the span of $A,\bar A$ are mutually perpendicular. The $W$ pair is orthonormal since $4b<2$. At most seven rows therefore allow just the rank triples $(2,2,1),(2,2,2),(3,2,1)$ in this order of nonconstant spans. An isotropic first column and its conjugate give the six unit-modulus orthonormal functions with $1,W,\bar W,A$. In particular the mass cap is $1/6$. At six the first rank is two and the masses are equal, contrary to divisibility by five.

At seven and first rank two use the rotated tenth-root phase $z$. The mixed tests just listed give $\mathbb E W z^j=0$ for $-2\le j\le2$. The marginal enumeration and interpolation in (G3)–(G4) apply with $W$ in place of the axis there. They use only these five tests, the two zero moments of $z$ and the cap $1/6$. At first rank three, rotate $A$ to a balanced sign. Its three-row side is saturated by the cap. Every first column has mean zero on that side by the signed pairs. The nine proportional columns thus give an equilateral triple, so the tenth, proportional to $z^{-9}$, is constant there. This contradiction completes the proof.


## 3. Spline and radial bounds for the doubled Park cell

**Theorem 3.** At strict squared cutoff 1 on $4\mathbb Z^{12}$,
\[
 65657\le N_w\le N_u\le98304.
\]
If all sites must belong to one translate of the integer grid the lower bound becomes 91155. On $2\mathbb Z^{12}$ the minimum for either mass convention is 24.

### Polynomial and signs

For a difference coordinate $\Delta$ set $t=\cos(\pi\Delta/2)$ and
\[
 C(t)=(t,2t^2-1,4t^3-3t,8t^4-8t^2+1)=(t,q,r,w).
\]
These entries are the first four cosine harmonics. Define $M_{ijkl}$ as the coefficient of $s^iu^jv^kz^l$ in
\[
 \prod_{a=1}^{12}(1+t_a s+q_a u+r_a v+w_a z).
\]
Every mean is nonnegative by sign averaging squared Fourier moduli, and vanishes for $0<i+4j+9k+16l<16$. Take $P=\sum b_{ijkl}M_{ijkl}$ using the `quartic` array in `park.json`. Indices are nonnegative with total at most 12, $l\le1$ and $k\le2$. The order is increasing $l$, then $k$, then $j$, then $i$ fastest. The verifier checks $b_{0000}>0$ and every coefficient of cost at least 16 is nonpositive, including all the fourth-harmonic terms. Thus $\mathbb EP\le b_{0000}$.

### Covering the whole curve

Divide the interval at the knots $(-100,-57,0,57,100)/100$. On a subinterval $[a,b]$ and for $0\le j\le4$, form a list of $4-j$ copies of $a$ and $j$ copies of $b$. Replace each $t^m$ in $C$ by the average of products over all $m$-subsets of this list, obtaining $C_j$. For $t=(1-u)a+ub$,
\[
 C(t)=\sum_{j=0}^4\binom4j(1-u)^{4-j}u^j C_j .
\]
Indeed four independent choices of $b$ with probability $u$, otherwise $a$, have just this distribution of counts. The expected product on any $m$ distinct slots is $t^m$. In particular $C_0=C(a)$, $C_4=C(b)$, $C_1=C(a)+(b-a)C'(a)/4$ and $C_3=C(b)-(b-a)C'(b)/4$.

The endpoints $C(-1),C(1)$ and the three interior controls of each interval suffice. At an interior knot $b$ shared by $[a,b],[b,c]$, write $L$ for the last interior control on the left and $R$ for the first on the right. The exact convex combination
\[
 C(b)=\frac{c-b}{c-a}L+\frac{b-a}{c-a}R
\]
recovers the omitted endpoint. All 14 controls are rational.

The independent `coverage` routine decodes each control using a positive denominator and checks both extreme endpoints, each reconstructed knot, both derivatives with the interval scaling, and the Bernstein identity at $u=j/(m+2)$ for $1\le j\le m+1$ in degree $m$. These distinct interior evaluations determine an identity of degree at most $m$. The code checks nonnegative weights and unit sums. It applies the same tests in degrees two and three for the earlier continuous bounds. Replacing any interior control of either current or previous hull with the first endpoint fails these tests.

### Integer contraction

The polynomial is affine in each coordinate tuple separately and symmetric under permutations of the tuples. Convex interpolation reduces nonnegativity to sorted multisets of controls. For a control $(x,y,z,w)/D$ with $D>0$ the update after one substitution and clearing its denominator is
\[
 b'_{ijkl}=D b_{ijkl}+x b_{i+1,j,k,l}+y b_{i,j+1,k,l}
           +z b_{i,j,k+1,l}+w b_{i,j,k,l+1}.
\]
This follows by removing one factor of the generating product. Missing entries are zero. The verifier evaluates all $\binom{25}{12}=5200300$ multisets. They give nonnegative values, so $P$ is nonnegative on the whole torus. On the diagonal each tuple is $(1,1,1,1)$ and the coefficient multiplicities are multinomial. Therefore
\[
 N\ge \frac1{\sigma}\ge\frac{P(1,\ldots,1)}{b_{0000}}
 =\frac{61653982866929097695}{1000000010000000}
 =\frac{12330796573385819539}{200000002000000}.
\]

### A quartic spline and mixed terms

For the improved bound use the same generating product with the 590 coefficients of `spline.json` in the order above, now with
\[
 k\le3,\quad l\le2,\quad k+l\le3,\quad i+4j+9k+16l\le64.
\]
The same total degree limit of twelve holds. The omitted terms have coefficient zero. The sign check for cost at least 16 is unchanged, including all the mixed third and fourth harmonics.

Take the 21 knots $-1,-9/10,\ldots,9/10,1$ and add three further copies of each extreme, giving $t_0,\ldots,t_{26}$ in increasing order with repetitions. For $i=0,\ldots,23$ polarize the quartic curve on the consecutive four slots $t_i,\ldots,t_{i+3}$ by the subset rule above. These are the 24 spline controls.

For an independent check of the hull, on $[t_{j+3},t_{j+4}]$ start with controls $j$ through $j+4$, $0\le j<20$. At step $r=0,1,2,3$ replace each consecutive pair in the current list by its linear interpolation with right weight
\[
 (x-t_{j+i+r})/(t_{j+i+4}-t_{j+i+r}),\qquad 0\le i<4-r .
\]
Each denominator is positive and the weights lie in $[0,1]$ throughout the interval by the knot comparisons. This procedure replaces one slot by $x$ per step. Independently of that description, the verifier checks the result against the curve at both endpoints and five equally spaced interior values on each interval. The computed polynomial has degree at most four, so this establishes equality on the entire interval. All 24 decoded controls are rational with common denominator 15000.

The remaining finite check has $\binom{35}{12}=834451800$ sorted products. To keep this check sequential and practical, `spline.py` and `contract.c` use integer lower bounds for the contractions. Write $S=2^{14}$ and take each control as an integer row $(15000,x,y,z,w)$. In the first eleven substitutions form the same five-term integer dot product as above and take the floor after division by $S$. In the last substitution keep the integer dot product unchanged. With the floors omitted this procedure gives exactly $15000^{12}P/S^{11}$.

For each coefficient carry an absolute error bound starting at zero. For each dot product apply the row of componentwise absolute maxima of the 24 integer rows to the corresponding five previous bounds, using zero for missing terms. If the result is $b$ and a floor follows, replace it by $\lceil(b+S-1)/S\rceil$. Indeed the local rounding error is at most $(S-1)/S$, even for negative entries. Keep $b$ at the last step. The resulting error bound is $135234461080$. All final dot products are at least this threshold, proving $P\ge0$. Separately apply the same propagation to the absolute input coefficients, using $\lceil b/S\rceil$ at a floor, to bound the magnitude of every stored value. The peak bound is $196705169638274945<2^{63}$. Every sum of absolute products is below $2^{127}$ before a shift. The verifier checks both limits before starting the C traversal, which uses signed 128-bit intermediates and checks the arithmetic shift convention at compile time.

The diagonal multinomial sum gives
\[
 N\ge \frac{650852879963827816}{10012300000000}
 =\frac{1378925593143703}{21212500000},
\]
with ceiling 65006. This argument covers arbitrary real sites and positive masses.


### A correction in the first harmonic

For a sharper certificate change only the thirteen coefficients $b_{i000}$ of the spline polynomial. In increasing $i$ add the following integers, already included in `raised.json`.
\[
\begin{aligned}
 (&-9569468172,48501046,303664932,147848510,220908324,\\
  &225500310,184171060,240666750,214841748,120548918,\\
  &340064388,148599550,829940804).
\end{aligned}
\]
Every nonconstant changed term has cost at most twelve, hence zero expectation. The change lowers the constant while increasing the diagonal. The former nonnegativity check alone would no longer suffice. The verifier repeats the entire 834451800-product traversal with the new array, the same error threshold and a new peak magnitude bound of $196705332746416983$. Thus
\[
 N\ \ge\ \frac{650853730197733480}{10002730531828}
   =\frac{162713432549433370}{2500682632957},
 \qquad 65067<\frac{162713432549433370}{2500682632957}<65068.
\]
This proves a continuous lower bound of 65068 before the radial refinement.

On the Python side the two `ctypes.Structure` arrays use five signed 64-bit fields for each point and five signed 32-bit fields for each row. Field order, offsets and sizes are checked before calling the corresponding C structs. A compile-time test checks the actual shift by 14, including flooring negative nonmultiples. Both runs use `_Static_assert` checks on the arithmetic widths, the layouts shared with Python, signed shift behavior and counter capacity. Each prefix corresponds to a subcollection of the sorted products, so a partial count cannot exceed the full count. All subscripts and table lengths are bounded before conversion. In the last loop the code increments the count only after actually testing a product. Failure returns zero and propagates up the recursion. The independent binomial count therefore checks the terminal endpoint as well. The script `ubsan.py` builds the same kernels with undefined-behavior sanitization and stops at the first diagnostic.


### A radial certificate on the integer shells

We can improve the bound further by using the squared lengths of the integer frequency numerators directly. Let $P$ be a degree-55 polynomial and $f(v)=\exp(-|v|^2/2)P(|v|^2)$ on $\mathbb R^{12}$. For the Fourier transform with kernel $\exp(-\mathrm i v\cdot u)$, write
\[
 \widehat f(u)=(2\pi)^6\exp(-|u|^2/2)Q(|u|^2).
\]
In ascending powers, if $P(t)=\sum p_k t^k$ the coefficients of $Q$ are
\[
 q_j=(-1)^j\sum_{k\ge j}2^{k-j}\frac{k!}{j!}\binom{k+5}{j+5}p_k . \tag{P1}
\]
Indeed multiplication by $|v|^2$ transforms to the negative Laplacian. On the polynomial part after removing the Gaussian this acts as
$-4t\,\partial_t^2+(4t-24)\partial_t+12-t$.
Starting with 1, induction gives (P1), including the factor $(2\pi)^6$ from the Gaussian integral.

Suppose $P(0)>0$, $P(m)\le0$ for every integer $m\ge16$ and $Q(t)\ge0$ on $[0,\infty)$. The series
\[
 K(x)=\sum_{n\in\mathbb Z^{12}} f(n)\exp(2\pi\mathrm i n\cdot x/4)
     =\sum_{a\in\mathbb Z^{12}}\widehat f(2\pi(a-x/4))
\]
converges absolutely on both sides. Poisson summation here also follows by integrating the periodized transform against each character and using Fourier inversion for the Gaussian and its derivatives. Hence $K(x)\ge0$ and $K(0)\ge(2\pi)^6 Q(0)$. The interior equations kill every nonconstant term below cost 16 and all remaining coefficients are nonpositive. For independent sites $x,y$ this gives
\[
 P(0)\ge\mathbb E K(x-y)\ge \sigma K(0),\qquad
 N\ge(2\pi)^6 Q(0)/P(0) . \tag{P2}
\]

Here are the full interpolation data, also in `radial.json`. Use
\[
\begin{aligned}
 X={}&(16,28,29,41,42,54,55,66,67,79,80,92,93,105,106,\\
      &\quad 118,119,132,133,148,149,166,167,186,187,213,214),\\
 Y={}&(1568,2791,4040,5271,6518,7755,9011,10263,11574,\\
      &\quad 12945,14464,16160,18150,20707).
\end{aligned}
\]
Take $P(t)=R(t)\prod_{a\in X}(a-t)$, with $\deg R\le28$. Impose $Q(h/100)=Q'(h/100)=0$ for every $h\in Y$ using (P1). The resulting rational system of 28 equations in 29 unknowns has nullity one. Take the primitive integer solution with $R(0)>0$. The script `radial.py` checks the equations, the double application of (P1), and the exact division
\[
 Q(t)=S(t)\prod_{h\in Y}(h-100t)^2 .
\]
Both $R$ and $S$ are strictly positive on the nonnegative half-line. For a polynomial $A$ of degree $d$ with coefficients $a_i$, set $t=100z/(1-z)$ and multiply by $(1-z)^d$. The Bernstein coefficients on $[0,1]$ are $100^i a_i/\binom di$. Bisect at the midpoint whenever any coefficient is nonpositive. For each polynomial all coefficients are strictly positive on the resulting three leaves, at maximum depth two. This proves the assertion. The factor $16-t$ has the required sign on integers at least 16. Every other factor of $P$ outside $R$ belongs to a consecutive pair whose product is nonnegative at every integer. This use of integral shells allows the sign to vary strictly between consecutive integers.

Finally bound $\pi=16\arctan(1/5)-4\arctan(1/239)$ by alternating series. The identity follows by taking the tangent of $4\arctan(1/5)-\arctan(1/239)$, which lies in $(0,\pi/2)$ and has tangent one. Use 12 and 13 terms for the first arctangent, 5 and 6 for the second. The rational bounds in (P2) give
\[
 65413.047<(2\pi)^6Q(0)/P(0)<65413.048 .
\]
Thus $N\ge65414$. This argument and the spline computation are independent.


### Two radial polynomials distinguished by parity

We can improve (P2) by separating the even and odd integer shells. Let $p,a$ be two polynomials and $q,r$ their respective transforms under (P1). In the series for $K$ replace $f(n)$ by
\[
 e^{-m/2}\big(p(m)+(-1)^m a(m)\big),\qquad m=|n|^2.
\]
Since $m\equiv\sum n_i\pmod2$, the second term is the kernel for $a$ translated by $2\mathbf1$ on the torus. If $q,r\ge0$ on the nonnegative half-line, both periodizations are nonnegative everywhere. We can retain just the zero translate for $q$ in bounding the diagonal from below. If also $p(0)+a(0)>0$ and $p(m)+(-1)^m a(m)\le0$ for integers $m\ge16$, the expectation argument gives
\[
 N\ge (2\pi)^6\frac{q(0)}{p(0)+a(0)} . \tag{P3}
\]
This uses no assumption that the sites themselves lie on a grid.

Here are exact specifications for the two degree-39 polynomials. For each of the two rows $c$ in `parity.json`, first $p$ and then $a$, use the coefficients
\[
 [t^i]f(t)=(-1)^i\frac{39!}{i!}\sum_{j=i}^{39}\binom{j+5}{j-i}c_j.
\]
These are integer combinations of scaled generalized Laguerre polynomials. The verifier uses (P1) directly and checks that it gives the same expression with $c_j$ replaced by $(-1)^j c_j$. It also checks inversion. The common scale cancels in (P3).

The 218 integer substitutions from 16 through 233 give strictly negative coefficients after removing the Gaussian. In the translated power basis at 234 all coefficients of $q,r,-p-a,-p+a$ are strictly positive, so all four half-line tests beyond that point hold. On $[0,234]$, for $f=q,r$ substitute $t=234z$ and take the degree-39 Bernstein coefficients multiplied by $39!$. The entry at $j$ is
\[
 j!(39-j)!\sum_{i\le j}[t^i]f(t)\,234^i\binom{39-i}{j-i}.
\]
Bisect by adjacent averaging when necessary, clearing a common positive power of two at each split. The checker `parity.py` obtains positive lists on 49 leaves at maximum depth 15 for $q$ and 44 leaves at maximum depth 14 for $r$. With the same rational bounds on $\pi$ as in (P2) we get
\[
 65646.162<(2\pi)^6 q(0)/(p(0)+a(0))<65646.163 .
\]
Consequently $N_w\ge65647$.


### Raising the two degrees to fifty-one

In (P3) use the two rows of `higher.json` in the same order. In full, for each row form
\[
 F(t)=\sum_{i=0}^{51}(-1)^i\frac{51!}{i!}
 \left(\sum_{j=i}^{51}\binom{j+5}{j-i}c_j\right)t^i .
\]
Take $p,a$ to be the resulting polynomials, and compute $q,r$ by (P1). We use the integral coefficients as stored without decimal conversion. The table below gives all the sign checks. In the last column the root interval has depth zero.

| Polynomial | Test set | Result | Maximum depth |
|---|---|---:|---:|
|$p(m)+(-1)^m a(m)$|integers $16\le m<295$|279 negative values| |
|$q(t)$|$[0,295]$|83 positive Bernstein lists|14|
|$r(t)$|$[0,295]$|92 positive Bernstein lists|14|
|$q,r,-p-a,-p+a$|$[295,\infty)$|4 positive translated lists| |

The tail lists are the coefficients in powers of $t-295$, so positivity on the closed half-line follows term by term. For the finite intervals `parity.py` uses the conversion to Bernstein form in the proof of (P3), with 51 and 295 in place of 39 and 234. More explicitly the scaled entry at $j$ is
\[
 j!(51-j)!\sum_{i=0}^j [t^i]F(t)\,295^i\binom{51-i}{j-i}
\]
when $F$ is the polynomial under test. At each split of a list $v_0,\ldots,v_{51}$, take successive adjacent sums. From the list after $l$ sums record its first and last entries times $2^{51-l}$. Reading the first entries forward and the last entries backward gives the two child lists, scaled by the same positive number. This is the midpoint Bernstein subdivision identity. The leading and constant terms are checked directly, as are inversion and the change $c_j\mapsto(-1)^jc_j$ for both transforms.

The rational bounds on $\pi$ already proved give
\[
 65656.331<(2\pi)^6\frac{q(0)}{p(0)+a(0)}<65656.332 . \tag{P4}
\]
Thus every rule has at least 65657 sites. The periodization argument at (P3) uses only the indicated nonnegative terms on the diagonal. The upper construction in §5 uses all 98304 sites.


### Earlier bounds and the grid

The array `cubic` has $l=0$, $k\le1$ and 169 entries. Use the first three harmonics and the knots $(-100,-66,-28,25,66,100)/100$. With $h=(b-a)/3$ the two interior controls are $C(a)+hC'(a)$ and $C(b)-hC'(b)$ in these three coordinates. The same knot rule leaves twelve controls. The 1352078 multisets give $6012876427298546439/100000010000000$ and ceiling 60129.

The `old` and `grid` arrays have $k=l=0$. For `old` use `oldknots` divided by 100 and the two endpoints together with one quadratic control $((a+b)/2,2ab-1)$ per interval. The 646646 multisets give $5014121619501581047/100000100000000$ and ceiling 50142. For an integer-grid translate, differences are integral, so the three pairs $(-1,1),(0,-1),(1,1)$ exhaust $(t,q)$. The 91 sorted lists give $1823099350833221387/20000000200000$ and ceiling 91155. Both upper constructions appear in §5.

## 4. Nine dimensions

**Theorem 4a.** At strict squared cutoff $R^2=1$ on $2D_9$, with $D_9$ the integer even-sum lattice,
\[
 \sigma\le4643/200000=23215/1000000,\qquad 44\le N_w\le N_u\le48 .
\]
This is the T145 bound. We replay the T119 mass cap, vary a projection coefficient to sharpen it, then improve the constant further in Theorems 4e and 4f. We also prove the exact minimum on two translates and a quantitative constraint on high second-harmonic correlations.

### Moments

Use $z_i(x)=e^{\pi i x_i}$. Reciprocal vectors have quarter numerators either all even or all odd, by testing doubled coordinate differences and $4e_i$. The even interior equations kill products of $z_i^{\pm1}$ on one through three distinct indices. The odd ones have numerators all $\pm1$ since $9+8>16$. For independent samples define
\[
 c_i=\cos(\pi(x_i-y_i)),\quad q_i=2c_i^2-1,\quad
 H=\prod_i\cos(\pi(x_i-y_i)/2).
\]
The odd modes give $\mathbb EH=0$ by averaging the signs. Define
\[
 E_j=e_j(c),\quad T_j=e_j(q),\quad P_j=\sum_i q_i e_j(c_{\ne i}).
\]
Here $e_j$ denotes the elementary symmetric polynomial with $e_0=1$. Every squarefree product of $c$'s and $q$'s on disjoint indices has nonnegative mean by sign averaging squared Fourier moduli. In particular the first three positive-degree $E_j$ have mean zero.

Put
\[
 S=E_9+8E_8/9,\quad U=(E_8+2E_7)/9,\quad
 M=\mathbb EE_9,\quad A=\mathbb EE_8,\quad G=1-M-A.
\]
Write $a_i,b_i$ for the means of $\prod_{\ell\ne i} c_\ell$ and $q_i\prod_{\ell\ne i}c_\ell$. Put $B=\sum b_i=\mathbb E P_8$, $d_i=|\mathbb E_x z_i^2|$, $\mathcal D=\sum d_i^2=\mathbb E P_0$, $V=\sum(a_i-A/9)^2$.

### Projection estimate

Fix $i$. For $j\ne i$ take $u_j=z_j^{\epsilon_j}$ with independent uniform signs, $u_0=1$ and $F=\prod_{j\ne i}u_j$. Use three families indexed by $0$ and $j\ne i$,
\[
 u_j,\qquad z_i u_j,\qquad \bar z_i u_j .
\]
Each is orthonormal and the first is perpendicular to both others by the short modes. Denote projections of $F$ by $\Pi_0 F,\Pi_+ F,\Pi_- F$ and the coefficient lists of the last two by $X,Y$. Put $s=(\|X\|^2+\|Y\|^2)/2$ and $u=\|\Pi_0 F\|^2$. Taking the squared norm of $F-\Pi_0 F-(\Pi_+ F+\Pi_- F)/2$ and using Bessel separately gives
\[
 3s+2u-2\le\Re\langle \Pi_+ F,\Pi_- F\rangle,\qquad s+u\le1 .
\]
Averaging over signs and the index sends $s,u$ to $\mathbb ES,\mathbb EU$ by counting the deleted indices. Thus $G\ge0$.

For the diagonal of the cross term use multiplication $W$ by $z_i^2$, $g=\mathbb E_x z_i^2$ and $R_\pm=F-\Pi_\pm F$. Since $W$ carries the minus family onto the plus family,
\[
 \Re(\bar g X^*Y)=d_i^2-\Re(\bar g\langle R_+,WR_-\rangle).
\]
For unit vectors $a,b$ with $\langle a,b\rangle=d\in[0,1]$ and $\langle a,y\rangle=\langle b,x\rangle=\alpha$ one has
\[
 d\Re\langle y,x\rangle\ge
 (|\langle b,y\rangle|^2+|\langle a,x\rangle|^2-\|y\|^2-\|x\|^2)/2+|\alpha|^2 .
\]
For $d<1$ expand $y$ along $a,(b-da)/\sqrt{1-d^2}$ and $x$ along $b,(a-db)/\sqrt{1-d^2}$. With second coefficients $p,q$ and perpendicular parts $Y',X'$ the difference is $d^2|p-q|^2/2+(\|Y'\|^2+\|X'\|^2)/2+d\Re\langle Y',X'\rangle\ge0$. At $d=1$ project onto the common line.

Use $a=1,b=\lambda W1,y=R_+,x=\lambda WR_-$ with $\lambda=\bar g/d_i$ or one when $d_i=0$. The common scalar is the mean of $F$. The two opposite overlaps have mean square $b_i$ over signs, since $W1$ is perpendicular to the plus family and $W^*1$ to the minus family. The average of $|\alpha|^2$ over signs and index is $A/9$. The norm terms give $1-\mathbb ES$. Hence the diagonal contributes at most $(\mathcal D-B)/9+G$ on average.

For different indices $r,l$, the cross Gram entry depends only on their signs, with no sign at zero. Condition on those signs in $\bar X_r Y_l$. By conditional Cauchy its conditional mean has squared modulus at most the product of the conditional second moments. The first factor does not involve sign $r$ and the second does not involve sign $l$, by cancellation in the coefficients. Thus the product averages to $a_r a_l$ with $a_0=M$ by sign reversal. The average sums of squares of the ordered Gram entries involving and avoiding zero are $2\mathbb EP_1/9$ and $2\mathbb EP_2/9$, respectively. Apply $ab\le a^2/(4t)+tb^2$ with $t=j=7k/18$ for the first group and $t=k>0$ for the second, taking the Gram entry as the first factor. The second costs are bounded by
\[
 (16j/9)MA+(7k/9)(A^2-\sum a_i^2)
 \le (56k/81)A-(7k/9)V
\]
since $M+A\le1$. Thus
\[
 \mathbb E(3S+2U)-2\le (\mathcal D-B)/9+G+
 \mathbb EP_1/(18j)+\mathbb EP_2/(18k)+(56k/81)A-(7k/9)V. \tag{1}
\]

Now project $\prod_i z_i^{\epsilon_i}$ onto the constant and the mutually perpendicular spaces $\langle z_i,\bar z_i\rangle$. Within each pair start with the chosen sign, rotating the other column so the correlation is $d_i$. Squared overlaps average to $a_i,b_i$. Orthogonalizing the second column shows that the difference between its original overlap and $d_i$ times the first has squared mean $(1-d_i^2)g_i$, with $\sum g_i\le G$ by Bessel. For $d_i=1$ take $g_i=0$. In particular
\[
 B\le(1+1/r)\sum_i d_i^2 a_i+(1+r)G \qquad(r>0).
\]
With $\gamma>0$ and $w=\gamma(1+1/r)$ first center both factors. We have
\[
 w\sum_i d_i^2 a_i
 =w\mathcal D A/9+w\sum_i(d_i^2-\mathcal D/9)(a_i-A/9).
\]
Since $A\le1$ by $M+A\le1$ and $M\ge0$, the constant term satisfies
\[
 w\mathcal D A/9\le w\mathcal D/9 .
\]
Applying the quadratic inequality to the centered product now gives
\[
 w\sum_i d_i^2 a_i\le w\mathcal D/9+(7k/9)V+
 \frac{9w^2}{28k}\sum_i(d_i^2-\mathcal D/9)^2
 \le w\mathcal D/9+(7k/9)V+\frac{2w^2}{7k}\mathcal D.
\]
Indeed the variance sum is at most $(8/9)\sum_i d_i^4\le8\mathcal D/9$. Combining with (1) gives $\mathbb EZ\le0$ where
\[
\begin{aligned}
 Z={}&3S+2U-2-(1+\gamma(1+r))(1-E_8-E_9)-(56k/81)E_8\\
 &-(1/9+w/9+2w^2/(7k))P_0-P_1/(18j)-P_2/(18k)+(1/9+\gamma)P_8 .
\end{aligned}
\]
The certificate uses $k=27/50,\ \gamma=7/50,\ r=8/5$.

### Polynomial certificate on the entire cube

The field `c` in all four nine-dimensional polynomial files stores $\gamma$. For these parameters `nine.py` verifies nonnegativity of
\[
\begin{aligned}
 f={}&4644200000+1661998086E_1+1229968289E_2+473929252E_3\\
 &-58645781E_7-21555523P_1-2075039P_3-4310919P_7\\
 &-3720084T_7+189208543Z-10^{11}|H|.
\end{aligned}
\]
We justify the reduction used by the verifier. Among minima on $[-1,1]^9$ maximize the list of elementary coefficients lexicographically. If possible, select five distinct interior values, or a minus endpoint and four distinct interior values when a minus endpoint is present. Let $p(X)$ be the monic quintic on the selected copies. Perturb it by
\[
 \epsilon(1+X)(u+v(1-2X^2)+bX).
\]
Both signs preserve simple real roots in the interval for small perturbations because a selected endpoint stays fixed. This fixes $E_1$, $p(-1)$ and $|H|=\sqrt{\prod(1+c_i)/2^9}$. All elementary coefficients vary affinely, at least one nontrivially for any nonzero direction. The same affinity holds for $P_j$ since
\[
 P_j=2(E_1 E_{j+1}-(j+2)E_{j+2})-(9-j)E_j,\qquad E_{10}=0,
\]
as seen by separating repeated indices.

Set $Q(s)=\prod_{\rm other}(q_i+s)=\sum Q_j s^j$. The selected product of $q_i+s$ is $32p(t)p(-t)$ for $t^2=(1-s)/2$. Thus $T_7$, the coefficient at $s^2$ of the full product, is at most quadratic in the perturbation. Its quadratic coefficient divided by 16 is
\[
 (Q_1+Q_2)u^2+2(Q_0+Q_1)uv+Q_0v^2+(Q_0-Q_2)b^2/2.
\]
Negative definiteness would imply $Q_0<0$, and with $h=Q_1/Q_0,l=Q_2/Q_0$ it would give $l<1$ and $h+l>(1+h)^2$. Hence $-1<h<0$ and $l>0$. Yet $h,l$ are the first two elementary coefficients on four reciprocal $q_i$ of modulus at least one, giving $2l\le h^2-4$. Consequently some direction makes $f$ concave, hence constant at the two-sided minimum, violating the lexicographic choice.

It suffices to use at most four distinct interior groups, or three with a minus endpoint. The script assigns multiplicities and fills unused slots with plus endpoints. For each group of size $s$ put $c=2y^2-1$ with $0\le y\le1$, giving $|H|=\prod y$ over occurrences. With $y=z/(1+z)$ and denominator $(1+z)^4$, the numerator coefficient lists for $1,c,q,y$ are
\[
 (1,4,6,4,1),\quad(-1,-4,-4,0,1),\quad(1,4,-2,-12,1),\quad(0,1,3,3,1).
\]
Convolution forms all group products. For $P_j$ one occurrence supplies $q$ and the others supply the elementary terms in $c$. Division by the binomial coefficients of degree $4s$, up to a common positive scale, converts homogeneous coefficients to Bernstein ordinates. Nonnegative ordinates certify a nonnegative polynomial by the Bernstein basis. Otherwise bisect one axis at its midpoint by the adjacent averages of de Casteljau, clearing powers of two and cycling axes. All 207 patterns pass with 8496 leaves and maximum depth 33.

The coefficients of the unforced moments outside $Z$ and $|H|$ are nonpositive, and the multiplier on $Z$ is positive. Taking expectations therefore proves $\mathbb E|H|\le4644200000/10^{11}$. The nonnegative kernel $|H|+H$ has diagonal two, so $2\sigma\le\mathbb E|H|$. This recovers the earlier cap $23221/1000000$ and $N\ge44$.

### A stronger unrestricted diagonal bound

For $v>0$, expand the nonnegative squared norm of
$2v(F-\Pi_0F)-(\Pi_+F+\Pi_-F)$. This gives
\[
 (4v-1)s-2v^2(1-u)\le \Re\langle \Pi_+F,\Pi_-F\rangle .
\]
All subsequent estimates on the right side apply unchanged. In $Z$ replace $3S+2U-2$ by $(4v-1)S+2v^2(U-1)$ and evaluate the resulting $Z_v$ at
\[
 v=19/20,\quad k=57/100,\quad \gamma=18/125,\quad r=97/50 .
\]
The new input `sharp.json` gives the following polynomial
\[
\begin{aligned}
 f_v={}&464300000000+166954752717 E_1+122759192158 E_2+47390979369 E_3\\
 &-4879634778 E_7-2174151364 P_1-302225334 P_3-161304789 P_7\\
 &-378989876 T_7+19935653376 Z_v-10^{13}|H|.
\end{aligned}
\]
The reduction to grouped values remains valid since only $T_7$ contributes a quadratic term in the perturbation and its sign is unchanged. The independent run on this array gives 207 patterns, 7822 leaves and maximum depth 24. The verifier checks the signs before adding the $Z_v$ term. Thus
\[
 2\sigma\le \mathbb E|H|\le464300000000/10^{13}.
\]
This proves Theorem 4a. The reciprocal $200000/4643$ is strictly between 43 and 44.

### An obstruction to improving the integer bound by the same inequalities

There is a probability measure on **differences** having origin mass above $1/44$, satisfying every nonnegative Fourier constraint, the required zeros and the averaged inequalities used above. The checks here are confined to those inequalities. A new test below excludes this measure as an autocorrelation.

Use the eleven types $(n,r)$ below, recording the number of $-1$ and zero entries of $c$, with the rest $+1$. Representatives have corresponding coordinates $1,1/2,0$. Average over independent signs and permutations. There are two lifts over each representative modulo $2\mathbb Z^9$, differing by $2e_1$ on the actual torus.
\[
 (9,0),(8,1),(8,0),(5,0),(4,2),(4,1),(4,0),(3,0),(0,0),(0,9),(0,8).
\]
Use the unique vector $\pi$ of type probabilities specified by normalization, zero means of $E_1,E_2,E_3,E_9,P_1$, mean $9/4$ of $P_0$, and entries numbered $2,4,9,10$ from zero equal to $(35,7636,30818,3240)/100000$. The exact solution and its positivity are checked in `pair.py`. For $n>0$ split equally between lifts. Use the negative $H$ lift on the last two types. Split type 8 so the positive lift at the origin has mass
\[
 (\pi_8+\pi_9\sqrt2/32+\pi_{10}/16)/2
 =111897/7000000+(15409/3200000)\sqrt2>1/44 .
\]
This makes the mean of $H$ zero. For any odd quarter numerator the coordinate cosine at $1/2$ has the same modulus as for numerator one. The negative contributions cannot become more negative, while the origin and its other lift contribute as before. Thus every odd Fourier coefficient is nonnegative. For even numerators each averaged coordinate factor is one of $1,c_i,q_i$ by grid periodicity. The script checks that the means of all coefficients of $\prod(1+c_i s+q_i t)$ are nonnegative. Symmetry gives every individual inequality.

For the resulting moments $M=\mathbb E P_1=0$ and the symmetric assignments are $a_i=A/9,b_i=B/9,d_i=1/2$. The script verifies $\mathbb E(S+U)\le1$ and
\[
 (\sqrt B-\sqrt A/2)^2<3G/4,\qquad
 \frac{2s_*^2}{1-u_*}-s_*<(\mathcal D-B)/9+G+\sqrt{(2\mathbb EP_2/9)(56A^2/81)}
\]
where $s_*=\mathbb ES$ and $u_*=\mathbb EU$ refer to averages over the difference law. The first permits all the residual estimates used above. The left side of the second dominates $3s_*+2u_*-2$ by a square, and the radical is at most the two Young costs for $P_2$ and $A$ in (1), since $A\le1$. Thus the law passes (1) and the resulting $Z$ inequalities for all stated parameters. It also passes the additional T105 scalar test
\[
 3s_*+2u_*-2-\mathcal D/20\le 2\sqrt{(s_*+\mathcal D/40)(\mathcal D/40+\mathbb EP_2/18)}.
\]
The script tests signs before squaring. These checks delineate a relaxation that cannot exclude 44, even if more nonnegative Fourier modes are imposed.


### A consistency inequality beyond those pair tests

The script also evaluates the actual polynomials under the displayed difference law, using $\mathbb E|H|$ equal to twice its positive origin mass. It checks both signs directly in $\mathbb Q(\sqrt2)$.
\[
 \mathbb EZ=-5567279261/40500000000\le0,\qquad
 \mathbb Ef=397382947425749872939/283500000000-963062500\sqrt2\ge0.
\]
The same calculation for the sharper polynomial gives
\[
 \mathbb E Z_v=-9669445427484089/70391081250000000,\qquad
 \mathbb E f_v=25701186618324158538111629/183310107421875-96306250000\sqrt2>0.
\]
Here and below the pair law is used only to test necessary conditions for sampling rules.

**Theorem 4b.** This law cannot be the autocorrelation of a positive sampling rule. The conclusion holds even if one asks only to reproduce its indicated permutation-averaged moments. It continues to hold along the segment to the uniform half-grid law as far as origin mass $1/44$.

For an actual rule use the real unit vectors
\[
 v_i(x)=(\Re(z_i(x)^2),\Im(z_i(x)^2)),\qquad
 L_I=\Big\|\mathbb E_x\bigotimes_{i\in I}v_i(x)\Big\|.
\]
In the vector definition take the real and imaginary parts of the squared complex phase. By independence $L_I^2=\mathbb E_{x,y}\prod_{i\in I}q_i$. Define $t_j=\mathbb ET_j/\binom9j$ and $\delta=t_1$. Thus $d_i=L_{\{i\}}$, $\delta=\sum d_i^2/9$, and $t_j$ is the uniform mean of the squares $L_I^2$ over $j$-subsets.

For disjoint subsets $I,K$,
\[
 L_{I\cup K}\ \ge\ L_I+L_K-1. \tag{2}
\]
Contract the two tensor factors with the respective unit directions of their means, choosing any direction at zero. The resulting scalar functions $a,b$ have values in $[-1,1]$ and means $L_I,L_K$. Since $(1-a)(1-b)\ge0$, the mean of $ab$ is at least the right side of (2), while it is at most the norm on the left.

We also have
\[
 (d_i-d_j)^2\le 1-L_{\{i,j\}}^2. \tag{3}
\]
In fact $L_{\{i,j\}}^2$ is the average of the two squared moduli $|\mathbb E z_i^2 z_j^{\pm2}|^2$. Centering and Cauchy bound each modulus by
$d_i d_j+\sqrt{(1-d_i^2)(1-d_j^2)}$.
Write $d_i=\cos u,d_j=\cos v$ with $u,v\in[0,\pi/2]$. This last expression is $\cos(u-v)$, and $|\cos u-\cos v|\le|\sin(u-v)|$ since $\sin((u+v)/2)\le\cos((u-v)/2)$. This proves (3).

Write $\bar d=\sum d_i/9$. Summing (3) over the 36 pairs yields
\[
 \bar d^2\ge\delta-\tfrac49(1-t_2).
\]
Now use (2) for each singleton and its complement, square the nonnegative upper bounds $L_{[9]\setminus\{i\}}\le1+\sqrt{t_9}-d_i$, and average. The necessary inequality is
\[
 t_8\le (1+\sqrt{t_9})^2+\delta-2(1+\sqrt{t_9})\bar d. \tag{4}
\]
This argument uses a common underlying site law at every step. It does not assume identical single-coordinate moments.

For the proposed law the four entries $(\delta,t_2,t_8,t_9)$ are
\[
 (1/4,\ 189451/225000,\ 6431/11250,\ 59/12500).
\]
All four scale by $\tau$ under a mixture with proportion $\tau$ of that law and $1-\tau$ of the uniform law on $(\tfrac12\mathbb Z)^9/2D_9$. The grid has $2\cdot4^9$ points. Independent coordinate residues modulo two give zero mean to every nonempty product of the second harmonics. At $\tau=99/100$ the mixed origin mass is strictly below $1/44$, by exact comparison in $\mathbb Q(\sqrt2)$. It suffices to treat $99/100\le\tau\le1$.

On this whole range, $\bar d\ge833/2000$ by the variance bound at the left endpoint, and $\sqrt{t_9}\le43/625$ by squaring at the right endpoint. The right side of (4) increases in $\sqrt{t_9}$ for $\bar d\le1$ and decreases in $\bar d$. With $\delta\le1/4$, the two sides consequently satisfy
\[
 t_8\ge70741/125000\ >\ 784411/1562500\ \ge\
 (1+\sqrt{t_9})^2+\delta-2(1+\sqrt{t_9})\bar d .
\]
The exact separation is $199703/3125000$. This rules out the segment of difference laws, leaving the support sizes 44 through 47 unresolved.

### An exact minimum on two translates

**Theorem 4c.** Suppose that the support on $\mathbb R^9/2D_9$ is contained in the union of at most two translates of the image of $\mathbb Z^9$. At cutoff 1 it has at least 48 sites. The bound is attained with equal masses on a single translate, so it is sharp for every such union.

First consider a probability law on sign strings in nine positions whose products on every nonempty set of at most three coordinates have mean zero. Each specified triple of signs has mass $1/8$ by expanding its indicator. The polynomial
\[
 L(s)=(1+s_9)\left((1+s_1+\cdots+s_8)^2-1\right)
\]
is nonnegative because the parenthesized sum before squaring is odd. Its multilinear expansion has constant 8 and nonnegative coefficients of total sum 160. Flipping coordinates to send any target string to all plus signs gives the cap $8/160=1/20$ on that string. Thus each of the eight triple cells requires at least three strings, giving 24 in total. The seven-coordinate version has constant 6 and maximum 96, hence cap $1/16$.

Translate the first layer to the integer grid. In the second layer the phase $z_i$ equals a sign times a fixed $\xi_i$ of modulus one. Choose the second translation vector modulo integer vectors in $[0,1)^9$. Thus $\xi_i=1$ at every position with real $\xi_i$. Let $k$ count the other, active positions. We may merge the layers at $k=0$. On any set of one to three positions meeting the active set, the two layer contributions to the sign moment vanish separately. Indeed comparing two even-mode equations differing by the exponent sign at an active position gives this by subtraction since $\xi_i\ne\bar\xi_i$. Products on inactive positions vanish after summing the layers. Consequently forgetting the layers leaves a nine-sign law as above. If $k=9$ each nonempty layer separately gives such a law upon normalization. Two nonempty layers then need 48 sites.

To use the odd equations, write
\[
 b(t)=(\cos(\pi t/2),\sin(\pi t/2)).
\]
The tensor $\bigotimes_i b(x_i)$ is unchanged by translation by $2D_9$. Its mean is zero, since its coordinates are linear combinations of the odd interior modes. For an integer string the tensor is a signed basis vector indexed by the residues modulo two. There are exactly two lifts of each residue string, and they give opposite vectors. In a translated layer these basis vectors are rotated in the individual factors.

Fix an entire inactive sign string. On that slice the odd equations read $A+U B=0$, where the two vectors list the differences of the masses of the two lifts on each active string. The matrix $U$ is a tensor product of $k$ real plane rotations, each with all entries nonzero. Indeed an active shift is nonintegral, so neither half-angle function vanishes. Inactive positions have the same basis in both layers. When both lists vanish, each occupied string in each layer has both lifts. For one layer alone this proves the theorem immediately.

For any nonzero vector $b$ and such a tensor product,
\[
 |\operatorname{supp}b|\,|\operatorname{supp}Ub|\ge2^k.
\]
Induct from $k=0$. Split into two halves and apply the remaining factors to each. If only one input half is nonzero the last rotation doubles the support. Otherwise let the two input counts be $a,b'$ and the two intermediate counts be $c,d$. The final count is at least $\max(c,d)$ by invertibility on each pair. Thus the product is at least $ac+b'd\ge2^k$. It follows that any slice with nonzero lists requires at least $\lceil2\sqrt{2^k}\rceil$ sites, by the arithmetic-geometric mean.

For $1\le k\le8$ fix $m=\min(3,9-k)$ inactive signs. Consider each of the $2^m$ resulting cells. If all its lists vanish, completing the $m$ signs to three in every way requires $3\cdot2^{3-m}$ strings, all doubled. Otherwise, for $3\le k\le8$ the support inequality already gives at least $6\cdot2^{3-m}$ sites in that cell. The six lower bounds in increasing $k$ are $6,8,12,16,23,32$, against requirements $6,6,6,6,12,24$.

For $k=1,2$ each cell has mass $1/8$. Each whole inactive string has mass at most $1/16$ by restricting to seven inactive signs, so at least two inactive strings occur. Every occupied slice needs at least two sites. For $k=2$ a nonzero list needs at least four sites, giving six together with another slice. For $k=1$ a nonzero list needs at least three. A cell of fewer than six could therefore have only two slices, one of size two. The size-two slice has zero lists and just one doubled string with total mass at most $1/20$. Together the two slices have mass at most $1/20+1/16<1/8$, impossible. Summing the cell bounds proves Theorem 4c. The case counts and the sign polynomial are checked in `layers.py`.

### A quantitative tensor test for arbitrary real sites

**Theorem 4d.** With $t_2$ as in Theorem 4b, every rule on $2D_9$ satisfying
\[
 t_2\ge6999999/7000000
\]
has at least 48 sites. The condition is on a moment of the rule. No grid is assumed.

Let $\eta=1/7000000$ and $\epsilon=1/500$. Choose a center $y$ among the sites so that $\mathbb E_x\sum_{i<j}(1-q_iq_j)\le36\eta$ for the differences from $y$. Such a center exists by averaging. Translate it to zero. At each site choose $s=\pm1$ so that $s\sum q_i\ge0$. We have
\[
 9-\left|\sum q_i\right|
 \le \frac{81-(\sum q_i)^2}{9}
 \le \frac14\sum_{i<j}(1-q_iq_j).
\]
Indeed $2(1-q_iq_j)\ge(1-q_i^2)+(1-q_j^2)$, and each index occurs eight times. Round each $z_i$ to the nearer of the two square roots of $s$, denoted $\tilde z_i$. Choose a representative of the rounded coordinate closest to the original coordinate, thereby also specifying the lift. Then
\[
 |z_i-\tilde z_i|^2=2(1-\sqrt{(1+s q_i)/2})\le1-sq_i,\qquad
 \mathbb E_x\sum_i|z_i-\tilde z_i|^2\le9\eta .
\]
The rounded sites lie on the integer and common half-integer layers. Each signed product through degree three changes in mean by at most $\sqrt{27\eta}\le\epsilon$ by telescoping and Cauchy. On every nonempty set of up to three indices, the unnormalized sign moment in **each** rounded layer is at most $\epsilon$ in absolute value. For odd size take real and imaginary parts, and for size two take the half sum and half difference of the equations with like and unlike signs.

In a layer of mass $m$, the sign polynomial bounds each full string by $m/20+19\epsilon/20$, while each triple cell has mass at least $m/8-7\epsilon/8$. If $m>111\epsilon$ the latter exceeds twice the former. If both layers meet this condition the count follows.

Otherwise the large layer has mass $m\ge1-111\epsilon$. The rounded mean of the odd tensor has norm at most $3\sqrt{\eta}\le\epsilon$. In fact for the nearest choices each half-angle inner product lies in $[0,1]$, so the squared distance between tensor products is at most the sum of the squared distances of the factors by $1-\prod a_i\le\sum(1-a_i)$. Each factor distance is at most the full phase distance. Project onto any large-layer basis vector. Each small-layer vector has overlap of modulus $2^{-9/2}\le1/22$. The difference between the two lift masses of each large-layer string is thus at most $\epsilon+111\epsilon/22=133/11000$ in modulus.

If a large-layer triple cell contains at most five sites after rounding and merging, let $j=0,1,2$ count its strings present on both lifts. Each other string has only one lift, so
\[
 m/8-7\epsilon/8
 \le j(m/20+19\epsilon/20)+(5-2j)\,133/11000 .
\]
At $m=1-111\epsilon$ the left side exceeds the right by $771/22000,2027/110000,199/110000$ respectively, and the differences increase with $m$. Hence all eight cells need six sites each. Rounding and merging cannot increase support size. This proves Theorem 4d. It leaves open rules of sizes 44 through 47 away from the two restrictions above.


### A smaller constant and a wider alignment range

**Theorem 4e.** On the full real torus at cutoff 1 the diagonal satisfies
\[
 \sigma\le46429/2000000.
\]
If $t_2\ge999/1000$, the minimum is 48 for both mass conventions.

For the first assertion retain all coefficients and parameters of $f_v$ except for the additive constant, replacing $464300000000$ by $464290000000$. This needs its own positivity proof. The same reduction and bisection test in §4 succeeds for 207 patterns, with 8963 leaves and maximum depth 28. Taking expectations gives the stated cap. Its reciprocal is still between 43 and 44. In fact, for the new polynomial $f_*$ the verifier checks the diagonal value
\[
 f_*(1,\ldots,1)=39643444066843609/3910615625=:D_*.
\]
Nonnegativity away from the diagonal gives $\mathbb E f_*\ge \sigma D_*$. On the other hand $\mathbb E f_*\le464290000000-10^{13}\mathbb E|H|\le464290000000-2\cdot10^{13}\sigma$. Combining gives
\[
 \sigma\le\frac{464290000000}{2\cdot10^{13}+D_*}
 =\frac{1815659728531250000000}{78212352143444066843609}.
\]
This also has reciprocal strictly between 43 and 44.

For the second assertion we use $\eta=1/1000$, $b=501/10^6$ and $e=227/10^5$. We first choose a translation and a partition into two layers with small total error. Make a real unit vector $V(x)$ by concatenating the nine unit vectors $v_i(x)$ of Theorem 4b and dividing by three. The positive semidefinite matrix $C=\mathbb E VV^\top$ has trace one. For independent $x,y$,
\[
 \operatorname{tr} C^2=\mathbb E(V(x)\cdot V(y))^2
 =\mathbb E\Big(\sum q_i\Big)^2/81\ge t_2 .
\]
This uses $\sum_{i<j}2q_iq_j\le8\sum q_i^2$. Its largest eigenvalue $\lambda$ is at least $1-\eta$, and $\lambda^2+(1-\lambda)^2\ge1-\eta$. Since $2b(1-b)>\eta$, we have $\lambda>1-b$. Orient $V$ by a sign $\beta(x)$ making its inner product with a fixed top unit eigenvector nonnegative. Then $\|\mathbb E\beta V\|\ge\lambda$, since absolute inner products dominate their squares.

Write $h_i=|\mathbb E\beta z_i^2|$. We get $\sum(1-h_i^2)\le9(1-(1-b)^2)$, so every $h_i>995/1000$. A common translation makes each oriented mean real positive. Round to signs on the real axes for $\beta=1$ and on the imaginary axes for $\beta=-1$. More precisely, write each translated $z_i$ as $\rho s_i e^{i\theta_i}$ with $\rho=1$ or $i$ according to the layer, $s_i=\pm1$, and $|\theta_i|\le\pi/2$. Choose nearest coordinate representatives to retain the lift signs in the odd tensor. Thus for $D=\sum_i\sin^2\theta_i$,
\[
 \mathbb ED=\tfrac12\sum_i(1-h_i)\le e.
\]
This use of a common principal direction avoids choosing a single site as center.

Fix a layer of mass $M$, with other mass $m=1-M$. Denote by $a_i,b_i'$ the unnormalized integrals of $\sin^2\theta_i$ on these layers, so $\sum(a_i+b_i')\le e$. For $1\le |I|\le3$, the mean of the product of the real parts of $\bar\rho z_i$ on $I$ vanishes by the even equations, using the fixed phase of the chosen layer throughout. The absolute unnormalized sign moments on that layer are therefore bounded by
\[
 a_i+\sqrt{m b_i'}\quad (I=\{i\}),\qquad
 \sum_{i\in I}(a_i+b_i'/|I|)\quad (|I|=2,3).
\]
Indeed $1-\cos\theta\le\sin^2\theta$ on this range. The other layer contributes products of sines, bounded in absolute value by the average of their squares for two or three factors. Averaging these error bounds over sets of each size gives at most $u+v,2u,3u$, respectively, where $u=e/9$ and $v=\sqrt{mu}$.

Use the sign polynomial of Theorem 4c divided by 160, oriented toward any particular string. Its coefficient totals in degrees one, two and three are $3/20,9/20,7/20$. The singleton coefficient is $8/160$ on the distinguished position and $2/160$ elsewhere. Averaging over that position shows that each full string has mass bounded by
\[
 P(M,m)=M/20+(3/20)v+(21/10)u .
\]
The averaged polynomial takes value $8/15$ at Hamming distance one from its target. The total mass at distance one is thus at most $15P(M,m)/8$. The average over triples of the maximum possible error in a triple cell mass relative to $M/8$ is bounded by $B(m)=3v/8+12u/8$, by expanding the indicators. All these bounds work for either layer.

**Balanced layers.** If $M\ge27/100$, that layer needs at least 24 strings. Otherwise every triple has a cell of at most two strings. Compare its indicator with the sum of two normalized sign polynomials targeting its strings. Fill missing targets by arbitrary completions in the cell, allowing repeats. This sum dominates the indicator on the support. Use the same distinguished index in the triple for both polynomials. The singleton coefficients in the triple agree in sign with those of the indicator, and their combined magnitudes are below $1/8$ at each index. Subtracting the two polynomials from the indicator thus gives total absolute singleton coefficient at most
\[
 3/8+2(3/20)-4(8+2+2)/160=3/8.
\]
For the other degrees take absolute sums. Average over all triples and all choices of distinguished position within the triple. The absolute coefficient bounds depend only on the positions, so they average uniformly despite the choices of target signs. The constant difference $M/40$ would have to be at most
\[
 (3/8)v+(12/8+2\cdot21/10)u .
\]
This fails already at $M=27/100$, and the gap increases with $M$.

**Intermediate masses.** Now let $m$ be the smaller mass, with $1/25\le m\le27/100$. Suppose the count is at most 47. For $i=40,\ldots,269$, take $A=i/1000$, $B=(i+1)/1000$ and cover $A\le m\le B$. The smaller layer requires at least $\lceil A/P(B,1-A)\rceil$ sites. Let $r$ be 47 minus this number.

The mean of the rounded odd tensor has norm at most $\sqrt{3e/5}$. Indeed the original mean vanishes, and each factor's squared distance to its rounding satisfies
\[
 2(1-\cos(\theta_i/2))\le(3/5)\sin^2\theta_i
\]
by $\cos(\theta_i/2)\ge141/200$. Sum the factor bounds as in Theorem 4d and use Cauchy. In the large layer let $j$ strings have both lift signs after rounding. At most $r-2j$ strings have a single sign. In the large-layer tensor basis sum the absolute coefficients on these latter strings. The opposite layer contributes at most $m/\sqrt{512}$ per coefficient. The rounded mean error contributes in total at most $\sqrt{(r-2j)3e/5}$. Consequently
\[
 1-B\le jP(1-A,B)+(r-2j) B/22+\sqrt{(r-2j)3e/5}.
\]
The verifier excludes every integer $0\le2j\le r$ in all 230 intervals.

**Small second layer.** Finally take $m\le m_0=1/25$. For each large-layer string with just one lift sign, bound the coefficient error directly in that basis direction. On its own string the loss is at most $D/2$, since $1-\cos(\theta_i/2)\le\sin^2(\theta_i/2)\le\sin^2\theta_i/2$. At distance at least two the product contains two half-angle sines and is again at most $D/2$ in modulus. At distance one the modulus is at most $\sqrt{D/2}$ and this neighborhood has mass at most $H_0=15P(1,m_0)/8$. For the opposite layer the modulus is at most
\[
 \frac{\prod_i(1+|\sin\theta_i|)^{1/2}}{\sqrt{512}}
 \le \frac{(1+\sqrt D/3)^{9/2}}{\sqrt{512}}
 \le \frac{1+(5/3)\sqrt D+(26/9)D}{22}.
\]
Here we used arithmetic-geometric mean and $(1+x)^{9/2}\le(1+x)^5\le1+5x+26x^2$ on $[0,1]$. The original tensor mean is zero. Cauchy therefore bounds each single-sign string by
\[
 J=\sqrt{H_0 e/2}+e/2+(m_0+(5/3)\sqrt{m_0e}+(26/9)e)/22.
\]
If the large layer uses fewer than 48 sites, each triple has a cell of at most five. Choose a triple whose error bound is at most $B(m_0)$. With $j=0,1,2$ doubled strings in its deficient cell we would have
\[
 M/8-B(m_0)\le jP(M,m_0)+(5-2j)J.
\]
Every case fails at $M=1-m_0$ and the differences increase with $M$. This proves the lower bound. The construction in §5 has $t_2=1$. The test in `align.py` rounds every auxiliary square root upward on the grid of step $10^{-8}$ by integer square root and a comparison of squares.


### An unrestricted improvement and the one-percent alignment test

**Theorem 4f.** At the same strict cutoff on the full real torus,
\[
 \sigma\le\frac{1815651907300000000000}{78212344322212816843609}
       <\frac{14509}{625000}<\frac{46429}{2000000}.
\]
Among rules with $t_2\ge99/100$ both minima equal 48.

**Unrestricted diagonal.** The array `lower.json` again changes only the additive constant, now to $464288000000$. With the same grouped reduction the complete positivity check uses 207 patterns and 9225 leaves, to depth 29. Without the positive diagonal the resulting cap is $14509/625000$. The polynomial takes value $31822212816843609/3910615625$ on the diagonal. Adding this to $2\cdot10^{13}$ in the denominator as in Theorem 4e gives the first inequality. The reciprocal remains between 43 and 44.

**A weighted choice of direction.** For the rest of this proof assume $t_2\ge.99$. All finite decimals are rational constants. Use $V,C,\lambda$ as in Theorem 4e, now with $\eta=.01$ and $b=.005026$. Again $\lambda>1-b$ since $2b(1-b)>\eta$. Write a top unit eigenvector in blocks $w_i e_i/3$, where $e_i$ is a planar unit vector and $w_i\ge0$. Each diagonal block of $C$ has trace $1/9$. Subtracting the top spectral term leaves a positive semidefinite matrix, so $\lambda w_i^2\le1$. Since $\sum w_i^2=9$, we have
\[
 w_i^2\ge9-8/\lambda>.979^2 .
\]
Translate so that every $e_i$ points along the positive real axis. Orient $V$ by the sign $\beta$ of its projection onto the top eigenvector, deciding ties arbitrarily. Use the same layers and nearest lifts as before, $z_i=\rho s_i e^{i\theta_i}$ with $\rho=1$ for $\beta=1$ and $\rho=\mathrm i$ otherwise. In this proof abbreviate
\[
 d_i=\sin^2\theta_i,\quad D=\sum d_i,\quad T=\sum w_i d_i,\quad
 W=D(1-D/9).
\]
The absolute projection is $(\sum w_i-2T)/9$, between zero and $1-2T/9$. Hence $T\le4.5$, $D\le4.6$ and
\[
 \lambda\le\mathbb E(1-2T/9)^2,\qquad
 T(1-T/9)\ge.979\,W.
\]
The second inequality follows by monotonicity on $[0,4.5]$ applied to $.979D\le T$. In particular
\[
 \mathbb E W\le 9b/(4\cdot.979)<E=29/2500,\quad
 D\le2.05W,\quad \mathbb ED\le R=2.05E. \tag{W4}
\]

Choose a layer, calling its mass $M$ and the opposite mass $m=1-M$. Let $x,y$ denote the **unnormalized** integrals of $W$ on the chosen and opposite layers respectively and $s=\sqrt{my}$. Then $x+y\le E$. For $t=\sqrt D\le43/20$ one has
\[
 \sqrt W\ge t(1-t^2/15),\qquad t\le\sqrt W+.30 W .
\]
The first follows by squaring and the second from $t/15\le.30(1-t^2/9)$. Thus $\int_{\rm opp}\sqrt D\le s+.30y$ by Cauchy.

Hold the chosen phase $\rho$ fixed and set $r_i=\Re(\bar\rho z_i)$, allowing a fixed sign change in each coordinate. Every multilinear polynomial of degree at most three in $r_i$ has mean equal to its constant term by the even equations. On the chosen layer these numbers are the oriented rounded signs times $\cos\theta_i$. Evaluation of a multilinear polynomial is expectation after independently flipping those signs with probabilities $(1-\cos\theta_i)/2\le d_i/2$. On the opposite layer $r_i^2=d_i$.

**Testing two strings in a triple cell.** Fix any three positions and orient a specified cell of their signs to be all positive. Choose two target strings in that cell, allowing repeats and filling any vacancies arbitrarily. Of the other six positions either the two strings agree on at least two, or they differ on at least five. Select two agreements in the first case or five differences in the second. Orient these selected positions so that the first target is positive there. Let $S,H,P$ be the elementary sums of degrees one, two and three on the triple, and $Z,G$ the first two elementary sums on the selected positions. Use respectively
\[
\begin{aligned}
 F_2&=-1-5S/3-2H-2P+(1+S+2H/3)Z+(1+S/3)G,\\
 F_5&=-1-7S/3-3H-3P+(1+S/3)G .
\end{aligned}
\]
On sign inputs both have minimum $-24$ and are nonnegative outside the specified cell and at its two targets. This is checked on all $2^5$ and $2^8$ inputs. If the mass of other strings in this cell is $h$, the chosen layer contributes at least $-24h-16x$. Indeed the loss from flips is at most $24\min(1,D/2)\le16W$, splitting at $D=2$.

On the opposite layer the terms of degree at least two contribute at least $-5D$ pointwise. To see this put $D_1=\sum_{\rm triple}r_i^2$ and $D_2$ the sum on the selected positions. Then $|H|\le D_1$, $|P|\le D_1/3$ and $G\ge-D_2/2$. This suffices for $F_5$. For $F_2$ also use $|H|\le\sum_{\rm triple}|r_i|$ to bound the possible loss by
\[
 8D_1/3+(5/3)\sqrt{6D_1D_2}+D_2\le5D .
\]
The linear part has coefficient norm at most $4.1$. Comparing the mean with $-1$ gives
\[
 M\le24h+16x+4.1\sqrt{mR}+5R . \tag{5}
\]
For $M\ge.70$ the right side at $h=0$ falls short by at least $.049$. Thus **every** triple cell in such a layer contains at least three distinct strings.

For $M\ge.30$ we need this conclusion for only one triple. Order the coordinates by increasing $u_i=\int_{\rm opp}|r_i|$ and use the first three. For $F_5$ the absolute linear integral is bounded by $(7/9)\sum u_i$. For $F_2$ it is at most
\[
 \tfrac53\sum_{i=1}^3u_i+u_8+u_9
 \le\tfrac57\sum_{i=1}^7u_i+u_8+u_9 .
\]
The squared coefficient norms on these right sides are $49/9$ and $39/7$. Either bound is at most $2.37\int_{\rm opp}\sqrt D$. On $0\le D\le4.6$,
\[
 2.37\sqrt D+5D\le.14+16W . \tag{6}
\]
Consequently $h=0$ would give $M\le .14m+16E$, impossible by a margin of at least $41/2500$. Every layer of mass at least $.30$ therefore needs 24 strings. This proves the result when both layers have mass at least $.30$.

**Rank of the smaller layer.** Henceforth let $m\le.30$ denote the smaller mass, $M=1-m$. Temporarily take the real projections in the frame of the smaller layer. If $m\ge.025$ this layer requires at least nine original sites. In fact the full Gram matrix of the nine columns $r_i$ is diagonal, and on the smaller layer each diagonal is at least $m-\int_{\rm small}D$. The Gram matrix contributed by the larger layer has operator norm at most its trace $\int_{\rm large} D$. Subtracting it from the full matrix bounds the least eigenvalue on the smaller layer below by $m-R>0$.

If $m\ge.15$ we get at least sixteen sites. Choose $i$ with $\int d_i\le R/9$. For each sign use the eight columns $r_j$, $j\ne i$, weighted in their Gram matrix by $1\pm r_i$. Again the full matrix is diagonal by the degree-three equations. The mass of the smaller layer in this weight is at least $m-\sqrt{R/9}$, using the zero mean of $r_i$ and Cauchy on the larger layer. The loss on each diagonal from $1-r_j^2$ in the smaller layer is at most $2\int_{\rm small}D$, and the larger layer has weighted Gram norm at most $2\int_{\rm large} D$. Retain only the matching rounded sign of $i$ in the smaller layer. The removed matrix has norm at most $8\int_{\rm small} d_i$ because the wrong weight is $1-\cos\theta_i\le d_i$. The lower eigenvalue bound is
\[
 m-\sqrt{R/9}-26R/9>0.
\]
Thus each sign requires eight sites. These two rank estimates count before merging any rounded sites.

**Cells and individual lifts in the larger layer.** Return to the larger layer's frame and its $x,y,s$. Some triple has all eight cell masses at least
\[
 U=M/8-.35x-.125s-.16y . \tag{7}
\]
Indeed expand each oriented cell indicator $\prod(1+r_i)/8$. Average over triples the following bounds, uniform over cell signs. In the larger layer the flip probability on the triple costs at most $D/6$ on average. On the opposite layer the nonconstant singleton terms cost at most $\sqrt D/8$ on average. The other four monomials cost at most $D/18$ in total, since a product of two or three factors of modulus at most one is bounded by the mean of their squares. Equation (W4) and $\int_{\rm opp}\sqrt D\le s+.30y$ give (7).

For each target string let $A(r)$ be the multilinear sign polynomial of Theorem 4c divided by 160, oriented toward the target and averaged over the distinguished index. Its constant is $1/20$. Its sign values are nonnegative, equal to one at the target and $8/15$ at distance one. They change by at most $7/15$ on flipping one sign, by evaluation at all ten distances. Thus flips cost at most $7D/30$. On the opposite layer, symmetry and the degree totals $3/20,9/20,7/20$ give
\[
 |A(r)-1/20|\le .05\sqrt D+( .8/9)D .
\]
It follows that every full rounded string in the larger layer has mass at most
\[
 P_*=M/20+.48x+.05s+.21y . \tag{8}
\]

Suppose a string occurs in just one of its two rounded lifts. Let $L$ be the coordinate of the odd tensor in the corresponding rotated basis direction, with sign oriented toward that lift. Its mean is zero by Theorem 4c. Set $\alpha=.14$. We claim that on the larger layer the indicator of this rounded string is at most
\[
 \alpha A(r)+(1-\alpha)L+.70W . \tag{9}
\]
At the target the loss of $L=\prod\cos(\theta_i/2)$ is at most $.30D$ by the half-angle inequality in Theorem 4e. Combining with the flip bound and $D\le2.05W$ suffices. At distance at least two use two differing coordinates, with $|\sin(\theta_i/2)|^2\le d_i/2$, to get $|L|\le D/4$. At distance one and $D\ge1$ use $|L|\le1/\sqrt2<.708$ and $W\ge8/9$. For $D\le1$ at distance one put $u=\sqrt{(1-\sqrt{1-D})/2}$. Then $|L|\le u$ and $A(r)\ge(8/15)(1-D/2)$ by the event of no flips. The final inequality needed is
\[
 \alpha(8/15)(1-d/2)+.70d(1-d/9)-(1-\alpha)u>0,
 \qquad d=4u^2(1-u^2),\quad 0\le u\le.708 . \tag{10}
\]
This proves (9) since $d=D$ for the specified $u$.

On the opposite layer each squared half-angle projection is at most $(1+|\sin\theta_i|)/2$. By the arithmetic-geometric mean inequality,
\[
 |L|\le (1+\sqrt D/3)^{9/2}/\sqrt{512}
       \le .0442+.067\sqrt W+.19W . \tag{11}
\]
Combining (9) with the mean identities, (11) and the opposite-layer estimate for $A$ yields the bound for a string on one lift,
\[
 J_*=\alpha M/20+(1-\alpha)(.0442)m+.068s+.21y+.70x. \tag{12}
\]
All univariate inequalities used here are checked in `wide.py`. For (6) substitute $D=t^2$ and test on $[0,43/20]$. For (11) use $1/\sqrt{512}<.0442$, $\sqrt{1+t/3}\le1+t/6$ on the left and $\sqrt W\ge t(1-t^2/15)$ on the right. Cancel the factor $t$ in the difference and check on the same interval. These two polynomials and (10) have degrees $4,4,8$ respectively. Each has positive endpoint values and zero roots in its interval by exact Sturm counts.

**Finishing the count.** Suppose there are at most 47 original sites. In the triple from (7) some cell has at most $k$ occupied rounded lifts as follows, by the two rank bounds and the pigeonhole principle.

| Smaller mass $m$ | Sites required in the smaller layer | $k$ | Double strings $j$ to test |
|---|---:|---:|---|
| $[0,.025]$ | 0 | 5 | 0, 1, 2 |
| $[.025,.15]$ | 9 | 4 | 0, 1 |
| $[.15,.30]$ | 16 | 3 | 0 |

The larger layer has at least three distinct strings per cell by (5). Thus the number $j$ present on both lifts satisfies $j\le k-3$. Equations (7), (8) and (12) imply
\[
 U\le jP_*+(k-2j)J_* . \tag{13}
\]
Except for $(k,j)=(5,2)$ the inequality fails in every row. For reproducibility the minimum difference between left and right is bounded below as follows. The difference decreases with $m$ at fixed $x,y$ since $1/8>j/20$, $J_*$ increases with $m$, and the coefficient of $s$ in the difference is negative. Use the upper endpoint for $m$. For $i=0,\ldots,99$ cover $iE/100\le y\le(i+1)E/100$ by replacing $y$ by the right endpoint and $x$ by $(100-i)E/100$. All costs increase under these replacements. Round square roots upward as in Theorem 4e. In row order, with $j$ increasing, the five certified lower bounds exceed $.037,.015,.019,.011,.0049$ respectively.

For $(5,2)$ at most one additional string is possible and it uses one lift. In (5) target the two double strings. We have $h\le J_*$, with $J_*\le487232463/25000000000$ by taking $m=.025$ and $x=y=E$ in the upper bound. But
\[
 1-.025>24(487232463/25000000000)+16E+4.1\sqrt{.025R}+5R .
\]
This contradicts (5). The 48-site construction in §5 has $t_2=1$, proving sharpness under the stated condition. The unrestricted possibilities 44 through 47 remain open.


### A joint bound for the lifts in a triple cell

**Theorem 4g.** If $t_2\ge197/200$, both minima on $2D_9$ equal 48.

We keep the notation of Theorem 4f. There are two changes. First we select three positions taking account of the errors in both layers. Second we estimate several singleton lifts together, using the fact that a flip can lead to at most one prescribed string.

**Energy and ranks.** Use the principal direction as before, now with
\[
 \eta=.015,\quad b=.00756,\quad w=.969,\quad E=.0176,\quad R=.0365 .
\]
Indeed $2b(1-b)>\eta$, $9-8/(1-b)>w^2$, $9b/(4w)<E$ and $9/(2w)<4.65$. Thus the argument giving the weighted direction in Theorem 4f gives
\[
 D\le4.65,\qquad W=D(1-D/9),\qquad
 \mathbb E W<E,\qquad \mathbb ED<R . \tag{C1}
\]
Here $w$ is a lower bound on all nine block weights. The last step uses $E<R(1-4.65/9)$. By the same two Gram estimates the smaller layer needs nine sites at mass at least $.037$ and sixteen at mass at least $.17$. The respective margins are $1/2000$ and at least $31403/36000000$ using the upward square root of Theorem 4e.

**Two target strings.** For a chosen layer of mass $M$ write $m=1-M$ and denote the two layer integrals of $W$ by $x,y$ as before. In a triple cell orient the two targets and use $F_2$ or $F_5$ from Theorem 4f. Denote by $h$ the chosen mass in the cell outside the two targets. Write
\[
 q_i'=(1-\cos\theta_i)/2,\qquad d_i=4q_i'(1-q_i'),\qquad
 e_i=d_i/\max(1,D).
\]
These $q_i'$ are the independent flip probabilities on the chosen layer. We have $0\le q_i'\le d_i/2$ and $\sum e_i\le9W/8$.

At a rounded target the value after flipping $l$ selected positions while remaining in the cell is $-16l+4l(l-1)$ in either test. Leaving the cell gives a nonnegative value. The loss in expectation at the target is therefore at most
\[
 16u-8\sum_{i<j}q_i'q_j'\le18u-4u^2,\qquad u=\sum q_i',
\]
where the sums use only the selected positions. This uses $\sum(q_i')^2\le u/2$. For $D\le4.5$, monotonicity up to $u=D/2$ bounds this by $9W$. For $4.5\le D\le4.65$ use the absolute maximum $81/4\le9.1W$.

Starting outside the cell, entry requires a flip of a particular triple position $i$. The loss is at most $24q_i'\le12d_i\le9.1W+4e_i$. For $D\le1$ this follows from $W\ge8D/9$. For $D\ge1$ it suffices that $9.1W+4/D\ge12$, by $d_i\le1$. The function on the left is increasing from 1 to 2 by differentiation, and $9.1W$ alone suffices from 2 to 4.65. Consequently the chosen contribution for a triple $I$ is at least
\[
 -24h-9.1x-4\sum_{i\in I} a_i,\qquad a_i=\int_{\rm chosen}e_i .
\]

On the opposite layer let $t=\sqrt D$. The loss from terms of degree at least two is at most $5D$ as before, and at most $3.5D$ for $t\le1/2$. For the latter estimate put $A=\sum_{i\in I}r_i^2$, $B=\sum_{\rm selected}r_i^2$. For $F_5$ use $3|H|\le3A$, $3|P|\le A^{3/2}/\sqrt3$ and $(1+S/3)G\ge-B$. For $F_2$ the quadratic loss is bounded by
\[
 2A+\sqrt{6AB}+B/2\le2.7(A+B).
\]
The cubic loss is bounded by $.39tA+.95tA+.29tB$, using the product inequality on the triple, $|H|\le A$, $|Z|\le\sqrt{2B}$ and $|G|\le B/2$. These estimates suffice. Independently, the loss of the full polynomial relative to its constant $-1$ never exceeds 23, by the sign minimum and multilinearity.

Order the positions by increasing $v_i=u_i+12a_i/5$ where $u_i=\int_{\rm opp}|r_i|$, and choose the first three. For $F_5$ the absolute linear cost plus the selected triple expense $4\sum_{i\in I}a_i$ is at most $(7/9)\sum_i v_i$. For $F_2$, with $J$ the two selected positions outside the triple, these costs are at most
\[
 \frac57\sum_{i\notin J} v_i+\sum_{i\in J}u_i.
\]
In fact the first three $v_i$ have mean at most the mean over the seven positions outside $J$. Thus the $a_i$ contribution is at most $(28/15)(9/8)x=2.1x$ and the $u_i$ contribution is at most $2.37\int_{\rm opp} t$ by the coefficient norms in Theorem 4f. To use the absolute loss cap 23 simultaneously, one may define the $u_i$ using only the region $t\le1.8$ and use the cap on its complement. We make this choice in the ordering.

The elementary bounds used for the three regions are
\[
 \begin{array}{ll}
 2.37t+3.5D\le .184+11.2W & (0\le t\le .5),\\
 2.37t+5D\le .184+11.2W & (.5\le t\le1.8),\\
 23\le .184+11.2W & (1.8\le t\le2.16).
 \end{array}
\]
The mean of either test is $-1$. Hence if $h=0$ then $M\le .184m+11.2E$. This is impossible for $M\ge.323$, with margin at least $41/31250$. For the chosen triple every cell of that layer has at least three strings. This settles the case when both masses are at least $.323$, since the triples may be chosen separately.

We also need a less precise bound valid for **any** triple. Use $9.1W+4\sum_{i\in I}e_i\le16W$ on the chosen layer. On the opposite layer $4.1t+5D\le .39+16W$. This gives
\[
 M\le24h+.39m+16E. \tag{C2}
\]
For $m\le.323$ it follows that every cell in every triple of the larger layer has at least three strings.

**A sum of lift tests.** Suppose $N\le47$ and take the larger layer as chosen, so $m\le.323$. For any triple some cell contains at most five, four or three occupied rounded lifts according as the lower bound for the opposite site count is zero, nine or sixteen. Let $j$ count the strings present on both lifts. Use $k$ for an upper bound on the number present on one lift, namely the cell limit minus $2j$. At least three strings occur. In a cell with limit five the exceptional possibility $(j,k)=(2,1)$ is easily removed. The one-lift inequality of Theorem 4f still holds on $D\le4.65$. Its small-$D$ test (10) is unchanged, the distance-one bound from $D\ge1$ uses $W\ge8/9$, and the other cases use $.30D\le.70W$. Set
\[
 A_0(t)=.05t+\tfrac{.8}9 t^2,\qquad
 L_0(t)=.0442(1+t/3)^4(1+t/6).
\]
On the opposite layer these bound $|A_s-1/20|$ and $|L_s|$ for any target $s$, by the averaged sign polynomial and the half-angle product bound of Theorem 4f. We have $.14 A_0+.86 L_0\le .04+.70W$. The extra string thus has mass at most $.14/20+.04(.037)+.70E$. Use this for $h$ in (C2), targeting the two double strings. At $m\le.037$ the resulting contradiction has margin at least $16777/100000$.

For the remaining cases fix a triple and orient its cell toward the positive signs. Let $C=\prod_{i\in I}(1+r_i)/8$ and put $a=.12$, $u=1-a$. We use
\[
 C\le\sum_{s\ \rm double} A_s+
       \sum_{s\ \rm single}(a A_s+u L_s)+B W \tag{C3}
\]
on the chosen layer. The tensor coordinate $L_s$ is oriented toward the occupied lift of $s$. All $A_s$ are the normalized averaged polynomials from Theorem 4f. The constants for (C3) and the opposite-layer bound below are as follows. The column $m_0$ is the upper endpoint for $m$ in the indicated range.

| Range of $m$ | $m_0$ | Cell limit | $j$ | $k$ | $B$ | $c$ | Final margin |
|---|---:|---:|---:|---:|---:|---:|---:|
| $[0,.037]$ | .037 | 5 | 0 | 5 | 2.4 | .219 | .041142 |
| $[0,.037]$ | .037 | 5 | 1 | 3 | 2.4 | .133 | .00773 |
| $[.037,.17]$ | .17 | 4 | 0 | 4 | 2.4 | .173 | .01218 |
| $[.037,.17]$ | .17 | 4 | 1 | 2 | 2 | .091 | .00162 |
| $[.17,.323]$ | .323 | 3 | 0 | 3 | 1.51 | .136 | .001935 |

To prove (C3), fix one site in the chosen layer. For the independent flips write $P_s$ for the probability of ending at string $s$, and $P_*$ for the probability of no flips. Then $C$ is the probability of entering or remaining in the cell and $|L_s|=\sqrt{P_s}$. At a matching single target its sign is positive. Also $A_s\ge P_s$ and for a target differing in one position $A_s\ge(8/15)P_*$. Thus if the initial string lies inside the cell its own term pays at least $P_*$, and if outside, $C\le1-P_*$. It remains to bound the loss from nonmatching singles together with at most $1-P_*$.

For $D\le.3$, each flip probability is at most $r d_i$ with $r=.273$ by rationalizing $1-\sqrt{1-d_i}$. Hence $1-P_*\le rD$. If $l$ singles differ in exactly one position, those positions are distinct. For $l>0$ their aggregate loss is at most
\[
 u\sqrt{lrD}-la(8/15)(1-.3r)
 \le \frac{u^2 r D}{4a(8/15)(1-.3r)} .
\]
Each more distant single costs at most $urD/2$ by taking two differing positions. Adding these estimates for $0\le l\le k$ gives at most $BW$, since $W\ge(1-.3/9)D$. In this sum omit the neighbor bound when $l=0$.

For $D\ge.3$ put
\[
 z(D)=\begin{cases}
 (1-\sqrt{1-D})/2 & D\le1,\\
 \min(1,D/2) & D>1.
 \end{cases}
\]
Then $1-P_*\le z(D)$ by the union bound, since the ratio of flip probability to $d_i$ increases with $d_i$. Cauchy on the nonmatching singles bounds the total loss by $z+u\sqrt{kz}$. This suffices in the first four rows. In the final row a site initially inside the cell matches a single target. Its own term pays at least $aP_*+u\sqrt{P_*}$ and at most two nonmatching terms cost anything. Thus it suffices to use
\[
 1-a(1-z)-u\sqrt{1-z}+u\sqrt{2z}\le1.51W.
\]
These three univariate checks use $k=5,2$ in the general bound and the last display in the special case. On the 4350 intervals of length $.001$ from $.3$ to $4.65$ use $z$ at the right endpoint and the smaller endpoint value of the concave $W$. Upper square roots have denominator $10^8$, with a lower root obtained by dividing the radicand by its upper root, using zero at zero. The minimum margins exceed $.05,.07,.03$, respectively.

For the last row and a site outside the cell, identify one required flip, with $d=d_i$ and probability $q=q_i'$. Now $C\le q$. If $D\ge2$, the bound $1/2+u\sqrt{3/2}$ suffices. Otherwise, among the three single strings at most one can be reached by this flip alone. Isolate one string, taking the one reachable by that flip alone if it exists. The other two require at least one more flip. By independence and Cauchy the total loss is at most
\[
 q+u\sqrt q\,(1+\sqrt{D-d}).
\]
For $d\le.2$ use $q\le.053$. On $.3\le D\le1$ replace $\sqrt{D-d}$ by $\sqrt D$, and compare at $.3$ since the ratio of each term to $W$ decreases up to 1. For $1\le D\le2$ use $\sqrt2$ and $W\ge8/9$. For $d\ge.2$ we have $W(D)-W(d)\ge2(D-d)/3$, since $d\le1$ and $D<2$. Here $W(v)=v(1-v/9)$. After bounding the mixed radical by a square, it remains to verify
\[
 (1+u^2/(4B(2/3)))t^2+ut < B W(4t^2(1-t^2)),
 \qquad .229\le t\le.708 .
\]
This includes $t=\sqrt q$. It completes the proof of (C3).

**Taking means.** Choose a triple minimizing the integral on the opposite layer of the sum of the absolute nonconstant monomials of $C$ with their coefficients. Its value is at most the integral there of $t/8+D/18$, by the triple average used in Theorem 4f. This choice works for all orientations. Choose a deficient cell for this triple. In every row of the table,
\[
 t/8+D/18+(j+ka)A_0(t)+ukL_0(t)\le c+BW\quad(0\le t\le2.16).
\]
The multilinear tests have their constant means, and the odd coordinates have mean zero. Integrating (C3) and accounting for the opposite contribution therefore yields
\[
 (1-m)\big(1/8-(j+ka)/20\big)\le BE+cm .
\]
Using fewer singles only strengthens the contradiction. The difference between left and right is smallest at $m_0$ and equals the last column, always positive. All polynomial inequalities used here are verified in `cell.py` by exact rational arithmetic and Sturm counts with positive endpoint tests. This proves the lower bound. The construction in §5 gives equality.


### Separating the three single lifts by distance

**Theorem 4h.** At $t_2\ge1967/2000$ the two minima on $2D_9$ are 48.

Assume at most 47 sites. Use the principal direction and the two layers of Theorem 4g, now with the following rational bounds.
\[
 \eta=.0165,\quad b=.00832,\quad w=.9658,\quad
 E=.01939,\quad R=.0405,\quad 0\le D\le4.67.
\]
Indeed $2b(1-b)>\eta$, $9-8/(1-b)>w^2$, $9/(2w)<4.67$, $9b/(4w)<E$ and $E<R(1-4.67/9)$. Thus $\mathbb E W<E$ and $\mathbb ED<R$. As before let $m$ be the smaller mass and $M=1-m$. The two Gram estimates now give at least nine and sixteen sites for $m\ge.041$ and $m\ge.19$ respectively. Their lower eigenvalue margins are at least $.0005$ and $.00591796$.

**Reductions.** Both two-target inequalities of Theorem 4g hold with the new $E$. In the flip estimate the only changes are to use $81/4<9.1 W(4.67)$ and to check the endpoint $4.67$ as well as $2$ for $9.1W\ge12$. In the one-variable tests one may use $\sqrt D\le2.17$ throughout. If $m\ge.339$, both layers have 24 strings since
\[
 .339-.184(1-.339)-11.2E=13/62500>0 .
\]
Otherwise (C2) forces at least three strings in every triple cell of the larger layer. The margin is at least $4371/20000$. Choose a triple minimizing the opposite-layer cost of $C$ as in Theorem 4g, so this cost is at most the integral of $t/8+D/18$, $t=\sqrt D$. For that triple some larger-layer cell has at most five, four or three lifts according as $m$ is below $.041$, between $.041$ and $.19$, or at least $.19$.

The exceptional case with two doubles and one single at $m\le.041$ is impossible by (C2) and the same one-lift test. The resulting margin is
\[
 1-.041-.39(.041)-16E-24(.14/20+.04(.041)+.70E)=49829/500000 .
\]
For limits five and four, the remaining cases follow from (C3) with $a=.12$, $u=.88$ and the following constants. The margin again means $(1-m_0)(1/8-(j+ka)/20)-BE-cm_0$.

|$m_0$|$j$|$k$|$B$|$c$|Margin|
|---:|---:|---:|---:|---:|---:|
|.041|0|5|2.4|.219|.03559|
|.041|1|3|2.4|.133|.002674|
|.19|0|4|2.4|.173|.002404|
|.19|1|2|1.65|.095|.0009865|

In the last line we reduce the charge for two singles. The small-$D$ estimate is unchanged except for checking the smaller coefficient $1.65$. In the three envelope checks for $D\ge.3$ of Theorem 4g, use $B=2.4,1.65,1.51$ in order. On the 4370 intervals through $4.67$ the margins exceed $.05,.04,.03$. The cubic and higher bounds for the opposite layer use the same $A_0,L_0$ as before. Thus it remains to treat exactly three distinct single lifts in a cell. We use Hamming distance between their rounded strings, ignoring the lift signs in computing this distance.

**A pair at distance at most three.** Keep $a=.12$, $u=.88$. On the chosen layer (C3) holds with $B=1.51$ just as before. On the opposite layer put $h=.0442$, so $L_0=h(1+t/3)^4(1+t/6)$. For a pair of strings $s,s'$ differing on $I$, $1\le |I|\le3$, there is a fixed sign $e$ for which the sign of $L_s L_{s'}$ equals $e\prod_{i\in I}s_i^{\rm opp}$, where $s_i^{\rm opp}$ are the opposite-layer rounded signs. At zeros use the signs given by the same rounding. In fact a half-angle vector has, up to an overall sign, entries proportional in magnitude to $\sqrt{1+r_i},\sqrt{1-r_i}$ in the chosen basis. The sign of their product is the sign of the imaginary part of the full phase in this frame. On the opposite layer it is a fixed sign times $s_i^{\rm opp}$, and equal basis entries in the two targets contribute squares. This proves the assertion including arbitrary orientations of the tensor coordinates. At zeros the nonvanishing coordinate fixes a common orientation and the zero factor can take the required sign.

If the signs disagree we claim
\[
 |L_s+L_{s'}|\le 2(L_0-h). \tag{C4}
\]
For $t\ge1/2$, $L_0\ge2h$, so even $L_0$ suffices. For $t\le1/2$, telescope the two magnitude products. A changed factor before division by $\sqrt2$ differs by at most $1.04|r_i|$, by rationalizing the square roots. The product of the other eight factors before normalization is at most $(1+t/\sqrt8)^4$ by arithmetic-geometric mean and Cauchy. Thus the left side is at most $1.81 h t(1+.354t)^4$, which is at most the right side. Here $1.04\sqrt3<1.81$. The checker cancels $t$ in the polynomial comparison and tests on $[0,1/2]$.

If the signs agree the trivial bound is $2L_0$. It follows that the sum of the three oriented tensor coordinates in absolute value after summation is at most
\[
 3L_0-h+h e\prod_{i\in I}s_i^{\rm opp}.
\]
In the opposite frame let $r_i'$ be the real projection everywhere. The full mean of $\prod_{i\in I}r_i'$ is zero. On the opposite layer the difference from the rounded product has modulus at most $\sum_{i\in I}(1-\cos\theta_i)\le D$. On the chosen layer the absolute product is at most $t$ since at least one factor occurs. Consequently the integrated bound is the opposite integral of $3L_0-h+hD$ plus the chosen integral of $ht$.

Now the chosen cost is bounded by $1.51 W+uht\le1.65W+.0028$. The opposite cost satisfies
\[
 t/8+D/18+3aA_0+u(3L_0-h+hD)\le1.65W+.096 .
\]
Using the means in (C3) gives the impossible inequality
\[
 M(1/8-3a/20-.0028)\le1.65E+.096m.
\]
The difference between left and right is at least $43387/10000000$.

**All distances at least four.** Put $a=.103$, $u=.897$, $B=1.20$. We prove (C3) with these smaller costs. At a site in the cell, its own term pays at least $P_*$. To reach either other string requires four specified flips, hence each of their tensor coordinates has absolute value at most $(D/8)^2$ by the product inequality and $q_i'\le d_i/2$. The loss is bounded by
\[
 \min(1,D/2)+2u(D/8)^2\le BW .
\]
Divide by $D$ up to 2, taking the limit at zero. From 2 to $4.67$ use the upper endpoint in the numerator and the smaller endpoint value of $W$.

At a site outside, specify one compulsory triple flip with $d=d_i$ and probability $q=q_i'$. For $D\ge2$ use $1/2+u\sqrt{3/2}\le BW$. Otherwise put $v=D-d$. We have $W(D)\ge W(d)+2v/3$. On the remaining eight positions at most one target differs in at most one place, since the three mutual distances are still at least four. Two additional specified flips give an absolute half-angle product at most $v/4$ before multiplication by $\sqrt q$. If there is no target within one place the loss is at most $q+3u\sqrt q\,v/4$. If the closest requires one additional flip the loss is at most
\[
 q+u\sqrt q\,(\sqrt{v/2}+v/2).
\]
Both estimates suffice since $q\le d/2$, $\sqrt q\le.708$, $\sqrt{qv/2}\le(d+v)/4$ and $W(d)\ge8d/9$.

Finally suppose one target is reached by the compulsory flip alone. For that target the sign polynomial pays at least $(8+7q)(1-v/2)/15$, conditioning on no other flip. This follows from its values $8/15$ and 1 at distances one and zero. It suffices that
\[
 q+u\sqrt q-a(8+7q)/15\le B W(d),\qquad
 a/2+u(.708)/2\le2B/3 . \tag{C5}
\]
For the first substitute $q=z^2$, $d=4z^2(1-z^2)$ and check $0\le z\le.708$. This completes the chosen-layer proof. The opposite-layer estimate is
\[
 t/8+D/18+3aA_0+3uL_0\le .1444+BW .
\]
But $M(1/8-3a/20)-BE-.1444m\ge3859/20000000>0$. This contradicts (C3) after integration.

**Finite checks.** The script `strings.py` compiles `strings.cpp` with C++20. Fix the three cell signs. Among the $\binom{64}3=41664$ unordered triples on six free positions it finds 40704 with a close pair and 960 with all distances at least four. Indeed the distance sum is at most twelve, so in the latter case each position separates one target from the other two and each target is separated twice. Choosing the first string and partitioning the six positions gives $64\binom62\binom42/6=960$. For each of the 960 triples, checking all 256 patterns remaining after a compulsory flip gives 245760 tests of the one-neighbor condition. The sign calculation checks $64^2\binom6j$ choices at distance $j=1,2,3$ by varying the first target, the changed positions and the opposite signs. The fixed orientation factor is immaterial. These counts are independent of the analytic bounds.

The scripts `cell.py` and `distance.py` check the rational computations. For the five new polynomial comparisons they verify positive endpoint values and zero Sturm counts after moving the costs to the same side. In order these tests have degrees $4,4,5,8,5$. Section 5 supplies the matching upper rule. The proof leaves the unrestricted cases 44 through 47 open.


## 5. Common upper constructions

For order twelve use a first row of ones followed by eleven rows indexed by $i$ modulo eleven. The initial entry is $-1$, and the remaining entries indexed by $j$ are $+1$ if $j-i$ is zero or a nonzero square and $-1$ otherwise. The script `upper.py` verifies orthogonality and all signed-row moments through degree three after adjoining the negatives of the rows. Indeed odd degrees cancel by signs and pairs by column orthogonality. Map signs $s$ to $(1-s)/2$. For period $2\mathbb Z^{12}$ put $z_i=e^{\pi i x_i}$. The only interior nonconstant characters are products of one to three such phases or conjugates on distinct indices. On the array each phase equals the corresponding sign. The 24 characters
\[
 1,\ z_1,\ z_j,\ z_1 z_j\quad(2\le j\le12)
\]
with $1,z_1$ included just once are orthonormal. This proves the minimum 24. Adding every $2t$, $t\in\{0,1\}^{12}$, cancels any odd reciprocal numerator over four and retains the original cancellations for all-even numerators. The result is 98304 distinct equal sites in the doubled cell.

Here every shift is distinct modulo four for a fixed array row, and reduction modulo two recovers the row. The number of interior nonconstant modes is obtained by summing the coefficients through degree 15 of $(1+2u+2u^4+2u^9)^{12}-1$. Of these, $\sum_{i=1}^3 2^i\binom{12}i$ are all-even. The shift argument covers the remainder regardless of the number of odd entries.

For $2D_9$ restrict to the first nine columns and take both lifts separated by $2e_1$. The two lifts cancel every odd-numerator mode and retain the even ones. The script checks distinctness modulo the period using the residue vector modulo two and the parity of the sum of the integer quotients. It also checks all $834+512=1346$ cancellations directly by counts of fourth-root exponents. This completes the upper bound in §4.

## Verification and scope

The JSON files are local certificate inputs and expected reports. The v8 certificates are `eleven.json`, `higher.json` and `distance.json`. The v7 comparisons retain `frame.json`, `twelve.json`, `parity.json` and `cell.json`. Rational numbers given as decimals throughout this paper are exact. All finite inequalities use integers or rationals, with algebraic identities in the indicated number fields. Run `python3 -B replay.py` from the bundle with assertions enabled. The script sets the numerical thread counts to one before importing numerical packages. Use Python 3.10 or later with NumPy 1.24 or later and SymPy. The cell enumeration requires a C++20 compiler `c++`. The spline traversal requires a Linux C11 compiler `cc` supporting signed 128-bit arithmetic and arithmetic right shifts. It builds a temporary shared library synchronously from the delivered C source. Every compilation includes `-fsanitize=undefined,signed-integer-overflow -fno-sanitize-recover=all`, including the changed source used in the endpoint test. All arithmetic in that traversal is integral. The verifiers compare the full computed reports with `claims.json`. They generate the receipt only after all mathematical tests succeed. A separate final check compares the generated bytes and package inputs to the manifest. Independent file verification is `sha256sum -c SHA256SUMS`.

`mutate.py` runs the same arithmetic checks on a clean control and then on isolated changes before any manifest check. The endpoint probe compiles a temporary C copy that skips the final control in the last loop and requires a product-count failure. Deterministic subproofs can reuse results for the same function and identical complete serialized inputs within one process. Direct substitutions call the underlying functions afresh. The 287 previous changes and 151 new changes include alterations of the certificate inputs, computed quantities, C++ sign and distance tests, shared layout and document checks. Its output is `mutations.txt`. No solver, discovery program, network access or reference directory is required for verification. These are fixed-period results. No new density record or optimality of the open endpoints is claimed.
