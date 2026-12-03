# A11-Induced Collatz Dynamics

**Exact Return Arithmetic, the A31 Stratum Exclusion, and Conditional Cycle-Size Constraints**

[![Lean build](https://github.com/selectist377/A11-Induced-Collatz-Dynamics/actions/workflows/lean.yml/badge.svg)](https://github.com/selectist377/A11-Induced-Collatz-Dynamics/actions/workflows/lean.yml)

Author: **Steven Selectist Albert** · Version date: 1 December 2026 · Primary class: math.NT (MSC 11B83, 37A50)

> **Scope first.** This repository does **not** prove the Collatz conjecture and does **not** give a
> self-contained proof of A31. It contains exact arithmetic for the A11 return dynamics, an A31
> numerical contradiction that takes two upstream structural estimates as inputs, a *conditional*
> cycle-size bound, and a **Lean 4 formalization of those arithmetic layers that compiles end to end**.
> See the [proof-status ledger](docs/PROOF_STATUS_MATRIX_BILINGUAL.md) for the proved / conditional / open split,
> and [`docs/NOTES_EN.md`](docs/NOTES_EN.md) for the full technical notes (including what A31 depends on
> and where the formalization stops).

## Layout

| Path | Contents |
|---|---|
| [`paper/main_en.tex`](paper/main_en.tex), [`paper/main_en.pdf`](paper/main_en.pdf) | English manuscript (29 pp., arXiv-facing) |
| [`paper/main_zh.tex`](paper/main_zh.tex), [`paper/main_zh.pdf`](paper/main_zh.pdf) | Chinese companion |
| [`lean4/`](lean4/) | **Compilable Lean 4 + Mathlib project** (`lake build`) |
| [`lean4/A11.lean`](lean4/A11.lean) | All formalized theorems (single module, namespace `A11Formalization`) |
| [`lean4/README_LEAN.md`](lean4/README_LEAN.md) | Formalization scope, proved/not-proved list, build instructions |
| [`verification/`](verification/) | Exact integer/rational checks and archived run outputs |
| [`docs/NOTES_EN.md`](docs/NOTES_EN.md) | **Technical notes**: scope, notation, proof status, Lean map, known weaknesses |
| [`docs/`](docs/) | Proof-status ledger, A31 record, research directions, arXiv metadata |
| [`.github/workflows/lean.yml`](.github/workflows/lean.yml) | CI: Lean build + exact Python checks |

## Summary

**A11/A01 dynamics.** For the accelerated Syracuse map `S(n) = (3n+1)/2^{v_2(3n+1)}`, the initial
A11 runlength is determined exactly by the binary suffix: if `u+1 = 2^{L+1} q` with `q` odd, the run
has exactly `L` states and ends at `E(u)+1 = 4·3^{L-1} q`. Compressing the run with the A01 bridge
gives an induced first-return map with the exact affine form
`F(u)+1 = α_σ(u+1) + B_σ`, `0 < B_σ < 2`, plus branch cylinders and cycle-closure divisibility.
Multi-return compositions must retain the accumulated offset; a multiplier product below 1 alone
does not imply integer descent.

**A31.** With `a_* := min_i v_3(q_i)` over a complete A11-return cycle, A31 excludes `a_* ≥ 31`.
The final step is pure arithmetic: `3^31 ∣ q_min` and `L_min ≥ 23` force
`u_min+1 ≥ 2^24·3^31 = 10,362,839,986,909,376,151,552`, while the Eliahou candidate estimate gives
`u_min+1 < 3D_0/(136ε_0) < 5.355×10^21`. The two upstream root-graph/Eliahou estimates enter as
explicit hypotheses, in the paper and in Lean alike.
12.3 F**k! The model came out them and forgot! This makes up for it. Dependence on boundaries is proven!

**Conditional cycle size.** Under the separate hypothesis A01Cap30 (`v_2(3n_i+1) ≤ 30` at every
terminal A01 odd state of a local-minimum block), the exact certificate `3^80000 > 2^126797` yields
`L ≥ 80,432,343,751` and `M ≥ 2,773,529,095`. This bound is *not* a consequence of A31 alone.

## Lean formalization

```bash
cd lean4
lake exe cache get   # fetch the Mathlib prebuilt cache
lake build           # compile A11.lean
```

Toolchain: Lean `4.19.0`, Mathlib `v4.19.0`. The CI workflow runs exactly this build on every push,
so "it compiles" is externally checkable.

> **Verified build:** commit `1557ebf` builds successfully in
> [run 46581659134](https://github.com/selectist377/A11-Induced-Collatz-Dynamics/actions/runs/46581659134)
> (both the Lean build and the exact-arithmetic job). The failure-to-fix record is in
> [`docs/BUILD_VERIFICATION.md`](docs/BUILD_VERIFICATION.md).

Formalized (no `sorry`, no `admit`, no custom `axiom`):

- A31 numerical certificates: the 96-bit gap identity, `2^24·3^31` versus the `5.355×10^21` cap,
  the `ε_0 > 8.98×10^-13` rational bound, and the Eliahou expression bound;
- the A31 endpoint contradiction, with the two upstream estimates as hypotheses
  (`a31_final_contradiction`, `a31_final_contradiction_from_eliahou`);
- the exact power certificate `2^126797 < 3^80000` and `2^(K+L) > 3^K ⇒ 46797·K < 80000·L`;
- the conditional `A01Cap30` count bound `∑(a_i−1) ≤ 29M` and `M ≥ 2,773,529,095`.

Not formalized: the two Eliahou/root-graph derivations, the atanh-series analysis behind the 96-bit
enclosure, the derivation of the cycle product identity from an encoded cycle, the external
`K ≥ 137,500,000,000` bound, A01Cap30, and the A11 return-map dynamics. See
[`lean4/README_LEAN.md`](lean4/README_LEAN.md).

One computational shortcut is used: `native_decide` for `2^126797 < 3^80000`, i.e. Lean's
`Lean.ofReduceBool`. The same inequality is independently re-checked with exact Python integers in
[`verification/verify_cycle_size.py`](verification/verify_cycle_size.py).

## Reproduce the exact checks

```bash
cd verification
python3 verify_A31.py
python3 verify_cycle_size.py
```

Outputs are archived in [`verification/results/`](verification/results/).

## Cite

```
Steven Selectist Albert, "A11-Induced Collatz Dynamics: Exact Return Arithmetic, the A31
Stratum Exclusion, and Conditional Cycle-Size Constraints", 2026.
```

See [`CITATION.cff`](CITATION.cff). No arXiv submission has been made.

## License

Paper and formalization sources are released for academic discussion under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) unless stated otherwise.
