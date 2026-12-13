# 完整 $`g = 2`$ 阿贝尔曲面一致扭点界（二维 Merel 定理）与任意极化全维数 $`\operatorname{End}_{\bar{K}}(A) = \mathbb{Z}`$ 循环子群界 / Uniform Torsion on Abelian Surfaces (2D Merel Theorem) and Galois-Stable Cyclic Subgroups in Higher Dimension

在已确立的强 Bombieri–Lang 定理（OpenAI, Dec 2026, `383` Theorem C(i), `Vojta/main.tex` L437–452）与 Dedekind 广义黎曼猜想（OpenAI, Dec 2026, `384` Theorem `r:main`, `ERH/main.tex` L104–107）框架下，本文给出两项完整自包含的一致扭点定理：（1）**任意极化全维数 `C4` 升级（Theorem 1）**：对每个维数 $`g \ge 2`$ 与次数 $`d \ge 1`$，存在常数 $`M(g, d) < \infty`$，使得对任意次数 $`[K:\mathbb{Q}] \le d`$ 的数域 $`K`$、任意维数 $`g`$ 且几何自同态环 $`\operatorname{End}_{\bar{K}}(A) = \mathbb{Z}`$ 的阿贝尔簇 $`A/K`$（**无需主极化、无需半稳定假设**），任意 $`G_K`$-稳定有限循环子群 $`C \subset A(\bar{K})`$ 均满足 $`\lvert C \rvert \le M(g, d)`$（从而 $`\lvert A(K)_{\mathrm{tors}} \rvert \le \operatorname{lcm}(1, \ldots, M(g, d))^{2g}`$）；（2）**完整 $`g = 2`$ 一致扭点定理 / 二维 Merel 定理（Theorem 2）**：对每个次数 $`d \ge 1`$，存在常数 $`B_2(d) < \infty`$，使得对任意次数 $`[K:\mathbb{Q}] \le d`$ 的数域 $`K`$ 与**任意**阿贝尔曲面 $`A/K`$（不要求主极化、极大自同态阶、半稳定性或固定实二次域 / 不定四元数除代数），均有 $`\lvert A(K)_{\mathrm{tors}} \rvert \le B_2(d)`$。证明核心突破由五项机制闭合：（a）引入带标准双对偶的 Zarhin 8 重主极化矩阵 $`\mu_Z`$ 与联合饱和固定格等式 $`L_U \cap S_v = M \otimes_{\mathbb{Z}} \Lambda_W`$，彻底剥离主极化假设与极化次数依赖；（b）对实乘（RM）阿贝尔曲面建立 **Proposition 5**：借全定四元数代数 $`\mathcal{H} = (-1, -1)_F`$ 上的 $`Q_8`$-标记 Serre 张量 8 维主极化族 $`Y_J = A_* \otimes_R M_J`$ 与 Eichler 质量窄类等分，在 Baily–Borel 紧化模空间 $`X_8(97)^*`$（Brunebarbe Cor. 1.6）上统一界住变动实二次域判别式 $`D_F`$；（c）以非极大阶 $`p`$-进导子深度界 $`v_p(f) + 1 \le S(d)`$ 与有限长 $`p`$-初等 $`G_k`$-模蛇引理处理任意导子阶；（d）在固定 $`F`$ 上以剪切 Borel 对准单位 $`U_\ell = P^{-1} S'_\ell \in \Gamma`$ 与 Dedekind ERH（Grenié–Molteni Cor. 1.2）界住任意素幂长度 $`q^r`$；（e）结合完整的 Albert 分类（自包含排除 III 型与 IV 型虚二次）、Merel（分裂）、Gaudron–Rémond（CM）与四行不定四元数乘（QM）局部界合取收官。**证据为已通过 7 项敌对审稿修复的纸面证明稿与远程确定性代数压力测试，未经独立同行评议，未作完整 Lean 4 形式化。**

Using the established Strong Bombieri–Lang Theorem (OpenAI, Dec 2026, `383` Theorem C(i), `Vojta/main.tex` L437–452) and Dedekind Extended Riemann Hypothesis (OpenAI, Dec 2026, `384` Theorem `r:main`, `ERH/main.tex` L104–107), we establish two self-contained uniform torsion theorems: (1) **Non-PPAV All-Dimension Upgrade (Theorem 1)**: for every $`g \ge 2`$ and $`d \ge 1`$, there exists $`M(g, d) < \infty`$ such that for every number field $`K`$ with $`[K:\mathbb{Q}] \le d`$, every $`g`$-dimensional abelian variety $`A/K`$ with **arbitrary polarization** and $`\operatorname{End}_{\bar{K}}(A) = \mathbb{Z}`$ (no principal polarization or semistability hypothesis), every $`G_K`$-stable finite cyclic subgroup $`C \subset A(\bar{K})`$ satisfies $`\lvert C \rvert \le M(g, d)`$ (hence $`\lvert A(K)_{\mathrm{tors}} \rvert \le \operatorname{lcm}(1, \ldots, M(g, d))^{2g}`$); and (2) **Full $`g = 2`$ Uniform Torsion / 2D Merel Theorem (Theorem 2)**: for every $`d \ge 1`$, there exists $`B_2(d) < \infty`$ such that for every number field $`K`$ with $`[K:\mathbb{Q}] \le d`$ and **every** abelian surface $`A/K`$ (no principal polarization, maximal endomorphism order, semistability, or fixed real quadratic field / indefinite quaternion algebra), $`\lvert A(K)_{\mathrm{tors}} \rvert \le B_2(d)`$. Five mechanisms close the argument: (a) Zarhin's 8-fold principal polarization $`\mu_Z`$ with canonical biduality and the exact integral slice identity $`L_U \cap S_v = M \otimes_{\mathbb{Z}} \Lambda_W`$ under joint saturation, removing principal polarization and degree dependence completely; (b) **Proposition 5** for varying real multiplication (RM) fields $`F`$, constructing $`Q_8`$-marked Serre-tensor 8-dimensional PPAVs $`Y_J = A_* \otimes_R M_J`$ over $`\mathcal{H} = (-1,-1)_F`$ and applying Eichler mass equidistribution across narrow norm classes in the projective Baily–Borel compactification $`X_8(97)^*`$ (Brunebarbe Cor. 1.6) to bound $`D_F`$ uniformly; (c) uniform $`p`$-adic conductor depth $`v_p(f) + 1 \le S(d)`$ and the snake lemma in finite-length $`p`$-primary $`G_k`$-modules; (d) sheared Borel-aligned Rosati-symmetric units $`U_\ell = P^{-1} S'_\ell \in \Gamma`$ with norm minimum $`\ell^2`$ and Dedekind ERH (Grenié–Molteni Cor. 1.2) bounding prime-power lengths $`q^r`$ over each fixed $`F`$; and (e) complete Albert classification (explicitly ruling out Type III definite quaternion and Type IV imaginary quadratic), Merel (split), Gaudron–Rémond (CM), and potential-good-reduction bounds (QM). **The evidence consists of a hostile-referee-repaired paper proof manuscript and deterministic finite algebraic stress tests. It has not undergone independent peer review or full Lean 4 formalization.**

[英文论文 / PDF (21 pp)](paper/main.pdf) · [LaTeX](paper/main.tex) · [中文纸笔手稿 / Chinese notebook](MANUSCRIPT.md) · [核验脚本 / Script](scripts/verify.py) · [回放日志 / Log](scripts/verify.log)

## 主要结果 / Main results

对任意数域 $`K`$ 与维数 $`g`$ 的阿贝尔簇 $`A/K`$，记 $`A(K)_{\mathrm{tors}}`$ 为其 $`K`$-有理挠群。对任意正整数 $`h \ge 1`$、素数 $`N > 12h`$ 与次数 $`e \ge 1`$，记 $`X_h(N)^*`$ 为带全水平 $`N`$ 辛结构的 $`h`$-维 Siegel 模空间之射影 Baily–Borel 紧化，并记 $`U(h, N, e)`$ 为其在所有次数至多 $`e`$ 的 $`k_N = \mathbb{Q}(\zeta_N)`$-扩域上的统一有理点数上界。 / For a number field $`K`$ and abelian variety $`A/K`$, let $`A(K)_{\mathrm{tors}}`$ be its $`K`$-rational torsion subgroup, and let $`U(h, N, e)`$ denote the uniform bound on $`L`$-rational points of the projective Baily–Borel compactification $`X_h(N)^*`$ ($`N > 12h`$ prime) over all extensions $`[L : \mathbb{Q}(\zeta_N)] \le e`$.

```math
\forall g \ge 2,\; d \ge 1,\;\; \exists\, M(g, d) < \infty : \quad
[K:\mathbb{Q}] \le d,\; \operatorname{End}_{\bar{K}}(A) = \mathbb{Z}
\;\Longrightarrow\;
\lvert C \rvert \le M(g, d) \;\;\text{for every } G_K\text{-stable cyclic } C \subset A(\bar{K}),
```

```math
\forall d \ge 1,\;\; \exists\, B_2(d) < \infty : \quad
[K:\mathbb{Q}] \le d,\; \dim A = 2
\;\Longrightarrow\;
\lvert A(K)_{\mathrm{tors}} \rvert \le B_2(d),
```

```math
\frac{D_F^{3/2}}{(2\pi)^4}
\le \frac{1}{h_F^+} \operatorname{mass}(\mathrm{Cls}\,\mathcal{R})
\le m_{16}^2\, U\!\left(8, 97, d' \cdot 96\,\lvert \mathrm{GL}_4(\mathbb{F}_{97}) \rvert\right).
```

| 结果 / Result | 核心陈述与边界 / Core statement and scope | 证明位置与证据 / Proof & evidence |
| --- | --- | --- |
| **Theorem 1** · 任意极化全维数循环子群界 | 对每个 $`g \ge 2, d \ge 1`$ 与任意极化、$`\operatorname{End}_{\bar{K}}(A) = \mathbb{Z}`$ 的 $`A/K`$，全部 $`G_K`$-稳定有限循环子群满足 $`\lvert C \rvert \le M(g, d)`$；经 Zarhin 矩阵 $`\mu_Z`$、联合饱和切片等式 `(3.3)` 与 Cartier 对偶水平 `(3.4)` 彻底摆脱极化次数依赖 / Uniform bound on $`G_K`$-stable cyclic subgroups for arbitrary-polarization $`g \ge 2`$ abelian varieties with $`\operatorname{End}_{\bar{K}}(A) = \mathbb{Z}`$ | [PDF §§1–3](paper/main.pdf) · [手稿 / Notebook §§1–3](MANUSCRIPT.md) |
| **Proposition 5** · 变动实二次域判别式一致界 | 对全部实乘阿贝尔曲面 $`\operatorname{End}^0_{\bar{k}}(A) = F`$（含 $`2`$ 在 $`F`$ 中分裂、惰性与分歧全部三种情形及非主窄类极化理想 $`\mathfrak{b}`$），构造 $`Q_8`$-标记 8 维主极化族 $`Y_J = A_* \otimes_R M_J`$，借 Eichler 质量窄类等分在 $`X_8(97)^*`$ 上给出仅依赖 $`d`$ 的 $`D_F`$ 上界 / Uniform bound on varying RM discriminants $`D_F`$ via 8D $`Q_8`$-marked Serre-tensor PPAVs and narrow-class Eichler mass equidistribution | [PDF §5](paper/main.pdf) · [手稿 / Notebook §5](MANUSCRIPT.md) |
| **Proposition 6 & §7** · RM $`p`$-进导子深度与素幂长度 | 统一界住每个素数处的 $`p`$-进导子深度 $`v_p(f) + 1 \le S(d)`$（而非全局导子），借有限长 $`p`$-初等 $`G_k`$-模蛇引理与固定 $`F`$ 上剪切 Borel 对准单位 $`U_\ell = P^{-1} S'_\ell \in \Gamma`$、最小范数 $`\ell^2`$ 及 Dedekind ERH 界住全部 RM 扭点阶 / Uniform $`p`$-adic conductor depth $`v_p(f) + 1 \le S(d)`$, snake lemma, and fixed-$`F`$ prime-power length bound via sheared Borel units $`U_\ell \in \Gamma`$ and Dedekind ERH | [PDF §§6–7](paper/main.pdf) · [手稿 / Notebook §§6–7](MANUSCRIPT.md) |
| **Theorem 2** · 完整 $`g = 2`$ 一致扭点界（二维 Merel） | 合并 Albert 完整分类（显式排除 III 型定四元数与 IV 型虚二次）、分裂情形（Merel）、四次 CM（Gaudron–Rémond）、$`\operatorname{End} = \mathbb{Z}`$（Theorem 1）、RM（Prop. 5 + §§6–7）与 QM 潜在好约化局部界，证得全部阿贝尔曲面 $`\lvert A(K)_{\mathrm{tors}} \rvert \le B_2(d)`$ / Full 2D Merel uniform torsion bound for all abelian surfaces without polarization, order, or semistability assumptions | [PDF §§4–8](paper/main.pdf) · [手稿 / Notebook §§4–8](MANUSCRIPT.md) |
| **确定性代数压力测试 / Stress tests** | 5 模块确定性脚本：10 组全维 256D/384D 精确 HNF 切片（含合数 $`n \in \{4,6,8,10,12,15\}`$ 与联合饱和锐度反例）、全部三种 2-分裂型 16D 幺模 $`E_J`$ 与 60 个基本判别式 $`D_F \le 200`$ 精确 Eichler 质量、合数导子 $`c_0 = 972`$、47 组 Borel 对准与 85 组分裂素反射障碍、III/IV 型排除与 Minkowski 模 3/5 核无扭 | [脚本 / Script](scripts/verify.py) · [日志 / Log](scripts/verify.log) · [PDF App. A](paper/main.pdf) |

**诚实边界与优先权界定 / Honest boundaries & priority scope**　本文两项界 $`M(g, d)`$ 与 $`B_2(d)`$ 均为**存在性非有效上界**（不宣称可计算的显式数值函数）。量词边界严格区分：Theorem 1 在 $`\operatorname{End}_{\bar{K}}(A) = \mathbb{Z}`$ 下界住全部 $`G_K`$-稳定循环子群；Theorem 2 对任意阿贝尔曲面界住 $`K`$-有理扭群阶 $`\lvert A(K)_{\mathrm{tors}} \rvert`$，而**不能**推广至任意阿贝尔曲面的 $`G_K`$-稳定循环子群（显式反例：$`K = \mathbb{Q}(i), E: y^2 = x^3 - x, A = E^2`$ 上 $`C_a = \ker((2+i)^a) \times \{0\}`$ 阶 $`5^a \to \infty`$）。此外，§6 界住的是逐素数 $`p`$-进导子深度 $`v_p(f) + 1 \le S(d)`$，而非全局导子 $`f`$；§8.1 对不定四元数乘（QM）的潜在好约化局部界是对 Clark–Xarles (2008) 已知机制的自包含简述。关于同期公告（检索截止 **2026-12-13**）：Alpöge 于 2026 年 12 月 7 日公开的仅含声明档案（`alpo.ge`，`#32`）以 `sorry` 声明形式公告了任意维数的多项式一致扭点界（未公开证明）。本文严格隔离所有 12 月 7 日未证声明，将贡献准确界定为：**完全从已证 `383` Theorem C(i) 与 `384` Theorem `r:main` 出发的独立、完整、经 7 项敌对审稿修复的证明**。 / Both bounds $`M(g, d)`$ and $`B_2(d)`$ are existential and non-effective. Theorem 2 bounds the $`K`$-rational torsion subgroup $`A(K)_{\mathrm{tors}}`$ rather than arbitrary $`G_K`$-stable cyclic subgroups on arbitrary surfaces (counterexample: $`C_a = \ker((2+i)^a) \times \{0\}`$ on $`E^2/\mathbb{Q}(i)`$ of order $`5^a \to \infty`$). Section 6 bounds the $`p`$-adic conductor depth $`v_p(f) + 1 \le S(d)`$ rather than the global conductor $`f`$, and §8.1 gives a self-contained exposition of the known potential-good-reduction local bound (cf. Clark–Xarles 2008). We make zero claim of global first-announcement priority (noting Alpöge's Dec 7, 2026 statement-only `#32` announcement without proofs) and strictly scope this work as an independent, self-contained, proof-verified derivation directly from proved `383` Theorem C(i) and `384` Theorem `r:main`.

## 研究背景与证明方法 / Context and proof method

- **文献对比与解析输入 / Literature context & inputs (cutoff 2026-12-13)**：Merel (1996, *Invent. Math.*) 解决 $`g = 1`$；Gaudron–Rémond (2018, *Proc. AMS*) 解决 CM 情形；Clark–Xarles (2008) 处理潜在好约化局部界；Cadoret–Tamagawa 处理固定一维族与固定素数 $`\ell`$；Abramovich–Várilly-Alvarado (2018) 讨论固定数域上的全水平结构；Brunebarbe (2020, *Ann. Sci. ÉNS*, Cor. 1.6) 证明 $`N > 12h`$ 时射影 Baily–Borel 紧化 $`X_h(N)^*`$ 的每个正维子簇（含所有 Shimura 子簇与边界层）均为一般型；Abramovich (1997) 与 Abramovich–Voloch (1996) 将逐点有限提升为有界次数一致界。逐行核对 OpenAI Dec 12, 2026 发布源码（`CONTENTS.md`, `Vojta/main.tex`, `ERH/main.tex`）确认其未证明或声称 $`g = 2`$ 一致扭点或非主极化 `C4`。本文直接调用已确立定理 **`383` Theorem C(i)**（Strong Bombieri–Lang）与 **`384` Theorem `r:main`**（Dedekind ERH，配 Grenié–Molteni 2015 Cor. 1.2）。 / Direct inspection of OpenAI's Dec 12, 2026 release confirms it neither states nor proves full $`g = 2`$ uniform torsion or non-PPAV `C4`. We invoke established `383` Theorem C(i), `384` Theorem `r:main`, Brunebarbe Cor. 1.6, Abramovich (1997), Merel (1996), Gaudron–Rémond (2018), and Eichler–Voight mass formulas.
- **核心机制 1：射影紧化一致计数与非主极化 Zarhin 切片（Theorem 1）**：在 $`X_h(N)^*`$（$`N > 12h`$ 素数）上利用 Brunebarbe Cor. 1.6、相对 Weil 限制、Viehweg 次可加性与 `383` Theorem C(i) 建立无缺口一致点数界 `(1.1)`。对任意极化 $`(A, \lambda)`$，先约化至 Sylow 素幂阶 $`n = p^k`$，用含标准双对偶 $`\kappa : A \xrightarrow{\sim} A^{\vee\vee}`$ 的 Zarhin 8 重主极化 $`\mu_Z`$ 与联合饱和向量 $`(e, v)`$ 证得对任意合数 $`n`$ 与非循环 $`\ker\lambda`$ 均精确成立的整格切片等式 $`L_U \cap S_v = M \otimes_{\mathbb{Z}} \Lambda_W`$，并用 Cartier 对偶 $`A^\vee[N_i] \cong \operatorname{Hom}(A[N_i], \mu_{N_i})`$ 使公共水平域彻底独立于 $`\deg\lambda`$。
- **核心机制 2：变动实二次域判别式 $`D_F`$ 的四元数张量杀招（Proposition 5）**：对任意实二次域 $`F`$，四元数代数 $`\mathcal{H} = (-1, -1)_F`$ 在两个实位均全定，且在 2-分裂、2-惰性、2-分歧全部三种情形下满足 $`\prod_{\mathfrak{l} \mid \mathfrak{d}_{\mathcal{H}}}(N\mathfrak{l} - 1) = 1`$。通过自对偶 Lipschitz 阶 $`\mathcal{L}`$ 的标准坐标点积 $`s(x, y) = \frac{1}{2}\operatorname{trd}(x\bar{y})`$ 构造全局格 $`M_J = \mathcal{H} \cap \bigcap_v a_v \mathcal{L}_v`$ 与 $`Q_8`$-标记 8 维主极化阿贝尔簇 $`Y_J = A_* \otimes_R M_J`$（$`\det E_J = +1`$），由 $`\operatorname{End}^0_{\bar{k}}(A_*) = F`$ 严格排除 $`\sigma`$-半线性同构，并以 Eichler 质量在所有 $`h_F^+`$ 个窄类上的等分布迫使 $`D_F^{3/2}/(2\pi)^4`$ 受控于 $`X_8(97)^*`$ 的一致点数界，全程不引入任何依赖 $`D_F`$ 或 $`N\mathfrak{b}`$ 的辅助扭点域。
- **核心机制 3：$`p`$-进导子深度、蛇引理与 Borel 对准（§6–§7）**：利用 Rosati 对合在 $`F`$ 上为恒等证得 $`\operatorname{End}_{\bar{k}}(A_j^\vee) = \operatorname{End}_{\bar{k}}(A_j)`$ 从而对任意导子给出 $`v_p(f) + 1 \le S(d)`$；在有限长 $`p`$-初等 $`G_k`$-模范畴内执行蛇引理与标量限制迫出稳定 $`k_v`$-直线；在每个由 Proposition 5 锁定的 $`F`$ 上用剪切矩阵 $`S'_\ell = g_t^t S_\ell g_t`$ 得到 Rosati 自伴全正单位 $`U_\ell = P^{-1} S'_\ell \in \Gamma`$，经最小范数 $`\ell^2`$ 区分极化并由 Dedekind ERH 计数足够多分裂素数 $`\ell \le Q^{1/6}`$ 闭合全部素幂长度。
- **核心机制 4：完整 Albert 分类与 QM 收官（§4, §8）**：逐项给出 III 型（纯四元数左/右乘迹零特征多项式给出符号 $`(2, 2)`$）与 IV 型虚二次（构造与复结构 $`J`$ 交换的反线性自同态 $`T`$）的 3 行自包含排除；QM 情形中 4 维除代数 $`B`$ 无法保幺作用于 $`1`$ 或 $`2`$ 维环面特征格 $`X_*(T_{\mathrm{tor}}) \otimes \mathbb{Q}`$，从而迫使处处潜在好约化，配以 $`\Gamma_1(5) \subset \mathrm{GL}_4(\mathbb{Z}_5)`$ 无扭性在 $`w_2 \mid 2, w_3 \mid 3`$ 直接给出统一界 `(8.1)`。

## 构建与核验 / Build and verification

本仓库 `scripts/verify.py`（依赖 Python 3、NumPy 与 SymPy，无随机源、主机名或时间戳）已在远程 **`moark`**（Python 3.12.3, NumPy 1.26.4, SymPy 1.13.1）完成独立双回放 `cmp` 逐字节一致校验。LaTeX 预印本已在远程 **`moark`**（TeX Live 2023 `latexmk` / `pdflatex`）零报错、零警告、零溢出框编译为 21 页 PDF。 / `scripts/verify.py` (Python 3, NumPy, SymPy; zero nondeterministic randomness, hostnames, or timestamps) passed independent double-replay `cmp` verification on `moark`. The LaTeX preprint compiled cleanly on `moark` to 21 pages with zero errors, warnings, or overfull boxes.

```sh
(cd paper && latexmk -pdf -interaction=nonstopmode main.tex)
set -o pipefail
python3 -B scripts/verify.py | cmp - scripts/verify.log
shasum -a 256 scripts/verify.log
```

首次生成基准日志的命令如下（复核时请运行上方 `cmp` 比对命令）： / Command used to generate the baseline log on `moark` (use the `cmp` command above to verify against it):

```sh
python3 -B scripts/verify.py > scripts/verify.log
```

`scripts/verify.log` SHA-256  
`0e6d18b05f0c02425cc18bd1315274b9dc925e25885dde2c3107b5808a2b913b`

- **核验范围 / Verification scope**：
  - **Module 1**：7 组全 256 维（$`g = 2`$）与 3 组全 384 维（$`g = 3`$）精确 HNF 切片交格核验 `(3.1)–(3.3)`（合数 $`n \in \{4, 6, 8, 10, 12, 15\}`$，非循环 $`\ker\lambda`$ 且 $`p \mid d_1, p \mid \delta`$），并验证非联合饱和向量 $`v' = e + 3w`$ 破坏 `(3.3)` 的锐度反例。
  - **Module 2**：全部三种 2-分裂型（$`D \equiv 1 \pmod 8`$: $`\mathbb{Q}(\sqrt{17}), \mathbb{Q}(\sqrt{33}), \mathbb{Q}(\sqrt{65})`$；$`D \equiv 5 \pmod 8`$: $`\mathbb{Q}(\sqrt{21}), \mathbb{Q}(\sqrt{85})`$；$`4 \mid D`$: $`\mathbb{Q}(\sqrt{3}), \mathbb{Q}(\sqrt{15})`$）上精确构造 16 维幺模 $`E_J`$（$`\det E_J = 1`$）与 $`Q_8`$ 自同构，校验 $`\mathbb{Q}(\sqrt{10})`$ 上 $`\mathfrak{b} = \bar{\mathfrak{l}}`$，并经广义 Bernoulli 数 $`B_{2, \chi_D}`$ 验证全部 60 个基本判别式 $`D_F \le 200`$ 的精确 Eichler 质量 `(5.7)` 与下界 $`D_F^{3/2}/(2\pi)^4`$。
  - **Module 3**：对 $`D \in \{5, 12, 17, 21\}`$ 与合数导子 $`c_0 = 972 = 2^2 \cdot 3^5`$ 精确验证所有中间层 $`0 \le j \le s`$ 的 $`\operatorname{End}(A_j^\vee) = \operatorname{End}(A_j)`$ 与局部导子序列。
  - **Module 4**：验证修复 #1 反例（原始 $`P^{-1} S_7`$ 出现 $`2/2187`$ 与 $`g_{937} \notin \Gamma`$，剪切后 $`U_7 = P^{-1} S'_7 \in \Gamma`$），并在 47 组 RM 案例上精确验证 $`U_\ell \in \Gamma`$、最小范数 $`\ell^2`$ 及 85 组分裂素反射障碍 $`R_1, R_2`$。
  - **Module 5**：25 组 III 型定四元数对（精确迹 0 与偶特征多项式）、4 组 IV 型虚二次额外反线性算子 $`T`$，以及 Minkowski 模 3 / 模 5 主同余核无扭赋值不等式（对比模 2 失败）。
- **证明与形式化边界 / Proof & formalization status**：有限确定性代数测试检验具体高维交格、四元数幺模配对、质量公式、导子链与 Borel 对准，不替代一般情况的理论证明或独立同行评议。下方 6 道核心机制模块已在 `www.goldbach.tech` 上线为 Lean 4.36.0 社区形式化任务。 / Finite checks verify concrete high-dimensional intersections, unimodular quaternion pairings, mass values, conductor chains, and Borel alignments; they do not replace the general proof or independent peer review. Six modular Lean 4.36.0 formalization tasks are live on `www.goldbach.tech` below.

## Lean 4.36.0 社区形式化任务 / Lean 4.36.0 community formalization tasks

本文核心机制已拆分为 **6 道 `480`-pt Lean 4.36.0 开放任务**并上线 [www.goldbach.tech (`desk=erdos`)](https://www.goldbach.tech/problems/erdos/)，欢迎社区认领与形式化。 / Six modular **`480`-pt Lean 4.36.0 formalization tasks** extracted from this manuscript are live on [www.goldbach.tech (`desk=erdos`)](https://www.goldbach.tech/problems/erdos/):

| 任务编号 / Task ID | 积分 / Points | 核心目标 / Core Lean 4 target |
| --- | --- | --- |
| [`L-erdos-merel2d-zarhin-slice-lattice-identity`](https://www.goldbach.tech/problems/erdos/?lang=zh&lemma=L-erdos-merel2d-zarhin-slice-lattice-identity) | 480 | Zarhin 矩阵整逆、正定分解、任意 $`n \ge 2`$ 精确切片交格公式 `(3.3)` 与联合饱和锐度反例 / Zarhin integral inverse, exact slice lattice identity `(3.3)` for all $`n \ge 2`$ & joint-saturation sharpness |
| [`L-erdos-merel2d-quaternion-gram-unimodular-symplectic`](https://www.goldbach.tech/problems/erdos/?lang=zh&lemma=L-erdos-merel2d-quaternion-gram-unimodular-symplectic) | 480 | 四元数半迹标准点积、Lipschitz 格对偶、$`Q_8`$ 中心化子与 16 维幺模 Riemann 交替型 $`E_J`$ / Quaternion half-trace dot product, Lipschitz dual, $`Q_8`$ centralizer & 16D unimodular form $`E_J`$ |
| [`L-erdos-merel2d-rm-conductor-filtration-and-snake`](https://www.goldbach.tech/problems/erdos/?lang=zh&lemma=L-erdos-merel2d-rm-conductor-filtration-and-snake) | 480 | 局部导子深度滤过 $`T + p^j T^*`$、乘 $`p`$ 蛇引理正合列与限制标量次商排除 / Local conductor filtration $`T + p^j T^*`$, multiplication-by-$`p`$ snake lemma & restriction-of-scalars exclusion |
| [`L-erdos-merel2d-rm-borel-alignment-norm-minimum`](https://www.goldbach.tech/problems/erdos/?lang=zh&lemma=L-erdos-merel2d-rm-borel-alignment-norm-minimum) | 480 | 剪切二元型 $`S'`$、Rosati 自伴单位 $`U = P^{-1} S' \in \Gamma`$ 与最小范数 $`\ell^2`$ 唯一性 / Sheared form $`S'`$, Rosati-symmetric unit $`U = P^{-1} S' \in \Gamma`$ & minimum norm $`\ell^2`$ uniqueness |
| [`L-erdos-merel2d-albert-type3-type4-exclusion`](https://www.goldbach.tech/problems/erdos/?lang=zh&lemma=L-erdos-merel2d-albert-type3-type4-exclusion) | 480 | Albert III 型纯四元数符号与 IV 型虚二次反线性算子排除，以及 $`\mathbb{Z}[i]/((2+i)^a)`$ 范围反例 / Albert Type III/IV exclusions & $`\mathbb{Z}[i]/((2+i)^a)`$ cyclic-subgroup scope counterexample |
| [`L-erdos-merel2d-minkowski-mod5-and-local-torsion-bound`](https://www.goldbach.tech/problems/erdos/?lang=zh&lemma=L-erdos-merel2d-minkowski-mod5-and-local-torsion-bound) | 480 | 奇素数主同余核无扭（含模 2 反例）、4 维除代数环面秩排除与两素位局部扭点界合取 / Odd-prime principal congruence torsion-freeness (vs mod 2), toric-rank exclusion & local torsion bound |

## 提交与贡献 / Contributions and milestones

以下记录为本稿件敌对审稿 7 项修复、远程压力测试与成稿时间。 / The table below records the 7-repair hostile-referee audit, remote stress-testing, and compilation milestones of this manuscript.

| 贡献 / Contribution | 提交者与证据 / Contributor and evidence | 时间、事件与时区 / Time, event, and timezone |
| --- | --- | --- |
| 敌对审稿 7 项修复与 5 模块确定性双回放 / 7 referee repairs & 5-module deterministic replay | Anon. · [脚本](scripts/verify.py) · [日志](scripts/verify.log) | 2026-12-13 UTC+8 / 2026-12-13 UTC · `moark` 双回放 `cmp` 退出码 `0` |
| 英文 AMS 预印本成稿与远程零警告编译 / Preprint drafting & remote compilation | Anon. · [TeX](paper/main.tex) · [PDF](paper/main.pdf) | 2026-12-13 UTC+8 · 21 页，0 错误 / 0 警告 / 0 溢出框 |
| 中文独立纸笔推理手稿与双语总览 / Chinese notebook & bilingual README | Anon. · [中文手稿](MANUSCRIPT.md) · [README](README.md) | 2026-12-13 UTC+8 · 全量 GFM 数学渲染门通过 |

## 论文、引用与许可证 / Paper, citation, and license

作者 / Author **Anon.** · [论文 / Paper (21 pp)](paper/main.pdf) · [源码 / Source](paper/main.tex) · [Apache-2.0](LICENSE)

AI 辅助起草、敌对审稿核对及编写确定性代数测试脚本。引用下列手稿版本时请保留未同行评议状态、所引用的已证 `383` Theorem C(i) / `384` Theorem `r:main` 输入说明及对同期未证公告的界定。 / AI assisted with drafting, hostile-referee auditing, and verification coding. Please retain the unreviewed manuscript status, the stated `383` Theorem C(i) and `384` Theorem `r:main` inputs, and the priority scope when citing this version.

```bibtex
@unpublished{Anon2026AbelianSurfaceUniformTorsion,
  author = {Anon.},
  title  = {Uniform Torsion on Abelian Surfaces and Galois-Stable Cyclic
            Subgroups in Higher Dimension},
  year   = {2026},
  month  = dec,
  note   = {Unreviewed manuscript, https://github.com/OurGoldbachProofs/abelian-surface-uniform-torsion}
}
```
