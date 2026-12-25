# Paper C v8 · T194

**Dimension eleven admits a strict weighted advantage.** One period has minima four and five, and its optimal weighted rules have a unique projection up to translation and ordering. A second family of periods has both minima eight. The Park bound increases by ten sites. On $2D_9$ the sufficient alignment threshold drops from $.985$ to $.9835$.

| Period or question | v7 | v8 |
|---|---:|---:|
| Vardy in dimension 20, $7/2<R^2\le4$ | 64 | **64** |
| Vardy at $R^2=7/2$ | 16-site equal rule | 16-site equal rule |
| Dimensions with $N_w=8$, $N_u=10$ at $R^2=2$ | $D\ge12$ | **$D\ge12$** |
| Strict gap in dimension 11 at $R^2=2$ | open | **$N_w=4$, $N_u=5$**, valid from $D=9$ |
| Two shorter perpendicular lines, Theorem 2b | — | **$N_w=N_u=8$** |
| Park $4\mathbb Z^{12}$, $R^2=1$ | [65,647, 98,304] | **[65,657, 98,304]** |
| Same cell on one integer-grid translate | [91,155, 98,304] | [91,155, 98,304] |
| Park $2\mathbb Z^{12}$, $R^2=1$ | 24 | 24 |
| $2D_9$, $R^2=1$, unrestricted | [44, 48] | [44, 48] |
| $2D_9$ on any two integer-grid translates | 48 | 48 |
| Sufficient $t_2$ for both minima on $2D_9$ to equal 48 | $197/200$ | **$1967/2000$** |

Here $[a,b]$ denotes $a\le N_w\le N_u\le b$. The two minima allow positive normalized weights and equal weights, respectively. Sites may be real. Only $0<|v|^2<R^2$ is constrained. For independent sites $x,y$ write $q_i=\cos(2\pi(x_i-y_i))$ and $t_2=\sum_{i<j}\mathbb E(q_iq_j)/36$.

## Results and limits

The [paper](paperC_v8.md) and [proof guide](proof.md) are self-contained with the delivered inputs. The Vardy verification retains 152 vertices and 7906 triangles. The twelve-dimensional construction retains all 322 short modes. In the dimension-eleven gap the dual consists of $A_9^*$ and two perpendicular lines of squared length $11/10$. The separate question of eight versus ten in dimension eleven remains open.

The higher-degree Park quotient lies strictly between 65656.331 and 65656.332. A lower bound above 66,000 remains open. The distance split for three lifts proves the new conditional result. Sizes 44 through 47 without restrictions and a sufficient threshold of $.95$ remain open.

Both C11 traversals test 834451800 products. The C++20 check enumerates all 41664 triples of distinct strings in an oriented cell. All builds, including modified probes, use `-fsanitize=undefined,signed-integer-overflow -fno-sanitize-recover=all`. The structural checks cover the 35 distinct equation labels, section links, field order, shift and branch bounds. The run must reject all 438 mutations, including all 287 previous cases and 151 additions.

## Reproduction

Run from the delivered directory in a Linux shell. Use Python 3.10 or later with assertions enabled, NumPy 1.24 or later, SymPy, GNU-compatible `sha256sum`, `cc` supporting C11, signed 128-bit arithmetic and arithmetic right shifts, and `c++` supporting C++20. Both compilers need UBSan. No optimizer, network or external data files are used. The complete integer traversals take several minutes. All three runs should return zero and reproduce the supplied files byte for byte.

~~~sh
set -eu
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1 BLIS_NUM_THREADS=1
tmp=$(mktemp -d)
mkdir "$tmp/copy" "$tmp/build"
cp -R . "$tmp/copy/"
cd "$tmp/copy"
export TMPDIR="$tmp/build"
sha256sum -c SHA256SUMS
test ! -s stderr.txt
python3 -B replay.py >"$tmp/replay.out" 2>"$tmp/replay.err"
cmp receipt.txt "$tmp/replay.out"
cmp stderr.txt "$tmp/replay.err"
python3 -B mutate.py >"$tmp/mutate.out" 2>"$tmp/mutate.err"
cmp mutations.txt "$tmp/mutate.out"
cmp stderr.txt "$tmp/mutate.err"
python3 -B ubsan.py >"$tmp/ubsan.out" 2>"$tmp/ubsan.err"
cmp ubsan.txt "$tmp/ubsan.out"
cmp stderr.txt "$tmp/ubsan.err"
sha256sum -c SHA256SUMS
~~~

T194_DONE
