# Technical Notes (English)

*A reading guide, scope statement, and reproducibility manual for the A11-Induced Collatz Dynamics package.*

---

## 1. What this repository is

This repository collects a bilingual (Chinese/English) research package on the **A11-induced
first-return map** of the accelerated Syracuse map, together with the arithmetic layers of a
**conditional** cycle-exclusion argument and a **compilable Lean 4 / Mathlib formalization** of those
arithmetic layers.

It is organized for three kinds of readers:

| Reader | Start here |
|---|---|
| Mathematician checking the statements | §3 (exact identities), §4 (A31), §5 (conditional count), [`docs/PROOF_STATUS_MATRIX_BILINGUAL.md`](PROOF_STATUS_MATRIX_BILINGUAL.md) |
| Reviewer checking the proof status | §4.3 (what A31 depends on), §6 (status taxonomy), this file's §9 (known weaknesses) |
| Reproducer / formalizer | §7 (Lean), §8 (commands), [`BUILD_VERIFICATION.md`](BUILD_VERIFICATION.md) |

**What it is not.** This is not a proof of the Collatz conjecture, and it is not a self-contained
proof of the A31 stratum exclusion: two upstream structural estimates are used as inputs and their
derivations are *not* part of this package (§4.3). No claim in this repository asserts otherwise.

---

## 2. Notation

The accelerated (Syracuse) map is

```
S(n) = (3n + 1) / 2^{v_2(3n+1)}      (n odd),
```

with `v_2` the 2-adic valuation. The residue classes of interest are

```
A11 = { n odd : n ≡ 3 (mod 4) },      A01 = { n odd : n ≡ 1 (mod 4) }.
```

Throughout, `q`, `q_i` denote positive odd integers; `L`, `L_i` denote run lengths; `K`, `L` (in §5)
count odd and even entries of a cycle period; `M` counts local minima in the standard `m`-cycle sense.

---

## 3. The exact return arithmetic

### 3.1 Initial A11 run

If `u + 1 = 2^{L+1} q` with `q` odd, then the initial consecutive A11 run starting at `u` has exactly
`L` states and ends at

```
E(u) + 1 = 4 · 3^{L-1} · q.
```

The run length is therefore a function of the binary suffix of `u + 1`, and the endpoint has an exact
envelope with a logarithmically periodic tail. These are unconditional identities about integers; no
model or probabilistic input is involved.

### 3.2 The induced first-return map

Compressing the A11 run together with the complete A01 bridge yields a first-return map `F` with the
exact affine branch form

```
F(u) + 1 = α_σ · (u + 1) + B_σ,        0 < B_σ < 2,
```

where `σ` indexes the realized branch, `α_σ` is a power of `3` over a power of `2`, and `B_σ` is an
integer-valued offset after clearing denominators. The abstract of the paper states the sharper
two-sided bound `1/2 ≤ B_σ < 2`.

Along a multi-return orbit the offsets accumulate:

```
F^N(u) + 1 = (∏ α_{σ_i}) · (u + 1) + C_N.
```

**This is the point of the whole construction.** `∏ α_{σ_i} < 1` — equivalently, the Haar-average
drift `E log α_σ = log(81/256) < 0` — does **not** imply that the integer orbit descends: the
accumulated offset `C_N` is positive and of the same order as the multiplier deficit. Any argument
that drops `C_N` is invalid for integer orbits. The paper derives exact branch cylinders,
cycle-closure divisibility conditions, and a maximal-point prefix obstruction from this identity.

---

## 4. A31: exclusion of the high 3-adic endpoint stratum

### 4.1 Statement

For a complete A11-return cycle write the odd endpoint parameters as `q_i` in the normalization
`u_i + 1 = 2^{L_i+1} q_i`, and set

```
a_* := min_i v_3(q_i).
```

> **Theorem (A31).** No nontrivial positive-integer Collatz cycle has `a_* ≥ 31`.

Equivalently, every hypothetical nontrivial cycle in this coding satisfies `a_* ≤ 30`. This is a
statement about the minimum **3-adic** valuation of endpoint parameters. It is *not* a bound on the
individual local **2-adic** exponents `v_2(3n_i + 1)`; conflating the two is a known error and the
paper explicitly warns against it.

### 4.2 The arithmetic core (this part is exact and machine-checked)

The contradiction is plain:

```
a_* ≥ 31  ⟹  3^31 | q_min  ⟹  q_min ≥ 3^31
L_min ≥ 23  ⟹  u_min + 1 = 2^{L_min+1} q_min ≥ 2^24 · 3^31 = 10,362,839,986,909,376,151,552
```

while the Eliahou candidate estimate gives

```
u_min + 1 < 3D_0 / (136 ε_0) < 5.355 × 10^21,
D_0 = 217,976,794,617,   Q_0 = 137,528,045,312,   ε_0 = 1 − 3^{Q_0}/2^{D_0}.
```

The lower bound for `ε_0` comes from a certified 96-bit rational enclosure of `log_2 3` obtained from
48-term `atanh` bounds:

```
N/2^96 < log_2 3 < (N+1)/2^96,     N = 125573666586150569315490533898,
⟹ ε_0 > 8.98 × 10^-13.
```

Every step of *this* arithmetic is reproduced by `verification/verify_A31.py` (exact `Fraction`
arithmetic) and, except the series analysis, by `lean4/A11.lean` in the Lean kernel.

### 4.3 What A31 depends on — read this before citing it

The proof rests on two structural estimates taken from a preceding *Eliahou-candidate reduction*,
quoted as equations (12) and (17) of that earlier document:

```
(12)   a_* ≥ 31  ⟹  L_min ≥ 23
(17)   u_min + 1 < 3D_0 / (136 ε_0)
```

**Their derivations are not contained in this repository.** The package therefore establishes:

> *Given* (12) and (17), the high 3-adic stratum `a_* ≥ 31` is empty.

Not: A31 is proved here from first principles. The Lean file encodes exactly this reading — it takes
(12) and (17) as hypotheses of `a31_final_contradiction_from_eliahou` and never pretends to derive
them. A referee should require the missing derivation, since the entire exclusion depends on it.

### 4.4 What A31 does and does not buy

- It excludes one genuine algebraic stratum of the A11 coding.
- It does **not** exclude cycles with `a_* ≤ 30`, and it does not exclude arbitrary multi-block cycles.
- Its exclusion power should be compared explicitly against the unconditional published bounds
  (Eliahou; Simons–de Weger; Hercher's `m ≥ 92` for `m`-cycles, read with the 2026 corrigendum;
  Bařina's verification below `2^71`). The present text does not claim that A31 excludes a cycle class
  which those results leave open, and readers should not assume it does.

---

## 5. The conditional local-minimum bound

A separate hypothesis is introduced, deliberately not derived from A31:

> **A01Cap30.** Every terminal A01 odd state `n_i` of a local-minimum block satisfies `v_2(3n_i+1) ≤ 30`.

Under A01Cap30 each of the `M` blocks contributes at most 29 even entries, so `L ≤ 29M`. Combining
with `L > K log_2(3/2)`, the external odd-member bound `K ≥ 137,500,000,000`
(Hercher's Corollary 29 with Bařina's verification), and the exact certificate
`3^80000 > 2^126797` (i.e. `log_2(3/2) > 46797/80000`), one gets

```
L ≥ 80,432,343,751,        M ≥ 2,773,529,095.
```

Two honest caveats:

1. **The hypothesis is strong.** A01Cap30 is not known, not implied by A31, and it is exactly the
   kind of uniform bound that a real cycle argument would have to earn. The bound is conditional on it.
2. **The numerical gain is tiny.** The same machinery without the cap already gives `M > 2,773,517,242`;
   the conditional improvement is about 0.0004 %. It is a consistency check, not a step toward
   excluding cycles. `verification/verify_cycle_size.py` checks every integer step.

---

## 6. Status taxonomy used in this package

Every claim is filed under exactly one of these labels (see the proof-status ledger):

| Label | Meaning |
|---|---|
| **Unconditional identity** | Exact integer/rational statement, checked by script and/or Lean kernel |
| **Conditional theorem** | Proved from explicitly named hypotheses (A31's (12)–(17); the `M` bound's A01Cap30) |
| **Finite computation** | Exhaustive check over a stated finite range (height bands `R = 0,…,154`; the `N ≤ 8` enumeration) |
| **Model statement** | Claim about a specified random/2-adic model (Haar branch model, Fourier obstruction) — not about integer orbits |
| **Open** | Everything else, including all-cycle exclusion, unbounded nonperiodic escape, and the Collatz conjecture |

The ledger never upgrades a conditional theorem to an unconditional one, and the Lean file follows the
same discipline by making the hypotheses theorem parameters.

---

## 7. The Lean 4 formalization

Location: [`lean4/`](../lean4). Toolchain: Lean `4.19.0`, Mathlib `v4.19.0`. Single module
[`A11.lean`](../lean4/A11.lean), namespace `A11Formalization`.

```
lake exe cache get   # Mathlib prebuilt cache
lake build           # compiles A11.lean
```

Verified in CI: commit `1557ebf`, run
[46581659134](https://github.com/selectist377/A11-Induced-Collatz-Dynamics/actions/runs/46581659134),
both the build job and the exact-arithmetic job green. Details and the failure→fix record:
[`BUILD_VERIFICATION.md`](BUILD_VERIFICATION.md).

**Formalized (no `sorry`, no `admit`, no custom `axiom`):**

| Group | Declaration | Content |
|---|---|---|
| I | `a31_gap_integer_certificate` | `D0·2^96 − Q0·(N96+1) = 102717984376109824` |
| I | `a31_endpoint_constants_conflict` | `5.355×10^21 < 2^24·3^31` |
| I | `a31_epsilon_rational_certificate` | `ε0 > 8.98×10^-13` as a rational bound |
| I | `a31_candidate_upper_rational` | `3D0/(136·8.98×10^-13) < 5.355×10^21` |
| II | `a31_endpoint_lower` | `3^31 ∣ q`, `L ≥ 23` ⟹ `2^24·3^31 ≤ 2^(L+1)q` |
| II | `a31_upper_cap_from_epsilon` | `ε > 8.98×10^-13` ⟹ `3D0/(136ε) < cap` |
| II | `a31_final_contradiction` | lower bound vs. numerical upper bound: `False` |
| II | `a31_final_contradiction_from_eliahou` | same, with the Eliahou bound as a hypothesis |
| III | `log_ratio_power_certificate` | `2^126797 < 3^80000` |
| III | `cycle_exponent_ratio` | `2^(K+L) > 3^K` ⟹ `46797·K < 80000·L` |
| IV | `A01_even_count_from_cap` | `∀i, a_i ≤ 30` ⟹ `∑(a_i−1) ≤ 29M` |
| V | `L_min_numeric_certificate` | `80432343750·80000 = 46797·137500000000` |
| V | `conditional_local_minima_bound` | A01Cap30 ⟹ `M ≥ 2,773,529,095` |
| V | `weaker_requested_minima_bound` | A01Cap30 ⟹ `M ≥ 2,773,517,243` |

**One computational shortcut.** `log_ratio_power_certificate` uses `native_decide`, i.e. Lean's
`Lean.ofReduceBool`: the kernel records the result of a native-code evaluation instead of replaying
38,000-digit arithmetic. It is flagged in the source comment, in
[`../lean4/README_LEAN.md`](../lean4/README_LEAN.md), and here; the same inequality is independently
re-checked with exact Python integers. Everything else is kernel-checked ordinary proof.

**Not formalized** (all listed in [`../lean4/README_LEAN.md`](../lean4/README_LEAN.md)): the two
Eliahou/root-graph derivations, the `atanh` series analysis behind the 96-bit enclosure, the derivation
of the cycle product identity from an encoded cycle, the external `K ≥ 1.375×10^11` bound, A01Cap30,
and the A11 return-map dynamics itself (run parameterization, affine identity, branch cylinders).

---

## 8. Reproduction

```bash
# exact arithmetic (pure Python 3, no dependencies; runs in < 1 s)
cd verification
python3 - verify_A31.py
python3 - verify_cycle_size.py

# Lean
cd ../lean4
lake exe cache get
lake build

# manuscripts (PDFs are committed; rebuild is optional)
cd ../paper
pdflatex main_en.tex && pdflatex main_en.tex
xelatex  main_zh.tex && xelatex  main_zh.tex
```

Archived outputs: [`../verification/results/`](../verification/results/). The same two scripts run in
CI on every push that touches `lean4/`, and can be triggered manually (`workflow_dispatch`).

---

## 9. Known weaknesses, stated plainly

1. **A31 is conditional on two estimates that are not in this repository.** This is the principal
   weakness; without the derivation of (12) and (17) the theorem should be read as a schema.
2. **The conditional `M` bound is an exercise in hypothesis management.** A01Cap30 is unproven and
   strong; the numeric improvement over `2,773,517,242` is negligible.
3. **Novelty relative to prior art is not established here.** The paper's introduction acknowledges
   related recent preprints on Mersenne-block decompositions and coordinates `n = λ2^a3^b − 1`; a
   careful comparison of what is genuinely new would be needed (and may well conclude that the exact
   identities are a reformulation of standard index arithmetic).
4. **The formalization covers the easy layer.** Lean checks the numerical closure, not the structure
   that makes A31 interesting.
5. **The title suggests a research program.** The distance to the conjecture is unchanged; the paper's
   own conclusion names first-passage transport or a uniform Lyapunov inequality as the missing step —
   i.e. the whole hard part.

Presenting these weaknesses is the point: the package's value is in being exact, checkable, and
honest about its own boundaries, not in claiming progress that the mathematics does not support.

---

## 10. Changes relative to the original `a11.zip` delivery

1. **Lean project completed.** `manifest.txt` listed `lean4/lakefile.lean` and `lean4/lean-toolchain`,
   but neither file was present; the README referenced a non-existent `A11Formalization.lean`. Both are
   fixed: the module is `A11.lean`, with a working Lake project pinned to Lean 4.19.0 / Mathlib v4.19.0.
2. **Proof repaired.** In `a31_upper_cap_from_epsilon`, `positivity` cannot derive `0 < ε` from
   `ε > 8.98×10^-13`; the proof now obtains `0 < ε` by `linarith` first.
3. **Certificate made buildable.** The original file used `norm_num` on `2^126797 < 3^80000`, which is
   not controllable on 38,000-digit integers; it is now `native_decide`, labelled everywhere.
4. **CI added.** `.github/workflows/lean.yml` runs the build and the Python checks, so the compilation
   claim is externally reproducible.
5. **Structure.** `paper/`, `lean4/`, `verification/`, `docs/`; UTF-8 filenames preserved.

---

## 11. Citation and license

```
Steven Selectist Albert, "A11-Induced Collatz Dynamics: Exact Return Arithmetic, the A31 Stratum
Exclusion, and Conditional Cycle-Size Constraints", 2026.
```

Also available as [`../CITATION.cff`](../CITATION.cff). No arXiv submission has been made; see
[`ARXIV_METADATA_EN.txt`](ARXIV_METADATA_EN.txt) for draft metadata only.

Paper and formalization sources: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) unless
stated otherwise.
