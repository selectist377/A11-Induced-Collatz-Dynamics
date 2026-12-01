# Lean 形式化说明 / Lean formalization notes

本目录是 A11 研究包中**可整体编译**的 Lean 4 工程：

This directory is the **fully compilable** Lean 4 project of the A11 package:

- Lean `4.19.0`（`lean-toolchain`）
- Mathlib `v4.19.0`（`lakefile.lean`）
- 单一模块 `A11.lean`（`lake build` 默认目标）

## 如何编译 / How to build

```bash
cd lean4
lake exe cache get   # 下载 Mathlib 的预编译缓存
lake build           # 编译 A11.lean
```

需要 `elan`（或已安装的 Lean 4.19.0 + Lake）。首次构建需要联网拉取 Mathlib，
之后可用缓存复用。

CI 也在 GitHub Actions 上做同样的构建（`.github/workflows/lean.yml`），
因此"整体编译通过"是可复查的，而不是手工声明。

**已验证**：提交 `1557ebf` 在
[run 46581659134](https://github.com/selectist377/A11-Induced-Collatz-Dynamics/actions/runs/46581659134)
上构建成功；失败→修复记录见 [`../docs/BUILD_VERIFICATION.md`](../docs/BUILD_VERIFICATION.md)。

## 编译状态 / Build status

| 项目 | 状态 |
|---|---|
| `lake build`（Lean 4.19.0 + Mathlib v4.19.0） | ✅ 通过（[run 46581659134](https://github.com/selectist377/A11-Induced-Collatz-Dynamics/actions/runs/46581659134)） |
| `sorry` / `admit` / 自造 `axiom` | 无 |
| 计算捷径 | 一处：`native_decide`（`2^126797 < 3^80000` 的整数幂证书） |

## 已形式化的内容 / What is formalized

`A11.lean` 中的全部声明（namespace `A11Formalization`）：

**Part I — A31 数值常数（全部无条件）**

| 定理 | 内容 |
|---|---|
| `a31_gap_integer_certificate` | `D0·2^96 − Q0·(N96+1) = 102717984376109824` |
| `a31_endpoint_constants_conflict` | `5.355·10^21 < 2^24·3^31` |
| `a31_epsilon_rational_certificate` | `ε0 > 8.98·10^-13` 的有理数下界 |
| `a31_candidate_upper_rational` | `3D0/(136·8.98e-13) < 5.355·10^21` |

**Part II — A31 端点矛盾（以上游估计为显式假设）**

| 定理 | 内容 |
|---|---|
| `a31_endpoint_lower` | `3^31 ∣ q` 且 `L ≥ 23` ⇒ `2^24·3^31 ≤ 2^(L+1)·q` |
| `a31_upper_cap_from_epsilon` | `ε > 8.98e-13` ⇒ `3D0/(136ε) < cap` |
| `a31_final_contradiction` | 端点下界与数值上界矛盾 |
| `a31_final_contradiction_from_eliahou` | Eliahou 上界作为假设时同上矛盾 |

**Part III — 周期指数不等式**

| 定理 | 内容 |
|---|---|
| `log_ratio_power_certificate` | `2^126797 < 3^80000`（即 `log₂(3/2) > 46797/80000`） |
| `cycle_exponent_ratio` | `2^(K+L) > 3^K` ⇒ `46797·K < 80000·L` |

**Part IV / V — 条件性局部极小值计数**

| 定理 | 内容 |
|---|---|
| `A01_even_count_from_cap` | `∀i, a_i ≤ 30` ⇒ `∑(a_i−1) ≤ 29M` |
| `L_min_numeric_certificate` | `80432343750·80000 = 46797·137500000000` |
| `conditional_local_minima_bound` | 在 A01Cap30 与 `L = ∑(a_i−1)` 下 `M ≥ 2,773,529,095` |
| `weaker_requested_minima_bound` | 同假设下 `M ≥ 2,773,517,243` |

## 未形式化的内容 / What is NOT formalized

以下内容**不在** Lean 工程内，它们是显式假设或在论文中以普通数学论证给出：

1. 两条上游 Eliahou/根图结构估计
   （`a_* ≥ 31 ⇒ L_min ≥ 23`，`u_min+1 < 3D0/(136ε0)`）。它们作为定理参数出现，
   没有被 Lean 重建；
2. 48 项 atanh 级数到 `log₂3` 96 位有理夹逼的完整解析推导
   （端点数值已用 `norm_num` 与 Python 精确复核，级数与余项界本身未形式化）；
3. 从"编码的周期对象"到周期乘积恒等式 `2^(K+L) > 3^K` 的推导，
   以及 `K ≥ 137,500,000,000`（Hercher–Bařina，属外部已发表结果）；
4. A01Cap30 这一局部二进指数上界（独立假设，非 A31 的推论）；
5. A11 返回映射的动力学部分（连续段参数化、仿射返回恒等式、分支柱体等）
   目前只有论文中的严格算术证明，未在 Lean 中形式化。

## 诚实性声明 / Honesty statement

本工程**没有**证明 Collatz 猜想，也**没有**证明 A31 的完整定理：A31 的最终数值矛盾
在该文件中被完整内核验证，但其两条上游结构输入是显式假设。
`native_decide` 使用 Lean 的 `Lean.ofReduceBool`，属于计算证书而非纯内核重放；
这一点在源码注释与本文件中均明确标注。
