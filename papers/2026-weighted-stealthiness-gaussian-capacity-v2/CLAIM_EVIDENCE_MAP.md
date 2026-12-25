# Claim-Evidence Map — Weighted Stealthiness and the Capacity of Finite Gaussian Constellations

| Component | Location | Status |
|---|---|---|
| Compiled manuscript | [paper/main.pdf](paper/main.pdf) and [paper/paperB-v3.9.tex](paper/paperB-v3.9.tex) | Verified (`pdflatex`, zero undefined refs/overfull boxes) |
| Headline results | W_3 < 0.75899727375 (33,886,919 nodes); D = 50 margin 68e-15; new strict gaps D = 51..54; 17 direct strict rows; 46,295,348 nodes, 0 unresolved; sharp {1,2,8,24} separated from strict gaps. | Checked in `analysis/` |
| Lean 4.24.0 subset (39 modules) | [lean/SHA256SUMS.txt](lean/SHA256SUMS.txt) and [lean/lean-wave8-receipt.txt](lean/lean-wave8-receipt.txt) | `BAD_AXIOMS=0`, standard axioms only |
| Fast integrity check | [check_claims.py](check_claims.py) | Pure Python stdlib, read-only |

Algebraic, combinatorial, rational, and certificate-step checks are formalized in Lean 4.24.0; full numerical/interval/exact replays live in `analysis/`; analytic arguments remain in the paper.
