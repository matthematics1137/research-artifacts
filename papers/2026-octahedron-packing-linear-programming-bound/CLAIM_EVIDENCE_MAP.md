# Claim-Evidence Map — Improved Linear Programming Bounds and Periodic Uniqueness for the Regular Octahedron

| Component | Location | Status |
|---|---|---|
| Compiled manuscript | [paper/main.pdf](paper/main.pdf) and [paper/paperE-v11.tex](paper/paperE-v11.tex) | Verified (`pdflatex`, zero undefined refs/overfull boxes) |
| Headline results | 18/19 <= Delta_LP < 0.947849951725291 (>98.1149% closed from 0.972912750); 120,429 Bernstein leaves + face at infinity; continuous Borel 18/19 uniqueness through 2L..8L (23,661 simplices, 71,517 leaves). | Checked in `analysis/` |
| Lean 4.24.0 subset (11 modules) | [lean/SHA256SUMS.txt](lean/SHA256SUMS.txt) and [lean/lean-wave8-receipt.txt](lean/lean-wave8-receipt.txt) | `BAD_AXIOMS=0`, standard axioms only |
| Fast integrity check | [check_claims.py](check_claims.py) | Pure Python stdlib, read-only |

Algebraic, combinatorial, rational, and certificate-step checks are formalized in Lean 4.24.0; full numerical/interval/exact replays live in `analysis/`; analytic arguments remain in the paper.
