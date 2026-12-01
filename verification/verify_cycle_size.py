#!/usr/bin/env python3
"""Exact integer checks for the conditional local-minimum bound.

The theorem assumes a separate local A01 cap v2(3*n_i+1) <= 30
for every terminal A01 odd state in a local-minimum block. This cap
is NOT inferred from the high 3-adic endpoint theorem a_* <= 30.
"""
from fractions import Fraction

K_MIN = 137_500_000_000
LOG_LOWER = Fraction(46_797, 80_000)  # log_2(3/2) > this

# Exact certificate: (3/2)^80000 > 2^46797.
assert 3**80_000 > 2**126_797

# K_MIN * LOG_LOWER is exactly 80,432,343,750.
L_REAL_LOWER = K_MIN * LOG_LOWER
assert L_REAL_LOWER == 80_432_343_750
# L is an integer and strictly exceeds the product.
L_MIN = L_REAL_LOWER.numerator // L_REAL_LOWER.denominator + 1
assert L_MIN == 80_432_343_751

# Under A01Cap30, each of M local-minimum blocks contributes at most 29 even entries.
M_MIN = (L_MIN + 28) // 29
assert M_MIN == 2_773_529_095
assert (M_MIN - 1) * 29 < L_MIN <= M_MIN * 29
assert M_MIN > 2_773_517_242

print(f"K >= {K_MIN:,}")
print(f"log2(3/2) > {LOG_LOWER}")
print(f"L >= {L_MIN:,}")
print(f"M >= {M_MIN:,}")
print("Exact integer checks passed; cycle-size theorem remains conditional on A01Cap30.")
