# Research directions for the A11/A01 Collatz programme

## Core system

For the accelerated odd Syracuse map $S(n)=(3n+1)/2^{v_2(3n+1)}$, A11 is the class $n=3\pmod4$ and A01 is $n=1\pmod4$. The initial A11 run is exactly parameterized by $u+1=2^{L+1}q$ with positive odd $q$, and the last state of that run satisfies $E(u)+1=4\cdot3^{L-1}q$.

Every actual complete A11 return branch has an exact affine identity $F(u)+1=\alpha_\sigma(u+1)+B_\sigma$ with $0<B_\sigma<2$. Multi-return compositions must retain the accumulated positive offset; a multiplier product below one alone does not prove descent.

## A31: high 3-adic endpoint stratum

For the odd endpoint parameters $q_i$ of a complete A11-return cycle, define $a_*:=\min_i v_3(q_i)$. A31 excludes cycles with $a_*\ge31$. Its final numerical contradiction combines two upstream root-graph/Eliahou inputs,
\[
a_*\ge31\Rightarrow L_{\min}\ge23,
\qquad u_{\min}+1<\frac{3D_0}{136\varepsilon_0},
\]
with the exact gap bound $\varepsilon_0>8.98\times10^{-13}$ for $(D_0,Q_0)=(217976794617,137528045312)$.

A31 is a 3-adic endpoint-stratum statement. It is not a bound on every local A01 exponent $v_2(3n+1)$.

## Conditional local-minimum count

Let $K,L$ be the odd/even cycle-entry counts and $M$ the number of local minima. The cycle product gives $L>K\log_2(3/2)$. If one additionally assumes the separate local A01 cap that each terminal A01 odd state satisfies $v_2(3n_i+1)\le30$, then $L\le29M$.

Hercher--Barina gives $K\ge137500000000$. The exact integer certificate $3^{80000}>2^{126797}$ gives $\log_2(3/2)>46797/80000$, yielding
\[
L\ge80432343751,\qquad M\ge2773529095>2773517242.
\]
This local-minimum count is conditional on the separate A01 cap. It is not a consequence of high-3-adic A31 alone.

## Next tasks

1. Supply and independently audit the two upstream root-graph/Eliahou estimates used by A31, then include them in Lean.
2. If the prior root-graph work proves the local A01 exponent cap 30 for every cycle terminal A01 state, restore its complete forward/inverse construction and formalize it separately.
3. Attack the remaining cycle stratum $a_*\le30$ through multi-block divisibility and simultaneous 2-adic/3-adic constraints.
4. Keep unbounded nonperiodic escape orbits separate from the cycle problem.

No complete exclusion of all nontrivial cycles or proof of the Collatz conjecture is claimed.
