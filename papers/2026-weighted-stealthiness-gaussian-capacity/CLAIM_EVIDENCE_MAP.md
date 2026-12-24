# Claim–Evidence Map

The [paper](paper/main.pdf) contains the full analytic proofs. All numerical checks use mathematical examples and rational/interval certificates only (no external datasets).

| Claim | Source / Proof | Verification Artifact |
| --- | --- | --- |
| Exact capacity exponent $c_D = 2\sqrt{2}(D!\,W_D)^{1/D}$ in arbitrary joint limits | Sections 2–5, Theorem 1.1 | Analytic proofs + algebraic/pruning/rank/frame Lean 4.24.0 cores (`lean/`) |
| Classification $1 \le D \le 44$ (conditional on planar certificate in $D=2$ and attainment in the 23 non-marked strict cases) | Section 6, Theorem 1.2, Appendix E | `7,826,372` historical boxes in $D=27\text{–}44$ + 55 SHA-256 digests recorded in Table 9 (external historical files); $D=21\text{–}23,25,26$ rational targets in Table 5 |
| Unconditional 17-dimension gaps ($D=3\text{–}7, 9\text{–}20$; $W_3 < 0.77733672509$) | Section 7, Appendix A | [certs/marked17/replay.py](certs/marked17/replay.py) (`10,164,372` boxes, `0` unresolved) + `MarkedQuadraticDual*.lean` |
| Sharp stability in $D=2,8,24$ | Section 8 | [certs/stability/stability.py](certs/stability/stability.py) (5 scalar + 2 curvature checks) + `VarianceStability.lean`, `CrystallizationStability.lean` |
| Fixed-power staggered rings ($p=2$: $3.630413$ vs. polar $3.544908$) & restricted optimality | Sections 9–10, Appendices B–C | [certs/macro_fixed_p/replay.py](certs/macro_fixed_p/replay.py) + `FixedPStaggeredCore.lean`, `MacroStaggeredFixedP.lean` |
| Signed mixtures ($c_{2,\pm} < 3.978712491169972591$) & periodic exclusion ($m \le 40$) | Section 11, Appendix D | [certs/signed_period/period.py](certs/signed_period/period.py) + `SignedConverse2D.lean` |
| Lean 4.24.0 audit summary (42/42 joint build, 30 Paper B modules / 497 decls, standard axioms only) | Section 12 | [lean/lean-wave6-42mod-receipt.txt](lean/lean-wave6-42mod-receipt.txt) · [lean/SHA256SUMS.txt](lean/SHA256SUMS.txt) |
