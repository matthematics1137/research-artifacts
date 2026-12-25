# Improved Linear Programming Bounds and Periodic Uniqueness for the Regular Octahedron

Matthew Schwartz · ORCID `0009-0009-4171-7247` · Version `1.0` (`2026-12-25`)

Preprint DOI: [10.5281/zenodo.25640074](https://doi.org/10.5281/zenodo.25640074)  
Tagged Artifact: [https://github.com/matthematics1137/research-artifacts/releases/tag/octahedron-packing-linear-programming-bound-v1.0.0](https://github.com/matthematics1137/research-artifacts/releases/tag/octahedron-packing-linear-programming-bound-v1.0.0)

Initial standalone preprint release (v1.0).

## Headline Results

18/19 <= Delta_LP < 0.947849951725291 (>98.1149% closed from 0.972912750); 120,429 Bernstein leaves + face at infinity; continuous Borel 18/19 uniqueness through 2L..8L (23,661 simplices, 71,517 leaves).

## Quick Verification

```sh
python3 -B check_claims.py
```

See [CLAIM_EVIDENCE_MAP.md](CLAIM_EVIDENCE_MAP.md), [paper/main.pdf](paper/main.pdf), [paper/paperE-v11.tex](paper/paperE-v11.tex), [lean/lean-wave8-receipt.txt](lean/lean-wave8-receipt.txt), and `analysis/` for full reproduction instructions.

## Use of AI

OpenAI Codex, Google Gemini, and Anthropic Claude were used to develop mathematical arguments, check proofs, perform adversarial audits, prepare Lean 4.24.0 formalizations and verification scripts, and draft and revise the manuscript. These AI-assisted checks do not constitute independent human peer review.
