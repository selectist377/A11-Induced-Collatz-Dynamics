# Proof-status matrix / 证明状态总表

| Item | Status | Exact scope |
|---|---|---|
| A11 run-length and endpoint formulas | Proved | Every A11 starting odd integer |
| Complete A11 return affine identity and offset bounds | Proved | Every defined complete return branch |
| Multi-return composition and cycle-closure identities | Proved as necessary identities | Every finite realizable return sequence |
| A31 high 3-adic endpoint-stratum exclusion | Arithmetic closure proved from two stated Eliahou/root-graph inputs | Excludes cycles with `min_i v3(q_i) >= 31` |
| Eliahou/root-graph inputs `a_* >= 31 => L_min >= 23` and `u_min+1 < 3D0/(136 epsilon0)` | Imported upstream lemmas | Their detailed derivations must accompany the package for a fully self-contained proof |
| A31 logarithmic gap numerical certificate | Exact rational/Python-checked | Does not prove the two upstream structural lemmas |
| Hercher--Barina odd-member bound `K >= 137,500,000,000` | Published external result plus published finite verification | Applies after the stated convergence verification threshold |
| `M >= 2,773,529,095` | Conditional theorem | Requires the separate cap on every terminal A01 exponent and `L <= 29M`; not implied by high-3-adic A31 |
| Lean source | Partial source supplied, not compiled in this environment | Kernel compilation pending; upstream structural lemmas remain interfaces |
| Full exclusion of all nontrivial cycles | Open | Not proved |
| Collatz conjecture | Open | No proof claimed |

## 中文说明

高三进端点赋值 A31 定义为 `a_* = min_i v_3(q_i)`，与每个 A01 终止点的局部二进赋值 `v_2(3n_i+1)` 不同。只有在另行证明所有 A01 终止点均满足 `v_2(3n_i+1) <= 30` 后，才能得到 `L <= 29M`，继而推出局部极小值数量下界。该下界不从高三进 A31 单独推出。

A31 的最后数值矛盾已由精确有理数脚本复核；其上游两条根图/Eliahou 结构估计仍需随完整证明材料一并提供。Lean 文件形式化了最后的整数算术闭合和条件性数量下界，但没有在本环境编译，也没有把上述上游估计或 A01 局部上界伪装成已形式化定理。
