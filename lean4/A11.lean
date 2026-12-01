import Mathlib

/-!
# A11-Induced Collatz Dynamics — Lean 4 formalization (compilable fragment)

This file is a *partial* formalization of the arithmetic layers of the A11
research program:

1. exact integer / rational certificates for the A31 numerical contradiction;
2. the conditional A31 endpoint contradiction, given the two upstream
   Eliahou / root-graph estimates as explicit hypotheses;
3. the exact cycle exponent inequality `2^126797 < 3^80000` and the resulting
   ratio bound `46797 * K < 80000 * L`;
4. the conditional `A01Cap30` even-count bound and the conditional lower bound
   `M >= 2,773,529,095` on the number of local minima.

It is **not** a formalization of the Collatz conjecture and **not** a
reconstruction of the upstream Eliahou / root-graph derivations. Those enter as
explicit hypotheses (named interfaces) and are stated as such in the theorems
below; the file never pretends they are proved here.

Every declaration in this file is fully proved: there is no `sorry`, no `admit`
and no extra `axiom` beyond the standard Lean / Mathlib foundations plus
`Lean.ofReduceBool` (used once, for the integer power certificate, through
`native_decide`).
-/

set_option maxHeartbeats 0
set_option maxRecDepth 1000000

namespace A11Formalization

-- ============================================================
-- Part I. A31 numerical constants
-- ============================================================

/-- `D_0` of the Eliahou candidate analysis. -/
def D0 : ℕ := 217976794617

/-- `Q_0` of the Eliahou candidate analysis. -/
def Q0 : ℕ := 137528045312

/-- Numerator of the certified 96-bit rational enclosure of `log_2 3`. -/
def N96 : ℕ := 125573666586150569315490533898

/-- The numerical upper cap for `u_min + 1`. -/
def A31UpperCap : ℕ :=
  5355000000000000000000

/-- Certified lower bound `delta_0 > 102717984376109824 / 2^96`. -/
def A31DeltaLower : ℚ :=
  (102717984376109824 : ℚ) / (2^96)

/-- Exact integer certificate for the 96-bit gap. -/
theorem a31_gap_integer_certificate :
    D0 * 2^96 - Q0 * (N96 + 1)
      = 102717984376109824 := by
  norm_num [D0, Q0, N96]

/-- The numerical upper cap is below the endpoint lower bound. -/
theorem a31_endpoint_constants_conflict :
    A31UpperCap < 2^24 * 3^31 := by
  norm_num [A31UpperCap]

/-- Rational lower bound for the epsilon expression. -/
theorem a31_epsilon_rational_certificate :
    (898 : ℚ) / 10^15 <
      ((693 : ℚ) / 1000 * A31DeltaLower) /
        (1 + (693 : ℚ) / 1000 * A31DeltaLower) := by
  norm_num [A31DeltaLower]

/-- Rational upper-bound certificate. -/
theorem a31_candidate_upper_rational :
    (3 * D0 : ℚ) /
      (136 * ((898 : ℚ) / 10^15))
      < (A31UpperCap : ℚ) := by
  norm_num [D0, A31UpperCap]

-- ============================================================
-- Part II. A31 endpoint lower bound and contradiction
-- ============================================================

theorem a31_endpoint_lower
    (q L : ℕ)
    (hq_pos : 0 < q)
    (hq_div : 3^31 ∣ q)
    (hL : 23 ≤ L) :
    2^24 * 3^31 ≤ 2^(L+1) * q := by
  have hq : 3^31 ≤ q :=
    Nat.le_of_dvd hq_pos hq_div
  have hpow : 2^24 ≤ 2^(L+1) :=
    Nat.pow_le_pow_right (by norm_num : (0:ℕ) < 2) (by omega : 24 ≤ L + 1)
  exact Nat.mul_le_mul hpow hq

/-- If `eps` exceeds the certified lower bound,
    the Eliahou expression is below the numerical cap. -/
theorem a31_upper_cap_from_epsilon
    (eps : ℚ)
    (heps : (898 : ℚ) / 10^15 < eps) :
    (3 * D0 : ℚ) / (136 * eps)
      < (A31UpperCap : ℚ) := by
  have hbase := a31_candidate_upper_rational
  have hden0 :
      0 < (136 : ℚ) * ((898 : ℚ) / 10^15) := by
    norm_num
  have heps0 : (0 : ℚ) < eps := by
    linarith
  have hden : 0 < (136 : ℚ) * eps := by
    positivity
  have hcross0 :
      (3 * D0 : ℚ) <
        (A31UpperCap : ℚ) *
          (136 * ((898 : ℚ) / 10^15)) :=
    (div_lt_iff₀ hden0).1 hbase
  have hcap_pos : 0 < (A31UpperCap : ℚ) := by
    norm_num [A31UpperCap]
  have hden_growth :
      (A31UpperCap : ℚ) *
          (136 * ((898 : ℚ) / 10^15))
        <
      (A31UpperCap : ℚ) * (136 * eps) := by
    apply mul_lt_mul_of_pos_left
    · nlinarith [heps]
    · exact hcap_pos
  have hcross :
      (3 * D0 : ℚ) <
        (A31UpperCap : ℚ) * (136 * eps) := by
    linarith
  exact (div_lt_iff₀ hden).2 hcross

/-- A31 contradiction from the endpoint lower bound
    and the imported numerical upper bound. -/
theorem a31_final_contradiction
    (q L u : ℕ)
    (hq_pos : 0 < q)
    (hq_div : 3^31 ∣ q)
    (hL : 23 ≤ L)
    (h_endpoint : u + 1 = 2^(L+1) * q)
    (h_upper : u + 1 < A31UpperCap) :
    False := by
  have hlow :=
    a31_endpoint_lower q L hq_pos hq_div hL
  have hnum :=
    a31_endpoint_constants_conflict
  rw [h_endpoint] at h_upper
  omega

/-- A31 contradiction with the Eliahou upper expression
    supplied as an explicit hypothesis. -/
theorem a31_final_contradiction_from_eliahou
    (q L u : ℕ)
    (eps : ℚ)
    (hq_pos : 0 < q)
    (hq_div : 3^31 ∣ q)
    (hL : 23 ≤ L)
    (h_endpoint : u + 1 = 2^(L+1) * q)
    (h_eps : (898 : ℚ) / 10^15 < eps)
    (h_eliahou :
      (u + 1 : ℚ) < (3 * D0 : ℚ) / (136 * eps)) :
    False := by
  have h_upper_q :
      (u + 1 : ℚ) < (A31UpperCap : ℚ) :=
    lt_trans h_eliahou
      (a31_upper_cap_from_epsilon eps h_eps)
  have h_upper : u + 1 < A31UpperCap := by
    exact_mod_cast h_upper_q
  exact a31_final_contradiction
    q L u hq_pos hq_div hL h_endpoint h_upper

-- ============================================================
-- Part III. Exact cycle exponent inequality
-- ============================================================

/-!
Exact numerical certificate:

    2^126797 < 3^80000

i.e. `log_2 (3/2) > 46797/80000`. It is checked by Lean's native evaluator
(`native_decide`), the only computational shortcut in this file; the kernel
records the result through `Lean.ofReduceBool`. The same arithmetic is
re-checked independently, with exact Python integers, by
`verification/verify_cycle_size.py`.
-/

theorem log_ratio_power_certificate :
    2^126797 < 3^80000 := by
  native_decide

/-- The power certificate implies the exponent inequality
    whenever `2^(K+L) > 3^K`. -/
theorem cycle_exponent_ratio
    (K L : ℕ)
    (hKpos : 0 < K)
    (h_cycle_product : 2^(K+L) > 3^K) :
    46797 * K < 80000 * L := by
  have h1 :
      (3^K)^80000 < (2^(K+L))^80000 :=
    Nat.pow_lt_pow_left h_cycle_product (by norm_num : (80000:ℕ) ≠ 0)

  have h2 :
      (2^126797)^K < (3^80000)^K := by
    have hbase := log_ratio_power_certificate
    exact Nat.pow_lt_pow_left hbase (Nat.ne_of_gt hKpos)

  have h1' :
      3^(K*80000) < 2^((K+L)*80000) := by
    simpa [pow_mul] using h1

  have h2' :
      2^(126797*K) < 3^(80000*K) := by
    simpa [pow_mul] using h2

  have hcombined :
      2^(126797*K) <
        2^(80000*(K+L)) := by
    calc
      2^(126797*K) < 3^(80000*K) := h2'
      _ = 3^(K*80000) := by
        congr 1
        omega
      _ < 2^((K+L)*80000) := by
        simpa [Nat.mul_comm] using h1'
      _ = 2^(80000*(K+L)) := by
        congr 1
        omega

  have h_exp :
      126797*K < 80000*(K+L) := by
    by_contra h
    have hle :
        80000*(K+L) ≤ 126797*K := by
      omega
    have hp :
        2^(80000*(K+L)) ≤ 2^(126797*K) :=
      Nat.pow_le_pow_right (by norm_num : (0:ℕ) < 2) hle
    omega

  omega

-- ============================================================
-- Part IV. Conditional A01 cap
-- ============================================================

/-- If every terminal A01 exponent is at most 30,
    the total even contribution is at most `29*M`. -/
theorem A01_even_count_from_cap
    (M : ℕ)
    (a : Fin M → ℕ)
    (h_cap : ∀ i, a i ≤ 30) :
    (∑ i : Fin M, (a i - 1)) ≤ 29*M := by
  calc
    (∑ i : Fin M, (a i - 1))
        ≤ ∑ _i : Fin M, 29 := by
          apply Finset.sum_le_sum
          intro i _
          have h := h_cap i
          omega
    _ = 29*M := by
      simp [Nat.mul_comm]

-- ============================================================
-- Part V. Conditional local-minimum count
-- ============================================================

/-- Integer certificate behind the `L` lower bound. -/
theorem L_min_numeric_certificate :
    (80432343750 : ℕ) * 80000 = 46797 * 137500000000 := by
  norm_num

/-- Conditional lower bound for the number of local minima.

    The A01 cap is an independent hypothesis.
    It is NOT derived from the A31 result. -/
theorem conditional_local_minima_bound
    (K L M : ℕ)
    (a : Fin M → ℕ)
    (h_cycle_product : 2^(K+L) > 3^K)
    (h_odd_count : 137500000000 ≤ K)
    (h_A01_cap30 : ∀ i, a i ≤ 30)
    (h_even_partition :
      L = ∑ i : Fin M, (a i - 1)) :
    2773529095 ≤ M := by
  have h_local :=
    A01_even_count_from_cap M a h_A01_cap30

  have h_A01_cap_consequence :
      L ≤ 29*M := by
    rw [h_even_partition]
    exact h_local

  have h_ratio :=
    cycle_exponent_ratio K L
      (by omega) h_cycle_product

  have hKmul :
      46797 * 137500000000 ≤ 46797*K := by
    exact Nat.mul_le_mul_left 46797 h_odd_count

  have hconst :
      46797 * 137500000000 =
        80432343750 * 80000 := by
    norm_num

  have hLmul :
      80432343750 * 80000 < 80000*L := by
    omega

  have hL :
      80432343751 ≤ L := by
    omega

  omega

/-- A weaker numerical threshold follows from the stronger bound. -/
theorem weaker_requested_minima_bound
    (K L M : ℕ)
    (a : Fin M → ℕ)
    (h_cycle_product : 2^(K+L) > 3^K)
    (h_odd_count : 137500000000 ≤ K)
    (h_A01_cap30 : ∀ i, a i ≤ 30)
    (h_even_partition :
      L = ∑ i : Fin M, (a i - 1)) :
    2773517243 ≤ M := by
  have h :=
    conditional_local_minima_bound
      K L M a h_cycle_product h_odd_count
      h_A01_cap30 h_even_partition

  omega

end A11Formalization
