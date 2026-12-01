# 编译验证记录 / Build verification record

本文件记录 Lean 工程**实际编译通过**的证据，便于第三方复查。

## 结论

| 项目 | 值 |
|---|---|
| 结论 | ✅ `lake build` 成功，`A11.lean` 全部声明编译通过 |
| CI 运行 | [run 46581659134](https://github.com/selectist377/A11-Induced-Collatz-Dynamics/actions/runs/46581659134)（job `lake build (Lean 4.19.0 / Mathlib v4.19.0)` = success） |
| 提交 | `1557ebf`（`fix(lean): prove power inequalities with explicit Nat lemmas instead of gcongr`） |
| 时间 | 2026-12-01 05:15:49Z – 05:17:49Z（构建约 2 分钟，含 Mathlib 缓存下载） |
| 运行环境 | `ubuntu-latest`，elan 安装 `leanprover/lean4:v4.19.0` |
| Mathlib | `v4.19.0`（`lake update` + `lake exe cache get`） |
| 模块 | `A11`（`lean4/A11.lean`，namespace `A11Formalization`） |

同一次运行的 `exact-arithmetic Python checks` job 也通过：
`verify_A31.py` 与 `verify_cycle_size.py` 的精确整数/有理数检查全部 assert 成功。

## 为什么用 CI 而不是本机

本仓库的整理环境是 Android（aarch64、bionic libc）：

- Lean 官方发布只有 glibc 版 Linux 二进制（`lean-4.19.0-linux_aarch64.tar.zst`），
  在 bionic 上无法执行（缺 `libpthread.so.0` 等 glibc 库）；
- 设备上的 `proot` 环境无法引导（`proot error: can't create temporary directory` /
  `execve("/usr/bin/bash"): No such file or directory`），因此也不能在其中运行 Lake；
- 结论：把"编译通过"这一步交给 GitHub Actions 的 Ubuntu runner，是这里唯一可信的做法。
  CI 工作流本身提交在仓库里（[`.github/workflows/lean.yml`](../.github/workflows/lean.yml)），
  任何人 `workflow_dispatch` 或 push 都能复跑。

## 失败 → 修复记录（保留以便复查）

第一次运行 [run 46581232705](https://github.com/selectist377/A11-Induced-Collatz-Dynamics/actions/runs/46581232705)
在 Build 步骤失败，两个 `gcongr` 用法留下了未闭合的侧条件：

| 位置 | 报错 | 修复 |
|---|---|---|
| `A11.lean:91` `a31_endpoint_lower` | `unsolved goals ... ⊢ 24 ≤ L + 1` | 改用 `Nat.pow_le_pow_right (by norm_num : 0 < 2) (by omega : 24 ≤ L + 1)` |
| `A11.lean:236` `cycle_exponent_ratio` | `unsolved goals ... ⊢ 1 ≤ 2` | 改用 `Nat.pow_lt_pow_left h_cycle_product ...` 与 `Nat.pow_le_pow_right ... hle` |

修复后第二次运行通过。这两处是本次整理中**唯一**的编译错误，说明原包其余算术层
（大整数 `norm_num` 证书、有理数 ε 证书、`native_decide` 幂证书、条件计数定理）本身是可编译的。

## 复跑方式

```bash
# 方式一：本地（需要 glibc Linux/macOS + elan）
cd lean4 && lake exe cache get && lake build

# 方式二：GitHub Actions 网页
# Actions → Lean build → Run workflow（workflow_dispatch）
```
