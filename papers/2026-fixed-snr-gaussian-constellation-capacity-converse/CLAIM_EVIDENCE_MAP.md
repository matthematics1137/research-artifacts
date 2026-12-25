# Claim-Evidence Map — Fixed-SNR Converse Bounds for Finite Gaussian Constellations

| Component | Location | Status |
|---|---|---|
| Compiled manuscript | [paper/main.pdf](paper/main.pdf) and [paper/paperD-v7.1.tex](paper/paperD-v7.1.tex) | Verified (`pdflatex`, zero undefined refs/overfull boxes) |
| Headline results | Pure-stdlib 2^(-224)/2^(-320) directed intervals; deg-599 C_599 < 3.809251227455829383335241705026227603292289264520 (excess < 8.504447214129e-41); 77/77 floors, 42/42 maxima, 7/7 planar & 6/6 HD11 ceilings. | Checked in `analysis/` |
| Lean 4.24.0 subset (8 modules) | [lean/SHA256SUMS.txt](lean/SHA256SUMS.txt) and [lean/lean-wave8-receipt.txt](lean/lean-wave8-receipt.txt) | `BAD_AXIOMS=0`, standard axioms only |
| Fast integrity check | [check_claims.py](check_claims.py) | Pure Python stdlib, read-only |

Algebraic, combinatorial, rational, and certificate-step checks are formalized in Lean 4.24.0; full numerical/interval/exact replays live in `analysis/`; analytic arguments remain in the paper.
