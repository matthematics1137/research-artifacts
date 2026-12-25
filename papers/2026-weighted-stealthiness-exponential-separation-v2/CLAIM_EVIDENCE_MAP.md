# Claim-Evidence Map — Exponential Separation Between Weighted Stealthiness and the Cohn-Elkies Bound

| Component | Location | Status |
|---|---|---|
| Compiled manuscript | [paper/main.pdf](paper/main.pdf) and [paper/paperA-v8.tex](paper/paperA-v8.tex) | Verified (`pdflatex`, zero undefined refs/overfull boxes) |
| Headline results | Rate 1.09024e-11 from D0 = 116,547,866,105,175; -51.49% at 1.090126e-11; -8.55% at 8.8560847e-12; Mellin/Airy 2.70 (D/2)^(1/3); 39 bands; K = 6.31749292896. | Checked in `analysis/` |
| Lean 4.24.0 subset (17 modules) | [lean/SHA256SUMS.txt](lean/SHA256SUMS.txt) and [lean/lean-wave8-receipt.txt](lean/lean-wave8-receipt.txt) | `BAD_AXIOMS=0`, standard axioms only |
| Fast integrity check | [check_claims.py](check_claims.py) | Pure Python stdlib, read-only |

Algebraic, combinatorial, rational, and certificate-step checks are formalized in Lean 4.24.0; full numerical/interval/exact replays live in `analysis/`; analytic arguments remain in the paper.
