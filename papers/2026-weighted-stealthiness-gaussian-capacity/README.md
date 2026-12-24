# Weighted Stealthiness and the Capacity of Finite Gaussian Constellations

[Read the paper](paper/main.pdf) · [Zenodo preprint](https://doi.org/10.5281/zenodo.25613051) · [Evidence map](CLAIM_EVIDENCE_MAP.md) · [Download the artifact](https://github.com/matthematics1137/research-artifacts/releases/download/weighted-stealthiness-gaussian-capacity-v1.0.0/weighted-stealthiness-gaussian-capacity-v1.0.0.tar.gz)

**Matthew Schwartz** · [ORCID](https://orcid.org/0009-0009-4171-7247) · Reproducibility artifact 1.0.0 · 2026-12-24

We determine the leading exponential term in the capacity loss of finite $m$-point Gaussian channel constellations as both signal-to-noise ratio $P$ and $u = m^{1/D}/\sqrt{P}$ tend to infinity at arbitrary relative rates: $-\log H_m(P) = (c_D + o(1))u$ with $c_D = 2\sqrt{2}(D!\,W_D)^{1/D}$, where $W_D$ is the weighted stealthiness constant. Assuming the planar Fourier certificate in $D=2$ and stationary attainment in $D\in\{21,22,23,25,\dots,44\}$, we prove $W_D = \Delta_{\mathrm{LP},D} \iff D\in\{1,2,8,24\}$ for $1\le D\le 44$, together with **17 unconditional quantitative gaps** ($D=3\text{–}7, 9\text{–}20$; in particular $W_3 < 0.77733672509$), sharp stability bounds in $D=2,8,24$, fixed-power staggered planar rings ($3.630412774\ldots$ vs. $3.544908\ldots$ for ordinary polar quadrature), and signed-mixture bounds ($c_{2,\pm} < 3.978712491169972591$, no periodic gain over $A_2$ for $m \le 40$). This extends the earlier first version (doi:10.5281/zenodo.25542044).

## Fast integrity check (Python stdlib only)

Download and unpack the [versioned archive](https://github.com/matthematics1137/research-artifacts/releases/tag/weighted-stealthiness-gaussian-capacity-v1.0.0). Using Python 3.11+ standard library only:

```sh
python3 -B check_claims.py
```

This verifies all 30 Lean 4.24.0 module digests and the Wave 6 receipt, all 34 certificate data digests recorded in `certs/receipt.txt`, `RC=0` with empty `certs/stderr.txt`, and exact arithmetic spot checks (`W_3 < 0.77733672509`, `10,164,372` boxes, `0` unresolved, and the `p=2` high-power limit `3.630412774...`).

## Full numerical replay (NumPy, SciPy, mpmath)

```sh
cd certs
OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1 python3 -B -u replay_all.py >receipt.txt 2>stderr.txt
```

`macro_fixed_p/replay.py` invokes `finite.py` internally. The full sequential replay runs 41 children (~218 s, ~109 MiB max child RSS on the reference machine).

[Evidence map](CLAIM_EVIDENCE_MAP.md) · [License map](LICENSE) · [Third-party notices](THIRD_PARTY_NOTICES.md) · [Citation metadata](CITATION.cff)

## AI disclosure

OpenAI Codex, Google Gemini, and Anthropic Claude assisted with mathematical arguments, proof checking, adversarial audits, Lean 4.24.0 formalizations, verification scripts, and manuscript preparation. These AI-assisted checks do not constitute independent human peer review.
