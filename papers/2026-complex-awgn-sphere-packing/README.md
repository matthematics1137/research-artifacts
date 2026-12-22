# Sphere Packing, Radially Stratified Lattices, and High-SNR Multidimensional Gaussian Constellation Capacity

[Read the paper](paper/main.pdf) · [Zenodo preprint](https://doi.org/10.5281/zenodo.25542044) · [Proofs and checks](CLAIM_EVIDENCE_MAP.md) · [Download the artifact](https://github.com/matthematics1137/research-artifacts/releases/download/complex-awgn-sphere-packing-v1.0.0/complex-awgn-sphere-packing-v1.0.0.tar.gz)

**Matthew Schwartz** · [ORCID](https://orcid.org/0009-0009-4171-7247) · Reproducibility artifact 1.0.0 · 2026-12-22

On the $D$-dimensional AWGN channel $Y=X+Z$ ($Z\sim\mathcal{N}(0,I_D)$, average power $\mathbb{E}\|X\|_2^2\le DP$, at most $m$ points, spherical peak budget $\|X\|_2^2\le DB^2P$), radially stratified dual-packing lattices attain exponent $\min\{\Delta(\Lambda_0^*)^{1/D}(D!)^{1/D}2\sqrt{2}\,m^{1/D}/\sqrt{P},\,DB^2/2\}$. A Cohn--Elkies linear-programming converse bounds all positive $m$-point mixtures by $\Delta_{\mathrm{LP},D}^{1/D}(D!)^{1/D}2\sqrt{2}\,m^{1/D}/\sqrt{P}$. Together with Viazovska's theorem and its 24D counterpart, this determines the exact optimal exponent in $D=1$ ($\mathbb{Z}$), $D=8$ ($E_8$), and $D=24$ ($\Lambda_{24}$). In $D=2$, exact rational degree-3 and degree-5 Laguerre certificates verified in Lean 4.24.0 bracket $c_{2,+}\in[3.80925, 3.82307]$, strictly below the signed rank bound $4$.

## Reproduce offline checks

Download and unpack the [versioned archive](https://github.com/matthematics1137/research-artifacts/releases/tag/complex-awgn-sphere-packing-v1.0.0). Using Python 3.11+ standard library only:

```sh
python3 -B check_claims.py
```

This verifies the SHA-256 digests of the three Lean 4.24.0 source files against `lean/replay.out` and re-runs `analysis/complex22_checks.py` (exact rational degree-3 and degree-5 Laguerre certificates, Poisson summation on $A_2$, and uniform-buffer convergence through $P=10^{12}$).

To replay the 45 Lean 4.24.0 theorems independently on a pinned Lean 4.24.0 + Mathlib v4.24.0 host:

```sh
python3 -B lean/replay.py /path/to/mathlib
```

[Evidence map](CLAIM_EVIDENCE_MAP.md) · [License map](LICENSE) · [Third-party notices](THIRD_PARTY_NOTICES.md) · [Citation metadata](CITATION.cff)

## AI disclosure

OpenAI Codex and Google Gemini were used to develop mathematical arguments and proofs, search and compare the literature, prepare Lean 4.24.0 formalizations and Python checks, perform an adversarial audit, and draft and revise the manuscript. These AI-assisted checks do not constitute independent human peer review.
