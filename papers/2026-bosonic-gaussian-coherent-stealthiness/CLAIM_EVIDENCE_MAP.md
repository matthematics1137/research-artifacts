# Claim-Evidence Map — Finite Coherent Alphabets on the k-Mode Bosonic Gaussian Channel

| Component | Location | Status |
|---|---|---|
| Compiled manuscript | [paper/main.pdf](paper/main.pdf) and [paper/paperF-v5.tex](paper/paperF-v5.tex) | Verified (`pdflatex`, zero undefined refs/overfull boxes) |
| Headline results | k = 1..27 modes (24 strict through D=54 + sharp k=1,4,12); W_3 < 0.75899727375 (homodyne < 3.315078507318); 11 stronger Q3 floors; exact b=0 antipodal Holevo formula; 160/160 mutations. | Checked in `analysis/` |
| Lean 4.24.0 subset (4 modules) | [lean/SHA256SUMS.txt](lean/SHA256SUMS.txt) and [lean/lean-wave8-receipt.txt](lean/lean-wave8-receipt.txt) | `BAD_AXIOMS=0`, standard axioms only |
| Fast integrity check | [check_claims.py](check_claims.py) | Pure Python stdlib, read-only |

Algebraic, combinatorial, rational, and certificate-step checks are formalized in Lean 4.24.0; full numerical/interval/exact replays live in `analysis/`; analytic arguments remain in the paper.
