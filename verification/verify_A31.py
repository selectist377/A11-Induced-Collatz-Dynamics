#!/usr/bin/env python3
"""Exact rational verification of the A31 numerical contradiction.

The script proves the 96-bit enclosure for log_2(3) from 48-term
atanh-series bounds, then checks the Eliahou gap lower bound and the
final incompatible bounds on u_min + 1.

The two structural cycle estimates
    a_* >= 31 => L_min >= 23,
    u_min + 1 < 3 D0 / (136 epsilon0)
are imported from the preceding Eliahou-candidate reduction (equations
(12) and (17) in the earlier proof). This script checks the arithmetic
that turns those estimates into the A31 contradiction; it does not
re-derive the combinatorial/valuation arguments behind those estimates.
"""
from fractions import Fraction

D0 = 217_976_794_617
Q0 = 137_528_045_312
N96 = 125_573_666_586_150_569_315_490_533_898
DEN96 = 2**96


def atanh_log_bounds(x: Fraction, terms: int = 48) -> tuple[Fraction, Fraction]:
    """Return strict rational lower/upper bounds for log((1+x)/(1-x)).

    log((1+x)/(1-x)) = 2 sum_{k>=0} x^(2k+1)/(2k+1).
    For the tail beginning at k=terms, use
      2 sum x^(2k+1)/(2k+1)
        < 2*x^(2*terms+1) / ((2*terms+1)*(1-x^2)).
    """
    partial = 2 * sum(
        (x ** (2 * k + 1)) / (2 * k + 1)
        for k in range(terms)
    )
    tail_upper = (
        2 * x ** (2 * terms + 1)
        / ((2 * terms + 1) * (1 - x * x))
    )
    return partial, partial + tail_upper


# log(3) = 2 atanh(1/2), log(2) = 2 atanh(1/3).
ln3_lo, ln3_hi = atanh_log_bounds(Fraction(1, 2), 48)
ln2_lo, ln2_hi = atanh_log_bounds(Fraction(1, 3), 48)
lam_lo = ln3_lo / ln2_hi
lam_hi = ln3_hi / ln2_lo

# The exact rational enclosure used in the proof.
assert Fraction(N96, DEN96) < lam_lo
assert lam_hi < Fraction(N96 + 1, DEN96)
assert ln2_lo > Fraction(693, 1000)

# Since lambda < (N96+1)/2^96, obtain a rational lower bound for
# delta0 = D0 - Q0 log_2(3).
delta_num = D0 * DEN96 - Q0 * (N96 + 1)
assert delta_num == 102_717_984_376_109_824
delta_lower = Fraction(delta_num, DEN96)
assert delta_lower > 0

# epsilon0 = 1 - exp(-log(2)*delta0).
# Use log(2) > 693/1000 and 1-exp(-x) > x/(1+x).
x_lower = Fraction(693, 1000) * delta_lower
epsilon_lower = x_lower / (1 + x_lower)
assert epsilon_lower > Fraction(898, 10**15)  # 8.98e-13

# Upper bound from the earlier structural estimate (17).
upper = Fraction(3 * D0, 136) / Fraction(898, 10**15)
upper_cap = 5_355_000_000_000_000_000_000
assert upper < upper_cap

# Lower bound from a_* >= 31 and L_min >= 23.
lower = 2**24 * 3**31
assert lower == 10_362_839_986_909_376_151_552
assert lower > upper_cap

print("A31 exact arithmetic checks passed")
print("96-bit log_2(3) enclosure: verified by 48-term rational atanh bounds")
print("log(2) > 693/1000: verified by the same rational series")
print("delta_lower ~", float(delta_lower))
print("epsilon_lower >", float(epsilon_lower))
print("3 D0/(136 * 8.98e-13) <", upper_cap)
print("2^24 * 3^31 =", lower)
print("Final lower bound exceeds final upper bound.")
