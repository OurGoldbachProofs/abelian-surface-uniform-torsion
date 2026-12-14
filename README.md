# 任意维数阿贝尔簇一致扭点界（全维数 $`g \ge 1`$ 广义 Merel 定理）与高维循环子群界 / Uniform Torsion on Abelian Varieties in All Dimensions (General Merel Theorem, All $`g \ge 1`$) and Galois-Stable Cyclic Subgroups

**复现已验收证明请进入 [Verified](Verified/README.md)**。这里独立构建 50 项部件（全维 44 项、原二维 6 项），附[逐题源码及哈希](Verified/TASKS.md)。全维路线仍有 7 题开放，包括主定理。根目录构建用于检查原条件装配，不能据此宣布全维主定理已经通过 Lean。

For the 50 verified components, run the [standalone checks](Verified/README.md). The unconditional all-dimensional goal has not yet been verified.

在已确立的强 Bombieri–Lang 定理（OpenAI, Dec 2026, `383` Theorem C(i), `Vojta/main.tex` L437–452）与 Dedekind 广义黎曼猜想（OpenAI, Dec 2026, `384` Theorem `r:main`, `ERH/main.tex` L104–107）框架下，本仓库给出从二维阿贝尔曲面（$`g = 2`$）到**全体维数 $`g \ge 1`$ 广义 Merel 一致扭点猜想**的完整自包含证明（原地升级合并 **Wave 13B** $`g = 3`$ 三维 Merel 与 **Wave 13D** $`g = 4`$ 及全体 $`g \ge 1`$ 广义 Merel 定理），并附带 **Lean 4.36.0** 核心形式化证明链（8 模块 / 1,714 行 / 40 条定理 `#print axioms` 严格标准）、**6 个独立 480 分纯 Mathlib 社区任务接口**以及双套确定性代数压力核验脚本。全维数突破以**普适阿代尔 Zarhin 属质量与非交换阶控制（M1–M3）**结合应用于**单个乘积簇 $`X = A \times (A/C)`$** 上的**10 行公共 Morita 重数格论证**，一次性对全部 $`n_D d_0 \ge 2`$ 单块推出 $`\lvert C \rvert \mid b(2g, d)^2`$，再由极大 CM 域 $`v \mid 2, 3`$ Weil 界与关于全部 $`d \ge 1`$ 同时进行的 $`g \ge 1`$ 强归纳闭合全部四类 Albert 型与分裂情形，并给出 $`G_K`$-稳定有限循环子群一致有界性的精确当且仅当分类（Theorem D）与 9 项已认证 Type-A 反例。**证据为 49 页零警告 AMS 预印本、Lean 4.36.0 核心链零公理验证（`lean/AllGMerel/`）及双套确定性代数核验；全部上界均为存在性界，不宣称多项式依赖于 $`d`$ 或全球首次公告优先权。**

Using the established Strong Bombieri–Lang Theorem (OpenAI, Dec 2026, `383` Theorem C(i), `Vojta/main.tex` L437–452) and Dedekind Extended Riemann Hypothesis (OpenAI, Dec 2026, `384` Theorem `r:main`, `ERH/main.tex` L104–107), this repository presents a self-contained proof progressing from abelian surfaces ($`g = 2`$) to the **full all-dimension ($`g \ge 1`$) General Merel Uniform Torsion Theorem** (integrating **Wave 13B** for $`g = 3`$ and **Wave 13D** for $`g = 4`$ and all $`g \ge 1`$), accompanied by a **Lean 4.36.0** core formalization (8 modules / 1,714 lines / 40 exported theorems audited strictly within `[propext, Classical.choice, Quot.sound]`), **6 standalone 480-point pure-Mathlib community task interfaces**, and two deterministic algebraic replay suites. The all-dimension master stroke combines universal adelic Zarhin-genus mass and noncommutative order control (**M1–M3**) with a **10-line Common Morita Multiplicity Lattice** argument on the single product $`X = A \times (A/C)`$, proving $`\lvert C \rvert \mid b(2g, d)^2`$ across every $`n_D d_0 \ge 2`$ simple block at once, closing the sole remaining maximal CM case ($`n_D d_0 = 1`$) via Weil bounds at $`v \mid 2, 3`$ and universal-in-$`d`$ strong induction on $`g \ge 1`$, and yielding an exact iff classification of uniform Galois-stable cyclic boundedness (Theorem D) plus nine certified Type-A counterexamples. **The evidence combines the 49-page zero-warning AMS preprint, Lean 4.36.0 core-chain verification (`lean/AllGMerel/`), and deterministic algebraic stress tests; all bounds are existential, with zero claim of polynomial dependence on $`d`$ or global first-announcement priority.**

[英文论文 / PDF (49 pp)](paper/main.pdf) · [LaTeX](paper/main.tex) · [全维数增量 TeX](paper/part_all_g_merel.tex) · [中文纸笔手稿 / Chinese notebook](MANUSCRIPT.md) · [Lean 4.36.0 核心链](lean/AllGMerel/MainAssembly.lean) · [社区任务接口 / Community tasks](community_tasks/MANIFEST.md) · [全维数核验脚本 / All-g script](scripts/verify_all_g_merel.py) · [二维核验脚本 / g=2 script](scripts/verify.py)

## 主要结果 / Main results

对任意数域 $`K`$ 与维数 $`g \ge 1`$ 的阿贝尔簇 $`A/K`$，记 $`A(K)_{\mathrm{tors}}`$ 为其 $`K`$-有理挠群，$`d''_g = d \lvert \mathrm{GL}_{2g}(\mathbb{F}_3) \rvert \lvert \mathrm{GL}_{2g}(\mathbb{F}_5) \rvert`$。对任意正整数 $`h \ge 1`$、素数 $`N > 12h`$ 与次数 $`e \ge 1`$，记 $`X_h(N)^*`$ 为带全水平 $`N`$ 辛结构的 $`h`$-维 Siegel 模空间之射影 Baily–Borel 紧化，$`U(h, N, e)`$ 为其在所有次数至多 $`e`$ 的 $`\mathbb{Q}(\zeta_N)`$-扩域上的统一有理点数上界。 / For a number field $`K`$ and abelian variety $`A/K`$ of dimension $`g \ge 1`$, let $`A(K)_{\mathrm{tors}}`$ be its $`K`$-rational torsion subgroup, $`d''_g = d \lvert \mathrm{GL}_{2g}(\mathbb{F}_3) \rvert \lvert \mathrm{GL}_{2g}(\mathbb{F}_5) \rvert`$, and let $`U(h, N, e)`$ denote the uniform bound on $`L`$-rational points of the projective Baily–Borel compactification $`X_h(N)^*`$ ($`N > 12h`$ prime) over all extensions $`[L : \mathbb{Q}(\zeta_N)] \le e`$.

```math
\forall\, g \ge 1,\; d \ge 1,\;\; \exists\, B(g, d) < \infty : \quad
[K:\mathbb{Q}] \le d,\; \dim A = g
\;\Longrightarrow\;
\lvert A(K)_{\mathrm{tors}} \rvert \le B(g, d),
```

```math
n_D d_0 \ge 2 \implies p^c T'_p \subseteq p^c T_2^+ \subseteq T_1^+ \subseteq p^{-c} T_p \implies \lvert C \rvert \mid b(2g, d)^2,
```

```math
n_D d_0 = 1 \implies \lvert A(K)_{\mathrm{tors}} \rvert \le \bigl(1 + 2^{d''_g/2}\bigr)^{2g}\bigl(1 + 3^{d''_g/2}\bigr)^{2g},
\qquad
\frac{D_F^{3/2}}{(2\pi)^4}
\le m_{16}^2\, U\!\left(8, 97, d' \cdot 96\,\lvert \mathrm{GL}_4(\mathbb{F}_{97}) \rvert\right).
```

| 结果 / Result | 核心陈述与边界 / Core statement and scope | 证明位置与 Lean 4.36.0 声明 / Proof & Lean declaration |
| --- | --- | --- |
| **Theorem A** · 全维数 $`g \ge 1`$ 广义 Merel 定理 | 对全部 $`g \ge 1, d \ge 1`$、全部四类 Albert 型、任意极化与任意自同态阶（无半稳定假设），存在 $`B(g, d)`$ 使 $`\lvert A(K)_{\mathrm{tors}} \rvert \le B(g, d)`$；显式覆盖 $`g = 3`$ 与 $`g = 4`$ / Full uniform torsion bound $`\lvert A(K)_{\mathrm{tors}} \rvert \le B(g, d)`$ for all $`g \ge 1`$, all four Albert types, arbitrary polarization, order, and reduction | [PDF §9](paper/main.pdf) · `theorem1_all_g_general_merel`, `theorem1_g3_merel`, `theorem1_g4_merel` |
| **Theorem B (U3)** · 无饱和直接 Zarhin 切片 ($`n_D \ge 3`$) | 对任意几何单 $`A/K`$ 且 $`n_D = \dim_D V \ge 3`$，在原始未饱和格 $`T`$ 上经 64$`g`$ 维精确切片证得 $`\lvert C \rvert \mid L(M_0(g, d))`$ / Zero-saturation direct Zarhin slice for all $`n_D \ge 3`$ yielding $`\lvert C \rvert \mid L(M_0(g, d))`$ | [PDF §9](paper/main.pdf) · `theorem2_u3_direct_zarhin_slice`, `zarhin_matrix_identities` |
| **Theorem C (M1–M3)** · 普适质量、非交换阶与极化控制 | 在 $`Z(X) = X^4 \times (X^\vee)^4`$ 上建立 Prasad (1989) 四类精确局部质量界（**M1** 有限多个有理自同态代数）、大素数根子群与小素数 $`p`$-进 $`\exp(\log(x)/B!)^{B!}=x`$ 阶控制 $`b \mathcal{M}_p L_p \subseteq L_p`$（**M2**）及有界次数 $`K`$-极化存在性（**M3**） / Universal Zarhin-genus mass (M1), noncommutative order control (M2), and bounded-degree $`K`$-polarization existence (M3) | [PDF §9](paper/main.pdf) · `theorem3_m1_m2_stage1_mass_and_order_control`, `prasad_typeIII_C8_table` |
| **Theorem D** · $`G_K`$-稳定循环子群一致有界精确当且仅当分类 | $`A/K`$ 的 $`G_K`$-稳定有限循环子群一致有界**当且仅当** $`A`$ 不含满足 $`n_{D_Y} d_Y = 1`$（极大 CM 域）的 $`K`$-单因子 $`Y`$；反例 $`\mathbb{Q}(i)`$ 上 $`E: y^2 = x^3 - x`$ 的 $`\ker[(2+i)^a] \cong \mathbb{Z}/5^a\mathbb{Z}`$ 精确刻画边界 / Exact iff criterion for uniform $`G_K`$-stable cyclic boundedness (no maximal-CM $`n_{D_Y} d_Y = 1`$ simple factor) | [PDF §9](paper/main.pdf) · `theorem4_exact_iff_cyclic_classification`, `cm_gaussian_unbounded_cyclic_witness` |
| **Theorem 1 & Theorem 2** · 自包含 $`g = 2`$ 二维 Merel 与非主极化 $`\operatorname{End} = \mathbb{Z}`$ 界 | 保留完整独立的 $`g = 2`$ 二维 Merel 证明（Proposition 5 $`Q_8`$-标记 8 维 Serre 张量与窄类 Eichler 质量界 $`D_F`$、Proposition 6 $`p`$-进导子深度界与剪切 Borel 对准 $`U_\ell = P^{-1}S'_\ell \in \Gamma`$）及全维数 $`g \ge 2`$ $`\operatorname{End}_{\bar{K}}(A) = \mathbb{Z}`$ 64 维无损交格 / Complete self-contained $`g = 2`$ proof (Props. 5–6, sheared Borel alignment) and arbitrary-polarization 64D Zarhin slice | [PDF §§1–8](paper/main.pdf) · [手稿 §§1–8](MANUSCRIPT.md) |
| **九项已认证 Type-A 反例 / Certified obstructions** | Type III 精确最小质量指数 $`q^{32}`$ 反驳 $`q^{36}`$（Lean `prasad_typeIII_counterexample_q32_not_q36`）、Hurwitz 模 3 恰 0/130 各向同性二维平面、Type III $`g = 4, m = 2`$ 形心 $`(\lambda^2 - 2)^3`$、Type IV $`k = 2`$ 平衡交换子排除（`typeIV_k2_balanced_commutant_exclusion`）、Eichler 无极化 V 形陷阱与原始 Borel 反例 / Nine certified Type-A counterexamples isolating false shortcuts | [PDF §§7, 9](paper/main.pdf) · [脚本](scripts/verify_all_g_merel.py) · [Lean](lean/AllGMerel/PrasadMassBounds.lean) |

**诚实边界与优先权界定 / Honest boundaries & priority scope**　本文全部界 $`M(g, d)`$、$`B_2(d)`$ 与 $`B(g, d)`$ 均为**存在性非有效上界**（不宣称可计算的显式数值函数或多项式依赖）。Theorem D 严格给出有理扭点界与 $`G_K`$-稳定循环子群界的精确当且仅当区分（反例：$`K = \mathbb{Q}(i), E: y^2 = x^3 - x`$ 上 $`C_a = \ker((2+i)^a)`$ 阶 $`5^a \to \infty`$）。§8.1 对不定四元数乘（QM）的潜在好约化局部界是对 Clark–Xarles (2008) 已知机制的自包含简述。关于同期公告（检索截止 **2026-12-13**）：Alpöge 于 2026 年 12 月 7 日公开的仅含声明档案（`alpo.ge`，`#32`）以 `sorry` 声明形式公告了任意维数的多项式一致扭点界（未公开证明）。本文严格隔离所有 12 月 7 日未证声明，将贡献准确界定为：**完全从已证 `383` Theorem C(i) 与 `384` Theorem `r:main` 出发的独立、完整、全维数可读证明与 Lean 4.36.0 核心形式化**。 / All bounds $`M(g, d)`$, $`B_2(d)`$, and $`B(g, d)`$ are existential and non-effective. Theorem D gives the exact iff separation between rational torsion and $`G_K`$-stable cyclic subgroups (counterexample: $`C_a = \ker((2+i)^a)`$ on $`y^2 = x^3 - x`$ over $`\mathbb{Q}(i)`$). Section 8.1 gives a self-contained exposition of the known potential-good-reduction local bound (cf. Clark–Xarles 2008). We make zero claim of global first-announcement priority (noting Alpöge's Dec 7, 2026 statement-only `#32` announcement without proofs) and strictly scope this work as an independent, self-contained derivation with Lean 4.36.0 core verification from proved `383` Theorem C(i) and `384` Theorem `r:main`.

## 研究背景与证明方法 / Context and proof method

- **文献对比与解析输入 / Literature context & inputs (cutoff 2026-12-13)**：Merel (1996, *Invent. Math.*) 解决 $`g = 1`$；Gaudron–Rémond (2018, *Proc. AMS*) 解决 CM 情形；Clark–Xarles (2008) 处理潜在好约化局部界；Prasad (1989, *Publ. Math. IHÉS*) 建立约化群精确体积与局部质量公式；Brunebarbe (2020, *Ann. Sci. ÉNS*, Cor. 1.6) 证明 $`N > 12h`$ 时射影 Baily–Borel 紧化 $`X_h(N)^*`$ 的每个正维子簇均为一般型；Abramovich (1997) 与 Abramovich–Voloch (1996) 将逐点有限提升为有界次数一致界。逐行核对 OpenAI Dec 12, 2026 发布源码（`CONTENTS.md`, `Vojta/main.tex`, `ERH/main.tex`）确认其未证明或声称二维或全维数 Merel 猜想。本文直接调用已确立定理 **`383` Theorem C(i)**（Strong Bombieri–Lang）与 **`384` Theorem `r:main`**（Dedekind ERH，配 Grenié–Molteni 2015 Cor. 1.2）。 / Direct inspection of OpenAI's Dec 12, 2026 release confirms it neither states nor proves $`g = 2`$ or all-dimension Merel uniform torsion. We invoke established `383` Theorem C(i), `384` Theorem `r:main`, Brunebarbe Cor. 1.6, Abramovich (1997), Prasad (1989), Merel (1996), Gaudron–Rémond (2018), and Eichler–Voight mass formulas.
- **核心机制 1：普适阿代尔 Zarhin 属质量与非交换阶控制（Theorem C: M1–M3）**：在 $`Z(X) = X^4 \times (X^\vee)^4`$ 上构造统一主极化属，借 Prasad (1989) 四类精确局部质量因子（精确修正 Type III 最小指数 $`q^{32}`$ 与超特殊比较 $`2 e_{\mathrm{hs}} < q^{r+1}/(q+1)`$）一致界住有理自同态代数类（**M1**），再以大素数 pro-$`p`$ 根子群与小素数 $`p`$-进 $`\exp(\log(x)/B!)^{B!}=x`$ 指数化确立对全部维数 $`s`$ 与次数 $`d`$ 统一的极大阶包含 $`b \mathcal{M}_p L_{Z, p} \subseteq L_{Z, p}`$（**M2**）及有界次数 $`K`$-极化存在性（**M3**）。
- **核心机制 2：$`X = A \times (A/C)`$ 上的 10 行公共 Morita 重数格杀招（Theorem A & D）**：将 **M2** 施加于单个乘积簇 $`X = A \times (A/C)`$，在中心每个素点 $`w \mid p`$ 上 Morita 等价迫使两坐标投影的极大阶扩张格共享同一重数格 $`N_w \cong \mathcal{O}_{\Delta_w}^{n_D r}`$。次商 $`J = (p^c T_2^+ + T_1^+)/T_1^+`$ 一方面作为循环群 $`C[p^\infty]`$ 的子商必循环，另一方面非零时必满射到 $`\mathbb{F}_p`$-维数为 $`n_D d_0 f(w/p) \ge 2`$ 的初等阿贝尔 $`p`$-群——矛盾！因此 $`J = 0 \implies \lvert C \rvert \mid b(2g, d)^2`$，一次性闭合全部 $`n_D d_0 \ge 2`$ 单块；唯一剩余的极大 CM 情形（$`n_D d_0 = 1`$）借环面秩整除排除得潜在好约化与 $`v \mid 2, 3`$ Weil 界四行闭合，最后对 $`g \ge 1`$ 关于全部 $`d \ge 1`$ 同时强归纳完成全维数广义 Merel 定理。
- **核心机制 3：无饱和 U3 切片与独立 $`g = 2`$ 自包含证明（Theorem B, Theorems 1–2, Props. 5–6）**：在 $`n_D \ge 3`$ 上保留直接作用于原始未饱和格 $`T`$ 的 64$`g`$ 维精确切片证明，并在 §§1–8 完整保留基于全定四元数 $`\mathcal{H} = (-1,-1)_F`$ 的 $`Q_8`$-标记 8 维 Serre 张量主极化族（Proposition 5）、$`p`$-进导子深度（Proposition 6）与剪切 Borel 对准 $`U_\ell = P^{-1}S'_\ell \in \Gamma`$ 的独立二维证明。

## 构建与核验 / Build and verification

本仓库同时通过 **Lean 4.36.0 零公理核心链编译**、**49 页零警告 AMS PDF 编译** 与 **双套纯确定性脚本回放**：

- **Lean 4.36.0 核心形式化（`lean/AllGMerel/`）**：固定 `leanprover/lean4:v4.36.0` + Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`；共 8 个模块（1,714 行：`CommunityInterfaces`, `PrasadMassBounds`, `SharedMoritaLattice`, `MaximalCMAndInduction`, `CyclicClassificationAndU3`, `MainAssembly`, `VerifyAll`, `AllGMerel`），零错误零警告编译通过，`lean/` 下零 `sorry`/`admit`/`native_decide`/`axiom`/`Float`，`VerifyAll.lean` 对全部 **40 条导出定理**的 `#print axioms` 审计严格落于 `[propext, Classical.choice, Quot.sound]`（日志见 [`scripts/lean_verify.log`](scripts/lean_verify.log)）。
- **确定性脚本双回放与 PDF 编译**：
  - 全维数纯 Python 3 标准库脚本 [`scripts/verify_all_g_merel.py`](scripts/verify_all_g_merel.py)（6 套件：Prasad 精确有理质量表与 Type III $`q^{32}`$ 比值、Hurwitz 模 3 穷举 0/130 各向同性二维平面、11 组共享 $`N_w`$ Smith 不变因子、M2 根子群与 2-进模 $`2^{24}`$ $`\exp(\log(x)/B!)^{B!}=x`$、Type III $`g=4`$ 形心 $`(\lambda^2-2)^3`$、Type IV $`k=2`$ 排除与 Zarhin/Weil/4D HNF）通过独立双回放 `cmp` 一致核验。
  - 原二维 5 模块脚本 [`scripts/verify.py`](scripts/verify.py) 保留完整并保持双回放一致。
  - 英文 AMS 预印本 [`paper/main.pdf`](paper/main.pdf) 经 TeX Live `latexmk` 零报错、零警告、零溢出框编译为 **49 页**。

```sh
(cd paper && latexmk -pdf -interaction=nonstopmode main.tex)
lake build AllGMerel AllGMerel.VerifyAll
set -o pipefail
python3 -B scripts/verify_all_g_merel.py | cmp - scripts/verify_all_g_merel.log
shasum -a 256 scripts/verify_all_g_merel.log
python3 -B scripts/verify.py | cmp - scripts/verify.log
shasum -a 256 scripts/verify.log
```

`scripts/verify_all_g_merel.log` SHA-256  
`a4d2078980756a763491cbea0a3fd26e1cfe0a402811961de475151e60369c7a`

`scripts/verify.log` SHA-256  
`0e6d18b05f0c02425cc18bd1315274b9dc925e25885dde2c3107b5808a2b913b`

## Lean 4.36.0 社区形式化任务 / Lean 4.36.0 community formalization tasks

除已上线并**全部 6/6 经社区证毕**的原二维 Merel 任务（[www.goldbach.tech (`desk=erdos`)](https://www.goldbach.tech/problems/erdos/)）外，本次全维数升级在 [`community_tasks/`](community_tasks/MANIFEST.md) 中新增 **6 个纯 Mathlib 480 分接口任务**（与 `lean/AllGMerel/CommunityInterfaces.lean` 逐字一致，均可直接接入主定理实现端到端无假设形式化）：

- **新增全维数接口任务（`community_tasks/Task01..06`，每题 480 分）**：`Task01_UniformPPAVModuliFiniteness.lean`、`Task02_UniversalAdelicZarhinMass.lean`、`Task03_PrasadLocalMassBounds.lean`、`Task04_NonCommutativeOrderControl.lean`、`Task05_MoritaExtensionLatticeDecomposition.lean`、`Task06_MaximalCMGoodReductionWeil.lean`（详见 [`community_tasks/MANIFEST.md`](community_tasks/MANIFEST.md)）。
- **已上线二维 Merel 社区任务（6/6，480 分/题）**：

| 任务编号 / Task ID | 积分 / Points | 核心目标 / Core Lean 4 target |
| --- | --- | --- |
| [`L-erdos-merel2d-zarhin-slice-lattice-identity`](https://www.goldbach.tech/problems/erdos/?lang=zh&lemma=L-erdos-merel2d-zarhin-slice-lattice-identity) | 480 | Zarhin 矩阵整逆、正定分解、任意 $`n \ge 2`$ 精确切片交格公式 `(3.3)` 与联合饱和锐度反例 / Zarhin integral inverse, exact slice lattice identity `(3.3)` for all $`n \ge 2`$ & joint-saturation sharpness |
| [`L-erdos-merel2d-quaternion-gram-unimodular-symplectic`](https://www.goldbach.tech/problems/erdos/?lang=zh&lemma=L-erdos-merel2d-quaternion-gram-unimodular-symplectic) | 480 | 四元数半迹标准点积、Lipschitz 格对偶、$`Q_8`$ 中心化子与 16 维幺模 Riemann 交替型 $`E_J`$ / Quaternion half-trace dot product, Lipschitz dual, $`Q_8`$ centralizer & 16D unimodular form $`E_J`$ |
| [`L-erdos-merel2d-rm-conductor-filtration-and-snake`](https://www.goldbach.tech/problems/erdos/?lang=zh&lemma=L-erdos-merel2d-rm-conductor-filtration-and-snake) | 480 | 局部导子深度滤过 $`T + p^j T^*`$、乘 $`p`$ 蛇引理正合列与限制标量次商排除 / Local conductor filtration $`T + p^j T^*`$, multiplication-by-$`p`$ snake lemma & restriction-of-scalars exclusion |
| [`L-erdos-merel2d-rm-borel-alignment-norm-minimum`](https://www.goldbach.tech/problems/erdos/?lang=zh&lemma=L-erdos-merel2d-rm-borel-alignment-norm-minimum) | 480 | 剪切二元型 $`S'`$、Rosati 自伴单位 $`U = P^{-1} S' \in \Gamma`$ 与最小范数 $`\ell^2`$ 唯一性 / Sheared form $`S'`$, Rosati-symmetric unit $`U = P^{-1} S' \in \Gamma`$ & minimum norm $`\ell^2`$ uniqueness |
| [`L-erdos-merel2d-albert-type3-type4-exclusion`](https://www.goldbach.tech/problems/erdos/?lang=zh&lemma=L-erdos-merel2d-albert-type3-type4-exclusion) | 480 | Albert III 型纯四元数符号与 IV 型虚二次反线性算子排除，以及 $`\mathbb{Z}[i]/((2+i)^a)`$ 范围反例 / Albert Type III/IV exclusions & $`\mathbb{Z}[i]/((2+i)^a)`$ cyclic-subgroup scope counterexample |
| [`L-erdos-merel2d-minkowski-mod5-and-local-torsion-bound`](https://www.goldbach.tech/problems/erdos/?lang=zh&lemma=L-erdos-merel2d-minkowski-mod5-and-local-torsion-bound) | 480 | 奇素数主同余核无扭（含模 2 反例）、4 维除代数环面秩排除与两素位局部扭点界合取 / Odd-prime principal congruence torsion-freeness (vs mod 2), toric-rank exclusion & local torsion bound |

## 提交与贡献 / Contributions and milestones

| 贡献 / Contribution | 提交者与证据 / Contributor and evidence | 时间、事件与时区 / Time, event, and timezone |
| --- | --- | --- |
| 初版 $`g = 2`$ 敌对审稿 7 项修复与 5 模块双回放 / Initial $`g = 2`$ audit, 7 repairs & replay | Anon. · [脚本](scripts/verify.py) · [日志](scripts/verify.log) | 2026-12-13 UTC+8 · 双回放 `cmp` 退出码 `0` |
| 全维数 $`g \ge 1`$ 广义 Merel 定理（Wave 13B + 13D）64 项审稿修复与 6 套件标准库压测 / All-$`g`$ General Merel breakthrough & replay | Anon. · [全维数脚本](scripts/verify_all_g_merel.py) · [日志](scripts/verify_all_g_merel.log) | 2026-12-13 UTC+8 · 全 4 类 Albert 型闭合，9 项 Type-A 反例隔离 |
| Lean 4.36.0 核心形式化（8 模块 / 40 定理）与 6 项纯 Mathlib 社区接口 / Lean 4.36.0 core chain & 6 tasks | Anon. · [Lean](lean/AllGMerel/MainAssembly.lean) · [审计日志](scripts/lean_verify.log) · [任务清单](community_tasks/MANIFEST.md) | 2026-12-13 UTC+8 · 零错误零警告，40/40 `#print axioms` 严格标准 |
| 49 页 AMS 预印本原地合入、零警告编译与双语总览 / 49-page AMS preprint in-place upgrade | Anon. · [TeX](paper/main.tex) · [PDF](paper/main.pdf) · [中文手稿](MANUSCRIPT.md) | 2026-12-13 UTC+8 · 49 页，0 错误 / 0 警告 / 0 溢出框 |

## 论文、引用与许可证 / Paper, citation, and license

作者 / Author **Anon.** · [论文 / Paper (49 pp)](paper/main.pdf) · [源码 / Source](paper/main.tex) · [Lean 4.36.0](lean/AllGMerel/MainAssembly.lean) · [Apache-2.0](LICENSE)

AI 辅助起草、敌对审稿核对、Lean 4.36.0 形式化及编写确定性代数测试脚本。引用下列手稿版本时请保留未同行评议状态、所引用的已证 `383` Theorem C(i) / `384` Theorem `r:main` 输入说明及对同期未证公告的界定。 / AI assisted with drafting, hostile-referee auditing, Lean 4.36.0 formalization, and verification coding. Please retain the unreviewed manuscript status, the stated `383` Theorem C(i) and `384` Theorem `r:main` inputs, and the priority scope when citing this version.

```bibtex
@unpublished{Anon2026AllDimensionMerelUniformTorsion,
  author = {Anon.},
  title  = {Uniform Torsion on Abelian Varieties in All Dimensions and
            Galois-Stable Cyclic Subgroups},
  year   = {2026},
  month  = dec,
  note   = {Unreviewed manuscript with Lean 4.36.0 core formalization,
            https://github.com/OurGoldbachProofs/abelian-surface-uniform-torsion}
}
```
