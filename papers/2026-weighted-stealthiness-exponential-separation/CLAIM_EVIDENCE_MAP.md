# Claim–Evidence Map

The [paper](paper/main.pdf) contains the full analytic proofs. All numerical checks use the Python standard library only (no external packages or datasets).

| Claim | Source / Proof | Verification Artifact |
| --- | --- | --- |
| Theorem A: $W_D \le \exp(-8.8560847\cdot 10^{-12}D)\Delta_{\mathrm{LP},D}$ for all sufficiently large $D$ (ineffective $D_0$) | Sections 2–8, Appendix A | [analysis/appendixA_cert.py](analysis/appendixA_cert.py) · [results/appendixA_receipt.txt](results/appendixA_receipt.txt) |
| Exponential Parseval frame redundancy corollary ($1/W_D$) | Section 2.1 | Analytic consequence of Theorem A |
| Displaced Gram comparison, Abel slit budget, two-lip charge, lower-edge Laurent & chord debit ($< 0.00069049$) | Sections 4–7, Appendix A.1–A.3 | [analysis/appendixA_cert.py](analysis/appendixA_cert.py) + `PaperALean/DisplacedGram.lean`, `AbelCurvedSlit.lean`, `ContourRefinementCore.lean`, `ContourOptV3.lean` |
| Finite-alphabet entropic transport ($K=4$ line, $D=2\text{–}9$, $5.21809^{D/2}$) & repaired 3-minor Fourier variation ($8,18,64$; minima $2,6,18$) | Section 10, Appendix B | [analysis/appendixA_cert.py](analysis/appendixA_cert.py) + [results/appendixA_receipt.txt](results/appendixA_receipt.txt) |
| Fixed scalar-packet obstruction ($L > 0.56 L_{\mathrm{old}}$) & radius-3 horizontal caps ($< 9.032\cdot 10^{-12}$, $< 8.91\cdot 10^{-12}$) | Sections 11–12 | [analysis/appendixA_cert.py](analysis/appendixA_cert.py) + `PaperALean/LosslessPacket.lean`, `BarrierCertificate.lean` |
| Lean 4.24.0 audit summary (42/42 joint build, 11 pure Paper A modules / 343 decls, standard axioms only) | Appendix A.4 | [lean/lean-wave6-42mod-receipt.txt](lean/lean-wave6-42mod-receipt.txt) · [lean/SHA256SUMS.txt](lean/SHA256SUMS.txt) |
