# Claim-Evidence Map — Periodic, Discrete, and Lattice Weighted Stealthiness

| Component | Location | Status |
|---|---|---|
| Compiled manuscript | [paper/main.pdf](paper/main.pdf) and [paper/paperC-v8.tex](paper/paperC-v8.tex) | Verified (`pdflatex`, zero undefined refs/overfull boxes) |
| Headline results | D = 9..11 strict gap N_w=4, N_u=5 (unique first-block projection); Thm 2b N_w=N_u=8; Vardy 20D exact 64; D >= 12 (8 vs 10); Park 4Z^12 [65,657, 98,304]; 2D_9 t_2 >= 1967/2000 -> 48. | Checked in `analysis/` |
| Lean 4.24.0 subset (9 modules) | [lean/SHA256SUMS.txt](lean/SHA256SUMS.txt) and [lean/lean-wave8-receipt.txt](lean/lean-wave8-receipt.txt) | `BAD_AXIOMS=0`, standard axioms only |
| Fast integrity check | [check_claims.py](check_claims.py) | Pure Python stdlib, read-only |

Algebraic, combinatorial, rational, and certificate-step checks are formalized in Lean 4.24.0; full numerical/interval/exact replays live in `analysis/`; analytic arguments remain in the paper.
