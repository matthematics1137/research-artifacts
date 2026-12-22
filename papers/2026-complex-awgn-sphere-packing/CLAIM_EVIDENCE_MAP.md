# Claim–Evidence Map

The [paper](paper/main.pdf) contains the analytic proofs. All numerical checks use pure Python standard library and mathematical examples only (no external datasets).

| Claim | Source / Proof | Verification Artifact |
| --- | --- | --- |
| Exact 2D Eckart–Young tail & uniform $c_2 > 0.432$ | Section 2, Lemma 2 | [Rank2D.lean](lean/Rank2D.lean) (7 theorems, Lean 4.24.0) |
| Finite 2D circular peak KL converse | Section 2, Theorem 2 ($D=2$) | [Peak2D.lean](lean/Peak2D.lean) (10 theorems, Lean 4.24.0) |
| Exact rational degree-3 & degree-5 Laguerre certificates ($4\sqrt{\Delta} < 3.84107$ and $< 3.82307 < 4$) | Section 4, Eq. (2) | [Certificate.lean](lean/Certificate.lean) (28 theorems, Lean 4.24.0) |
| Tail checks ($D=1..4$), peak checks, $A_2$ Poisson summation, uniform-buffer $P=10^{12}$ convergence | Sections 2–4 | [complex22_checks.py](analysis/complex22_checks.py) · [saved output](results/complex22_checks.out) |
| Radially stratified lattice achievability (Thm. 3) & cube-tiling localization converse (Thm. 4) | Sections 3–4 | Paper-proved and adversarially audited; explicitly tracked `open` in [lemma-dag.json](lean/lemma-dag.json) |
| Lean 4.24.0 audit log (45 theorems, standard axioms only) | Section 5 | [replay.py](lean/replay.py) · [replay.out](lean/replay.out) |
