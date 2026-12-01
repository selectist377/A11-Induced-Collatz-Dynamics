# A31 与周期规模下界：双语证明记录 / Bilingual proof record

## 中文

### A31：高三进端点赋值层排除

设完整 A11 返回周期的奇数端点参数为正奇数 $q_i$，定义

\[
 a_*:=\min_i v_3(q_i).
\]
A31 的准确结论是：不存在满足 $a_*\ge31$ 的非平凡正整数考拉兹周期。因此任何假想非平凡周期必须处于 $a_*\le30$ 的剩余层。

此前 Eliahou 候选点约化提供以下两条根图输入：

\[
 a_*\ge31\Longrightarrow L_{\min}\ge23,
 \qquad
 u_{\min}+1<\frac{3D_0}{136\varepsilon_0},
\]

其中 $u_{\min}+1=2^{L_{\min}+1}q_{\min}$，

\[
D_0=217,976,794,617,\quad Q_0=137,528,045,312,
\quad \varepsilon_0=1-\frac{3^{Q_0}}{2^{D_0}}.
\]

48 项有理数 $2\operatorname{artanh}x$ 级数与余项界

\[
0<R_{48}(x)<\frac{2x^{97}}{97(1-x^2)}
\]

给出 96 位有理数夹逼

\[
\frac{N}{2^{96}}<\log_2 3<\frac{N+1}{2^{96}},
\quad N=125573666586150569315490533898.
\]
由此可验证

\[
\varepsilon_0>8.98\times10^{-13}.
\]

反设 $a_*\ge31$，则 $3^{31}\mid q_{\min}$ 且 $L_{\min}\ge23$，所以

\[
u_{\min}+1\ge2^{24}3^{31}
=10,362,839,986,909,376,151,552.
\]

另一方面，Eliahou 输入与间隙下界给出

\[
u_{\min}+1<\frac{3D_0}{136\varepsilon_0}<5.355\times10^{21}.
\]

矛盾。故高三进端点层 $a_*\ge31$ 不含非平凡周期。

**依赖范围：** 本节的最后数值矛盾是精确的；完整 A31 证明还依赖上述两条 Eliahou/根图输入。配套 Lean 文件将它们作为明确接口，而不伪称 Lean 已重建此前缺失的根图推导。

### 独立的 A01 局部指数上界与 $m$ 下界

另设 A01Cap30：每个局部极小值块末尾的 A01 奇数状态 $n_i$ 满足

\[
v_2(3n_i+1)\le30.
\]
这不是 $a_*\le30$ 的推论。

若 $M$ 为局部极小值数量，$K,L$ 分别为周期奇数、偶数成员数，则

\[
L>K\log_2(3/2),\qquad L\le29M.
\]
Hercher 推论 29 与 Bařina 的有限验证给出 $K\ge137,500,000,000$。精确整数证书

\[
3^{80000}>2^{126797}
\]
给出 $\log_2(3/2)>46797/80000=0.5849625$。于是

\[
L\ge80,432,343,751,
\qquad
\boxed{M\ge2,773,529,095>2,773,517,242.}
\]

**该 $M$ 下界以独立 A01Cap30 为前提。它不由高三进赋值 A31 单独推出。**

## English

### A31: exclusion of the high 3-adic endpoint stratum

Let $q_i$ be the positive odd endpoint parameters in a complete A11-return cycle and define

\[
 a_*:=\min_i v_3(q_i).
\]
A31 states that no nontrivial positive-integer Collatz cycle can satisfy $a_*\ge31$. Thus any hypothetical nontrivial cycle lies in the remaining stratum $a_*\le30$.

The preceding Eliahou-candidate/root-graph reduction supplies two inputs:

\[
 a_*\ge31\Longrightarrow L_{\min}\ge23,
 \qquad
 u_{\min}+1<\frac{3D_0}{136\varepsilon_0},
\]

where $u_{\min}+1=2^{L_{\min}+1}q_{\min}$ and

\[
D_0=217,976,794,617,\quad Q_0=137,528,045,312,
\quad \varepsilon_0=1-\frac{3^{Q_0}}{2^{D_0}}.
\]

The 48-term rational expansion of $2\operatorname{artanh}x$, with

\[
0<R_{48}(x)<\frac{2x^{97}}{97(1-x^2)},
\]

yields the 96-bit rational enclosure

\[
\frac{N}{2^{96}}<\log_2 3<\frac{N+1}{2^{96}},
\quad N=125573666586150569315490533898,
\]

and hence $\varepsilon_0>8.98\times10^{-13}$.

If $a_*\ge31$, then $3^{31}\mid q_{\min}$ and $L_{\min}\ge23$, so

\[
u_{\min}+1\ge2^{24}3^{31}
=10,362,839,986,909,376,151,552.
\]

The Eliahou upper input gives

\[
u_{\min}+1<\frac{3D_0}{136\varepsilon_0}<5.355\times10^{21},
\]

which is a contradiction. Thus the high 3-adic endpoint stratum is empty.

**Dependency scope:** the final numerical contradiction is exact. The complete A31 argument also depends on the two stated Eliahou/root-graph inputs. The accompanying Lean file treats them as explicit interfaces; it does not claim to reconstruct the upstream root-graph derivation.

### A separate local A01 cap and the lower bound for $m$

Separately assume A01Cap30: every terminal A01 odd state $n_i$ in a local-minimum block satisfies

\[
v_2(3n_i+1)\le30.
\]
This is not a consequence of $a_*\le30$.

If $M$ is the number of local minima and $K,L$ count odd and even cycle entries, then

\[
L>K\log_2(3/2),\qquad L\le29M.
\]
Hercher's Corollary 29 and Barina's finite verification give $K\ge137,500,000,000$. The exact integer certificate

\[
3^{80000}>2^{126797}
\]
proves $\log_2(3/2)>46797/80000=0.5849625$. Consequently,

\[
L\ge80,432,343,751,
\qquad
\boxed{M\ge2,773,529,095>2,773,517,242.}
\]

**This local-minimum bound is conditional on the separate A01Cap30 input. It does not follow from the high 3-adic A31 theorem alone.**
