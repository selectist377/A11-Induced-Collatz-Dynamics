# Research status

1. A11/A01 definitions, exact A11 run parameterization, and the complete-return affine identity are deterministic results.
2. A31 excludes the high 3-adic endpoint stratum $a_*:=\min_i v_3(q_i)\ge31$. The final numerical layer has exact rational verification and uses two upstream Eliahou/root-graph structural estimates.
3. Separately, if every terminal A01 odd state in a local-minimum block satisfies $v_2(3n_i+1)\le30$, then the Hercher--Barina odd-member lower bound and the cycle product identity imply $M\ge2,773,529,095$. This local cap is not implied by high-3-adic A31.
4. Python exact-integer checks and partial Lean 4/Mathlib source are supplied. The current environment has no Lean/Lake executable, so the Lean source was not kernel-compiled here.
5. The remaining $a_*\le30$ cycles, all-cycle exclusion, unbounded nonperiodic escape, and the Collatz conjecture remain open.
