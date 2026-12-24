# Exponential Separation Between Weighted Stealthiness and the Cohn–Elkies Bound

[Read the paper](paper/main.pdf) · [Zenodo preprint](https://doi.org/10.5281/zenodo.25613013) · [Evidence map](CLAIM_EVIDENCE_MAP.md) · [Download the artifact](https://github.com/matthematics1137/research-artifacts/releases/download/weighted-stealthiness-exponential-separation-v1.0.0/weighted-stealthiness-exponential-separation-v1.0.0.tar.gz)

**Matthew Schwartz** · [ORCID](https://orcid.org/0009-0009-4171-7247) · Reproducibility artifact 1.0.0 · 2026-12-24

We show that in all sufficiently large dimensions $D$, the weighted stealthiness constant $W_D$ satisfies $W_D \le \exp(-8.8560847\cdot 10^{-12}D)\,\Delta_{\mathrm{LP},D}$, where $\Delta_{\mathrm{LP},D}$ is the Cohn–Elkies linear programming bound (asymptotic, no effective starting dimension $D_0$ is claimed; about $41.19\%$ of the indicative sphere-packing exponent). The same estimate yields a lower bound on the redundancy of weighted Parseval frames of exponentials on a ball. The proof combines a four-point inequality for Gaussian sums with a contour integral using an Abel slit representation and prescribed boundary values. All finite numerical inequalities are verified by a self-contained pure-Python interval certificate, and 11 dedicated Lean 4.24.0 modules (343 compiled theorems and lemmas, standard axioms only) verify core algebraic, rational, and certificate steps.

## Fast integrity check (Python stdlib only)

Download and unpack the [versioned archive](https://github.com/matthematics1137/research-artifacts/releases/tag/weighted-stealthiness-exponential-separation-v1.0.0). Using Python 3.10+ standard library only:

```sh
python3 -B check_claims.py
```

This verifies all 11 pure Paper A Lean 4.24.0 module digests and the Wave 6 receipt, the `analysis/appendixA_cert.py` run receipt (`PASS`, `8.8560847e-12`), and headline arithmetic bounds.

## Full interval certificate replay (Python stdlib only, ~72 s)

```sh
OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 python3 -B -u analysis/appendixA_cert.py
```

In `horizontal()`, the printed `endpoint upper term (leading dropped for r<=0)` values exceed the Theorem 12.2 bounds only when the leading slope term is retained; they are applied only when slope $\le 0$ with that leading term dropped.

[Evidence map](CLAIM_EVIDENCE_MAP.md) · [License map](LICENSE) · [Third-party notices](THIRD_PARTY_NOTICES.md) · [Citation metadata](CITATION.cff)

## AI disclosure

OpenAI Codex, Google Gemini, and Anthropic Claude assisted with mathematical arguments, proof checking, adversarial audits, Lean 4.24.0 formalizations, verification scripts, and manuscript preparation. These AI-assisted checks do not constitute independent human peer review.
