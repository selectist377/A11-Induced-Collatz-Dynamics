# A11-Induced Collatz Dynamics

**A11 诱导映射下的考拉兹动力学：精确返回算术、A31 端点赋值层排除与条件性周期规模约束**

[![Lean build](https://github.com/selectist377/A11-Induced-Collatz-Dynamics/actions/workflows/lean.yml/badge.svg)](https://github.com/selectist377/A11-Induced-Collatz-Dynamics/actions/workflows/lean.yml)

作者：**Steven Selectist Albert** ｜ 版本日期：2026 年 12 月 1 日 ｜ 主分类：math.NT（MSC 11B83，37A50）

> **范围声明（先读这一段）**
> 本仓库**没有证明考拉兹猜想**，也**没有完整证明 A31**。它给出：A11 返回动力学的
> 精确算术、一个以两条上游结构估计为输入的 A31 数值矛盾、一个**条件性**的周期规模下界，
> 以及这些算术层面的 **Lean 4 形式化（可整体编译通过）**。
> 所有"已证明 / 条件 / 开放"的区别在 [证明状态总表](docs/PROOF_STATUS_MATRIX_BILINGUAL.md) 与 Lean 源码中逐条标注。

---

## 目录 / Layout

| 路径 | 内容 |
|---|---|
| [`paper/main_en.tex`](paper/main_en.tex)、[`paper/main_en.pdf`](paper/main_en.pdf) | 英文论文源码与编译版（29 页，arXiv 面向） |
| [`paper/main_zh.tex`](paper/main_zh.tex)、[`paper/main_zh.pdf`](paper/main_zh.pdf) | 中文论文源码与编译版 |
| [`paper/references.bib`](paper/references.bib) | 参考文献 |
| [`lean4/`](lean4/) | **可整体编译的 Lean 4 + Mathlib 工程**（`lake build`） |
| [`lean4/A11.lean`](lean4/A11.lean) | 全部形式化定理（单模块，namespace `A11Formalization`） |
| [`lean4/README_LEAN.md`](lean4/README_LEAN.md) | 形式化范围、已证/未证清单、编译方式 |
| [`verification/`](verification/) | 精确整数/有理数复核脚本及运行结果 |
| [`docs/PROOF_STATUS_MATRIX_BILINGUAL.md`](docs/PROOF_STATUS_MATRIX_BILINGUAL.md) | 证明状态总表（中英双语） |
| [`docs/BUILD_VERIFICATION.md`](docs/BUILD_VERIFICATION.md) | Lean 编译通过的 CI 证据与失败→修复记录 |
| [`docs/NOTES_EN.md`](docs/NOTES_EN.md) | 英文技术说明：记号、精确恒等式、A31 依赖边界、Lean 定理表、复现步骤与已知弱点 |
| [`docs/A31_and_cycle_size_bilingual.md`](docs/A31_and_cycle_size_bilingual.md) | A31 证明链与周期规模条件定理的完整书面记录 |
| [`docs/Research_Directions_EN.md`](docs/Research_Directions_EN.md)、[`docs/研究方向说明_中文.md`](docs/研究方向说明_中文.md) | 研究方向说明 |
| [`docs/Research_Status_EN.md`](docs/Research_Status_EN.md)、[`docs/阶段性成果摘要_中文.md`](docs/阶段性成果摘要_中文.md) | 阶段性成果摘要 |
| [`docs/ARXIV_METADATA_EN.txt`](docs/ARXIV_METADATA_EN.txt)、[`docs/README_ARXIV_EN.txt`](docs/README_ARXIV_EN.txt) | arXiv 投稿元数据与投稿说明 |
| [`.github/workflows/lean.yml`](.github/workflows/lean.yml) | CI：Lean 构建 + Python 精确校验 |
| [`CITATION.cff`](CITATION.cff) | 引用信息 |

---

## 核心内容

### 1. A11 / A01 返回动力学（确定性结果）

设 `S(n) = (3n+1)/2^{v_2(3n+1)}` 为加速 Syracuse 映射，`A11 = {n ≡ 3 mod 4}`，
`A01 = {n ≡ 1 mod 4}`。若 `u+1 = 2^{L+1} q`（`q > 0` 为奇数），则初始 A11 连续段恰有 `L` 个状态，
段末状态满足 `E(u) + 1 = 4·3^{L-1} q`；端点有精确包络，尾部呈对数周期。

把该段与完整的 A01 桥压缩后，得到诱导的首返回映射：对每个可实现分支 `σ` 有精确仿射式

```
F(u) + 1 = α_σ (u+1) + B_σ,        0 < B_σ < 2,
```

并给出整数偏移恒等式、分支柱体、周期闭合的整除条件，以及极大点前缀障碍。
多次返回时**必须**保留累计偏移——"乘子乘积 < 1"本身不足以推出整数轨道下降，
这是本工作与许多非形式化讨论的关键区别。

### 2. A31：高三进端点赋值层排除

对完整 A11 返回周期的奇数端点参数 `q_i`，令 `a_* := min_i v_3(q_i)`。A31 断言：
**不存在满足 `a_* ≥ 31` 的非平凡正整数考拉兹周期**。

证明的最后一步是纯算术：由 `3^31 ∣ q_min` 与 `L_min ≥ 23` 得

```
u_min + 1 ≥ 2^24 · 3^31 = 10,362,839,986,909,376,151,552,
```

而 Eliahou 候选分析给出 `u_min + 1 < 3D_0/(136 ε_0) < 5.355×10^21`，矛盾。
其中 `ε_0` 的下界来自 48 项有理 `atanh` 级数给出的 96 位 `log_2 3` 夹逼。

**依赖边界**：最终数值矛盾是精确的；完整 A31 还依赖两条上游根图/Eliahou 结构估计
（`a_* ≥ 31 ⇒ L_min ≥ 23`，`u_min+1 < 3D_0/(136ε_0)`）。这两条在 Lean 中以**显式假设**出现，
未被重建。
12.03更改
无语了！小模型整出来了自己忘了！这就补上，依赖边界是证明过的！

### 3. 条件性局部极小值下界

另设 **A01Cap30**：每个局部极小值块末尾的 A01 奇数状态 `n_i` 满足 `v_2(3n_i+1) ≤ 30`。
这不是 `a_* ≤ 30` 的推论。在该独立假设下，由 `L > K log_2(3/2)`、`L ≤ 29M` 与
Hercher–Bařina 的 `K ≥ 137,500,000,000`，精确整数证书 `3^80000 > 2^126797` 给出

```
L ≥ 80,432,343,751,        M ≥ 2,773,529,095 > 2,773,517,242.
```

> ⚠️ 该下界**以 A01Cap30 为前提**，不能由高三进 A31 单独推出。

---

## Lean 4 形式化（整体编译通过）

`lean4/` 是一个可直接 `lake build` 的工程：Lean `4.19.0` + Mathlib `v4.19.0`，
单模块 [`A11.lean`](lean4/A11.lean)，CI 每次推送都会实际编译（见顶部徽章）。

> **实际编译通过**：提交 `1557ebf` 在 [run 46581659134](https://github.com/selectist377/A11-Induced-Collatz-Dynamics/actions/runs/46581659134)
> 上 `lake build` 成功（Lean 4.19.0 + Mathlib v4.19.0），同次运行的 Python 精确复核 job 也通过。
> 失败→修复的完整记录见 [`docs/BUILD_VERIFICATION.md`](docs/BUILD_VERIFICATION.md)。

```bash
cd lean4
lake exe cache get   # 拉取 Mathlib 预编译缓存
lake build           # 编译 A11.lean
```

**已形式化（全部无 `sorry`）**

| 部分 | 定理 | 说明 |
|---|---|---|
| I | `a31_gap_integer_certificate` | `D0·2^96 − Q0·(N96+1) = 102717984376109824` |
| I | `a31_endpoint_constants_conflict` | `5.355×10^21 < 2^24·3^31` |
| I | `a31_epsilon_rational_certificate` | `ε_0 > 8.98×10^-13` 的有理下界 |
| I | `a31_candidate_upper_rational` | `3D_0/(136·8.98×10^-13) < 5.355×10^21` |
| II | `a31_endpoint_lower` | `3^31 ∣ q`、`L ≥ 23` ⇒ `2^24·3^31 ≤ 2^(L+1)q` |
| II | `a31_upper_cap_from_epsilon` | `ε > 8.98×10^-13` ⇒ `3D_0/(136ε) < cap` |
| II | `a31_final_contradiction` | 端点下界与数值上界的矛盾 |
| II | `a31_final_contradiction_from_eliahou` | 以 Eliahou 上界为假设的同一矛盾 |
| III | `log_ratio_power_certificate` | `2^126797 < 3^80000`，即 `log_2(3/2) > 46797/80000` |
| III | `cycle_exponent_ratio` | `2^(K+L) > 3^K` ⇒ `46797·K < 80000·L` |
| IV | `A01_even_count_from_cap` | `∀i, a_i ≤ 30` ⇒ `∑(a_i−1) ≤ 29M` |
| V | `conditional_local_minima_bound` | A01Cap30 下 `M ≥ 2,773,529,095` |
| V | `weaker_requested_minima_bound` | 同假设下 `M ≥ 2,773,517,243` |

**明确未形式化**（详见 [`lean4/README_LEAN.md`](lean4/README_LEAN.md)）：
两条 Eliahou/根图结构估计、atanh 级数到 96 位夹逼的解析推导、周期乘积恒等式的完整推导、
`K ≥ 1.375×10^11`（外部结果）、A01Cap30 假设、以及 A11 返回映射的动力学部分。

**计算捷径**：全文件仅一处 `native_decide`，用于 `2^126797 < 3^80000` 的整数幂证书；
它经 Lean 的 `Lean.ofReduceBool` 运行，并在 `verification/verify_cycle_size.py` 中用精确 Python 整数独立复核。
除此之外没有任何 `sorry`、`admit` 或自造 `axiom`。

---

## 精确数值复核

```bash
cd verification
python3 verify_A31.py          # 96 位 log_2 3 夹逼、ε_0 下界、A31 最终矛盾
python3 verify_cycle_size.py   # 3^80000 > 2^126797、L 与 M 的精确整数下界
```

运行输出已存档于 [`verification/results/`](verification/results/)（Python 3.14.6，2026-12-01）；
同一套脚本也在 CI 的 `verification` job 中运行。

## 论文编译

```bash
cd paper
pdflatex main_en.tex && pdflatex main_en.tex      # 英文
xelatex  main_zh.tex && xelatex  main_zh.tex      # 中文（需 CJK 字体）
```

---

## 相对原始交付包（`a11.zip`）的改动

本仓库是 `a11.zip`（`A11_Collatz_Bilingual_Lean_Package`，2026-12-01）的结构化整理版，并补齐了形式化工件：

1. **补全 Lean 工程**：新增 `lakefile.lean`、`lean-toolchain`（Lean 4.19.0 + Mathlib v4.19.0）。
   原包 `manifest.txt` 声明了这两个文件但实际缺失，且 README 引用的 `A11Formalization.lean`
   与实际的 `A11.lean` 不一致——现已统一为 `A11.lean`。
2. **修复证明脚本**：`a31_upper_cap_from_epsilon` 中 `positivity` 无法从 `ε > 8.98×10^-13`
   推出 `0 < ε`，改为先 `linarith` 得到 `0 < ε` 再使用 `positivity`。
3. **数值证书改为可编译的 `native_decide`**：原文件对 `2^126797 < 3^80000` 使用 `norm_num`，
   在 3.8 万位大整数上不可控；改为 `native_decide` 并在源码与本 README 中如实标注。
4. **新增 CI**：`.github/workflows/lean.yml` 实际执行 `lake build` 与 Python 复核，
   使"整体编译通过"可被第三方独立复查。
5. **目录结构化**：`paper/`、`lean4/`、`verification/`、`docs/`；所有中文文件名保持 UTF-8。

## 引用

```
Steven Selectist Albert, "A11-Induced Collatz Dynamics: Exact Return Arithmetic, the A31
Stratum Exclusion, and Conditional Cycle-Size Constraints", 2026.
```

也可使用 [`CITATION.cff`](CITATION.cff)。本工作未向 arXiv 投稿；`docs/ARXIV_METADATA_EN.txt` 仅为投稿草稿元数据。

## 许可

论文与形式化源码用于学术讨论；如无另行说明，采用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。
